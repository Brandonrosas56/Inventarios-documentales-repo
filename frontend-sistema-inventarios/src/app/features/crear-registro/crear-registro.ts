import { Component } from '@angular/core';
import { NgFor, NgIf } from '@angular/common';
import { FormsModule } from '@angular/forms';

type UnidadConservacion = 'papel' | 'otros' | '';
type FormatoEspecial = 'sonoros' | 'audiovisuales' | 'fotograficos' | 'microfilm' | '';

@Component({
  selector: 'app-crear-registro',
  standalone: true,
  imports: [NgIf, NgFor, FormsModule],
  templateUrl: './crear-registro.html',
  styleUrl: './crear-registro.scss',
})
export class CrearRegistro {
  periodo = '';
  unidadAdministrativa = '';
  oficinaProductora = '';
  objeto = '';
  serie = '';
  subserie = '';
  codigoSerieCcdu = '';
  nombreUnidadDocumental = '';
  identificacionUnidadDocumental = '';
  fechaInicial = '';
  fechaFinal = '';
  descriptorIdentificacion = '';

  soporteFisico = false;
  soporteElectronico = false;
  unidadConservacion: UnidadConservacion = '';

  caja = '';
  carpeta = '';
  tomoLibro = '';
  numeroFolios: number | null = null;

  formatoEspecial: FormatoEspecial = '';
  cantidadFormatoEspecial: number | null = null;

  formatosEspeciales = [
    { value: 'sonoros', label: 'Sonoros' },
    { value: 'audiovisuales', label: 'Audiovisuales' },
    { value: 'fotograficos', label: 'Fotográficos' },
    { value: 'microfilm', label: 'Microfilm' },
  ];

  ubicacionElectronica = '';
  cantidadDocsElectronicos: number | null = null;
  tamanoDocsElectronicos: number | null = null;

  observaciones = '';

  get mostrarUnidadConservacion(): boolean {
    return this.soporteFisico;
  }

  get mostrarPapel(): boolean {
    return this.soporteFisico && this.unidadConservacion === 'papel';
  }

  get mostrarOtrosFormatos(): boolean {
    return this.soporteFisico && this.unidadConservacion === 'otros';
  }

  get soporteSeleccionado(): string {
    const soportes: string[] = [];

    if (this.soporteFisico) soportes.push('Físico');
    if (this.soporteElectronico) soportes.push('Electrónico');

    return soportes.length ? soportes.join(' / ') : 'Sin seleccionar';
  }

  cambiarPeriodo(): void {
    this.unidadAdministrativa = '';
    this.oficinaProductora = '';
  }

  cambiarUnidadAdministrativa(): void {
    this.oficinaProductora = '';
  }

  cambiarSerie(): void {
    this.subserie = '';
    this.codigoSerieCcdu = '';
  }

  cambiarSoporteFisico(): void {
    if (!this.soporteFisico) {
      this.unidadConservacion = '';
      this.formatoEspecial = '';
      this.caja = '';
      this.carpeta = '';
      this.tomoLibro = '';
      this.numeroFolios = null;
      this.cantidadFormatoEspecial = null;
    }
  }

  cambiarSoporteElectronico(): void {
    if (!this.soporteElectronico) {
      this.ubicacionElectronica = '';
      this.cantidadDocsElectronicos = null;
      this.tamanoDocsElectronicos = null;
    }
  }

  cambiarUnidadConservacion(): void {
    if (this.unidadConservacion !== 'otros') {
      this.formatoEspecial = '';
      this.cantidadFormatoEspecial = null;
    }
    if (this.unidadConservacion !== 'papel') {
      this.caja = '';
      this.carpeta = '';
      this.tomoLibro = '';
      this.numeroFolios = null;
    }
  }

  guardarRegistro(): void {
    if (!this.soporteFisico && !this.soporteElectronico) {
      console.warn('Debe seleccionar al menos un tipo de soporte.');
      return;
    }

    const payload = {
      vigencia_id: this.periodo,
      oficina_productora_id: this.oficinaProductora,
      objeto_id: this.objeto,
      serie_id: this.serie,
      subserie_id: this.subserie || null,
      codigo_serie_ccdu: this.codigoSerieCcdu || null,
      nombre_ud: this.nombreUnidadDocumental,
      identificacion_ud: this.identificacionUnidadDocumental || null,
      fecha_inicial: this.fechaInicial,
      fecha_final: this.fechaFinal,
      descriptor: this.descriptorIdentificacion || null,
      soporte_fisico: this.soporteFisico,
      soporte_electronico: this.soporteElectronico,
      caja: this.mostrarPapel ? this.caja || null : null,
      carpeta: this.mostrarPapel ? this.carpeta || null : null,
      tomo_libro: this.mostrarPapel ? this.tomoLibro || null : null,
      numero_folios: this.mostrarPapel ? this.numeroFolios : null,
      ubicacion_electronica: this.soporteElectronico ? this.ubicacionElectronica || null : null,
      cantidad_docs_elec: this.soporteElectronico ? this.cantidadDocsElectronicos : null,
      tamano_docs_elec: this.soporteElectronico ? this.tamanoDocsElectronicos : null,
      observaciones: this.observaciones || null,
    };

    console.log('Payload a enviar al backend:', payload);
  }

  limpiarFormulario(): void {
    this.periodo = '';
    this.unidadAdministrativa = '';
    this.oficinaProductora = '';
    this.objeto = '';

    this.serie = '';
    this.subserie = '';
    this.codigoSerieCcdu = '';
    this.nombreUnidadDocumental = '';
    this.identificacionUnidadDocumental = '';
    this.fechaInicial = '';
    this.fechaFinal = '';
    this.descriptorIdentificacion = '';

    this.soporteFisico = false;
    this.soporteElectronico = false;
    this.unidadConservacion = '';

    this.caja = '';
    this.carpeta = '';
    this.tomoLibro = '';
    this.numeroFolios = null;

    this.formatoEspecial = '';
    this.cantidadFormatoEspecial = null;

    this.ubicacionElectronica = '';
    this.cantidadDocsElectronicos = null;
    this.tamanoDocsElectronicos = null;

    this.observaciones = '';
  }
}