import { Component, OnInit } from '@angular/core';
import { NgClass, NgFor, NgIf } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { UsuarioService, UsuarioApi, Rol } from '../usuario.service';

@Component({
  selector: 'app-usuario',
  standalone: true,
  imports: [NgFor, NgIf, NgClass, FormsModule],
  templateUrl: './usuario.html',
  styleUrl: './usuario.scss',
})
export class Usuario implements OnInit {
  usuarios: UsuarioApi[] = [];
  usuariosFiltrados: UsuarioApi[] = [];
  roles: Rol[] = [];

  textoBusqueda = '';
  filtroRolId: number | null = null;
  filtroEstado: '' | 'activo' | 'inactivo' = '';

  cargando = false;
  mensajeError = '';

  constructor(
    private readonly usuarioService: UsuarioService,
    private readonly router: Router
  ) {}

  ngOnInit(): void {
    this.cargarDatos();
  }

  cargarDatos(): void {
    this.cargando = true;

    this.usuarioService.listarUsuarios().subscribe({
      next: (usuarios) => {
        this.usuarios = usuarios;
        this.aplicarFiltros();
        this.cargando = false;
      },
      error: () => {
        this.mensajeError = 'No se pudo cargar el listado de usuarios.';
        this.cargando = false;
      },
    });

    this.usuarioService.listarRoles().subscribe({
      next: (roles) => (this.roles = roles),
      error: () => {
        this.mensajeError = 'No se pudo cargar el listado de roles.';
      },
    });
  }

  get totalUsuarios(): number {
    return this.usuarios.length;
  }

  get usuariosActivos(): number {
    return this.usuarios.filter((u) => u.activo).length;
  }

  get usuariosInactivos(): number {
    return this.usuarios.filter((u) => !u.activo).length;
  }

  get totalRoles(): number {
    return this.roles.length;
  }

  buscarUsuarios(): void {
    this.aplicarFiltros();
  }

  limpiarFiltros(): void {
    this.textoBusqueda = '';
    this.filtroRolId = null;
    this.filtroEstado = '';
    this.aplicarFiltros();
  }

  private aplicarFiltros(): void {
    const texto = this.textoBusqueda.trim().toLowerCase();

    this.usuariosFiltrados = this.usuarios.filter((usuario) => {
      const coincideTexto =
        !texto ||
        usuario.nombre_completo.toLowerCase().includes(texto) ||
        usuario.correo.toLowerCase().includes(texto);

      const coincideRol = !this.filtroRolId || usuario.rol?.id === this.filtroRolId;

      const coincideEstado =
        !this.filtroEstado ||
        (this.filtroEstado === 'activo' && usuario.activo) ||
        (this.filtroEstado === 'inactivo' && !usuario.activo);

      return coincideTexto && coincideRol && coincideEstado;
    });
  }

  obtenerClaseEstado(activo: boolean): string {
    return activo ? 'badge-success' : 'badge-danger';
  }

  obtenerClaseRol(codigoRol: string | undefined): string {
    const clases: Record<string, string> = {
      ADMIN: 'badge-dark',
      SUPERVISOR: 'badge-success',
      OPERATIVO: 'badge-warning',
    };
    return clases[codigoRol ?? ''] ?? 'badge';
  }

  irACrearUsuario(): void {
    this.router.navigate(['/usuario/crear']);
  }

  irAEditar(usuario: UsuarioApi): void {
    this.router.navigate(['/usuario/editar', usuario.id]);
  }

  cambiarEstado(usuario: UsuarioApi): void {
    this.usuarioService.cambiarEstado(usuario.id, !usuario.activo).subscribe({
      next: () => this.cargarDatos(),
      error: () => {
        this.mensajeError = 'Ocurrió un error al cambiar el estado del usuario.';
      },
    });
  }
}