import { Component } from '@angular/core';
import { NgClass, NgFor } from '@angular/common';

type TipoReporte = 'Inventario general' | 'Por estado' | 'Por soporte' | 'Por dependencia';

type ReporteDisponible = {
  nombre: string;
  descripcion: string;
  tipo: TipoReporte;
  estado: 'Disponible' | 'Pendiente';
};

@Component({
  selector: 'app-reporte',
  standalone: true,
  imports: [NgFor, NgClass],
  templateUrl: './reporte.html',
  styleUrl: './reporte.scss',
})
export class Reporte {
  reportes: ReporteDisponible[] = [
    {
      nombre: 'Inventario general FUID',
      descripcion: 'Listado completo de registros documentales registrados en el sistema.',
      tipo: 'Inventario general',
      estado: 'Disponible',
    },
    {
      nombre: 'Registros por estado',
      descripcion: 'Resumen de registros pendientes, validados y rechazados.',
      tipo: 'Por estado',
      estado: 'Disponible',
    },
    {
      nombre: 'Registros por soporte',
      descripcion: 'Consulta registros físicos, electrónicos o mixtos.',
      tipo: 'Por soporte',
      estado: 'Disponible',
    },
    {
      nombre: 'Registros por dependencia',
      descripcion: 'Agrupa la información por unidad administrativa u oficina productora.',
      tipo: 'Por dependencia',
      estado: 'Pendiente',
    },
  ];

  resumen = {
    totalRegistros: 128,
    pendientes: 34,
    validados: 82,
    rechazados: 12,
  };

  obtenerClaseEstado(estado: ReporteDisponible['estado']): string {
    return estado === 'Disponible' ? 'badge-success' : 'badge-warning';
  }

  generarReporte(reporte: ReporteDisponible): void {
    console.log('Maqueta: generar reporte', reporte);
  }

  exportarExcel(): void {
    console.log('Maqueta: exportar Excel pendiente de conectar.');
  }

  exportarPdf(): void {
    console.log('Maqueta: exportar PDF pendiente de conectar.');
  }

  limpiarFiltros(): void {
    console.log('Maqueta: limpiar filtros.');
  }
}