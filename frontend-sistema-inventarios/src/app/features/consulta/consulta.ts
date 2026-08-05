import { Component } from '@angular/core';
import { NgClass, NgFor, NgIf } from '@angular/common';

type EstadoRegistro = 'Pendiente' | 'Validado' | 'Rechazado';

type RegistroConsulta = {
  numeroOrden: string;
  codigo: string;
  serie: string;
  subserie: string;
  asunto: string;
  soporte: string;
  estado: EstadoRegistro;
};

@Component({
  selector: 'app-consulta',
  standalone: true,
  imports: [NgFor, NgIf, NgClass],
  templateUrl: './consulta.html',
  styleUrl: './consulta.scss',
})
export class Consulta {
  registros: RegistroConsulta[] = [
    {
      numeroOrden: '001',
      codigo: 'GD-001',
      serie: 'Contratos',
      subserie: 'Contratos de prestación de servicios',
      asunto: 'Contrato administrativo 2024',
      soporte: 'Físico',
      estado: 'Pendiente',
    },
    {
      numeroOrden: '002',
      codigo: 'GD-002',
      serie: 'Historias laborales',
      subserie: 'Funcionarios',
      asunto: 'Historia laboral funcionario',
      soporte: 'Físico / Electrónico',
      estado: 'Validado',
    },
    {
      numeroOrden: '003',
      codigo: 'GD-003',
      serie: 'Actas',
      subserie: 'Comité institucional',
      asunto: 'Acta de reunión comité',
      soporte: 'Electrónico',
      estado: 'Rechazado',
    },
  ];

  get totalRegistros(): number {
    return this.registros.length;
  }

  get pendientes(): number {
    return this.registros.filter((registro) => registro.estado === 'Pendiente').length;
  }

  get validados(): number {
    return this.registros.filter((registro) => registro.estado === 'Validado').length;
  }

  get rechazados(): number {
    return this.registros.filter((registro) => registro.estado === 'Rechazado').length;
  }

  obtenerClaseEstado(estado: EstadoRegistro): string {
    const clases: Record<EstadoRegistro, string> = {
      Pendiente: 'badge-warning',
      Validado: 'badge-success',
      Rechazado: 'badge-danger',
    };

    return clases[estado];
  }

  buscar(): void {
    console.log('Maqueta: búsqueda pendiente de conectar.');
  }

  limpiarFiltros(): void {
    console.log('Maqueta: limpiar filtros.');
  }

  verDetalle(registro: RegistroConsulta): void {
    console.log('Maqueta: ver detalle', registro);
  }
}