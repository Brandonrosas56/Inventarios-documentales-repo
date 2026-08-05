-- =============================================================
-- SEED CATALOGOS INVENTARIO
-- Portado de: entidad_productora, vigencia, objeto,
-- unidad_conservacion, estado_inventario
--
-- NOTA: 'inv_tipos_soporte' (FISICO/ELECTRONICO) NO se porta:
-- en el modelo nuevo esos dos valores son booleanos directos en
-- inventario (soporte_fisico, soporte_electronico), no un catalogo.
-- =============================================================

BEGIN;

-- 1. ENTIDAD PRODUCTORA
INSERT INTO entidad_productora (codigo, nombre)
VALUES ('ESAP', 'ESCUELA SUPERIOR DE ADMINISTRACIÓN PÚBLICA')
ON CONFLICT (codigo) DO UPDATE SET nombre = EXCLUDED.nombre;

-- 2. VIGENCIAS (antes 'periodos')
INSERT INTO vigencia (codigo, nombre, habilitado)
VALUES
    ('101', 'PERIODO 1', TRUE),
    ('102', 'PERIODO 2', TRUE),
    ('103', 'PERIODO 3', TRUE),
    ('104', 'PERIODO 4', TRUE),
    ('105', 'PERIODO 5', TRUE),
    ('106', 'PERIODO 6', TRUE),
    ('107', 'PERIODO 7', TRUE),
    ('108', 'PERIODO 8', TRUE),
    ('109', 'VERSION 1', TRUE),
    ('110', 'VERSION 2', TRUE),
    ('111', 'VERSION 3', TRUE),
    ('112', 'VERSION 4', TRUE)
ON CONFLICT (codigo) DO UPDATE SET
    nombre = EXCLUDED.nombre,
    habilitado = EXCLUDED.habilitado;

-- 3. OBJETO (antes 'tipos_objeto')
INSERT INTO objeto (codigo, nombre, habilitado)
VALUES
    ('100', 'Inventario Archivo de Gestión', TRUE),
    ('101', 'Inventario Archivo Central', TRUE),
    ('102', 'Inventario Archivo Histórico', TRUE),
    ('103', 'Inventario Transferencia Documental Primaria', TRUE),
    ('104', 'Inventario Transferencia Documental Secundaria', TRUE),
    ('105', 'Inventario Traslado de Expedientes', TRUE),
    ('106', 'Inventario Entrega de Archivo por Cambio de Responsable y/o retiro', TRUE),
    ('107', 'Inventario Inventario de Fondo Documental', TRUE),
    ('108', 'Inventario Valoración Documental', TRUE),
    ('109', 'Inventario Eliminación Documental', TRUE),
    ('110', 'Inventario Disposición Final de Documentos', TRUE),
    ('111', 'Inventario Cierre o Liquidación de Dependencia', TRUE),
    ('112', 'Inventario Recuperación de Archivos por Emergencia', TRUE),
    ('113', 'Inventario Control de Custodia Documental', TRUE),
    ('114', 'Inventario Reconstrucción de Expedientes', TRUE)
ON CONFLICT (codigo) DO UPDATE SET
    nombre = EXCLUDED.nombre,
    habilitado = EXCLUDED.habilitado;

-- 4. UNIDAD DE CONSERVACION (antes 'tipos_formato')
INSERT INTO unidad_conservacion (codigo, nombre, es_otro)
VALUES
    ('100', 'PAPEL', FALSE),
    ('101', 'MICROFILM', TRUE),
    ('102', 'SONORO', TRUE),
    ('103', 'AUDIOVISUAL', TRUE),
    ('104', 'FOTOGRÁFICO', TRUE)
ON CONFLICT (codigo) DO UPDATE SET
    nombre = EXCLUDED.nombre,
    es_otro = EXCLUDED.es_otro;

-- 5. ESTADOS DEL INVENTARIO
INSERT INTO estado_inventario (codigo, nombre, orden)
VALUES
    ('BORRADOR', 'BORRADOR', 1),
    ('VALIDADO', 'VALIDADO', 2),
    ('ACTIVO', 'ACTIVO', 3),
    ('CON_ERROR', 'CON ERROR', 4),
    ('ANULADO', 'ANULADO', 5)
ON CONFLICT (codigo) DO UPDATE SET
    nombre = EXCLUDED.nombre,
    orden = EXCLUDED.orden;

COMMIT;