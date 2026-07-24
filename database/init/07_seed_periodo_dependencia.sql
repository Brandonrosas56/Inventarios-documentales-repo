-- =============================================================
-- SEED PERIODO - DEPENDENCIA
-- Archivo: 07_seed_periodo_dependencia.sql
-- Fuente: hojas 'Unidad Administrativa' y 'Oficina Productora'
-- =============================================================

BEGIN;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM inventario.inv_periodos) THEN
        RAISE EXCEPTION 'No existen periodos cargados';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM inventario.inv_unidades_administrativas) THEN
        RAISE EXCEPTION 'No existen unidades administrativas cargadas';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM inventario.inv_oficinas_productoras) THEN
        RAISE EXCEPTION 'No existen oficinas productoras cargadas';
    END IF;
END
$$;

-- RELACIÓN PERIODO -> UNIDAD ADMINISTRATIVA

INSERT INTO inventario.inv_periodo_dependencia
(
    id_periodo,
    id_unidad_administrativa,
    id_oficina_productora,
    activo
)
SELECT
    p.id_periodo,
    ua.id_unidad_administrativa,
    NULL,
    TRUE
FROM (
    VALUES
        ('101', '100'),
        ('102', '100'),
        ('102', '350'),
        ('102', '800'),
        ('103', '100'),
        ('103', '300'),
        ('103', '400'),
        ('103', '500'),
        ('104', '100'),
        ('104', '300'),
        ('104', '500'),
        ('104', '800'),
        ('105', '100'),
        ('106', '100'),
        ('106', '200'),
        ('106', '300'),
        ('106', '400'),
        ('106', '800'),
        ('106', '811'),
        ('106', '822'),
        ('107', '100'),
        ('107', '200'),
        ('107', '730'),
        ('108', '100'),
        ('108', '200'),
        ('108', '300'),
        ('108', '700'),
        ('108', '730'),
        ('108', '800'),
        ('108', '830')
) AS datos(codigo_periodo, codigo_unidad)
INNER JOIN inventario.inv_periodos p
    ON p.codigo = datos.codigo_periodo
INNER JOIN inventario.inv_unidades_administrativas ua
    ON ua.codigo = datos.codigo_unidad
INNER JOIN inventario.inv_entidades_productoras ep
    ON ep.id_entidad_productora = ua.id_entidad_productora
   AND ep.codigo = 'ESAP'
WHERE NOT EXISTS (
    SELECT 1
    FROM inventario.inv_periodo_dependencia pd
    WHERE pd.id_periodo = p.id_periodo
      AND pd.id_unidad_administrativa = ua.id_unidad_administrativa
      AND pd.id_oficina_productora IS NULL
);

-- RELACIÓN PERIODO -> UNIDAD -> OFICINA PRODUCTORA

INSERT INTO inventario.inv_periodo_dependencia
(
    id_periodo,
    id_unidad_administrativa,
    id_oficina_productora,
    activo
)
SELECT
    p.id_periodo,
    ua.id_unidad_administrativa,
    op.id_oficina_productora,
    TRUE
FROM (
    VALUES
        ('101', '100', '100'),
        ('102', '100', '100'),
        ('102', '100', '800'),
        ('102', '100', '900'),
        ('102', '350', '450'),
        ('102', '350', '600'),
        ('102', '800', '810'),
        ('102', '800', '820'),
        ('102', '800', '830'),
        ('103', '100', '100'),
        ('103', '100', '600'),
        ('103', '100', '800'),
        ('103', '300', '310'),
        ('103', '300', '320'),
        ('103', '400', '410'),
        ('103', '400', '420'),
        ('103', '500', '510'),
        ('104', '100', '100'),
        ('104', '100', '300'),
        ('104', '100', '800'),
        ('104', '300', '330'),
        ('104', '500', '520'),
        ('104', '800', '810'),
        ('105', '100', '100'),
        ('105', '100', '200'),
        ('105', '100', '300'),
        ('105', '100', '400'),
        ('106', '100', '100'),
        ('106', '100', '110'),
        ('106', '100', '200'),
        ('106', '100', '300'),
        ('106', '100', '400'),
        ('106', '100', '800'),
        ('106', '200', '210'),
        ('106', '300', '310'),
        ('106', '300', '320'),
        ('106', '400', '730'),
        ('106', '800', '810'),
        ('106', '811', '811-1'),
        ('106', '822', '822-1'),
        ('106', '822', '822-2'),
        ('107', '100', '100'),
        ('107', '100', '110'),
        ('107', '100', '200'),
        ('107', '100', '400'),
        ('107', '100', '500'),
        ('107', '100', '700'),
        ('107', '100', '730'),
        ('107', '200', '210'),
        ('107', '730', '730.01'),
        ('107', '730', '730.02'),
        ('107', '730', '730.03'),
        ('107', '730', '730.05'),
        ('107', '730', '730.06'),
        ('107', '730', '730.12'),
        ('107', '730', '730.14'),
        ('108', '100', '100'),
        ('108', '100', '110'),
        ('108', '100', '120'),
        ('108', '100', '130'),
        ('108', '100', '140'),
        ('108', '100', '150'),
        ('108', '100', '200'),
        ('108', '100', '300'),
        ('108', '100', '500'),
        ('108', '100', '700'),
        ('108', '100', '800'),
        ('108', '200', '210'),
        ('108', '200', '220'),
        ('108', '200', '250'),
        ('108', '300', '310'),
        ('108', '300', '320'),
        ('108', '700', '710'),
        ('108', '700', '720'),
        ('108', '700', '730'),
        ('108', '730', '730.01'),
        ('108', '730', '730.02'),
        ('108', '730', '730.03'),
        ('108', '730', '730.04'),
        ('108', '730', '730.05'),
        ('108', '730', '730.06'),
        ('108', '730', '730.07'),
        ('108', '730', '730.08'),
        ('108', '730', '730.09'),
        ('108', '730', '730.1'),
        ('108', '730', '730.11'),
        ('108', '730', '730.12'),
        ('108', '730', '730.13'),
        ('108', '730', '730.14'),
        ('108', '800', '810'),
        ('108', '800', '820'),
        ('108', '800', '830'),
        ('108', '830', '831'),
        ('108', '830', '832'),
        ('108', '830', '833')
) AS datos(codigo_periodo, codigo_unidad, codigo_oficina)
INNER JOIN inventario.inv_periodos p
    ON p.codigo = datos.codigo_periodo
INNER JOIN inventario.inv_unidades_administrativas ua
    ON ua.codigo = datos.codigo_unidad
INNER JOIN inventario.inv_entidades_productoras ep
    ON ep.id_entidad_productora = ua.id_entidad_productora
   AND ep.codigo = 'ESAP'
INNER JOIN inventario.inv_oficinas_productoras op
    ON op.id_unidad_administrativa = ua.id_unidad_administrativa
   AND op.codigo = datos.codigo_oficina
ON CONFLICT (id_periodo, id_unidad_administrativa, id_oficina_productora)
DO UPDATE SET
    activo = EXCLUDED.activo,
    updated_at = now();

COMMIT;

-- =============================================================
-- Relaciones periodo-unidad incluidas: 30
-- Relaciones periodo-unidad-oficina incluidas: 95
-- Filas omitidas porque la oficina no quedó en el seed 06: 0
-- =============================================================