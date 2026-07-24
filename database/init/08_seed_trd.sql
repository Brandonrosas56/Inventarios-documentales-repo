-- =============================================================
-- SEED TRD - TABLAS DE RETENCIÓN DOCUMENTAL
-- Archivo: 08_seed_trd.sql
-- =============================================================

BEGIN;

-- =============================================================
-- Validar que existan los periodos requeridos
-- =============================================================

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM inventario.inv_periodos
        WHERE codigo IN ('109', '110', '111', '112')
    ) THEN
        RAISE EXCEPTION
            'No existen los periodos requeridos para cargar las TRD';
    END IF;
END
$$;


-- =============================================================
-- INSERTAR CABECERAS O VERSIONES TRD
-- =============================================================

INSERT INTO inventario.inv_trd
(
    id_periodo,
    codigo_trd,
    nombre,
    activo
)
SELECT
    p.id_periodo,
    datos.codigo_trd,
    datos.nombre,
    datos.activo
FROM (
    VALUES
        ('101', 'TRD VERSION 1', TRUE, '109'),
        ('102', 'TRD VERSION 2', TRUE, '110'),
        ('103', 'TRD VERSION 3', TRUE, '111'),
        ('104', 'TRD VERSION 4', TRUE, '112')
) AS datos (
    codigo_trd,
    nombre,
    activo,
    codigo_periodo
)
INNER JOIN inventario.inv_periodos p
    ON p.codigo = datos.codigo_periodo

ON CONFLICT (codigo_trd, id_periodo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    activo = EXCLUDED.activo,
    updated_at = now();

COMMIT;