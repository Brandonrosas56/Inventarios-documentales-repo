import { Injectable } from '@angular/core';
import { ServiceBase } from '../../core/services/service-base';

export type ErrorCarga = {
  fila: number;
  columna: string;
  valor: string;
  mensaje: string;
};

export type ResumenCarga = {
  total: number;
  correctos: number;
  errores: number;
  estado: string;
};

export type RespuestaCargaMasiva = ResumenCarga & {
  detalle_errores: ErrorCarga[];
  pagina: number;
  tamano_pagina: number;
  total_paginas: number;
};

export type ArchivoSubidoResponse = {
  nombre_archivo_original: string;
  nombre_archivo_sistema: string;
  estado: string;
};

@Injectable({
  providedIn: 'root',
})
export class CargaMasivaService extends ServiceBase {

  subirArchivo(archivo: File) {
    const formData = new FormData();
    formData.append('archivo', archivo);

    return this.postFormData<ArchivoSubidoResponse>('api/cargas-masivas', formData);
  }

  consultarEstado(nombreArchivoSistema: string, pagina: number = 1, tamanoPagina: number = 20) {
    return this.get<RespuestaCargaMasiva>(
      `api/cargas-masivas/${nombreArchivoSistema}?pagina=${pagina}&tamano_pagina=${tamanoPagina}`
    );
  }

  descargarResumen(nombreArchivoSistema: string) {
    return this.getBlob(`api/cargas-masivas/${nombreArchivoSistema}/resumen`);
  }
}