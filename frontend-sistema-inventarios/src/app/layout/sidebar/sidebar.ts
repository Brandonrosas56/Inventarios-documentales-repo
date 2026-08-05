import { Component } from '@angular/core';
import { NgFor } from '@angular/common';
import { RouterLink, RouterLinkActive } from '@angular/router';

type MenuItem = {
  label: string;
  path: string;
  icon: string;
  exact: boolean;
};

@Component({
  selector: 'app-sidebar',
  standalone: true,
  imports: [NgFor, RouterLink, RouterLinkActive],
  templateUrl: './sidebar.html',
  styleUrl: './sidebar.scss',
})
export class Sidebar {
  menuItems: MenuItem[] = [
    {
      label: 'Carga masiva',
      path: '/carga-masiva',
      icon: '↑',
      exact: true,
    },
    {
      label: 'Crear registro',
      path: '/crear-registro',
      icon: '+',
      exact: true,
    },
    {
      label: 'Consultas',
      path: '/consulta',
      icon: '⌕',
      exact: true,
    },
    {
      label: 'Reportes',
      path: '/reporte',
      icon: '▣',
      exact: true,
    },
    {
      label: 'Usuarios',
      path: '/usuario',
      icon: '◉',
      exact: false,
    },
  ];
}