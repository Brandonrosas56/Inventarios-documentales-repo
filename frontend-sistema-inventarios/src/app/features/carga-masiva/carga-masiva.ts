import { Component, OnDestroy } from '@angular/core';
import { NgFor, NgIf } from '@angular/common';
import { Subscription, interval } from 'rxjs';
import { switchMap, takeWhile } from 'rxjs/operators';
import {
  CargaMasivaService,
  ErrorCarga,
  ResumenCarga,
} from './carga-masiva.service';

const RESUMEN_INICIAL: ResumenCarga = {
  total: 0,
  correctos: 0,
  errores: 0,
  estado: 'Sin procesar',
};

const ESTADOS_FINALES = ['COMPLETADO', 'COMPLETADO_CON_ERRORES', 'FALLIDO'];
const INTERVALO_CONSULTA_MS = 2500;
const TAMANO_PAGINA = 20;

@Component({
  selector: 'app-carga-masiva',
  standalone: true,
  imports: [NgFor, NgIf],
  templateUrl: './carga-masiva.html',
  styleUrl: './carga-masiva.scss',
})
export class CargaMasiva implements OnDestroy {
  archivoSeleccionado: File | null = null;
  resumen: ResumenCarga = { ...RESUMEN_INICIAL };
  errores: ErrorCarga[] = [];

  paginaActual = 1;
  totalPaginas = 0;

  cargando = false;
  mensajeError = '';

  private nombreArchivoSistema: string | null = null;
  private suscripcionPolling: Subscription | null = null;

  constructor(private readonly cargaMasivaService: CargaMasivaService) {}

  get nombreArchivo(): string {
    return this.archivoSeleccionado?.name ?? 'Selecciona un archivo Excel';
  }

  get tieneErrores(): boolean {
    return this.errores.length > 0;
  }

  get puedeIrAnterior(): boolean {
    return this.paginaActual > 1;
  }

  get puedeIrSiguiente(): boolean {
    return this.paginaActual < this.totalPaginas;
  }

  get puedeDescargarResumen(): boolean {
    return !!this.nombreArchivoSistema && ESTADOS_FINALES.includes(this.resumen.estado);
  }

  seleccionarArchivo(event: Event): void {
    const input = event.target as HTMLInputElement;

    this.archivoSeleccionado = input.files?.[0] ?? null;
    this.mensajeError = '';

    this.resumen = {
      ...this.resumen,
      estado: this.archivoSeleccionado
        ? 'Archivo seleccionado'
        : RESUMEN_INICIAL.estado,
    };
  }

  cargarArchivo(): void {
    if (!this.archivoSeleccionado || this.cargando) return;

    this.cargando = true;
    this.mensajeError = '';
    this.errores = [];
    this.paginaActual = 1;
    this.totalPaginas = 0;
    this.resumen = { ...RESUMEN_INICIAL, estado: 'Subiendo archivo...' };

    this.cargaMasivaService.subirArchivo(this.archivoSeleccionado).subscribe({
      next: (respuesta) => {
        this.nombreArchivoSistema = respuesta.nombre_archivo_sistema;
        this.resumen = { ...this.resumen, estado: 'Procesando...' };
        this.iniciarPolling();
      },
      error: (error) => {
        console.error(error);

        this.mensajeError =
          error?.error?.detail ?? 'Ocurrió un error al subir el archivo.';

        this.resumen = { ...this.resumen, estado: 'Error en la carga' };
        this.cargando = false;
      },
    });
  }

  private iniciarPolling(): void {
    this.detenerPolling();
    if (!this.nombreArchivoSistema) return;

    this.suscripcionPolling = interval(INTERVALO_CONSULTA_MS)
      .pipe(
        switchMap(() =>
          this.cargaMasivaService.consultarEstado(this.nombreArchivoSistema!, 1, TAMANO_PAGINA)
        ),
        takeWhile(
          (respuesta) => !ESTADOS_FINALES.includes(respuesta.estado),
          true
        )
      )
      .subscribe({
        next: (respuesta) => {
          this.resumen = {
            total: respuesta.total,
            correctos: respuesta.correctos,
            errores: respuesta.errores,
            estado: respuesta.estado,
          };

          this.errores = respuesta.detalle_errores ?? [];
          this.paginaActual = respuesta.pagina;
          this.totalPaginas = respuesta.total_paginas;

          if (ESTADOS_FINALES.includes(respuesta.estado)) {
            this.cargando = false;
          }
        },
        error: (error) => {
          console.error(error);
          this.mensajeError = 'Ocurrió un error al consultar el estado de la carga.';
          this.cargando = false;
        },
      });
  }

  private detenerPolling(): void {
    this.suscripcionPolling?.unsubscribe();
    this.suscripcionPolling = null;
  }

  irAPagina(pagina: number): void {
    if (!this.nombreArchivoSistema || pagina < 1 || pagina > this.totalPaginas) return;

    this.cargaMasivaService
      .consultarEstado(this.nombreArchivoSistema, pagina, TAMANO_PAGINA)
      .subscribe({
        next: (respuesta) => {
          this.errores = respuesta.detalle_errores ?? [];
          this.paginaActual = respuesta.pagina;
          this.totalPaginas = respuesta.total_paginas;
        },
        error: (error) => {
          console.error(error);
          this.mensajeError = 'Ocurrió un error al cambiar de página.';
        },
      });
  }

  paginaAnterior(): void {
    this.irAPagina(this.paginaActual - 1);
  }

  paginaSiguiente(): void {
    this.irAPagina(this.paginaActual + 1);
  }

  descargarResumen(): void {
    if (!this.nombreArchivoSistema) return;

    this.cargaMasivaService.descargarResumen(this.nombreArchivoSistema).subscribe({
      next: (blob) => {
        const url = window.URL.createObjectURL(blob);
        const enlace = document.createElement('a');
        enlace.href = url;
        enlace.download = `resumen_carga_masiva_${this.nombreArchivoSistema}`;
        enlace.click();
        window.URL.revokeObjectURL(url);
      },
      error: (error) => {
        console.error(error);
        this.mensajeError = 'Ocurrió un error al descargar el resumen.';
      },
    });
  }

  limpiar(): void {
    this.detenerPolling();
    this.archivoSeleccionado = null;
    this.nombreArchivoSistema = null;
    this.resumen = { ...RESUMEN_INICIAL };
    this.errores = [];
    this.paginaActual = 1;
    this.totalPaginas = 0;
    this.mensajeError = '';
    this.cargando = false;
  }

  ngOnDestroy(): void {
    this.detenerPolling();
  }
}