import { Component } from '@angular/core';
import { NgIf } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { Auth } from '../../../core/auth/auth';

@Component({
  selector: 'app-login',
  standalone: true,
  imports: [FormsModule, NgIf],
  templateUrl: './login.html',
  styleUrl: './login.scss',
})
export class Login {
  correo = '';
  password = '';
  cargando = false;
  error = '';

  constructor(private auth: Auth, private router: Router) {}

  ingresar(): void {
    if (!this.correo || !this.password) {
      this.error = 'Debe ingresar usuario y contraseña.';
      return;
    }

    this.error = '';
    this.cargando = true;

    this.auth.login(this.correo, this.password).subscribe({
      next: () => {
        this.cargando = false;
        this.router.navigate(['/']);
      },
      error: () => {
        this.cargando = false;
        this.error = 'Usuario o contraseña incorrectos.';
      },
    });
  }
}