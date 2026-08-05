import { Component, OnInit } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { NgFor, NgIf } from '@angular/common';
import { Router } from '@angular/router';
import { UsuarioService, Rol, Oficina } from '../usuario.service';

const CODIGO_ROL_OPERATIVO = 'OPERATIVO';

@Component({
  selector: 'app-crear-usuario',
  standalone: true,
  imports: [FormsModule, NgFor, NgIf],
  templateUrl: './crear-usuario.html',
  styleUrl: './crear-usuario.scss',
})
export class CrearUsuario implements OnInit {
  nombreCompleto = '';
  correo = '';
  password = '';
  cargo = '';
  tipoDocumento = '';
  numeroDocumento = '';
  rolId: number | null = null;
  oficinaId: number | null = null;

  roles: Rol[] = [];
  oficinas: Oficina[] = [];
  cargando = false;
  mensajeError = '';
  mensajeExito = '';

  constructor(
    private readonly usuarioService: UsuarioService,
    private readonly router: Router
  ) {}

  ngOnInit(): void {
    this.usuarioService.listarRoles().subscribe({
      next: (roles) => (this.roles = roles),
      error: () => {
        this.mensajeError = 'No se pudo cargar el listado de roles.';
      },
    });

    this.usuarioService.listarOficinas().subscribe({
      next: (oficinas) => (this.oficinas = oficinas),
      error: () => {
        this.mensajeError = 'No se pudo cargar el listado de oficinas.';
      },
    });
  }

  get requiereOficina(): boolean {
    const rol = this.roles.find((r) => r.id === this.rolId);
    return rol?.codigo === CODIGO_ROL_OPERATIVO;
  }

  guardar(): void {
    if (!this.nombreCompleto || !this.correo || !this.password || !this.rolId) {
      this.mensajeError = 'Completa todos los campos obligatorios.';
      return;
    }

    if (this.requiereOficina && !this.oficinaId) {
      this.mensajeError = 'Los usuarios con rol Operativo deben tener una oficina productora asignada.';
      return;
    }

    this.cargando = true;
    this.mensajeError = '';

    this.usuarioService
      .crearUsuario({
        nombre_completo: this.nombreCompleto,
        correo: this.correo,
        password: this.password,
        cargo: this.cargo || undefined,
        tipo_documento: this.tipoDocumento || undefined,
        numero_documento: this.numeroDocumento || undefined,
        rol_id: this.rolId,
        oficina_productora_id: this.oficinaId ?? undefined,
      })
      .subscribe({
        next: () => {
          this.cargando = false;
          this.mensajeExito = 'Usuario creado correctamente.';
          setTimeout(() => this.router.navigate(['/usuario']), 1200);
        },
        error: (error) => {
          this.cargando = false;
          this.mensajeError = error?.error?.detail ?? 'Ocurrió un error al crear el usuario.';
        },
      });
  }

  cancelar(): void {
    this.router.navigate(['/usuario']);
  }
}