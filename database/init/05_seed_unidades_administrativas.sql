-- =============================================================
-- SEED UNIDADES ADMINISTRATIVAS
-- Archivo: 05_seed_unidades_administrativas.sql
-- Fuente: hoja 'Unidad Administrativa'
--
-- IMPORTANTE:
-- - El modelo actual exige código único por entidad productora.
-- - Se conserva la primera aparición de cada código.
-- - Todas las unidades se asocian a la entidad con código 'ESAP'.
-- =============================================================

BEGIN;

INSERT INTO inventario.inv_unidades_administrativas
(
    id_entidad_productora,
    codigo,
    nombre,
    activo
)
SELECT
    ep.id_entidad_productora,
    datos.codigo,
    datos.nombre,
    datos.activo
FROM inventario.inv_entidades_productoras ep
CROSS JOIN (
    VALUES
        ('100', 'DIRECCIÓN', TRUE),
        ('350', 'DECANATURAS', TRUE),
        ('800', 'SECRETARIA ADMINISTRATIVA', TRUE),
        ('300', 'UNIDADES BASICAS DOCENTES', TRUE),
        ('400', 'UNIDADES DOCENTES COMPLEMENTARIAS', TRUE),
        ('500', 'UNIDADES DE INVESTIGACIÓN', TRUE),
        ('200', 'SECRETARIA GENERAL', TRUE),
        ('811', 'SECCIÓN DE SERVICIOS GENERALES Y ADQUISICIONES', TRUE),
        ('822', 'SECCIÓN DE PRESUPUESTO Y CONTABILIDAD', TRUE),
        ('730', 'DIRECCIONES REGIONALES', TRUE),
        ('700', 'SUBDIRECCION DE PROGRAMAS REGIONALES', TRUE),
        ('830', 'DIVISIÓN FINANCIERA', TRUE)
) AS datos(codigo, nombre, activo)
WHERE ep.codigo = 'ESAP'
ON CONFLICT (id_entidad_productora, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    activo = EXCLUDED.activo,
    updated_at = now();

-- Validación: si la entidad ESAP no existe, el INSERT no agrega filas.
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM inventario.inv_entidades_productoras
        WHERE codigo = 'ESAP'
    ) THEN
        RAISE EXCEPTION 'No existe la entidad productora con código ESAP';
    END IF;
END
$$;

COMMIT;

-- =============================================================
-- RESUMEN DE GENERACIÓN
-- Unidades incluidas: 12
-- Filas omitidas por código repetido: 18
-- Filas omitidas por nombre repetido: 0
-- =============================================================