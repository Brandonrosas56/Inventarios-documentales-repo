-- =============================================================
-- SEED TVD - TABLAS DE VALORACIÓN DOCUMENTAL
-- Archivo: 09_seed_tvd.sql
-- =============================================================

BEGIN;

-- =============================================================
-- VALIDAR QUE EXISTAN LOS PERIODOS REQUERIDOS
-- =============================================================

DO $$
BEGIN
    IF (
        SELECT COUNT(*)
        FROM inventario.inv_periodos
        WHERE codigo IN (
            '101',
            '102',
            '103',
            '104',
            '105',
            '106',
            '107',
            '108'
        )
    ) <> 8 THEN
        RAISE EXCEPTION
            'No existen todos los periodos requeridos para cargar las TVD';
    END IF;
END
$$;

-- =============================================================
-- INSERTAR CABECERAS O PERIODOS TVD
-- =============================================================

INSERT INTO inventario.inv_tvd
(
    id_periodo,
    codigo_tvd,
    nombre,
    activo
)
SELECT
    p.id_periodo,
    datos.codigo_tvd,
    datos.nombre,
    datos.activo
FROM (
    VALUES
        ('101', 'TVD PERIODO 1', TRUE, '101'),
        ('102', 'TVD PERIODO 2', TRUE, '102'),
        ('103', 'TVD PERIODO 3', TRUE, '103'),
        ('104', 'TVD PERIODO 4', TRUE, '104'),
        ('105', 'TVD PERIODO 5', TRUE, '105'),
        ('106', 'TVD PERIODO 6', TRUE, '106'),
        ('107', 'TVD PERIODO 7', TRUE, '107'),
        ('108', 'TVD PERIODO 8', TRUE, '108')
) AS datos (
    codigo_tvd,
    nombre,
    activo,
    codigo_periodo
)
INNER JOIN inventario.inv_periodos p
    ON p.codigo = datos.codigo_periodo

ON CONFLICT (codigo_tvd, id_periodo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    activo = EXCLUDED.activo,
    updated_at = now();

COMMIT;