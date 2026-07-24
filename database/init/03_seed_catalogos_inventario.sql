-- =============================================================
-- SEED CATÁLOGOS DEL ESQUEMA INVENTARIO
-- Archivo: 03_seed_catalogos_inventario.sql
-- =============================================================

BEGIN;

-- =============================================================
-- 1. ENTIDAD PRODUCTORA
-- La historia de usuario indica que solo existe una entidad:
-- Escuela Superior de Administración Pública - ESAP
-- =============================================================

INSERT INTO inventario.inv_entidades_productoras
(
    codigo,
    nombre,
    nit,
    activo
)
VALUES
(
    'ESAP',
    'ESCUELA SUPERIOR DE ADMINISTRACIÓN PÚBLICA',
    NULL,
    TRUE
)
ON CONFLICT (nombre)
DO UPDATE SET
    codigo = EXCLUDED.codigo,
    activo = EXCLUDED.activo,
    updated_at = now();


-- =============================================================
-- 2. PERIODOS
-- Datos tomados de la hoja Periodo_GADGI
-- =============================================================

INSERT INTO inventario.inv_periodos
(
    codigo,
    nombre,
    fecha_inicio,
    fecha_fin,
    activo
)
VALUES
    ('101', 'PERIODO 1', NULL, NULL, TRUE),
    ('102', 'PERIODO 2', NULL, NULL, TRUE),
    ('103', 'PERIODO 3', NULL, NULL, TRUE),
    ('104', 'PERIODO 4', NULL, NULL, TRUE),
    ('105', 'PERIODO 5', NULL, NULL, TRUE),
    ('106', 'PERIODO 6', NULL, NULL, TRUE),
    ('107', 'PERIODO 7', NULL, NULL, TRUE),
    ('108', 'PERIODO 8', NULL, NULL, TRUE),
    ('109', 'VERSION 1', NULL, NULL, TRUE),
    ('110', 'VERSION 2', NULL, NULL, TRUE),
    ('111', 'VERSION 3', NULL, NULL, TRUE),
    ('112', 'VERSION 4', NULL, NULL, TRUE)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    fecha_inicio = EXCLUDED.fecha_inicio,
    fecha_fin = EXCLUDED.fecha_fin,
    activo = EXCLUDED.activo,
    updated_at = now();


-- =============================================================
-- 3. TIPOS DE OBJETO FUID
-- Datos tomados de la hoja Objetos FUID
-- =============================================================

INSERT INTO inventario.inv_tipos_objeto
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
    (
        '100',
        'Inventario Archivo de Gestión',
        NULL,
        TRUE
    ),
    (
        '101',
        'Inventario Archivo Central',
        NULL,
        TRUE
    ),
    (
        '102',
        'Inventario Archivo Histórico',
        NULL,
        TRUE
    ),
    (
        '103',
        'Inventario Transferencia Documental Primaria',
        NULL,
        TRUE
    ),
    (
        '104',
        'Inventario Transferencia Documental Secundaria',
        NULL,
        TRUE
    ),
    (
        '105',
        'Inventario Traslado de Expedientes',
        NULL,
        TRUE
    ),
    (
        '106',
        'Inventario Entrega de Archivo por Cambio de Responsable y/o retiro',
        NULL,
        TRUE
    ),
    (
        '107',
        'Inventario Inventario de Fondo Documental',
        NULL,
        TRUE
    ),
    (
        '108',
        'Inventario Valoración Documental',
        NULL,
        TRUE
    ),
    (
        '109',
        'Inventario Eliminación Documental',
        NULL,
        TRUE
    ),
    (
        '110',
        'Inventario Disposición Final de Documentos',
        NULL,
        TRUE
    ),
    (
        '111',
        'Inventario Cierre o Liquidación de Dependencia',
        NULL,
        TRUE
    ),
    (
        '112',
        'Inventario Recuperación de Archivos por Emergencia',
        NULL,
        TRUE
    ),
    (
        '113',
        'Inventario Control de Custodia Documental',
        NULL,
        TRUE
    ),
    (
        '114',
        'Inventario Reconstrucción de Expedientes',
        NULL,
        TRUE
    )
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();


-- =============================================================
-- 4. TIPOS DE SOPORTE
-- Datos tomados de la hoja Formato
-- =============================================================

INSERT INTO inventario.inv_tipos_soporte
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
    (
        '100',
        'FÍSICO',
        'Documentación almacenada en soporte físico.',
        TRUE
    ),
    (
        '101',
        'ELECTRÓNICO',
        'Documentación almacenada en soporte electrónico.',
        TRUE
    )
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();


-- =============================================================
-- 5. TIPOS DE FORMATO O UNIDAD DE CONSERVACIÓN
-- Datos tomados de la hoja Unidad Conservacion
-- =============================================================

INSERT INTO inventario.inv_tipos_formato
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
    (
        '100',
        'PAPEL',
        'Documentación conservada en papel.',
        TRUE
    ),
    (
        '101',
        'MICROFILM',
        'Documentación almacenada en microfilm.',
        TRUE
    ),
    (
        '102',
        'SONORO',
        'Documentación o material de tipo sonoro.',
        TRUE
    ),
    (
        '103',
        'AUDIOVISUAL',
        'Documentación o material de tipo audiovisual.',
        TRUE
    ),
    (
        '104',
        'FOTOGRÁFICO',
        'Documentación o material de tipo fotográfico.',
        TRUE
    )
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();


-- =============================================================
-- 6. ESTADOS DEL INVENTARIO
-- Estados internos necesarios para controlar los registros.
-- Estos valores no vienen en el Excel de referencia.
-- =============================================================

INSERT INTO inventario.inv_estados_inventario
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
    (
        'BORRADOR',
        'BORRADOR',
        'Registro creado pero todavía no finalizado.',
        TRUE
    ),
    (
        'VALIDADO',
        'VALIDADO',
        'Registro que superó las validaciones de estructura y contenido.',
        TRUE
    ),
    (
        'ACTIVO',
        'ACTIVO',
        'Registro disponible para consulta y operación.',
        TRUE
    ),
    (
        'CON_ERROR',
        'CON ERROR',
        'Registro que presenta inconsistencias pendientes de corrección.',
        TRUE
    ),
    (
        'ANULADO',
        'ANULADO',
        'Registro anulado y no disponible para operación normal.',
        TRUE
    )
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();


COMMIT;