import { Component } from '@angular/core';
import { NavigationEnd, Router } from '@angular/router';
import { filter } from 'rxjs';

@Component({
  selector: 'app-navbar',
  standalone: true,
  imports: [],
  templateUrl: './navbar.html',
  styleUrl: './navbar.scss',
})
export class Navbar {
  moduloActual = 'Carga masiva';

  private readonly modulos: Record<string, string> = {
    '/carga-masiva': 'Carga masiva',
    '/crear-registro': 'Crear registro',
    '/consulta': 'Consultas',
    '/reporte': 'Reportes',
    '/usuario': 'Usuarios',
  };

  constructor(private readonly router: Router) {
    this.actualizarModulo(this.router.url);

    this.router.events
      .pipe(filter((event) => event instanceof NavigationEnd))
      .subscribe((event) => {
        this.actualizarModulo(event.urlAfterRedirects);
      });
  }

  private actualizarModulo(url: string): void {
    const ruta = url.split('?')[0];
    this.moduloActual = this.modulos[ruta] ?? 'Sistema de inventarios';
  }
}