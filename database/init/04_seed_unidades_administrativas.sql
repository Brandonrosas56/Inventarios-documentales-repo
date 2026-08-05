-- =============================================================
-- SEED UNIDADES ADMINISTRATIVAS
-- Portado al modelo nuevo (tabla unidad_administrativa)
-- =============================================================

BEGIN;

INSERT INTO unidad_administrativa (entidad_id, codigo, nombre, habilitado)
SELECT ep.id, datos.codigo, datos.nombre, TRUE
FROM entidad_productora ep
CROSS JOIN (VALUES
    ('100', 'DIRECCIÓN'),
    ('350', 'DECANATURAS'),
    ('800', 'SECRETARIA ADMINISTRATIVA'),
    ('300', 'UNIDADES BASICAS DOCENTES'),
    ('400', 'UNIDADES DOCENTES COMPLEMENTARIAS'),
    ('500', 'UNIDADES DE INVESTIGACIÓN'),
    ('200', 'SECRETARIA GENERAL'),
    ('811', 'SECCIÓN DE SERVICIOS GENERALES Y ADQUISICIONES'),
    ('822', 'SECCIÓN DE PRESUPUESTO Y CONTABILIDAD'),
    ('730', 'DIRECCIONES REGIONALES'),
    ('700', 'SUBDIRECCION DE PROGRAMAS REGIONALES'),
    ('830', 'DIVISIÓN FINANCIERA')
) AS datos(codigo, nombre)
WHERE ep.codigo = 'ESAP'
ON CONFLICT (entidad_id, codigo) DO UPDATE SET
    nombre = EXCLUDED.nombre,
    habilitado = EXCLUDED.habilitado;

COMMIT;