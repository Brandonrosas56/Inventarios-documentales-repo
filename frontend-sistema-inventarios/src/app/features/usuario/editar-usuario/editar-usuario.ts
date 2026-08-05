import { Component, OnInit } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { NgFor, NgIf } from '@angular/common';
import { ActivatedRoute, Router } from '@angular/router';
import { UsuarioService, Rol, Oficina } from '../usuario.service';

const CODIGO_ROL_OPERATIVO = 'OPERATIVO';

@Component({
  selector: 'app-editar-usuario',
  standalone: true,
  imports: [FormsModule, NgFor, NgIf],
  templateUrl: './editar-usuario.html',
  styleUrl: './editar-usuario.scss',
})
export class EditarUsuario implements OnInit {
  usuarioId = '';

  nombreCompleto = '';
  correo = '';
  cargo = '';
  tipoDocumento = '';
  numeroDocumento = '';
  rolId: number | null = null;
  oficinaId: number | null = null;

  roles: Rol[] = [];
  oficinas: Oficina[] = [];
  cargando = false;
  cargandoDatos = true;
  mensajeError = '';
  mensajeExito = '';

  constructor(
    private readonly usuarioService: UsuarioService,
    private readonly route: ActivatedRoute,
    private readonly router: Router
  ) {}

  ngOnInit(): void {
    this.usuarioId = this.route.snapshot.paramMap.get('id') ?? '';

    if (!this.usuarioId) {
      this.mensajeError = 'No se especificó un usuario para editar.';
      this.cargandoDatos = false;
      return;
    }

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

    this.usuarioService.obtenerUsuario(this.usuarioId).subscribe({
      next: (usuario) => {
        this.nombreCompleto = usuario.nombre_completo;
        this.correo = usuario.correo;
        this.cargo = usuario.cargo ?? '';
        this.tipoDocumento = usuario.tipo_documento ?? '';
        this.numeroDocumento = usuario.numero_documento ?? '';
        this.rolId = usuario.rol?.id ?? null;
        this.oficinaId = usuario.oficina_productora?.id ?? null;
        this.cargandoDatos = false;
      },
      error: () => {
        this.mensajeError = 'No se pudo cargar la información del usuario.';
        this.cargandoDatos = false;
      },
    });
  }

  get requiereOficina(): boolean {
    const rol = this.roles.find((r) => r.id === this.rolId);
    return rol?.codigo === CODIGO_ROL_OPERATIVO;
  }

  guardar(): void {
    if (!this.nombreCompleto || !this.correo || !this.rolId) {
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
      .actualizarUsuario(this.usuarioId, {
        nombre_completo: this.nombreCompleto,
        correo: this.correo,
        cargo: this.cargo || undefined,
        tipo_documento: this.tipoDocumento || undefined,
        numero_documento: this.numeroDocumento || undefined,
        rol_id: this.rolId,
        oficina_productora_id: this.oficinaId ?? undefined,
      })
      .subscribe({
        next: () => {
          this.cargando = false;
          this.mensajeExito = 'Usuario actualizado correctamente.';
          setTimeout(() => this.router.navigate(['/usuario']), 1200);
        },
        error: (error) => {
          this.cargando = false;
          this.mensajeError = error?.error?.detail ?? 'Ocurrió un error al actualizar el usuario.';
        },
      });
  }

  cancelar(): void {
    this.router.navigate(['/usuario']);
  }
}