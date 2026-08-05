export interface LoginRequest {
  correo: string;
  password: string;
}

export interface TokenResponse {
  access_token: string;
  token_type: string;
  nombre_completo: string;
  rol: string | null;
}

export interface UsuarioSesion {
  nombreCompleto: string;
  rol: string | null;
}