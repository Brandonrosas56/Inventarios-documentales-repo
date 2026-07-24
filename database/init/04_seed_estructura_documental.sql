-- =============================================================
-- SEED ESTRUCTURA DOCUMENTAL
-- Archivo: 04_seed_estructura_documental.sql
-- Fuente: DatosDeReferencia_20260706_OTIC(1).xlsx
--
-- IMPORTANTE:
-- - Se conserva solo la primera aparición de cada serie por
--   código o nombre, debido a las restricciones UNIQUE actuales.
-- - En subseries se conserva la primera aparición por serie+código
--   y serie+nombre.
-- - Las subseries cuyo padre no quedó incluido se omiten.
-- =============================================================

BEGIN;

-- =============================================================
-- 1. SERIES DOCUMENTALES
-- =============================================================

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '10000',
    'ACTAS',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '20000',
    'ACUERDOS',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '30000',
    'CERTIFICACIONES',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '40000',
    'COMUNICACIONES OFICIALES',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '50000',
    'CONTRATOS',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '60000',
    'ESCRITURAS DE PREDIOS',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '70000',
    'HISTORIAS',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '80000',
    'PROGRAMAS DE FORMACIÓN',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '100000',
    'RESOLUCIONES',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '90000',
    'REGISTROS DE CONTABILIDAD Y PRESUPUESTO',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '110000',
    'PROYECTOS',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '120000',
    'PROCESOS',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '140000',
    'REGISTROS ACADÉMICOS',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '130000',
    'ESTUDIOS',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '160000',
    'INFORMES',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '170000',
    'INVENTARIOS',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '180000',
    'MANUALES',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '190000',
    'NÓMINAS',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '200000',
    'ÓRDENES',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '210000',
    'PAGOS DE APORTES PARAFISCALES',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '220000',
    'PLANES Y PROGRAMAS INSTITUCIONALES',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '290000',
    'SOLICITUDES',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '300000',
    'TITULOS VALORES',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '280000',
    'PROGRAMAS DE FORMACION',
    NULL,
    TRUE
)
ON CONFLICT (codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_series
(
    codigo,
    nombre,
    descripcion,
    activo
)
VALUES
(
    '320000',
    'REGISTROS DE COMUNICACIONES OFICIALES',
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
-- 2. SUBSERIES DOCUMENTALES
-- =============================================================

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10005',
    'Actas de posesión',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '20005',
    'Acuerdos de Consejo Directivo',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '20000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '30005',
    'Certificaciones Académicas',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '30000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '50005',
    'Contratos de Prestación de Servicios',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '50000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '70005',
    'Historias Laborales',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '70000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '80005',
    'Programas de Formación No Formal',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '80000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '40005',
    'Contratos de Prestación de Servicios',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '40000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '70015',
    'Informes de Seguimiento a Convenios',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '70000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '70.010-1',
    'Informes de Gestión',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '70000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '90005',
    'Comprobantes de Egreso',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '90000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '60005',
    'Historias Laborales',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '60000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10010',
    'Actas de Comité de Bibliotecas y Archivos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '80.005-2',
    'Informes de Gestión',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '80000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '100005',
    'Programas de Formación No Formal',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '100000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '90010',
    'Plan de Estudios',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '90000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '110005',
    'Proyectos de investigación',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '110000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '50010',
    'Comunicaciones oficiales Recibidas',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '50000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '120005',
    'Boletín de Tesorería',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '120000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '40010',
    'Comunicaciones oficiales Enviadas- Recibidas',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '40000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '40015',
    'Comunicaciones oficiales Recibidas',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '40000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '60010',
    'Informes de Gestión',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '60000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '110010',
    'Libros de Contabilidad',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '110000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '70010',
    'Informes de Programas de Adiestramiento',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '70000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '130005',
    'Programas de Formación No Formal (Cursos Cortos, Diplomados, Seminarios, Foros, Talleres, Capacitaciones, Conferencias)',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '130000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '100.010-1',
    'Manuales de Procesos y Procedimientos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '100000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '90.015-1',
    'Informes de Gestión',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '90000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '90020',
    'Informes de Programas de Adiestramiento',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '90000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '80010',
    'Historias Laborales Catedráticos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '80000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '140005',
    'Registros Diarios de Clase',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '140000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '160020',
    'Informes de Ejecución Presupuestal',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '160000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '180005',
    'Manuales de funciones',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '180000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '60015',
    'Comunicaciones oficiales Recibidas',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '60000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '160.025-1',
    'Informes de Gestión',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '160000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '160030',
    'Informes de Recaudo Aportes Parafiscales a la ESAP por Concepto de Ley 21 de 1982',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '160000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '220.005-1',
    'Plan de Desarrollo Institucional',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '220000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '30010',
    'Boletines Bibliográficos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '30000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '160035',
    'Informes de Seguimiento a Convenios',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '160000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '50.005-1',
    'Comprobantes de Egreso de Bienes de Almacén',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '50000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '220020',
    'Programas de Investigación',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '220000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '220015',
    'Plan Institucional de Capacitación',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '220000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10015',
    'Actas de Junta de Licitaciones y Adquisiciones',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '30015',
    'Boletines de Prensa',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '30000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '60020',
    'Memorandos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '60000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '200005',
    'Órdenes de Pago',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '200000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '200010',
    'Órdenes de Prestación de Servicio',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '200000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '210005',
    'Pagos de Aportes Parafiscales a la ESAP por Concepto de Ley 21 de 1982',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '210000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '300005',
    'Pagarés de Libranzas',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '300000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '160015',
    'Informes de Comité de Desarrollo de Personal',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '160000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '160010',
    'Informes de Auditoria',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '160000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '170005',
    'Inventarios de bienes muebles',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '170000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '220010',
    'Plan de Estudios',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '220000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '290005',
    'Solicitudes de matricula',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '290000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '290010',
    'Solicitudes de Préstamo de Equipos y Elementos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '290000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '180010',
    'Manuales de Procesos y Procedimientos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '180000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10030',
    'Actas de Comité de Coordinación',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10095',
    'Actas de Sustentación',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '210.005-1',
    'Inventarios Bibliográficos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '210000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '280010',
    'Programas de Formación No Formal (Cursos Cortos, Diplomados, Seminarios, Foros, Talleres, Capacitaciones, Conferencias)',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '280000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '300.020-1',
    'Proyectos de investigación',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '300000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '40.005-1',
    'Boletines Académicos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '40000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '200.045-1',
    'Informes de Gestión',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '200000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '300.015-1',
    'Proyectos de Fortalecimiento Institucional',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '300000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '80015',
    'Comunicaciones oficiales Recibidas',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '80000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '110020',
    'Contratos de Prestación de Servicios',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '110000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '120010',
    'Convenios Interadministrativos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '120000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '200040',
    'Informes de Ejecución Presupuestal',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '200000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10055',
    'Actas de Consejo Académico',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10060',
    'Actas de Consejo Directivo',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '50040',
    'Certificaciones Laborales',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '50000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10075',
    'Actas de Grado',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '210.015-1',
    'Inventarios de Bienes Muebles',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '210000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10025',
    'Actas de Comité de Bienestar',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '80.020-1',
    'Memorandos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '80000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '200030',
    'Informes de Actividades Culturales',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '200000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10045',
    'Actas de Comité de Personal Docente',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '280005',
    'Programas de Formación Formal (Cátedra, Materias, Tecnologías, Especializaciones, Postgrado, Pregrado)',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '280000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10110',
    'Actas del Consejo de Facultad de estudios avanzados',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '100.005-1',
    'Concursos Académicos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '100000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10040',
    'Actas de Comité de Investigaciones',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10090',
    'Actas de Reuniones',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '300.005-1',
    'Proyectos de Capacitación',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '300000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '200050',
    'Informes de Seguimiento a Convenios',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '200000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '20015',
    'Acuerdos de Ordenación del Gasto',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '20000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '190005',
    'Historias Académicas',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '190000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '190015',
    'Historias Laborales',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '190000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '40.015-1',
    'Boletines de Prensa',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '40000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '50015',
    'Certificaciones de Ingresos y Retenciones',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '50000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '70.005-1',
    'Comprobantes de Egreso de Bienes de Almacén',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '70000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '100015',
    'Concursos de selección docentes ocasionales',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '100000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '130010',
    'Declaraciones de Retención en la Fuente – RETEFUENTE',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '130000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '170.005-1',
    'Evaluaciones de Servicios',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '170000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '190020',
    'Historias Laborales Catedráticos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '190000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '200.035-1',
    'Informes de Auditoria',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '200000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10.070-1',
    'Actas de Entrega Elementos Devolutivos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '50030',
    'Certificaciones de Retención en la Fuente',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '50000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '50035',
    'Certificaciones de tutorías',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '50000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '110030',
    'Pliegos de Condiciones',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '110000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '210.020-1',
    'Inventarios de Elementos Devolutivos o de Consumo',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '210000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '110025',
    'Contratos Interinstitucionales',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '110000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '160005',
    'Estudios Técnicos de Valoración y Capacitación',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '160000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '190010',
    'Historias de Vehículos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '190000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '200020',
    'Informes Académicos',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '200000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '220005',
    'Manuales de funciones',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '220000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '300010',
    'Proyectos de fortalecimiento administrativo municipal',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '300000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '320005',
    'Planillas de Envió de Correspondencia',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '320000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '200.010-1',
    'Informes a Organismos de Control',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '200000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '200025',
    'Informes Contables de Control Interno',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '200000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10100',
    'Actas de Validación y Habilitación',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '50025',
    'Certificaciones de Permanencia',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '50000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '210010',
    'Inventarios de Archivo Central e Histórico',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '210000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10065',
    'Actas de entrega de cargo',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '50020',
    'Certificaciones de Notas',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '50000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10035',
    'Actas de Comité de Exenciones',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10105',
    'Actas de Visita',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '200015',
    'Informes a Otras Entidades',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '200000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '320010',
    'Registros de Consecutivo de Comunicaciones',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '320000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '10050',
    'Actas de Comité de Selección Interna',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '10000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '100010',
    'Concursos de selección de personal',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '100000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

INSERT INTO inventario.inv_subseries
(
    id_serie,
    codigo,
    nombre,
    descripcion,
    activo
)
SELECT
    s.id_serie,
    '110015',
    'Contratos de Licitación Pública',
    NULL,
    TRUE
FROM inventario.inv_series s
WHERE s.codigo = '110000'
ON CONFLICT (id_serie, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    activo = EXCLUDED.activo,
    updated_at = now();

COMMIT;

-- =============================================================
-- RESUMEN DE GENERACIÓN
-- Series incluidas: 25
-- Series repetidas omitidas: 658
-- Subseries incluidas: 119
-- Subseries repetidas omitidas: 514
-- Subseries omitidas porque su serie padre no fue incluida: 408
-- =============================================================