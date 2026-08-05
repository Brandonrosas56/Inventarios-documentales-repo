import { Injectable } from '@angular/core';
import { UsuarioSesion } from '../models/auth.model';

const TOKEN_KEY = 'fuid_access_token';
const USUARIO_KEY = 'fuid_usuario';

@Injectable({
  providedIn: 'root',
})
export class Token {
  setToken(token: string): void {
    sessionStorage.setItem(TOKEN_KEY, token);
  }

  getToken(): string | null {
    return sessionStorage.getItem(TOKEN_KEY);
  }

  setUsuario(usuario: UsuarioSesion): void {
    sessionStorage.setItem(USUARIO_KEY, JSON.stringify(usuario));
  }

  getUsuario(): UsuarioSesion | null {
    const data = sessionStorage.getItem(USUARIO_KEY);
    return data ? JSON.parse(data) : null;
  }

  isAuthenticated(): boolean {
    return !!this.getToken();
  }

  clear(): void {
    sessionStorage.removeItem(TOKEN_KEY);
    sessionStorage.removeItem(USUARIO_KEY);
  }
}