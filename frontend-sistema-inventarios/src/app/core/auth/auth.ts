import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, tap } from 'rxjs';
import { environment } from '../../../environments/environment';
import { LoginRequest, TokenResponse } from '../models/auth.model';
import { Token } from './token';

@Injectable({
  providedIn: 'root',
})
export class Auth {
  constructor(private http: HttpClient, private token: Token) {}

  login(correo: string, password: string): Observable<TokenResponse> {
    const body: LoginRequest = { correo, password };

    return this.http
      .post<TokenResponse>(`${environment.apiUrl}/api/auth/login`, body)
      .pipe(
        tap((respuesta) => {
          this.token.setToken(respuesta.access_token);
          this.token.setUsuario({
            nombreCompleto: respuesta.nombre_completo,
            rol: respuesta.rol,
          });
        })
      );
  }

  logout(): void {
    this.token.clear();
  }

  isAuthenticated(): boolean {
    return this.token.isAuthenticated();
  }
}