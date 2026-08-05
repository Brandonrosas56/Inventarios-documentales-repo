-- =============================================================
-- SEED TRD Y TVD (encabezados)
-- Portado al modelo nuevo (tablas trd, tvd)
-- =============================================================

BEGIN;

-- 1. TRD
INSERT INTO trd (codigo, nombre, vigencia_id)
SELECT datos.codigo, datos.nombre, v.id
FROM (VALUES
    ('101', 'TRD VERSION 1', '109'),
    ('102', 'TRD VERSION 2', '110'),
    ('103', 'TRD VERSION 3', '111'),
    ('104', 'TRD VERSION 4', '112')
) AS datos(codigo, nombre, codigo_vigencia)
INNER JOIN vigencia v ON v.codigo = datos.codigo_vigencia
ON CONFLICT (codigo) DO UPDATE SET
    nombre = EXCLUDED.nombre,
    vigencia_id = EXCLUDED.vigencia_id;

-- 2. TVD
INSERT INTO tvd (codigo, nombre, vigencia_id)
SELECT datos.codigo, datos.nombre, v.id
FROM (VALUES
    ('101', 'TVD PERIODO 1', '101'),
    ('102', 'TVD PERIODO 2', '102'),
    ('103', 'TVD PERIODO 3', '103'),
    ('104', 'TVD PERIODO 4', '104'),
    ('105', 'TVD PERIODO 5', '105'),
    ('106', 'TVD PERIODO 6', '106'),
    ('107', 'TVD PERIODO 7', '107'),
    ('108', 'TVD PERIODO 8', '108')
) AS datos(codigo, nombre, codigo_vigencia)
INNER JOIN vigencia v ON v.codigo = datos.codigo_vigencia
ON CONFLICT (codigo) DO UPDATE SET
    nombre = EXCLUDED.nombre,
    vigencia_id = EXCLUDED.vigencia_id;

COMMIT;