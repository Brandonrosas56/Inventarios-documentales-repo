import { Injectable } from '@angular/core';
import { ServiceBase } from '../../core/services/service-base';

export type Rol = {
  id: number;
  codigo: string;
  nombre: string;
};

export type Oficina = {
  id: number;
  codigo: string | null;
  nombre: string;
};

export type UsuarioApi = {
  id: string;
  nombre_completo: string;
  correo: string;
  cargo: string | null;
  tipo_documento: string | null;
  numero_documento: string | null;
  activo: boolean;
  rol: Rol | null;
  oficina_productora: Oficina | null;
};

export type CrearUsuarioRequest = {
  nombre_completo: string;
  correo: string;
  password: string;
  cargo?: string;
  tipo_documento?: string;
  numero_documento?: string;
  rol_id: number;
  oficina_productora_id?: number;
};

export type ActualizarUsuarioRequest = {
  nombre_completo?: string;
  correo?: string;
  cargo?: string;
  tipo_documento?: string;
  numero_documento?: string;
  rol_id?: number;
  oficina_productora_id?: number;
};

@Injectable({
  providedIn: 'root',
})
export class UsuarioService extends ServiceBase {

  listarUsuarios() {
    return this.get<UsuarioApi[]>('api/usuarios');
  }

  obtenerUsuario(id: string) {
    return this.get<UsuarioApi>(`api/usuarios/${id}`);
  }

  listarRoles() {
    return this.get<Rol[]>('api/roles');
  }

  listarOficinas() {
    return this.get<Oficina[]>('api/oficinas');
  }

  crearUsuario(datos: CrearUsuarioRequest) {
    return this.post<UsuarioApi>('api/usuarios', datos);
  }

  actualizarUsuario(id: string, datos: ActualizarUsuarioRequest) {
    return this.put<UsuarioApi>(`api/usuarios/${id}`, datos);
  }

  cambiarEstado(id: string, activo: boolean) {
    return this.patch<UsuarioApi>(`api/usuarios/${id}/estado`, { activo });
  }
}