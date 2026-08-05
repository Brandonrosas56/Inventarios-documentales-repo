import { Routes } from '@angular/router';
import { MainLayout } from './layout/main-layout/main-layout';
import { CargaMasiva } from './features/carga-masiva/carga-masiva';
import { CrearRegistro } from './features/crear-registro/crear-registro';
import { Consulta } from './features/consulta/consulta';
import { Reporte } from './features/reporte/reporte';
import { Usuario } from './features/usuario/listado/usuario';
import { CrearUsuario } from './features/usuario/crear-usuario/crear-usuario';
import { EditarUsuario } from './features/usuario/editar-usuario/editar-usuario';
import { Login } from './features/auth/login/login';
import { authGuard } from './core/guards/auth-guard';

export const routes: Routes = [

  {
    path: 'login',
    component: Login,
  },

  {
    path: '',
    component: MainLayout,
    canActivate: [authGuard],
    children: [

      {
        path: '',
        redirectTo: 'carga-masiva',
        pathMatch: 'full',
      },

      {
        path: 'carga-masiva',
        component: CargaMasiva,
      },

      {
        path: 'crear-registro',
        component: CrearRegistro,
      },

      {
        path: 'consulta',
        component: Consulta,
      },

      {
        path: 'reporte',
        component: Reporte,
      },

      {
        path: 'usuario',
        component: Usuario,
      },
      {
        path: 'usuario/crear',
        component: CrearUsuario,
      },
      {
        path: 'usuario/editar/:id',
        component: EditarUsuario,
      },
    ],
  },

  {
    path: '**',
    redirectTo: 'login',
  },

];