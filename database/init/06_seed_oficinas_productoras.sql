-- =============================================================
-- SEED OFICINAS PRODUCTORAS
-- Archivo: 06_seed_oficinas_productoras.sql
-- Fuente: hoja 'Oficina Productora'
--
-- IMPORTANTE:
-- - Cada oficina se relaciona con su unidad administrativa mediante
--   el campo 'Depende de: (Codigo)' del archivo de referencia.
-- - Solo se incluyen oficinas cuya unidad padre fue cargada en
--   05_seed_unidades_administrativas.sql.
-- - El modelo actual admite un código y un nombre únicos por unidad.
--   Por eso se conserva la primera aparición de cada combinación.
-- =============================================================

BEGIN;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM inventario.inv_unidades_administrativas ua
        INNER JOIN inventario.inv_entidades_productoras ep
            ON ep.id_entidad_productora = ua.id_entidad_productora
        WHERE ep.codigo = 'ESAP'
    ) THEN
        RAISE EXCEPTION 'No existen unidades administrativas para la entidad ESAP';
    END IF;
END
$$;

INSERT INTO inventario.inv_oficinas_productoras
(
    id_unidad_administrativa,
    codigo,
    nombre,
    activo
)
SELECT
    ua.id_unidad_administrativa,
    datos.codigo_oficina,
    datos.nombre,
    datos.activo
FROM (
    VALUES
        ('100', '100', 'DIRECCIÓN', TRUE),
        ('350', '450', 'INSTITUTO DE ADMINISTRACION GENERAL', TRUE),
        ('350', '600', 'INSTITUTO ADMINISTRACION SOCIAL', TRUE),
        ('100', '800', 'SECRETARIA ADMINISTRATIVA', TRUE),
        ('800', '810', 'SECCION DE SERVICIOS ADMINISTRATIVOS', TRUE),
        ('800', '820', 'SECCION DE SERVICIOS GENERALES', TRUE),
        ('800', '830', 'SECCION DE DOCUMENTACION Y BIBLIOTECA', TRUE),
        ('100', '900', 'SECRETARIA TECNICA', TRUE),
        ('300', '310', 'FACULTAD CIENCIAS POLITICAS Y ADMINISTRATIVAS', TRUE),
        ('300', '320', 'INSTITUTO DE ADMINISTRACION GENERAL', TRUE),
        ('400', '410', 'INSTITUTO DE ADMINISTRACION SOCIAL', TRUE),
        ('400', '420', 'INSTITUTO DE PLANEACION', TRUE),
        ('500', '510', 'CENTRO DE INVESTIGACIONES', TRUE),
        ('100', '600', 'SECRETARIA ACADÉMICA', TRUE),
        ('100', '300', 'SECRETARIA ACADEMICA', TRUE),
        ('300', '330', 'SECCIÓN DE DOCUMENTACIÓN Y PUBLICACIONES', TRUE),
        ('500', '520', 'ADIESTRAMIENTO', TRUE),
        ('100', '200', 'SECRETARIA GENERAL', TRUE),
        ('100', '400', 'SUBDIRECCION DE ADIESTRAMIENTO', TRUE),
        ('100', '110', 'OFICINA DE PLANEACIÓN', TRUE),
        ('200', '210', 'OFICINA JURIDICA', TRUE),
        ('400', '730', 'REGIONALES', TRUE),
        ('811', '811-1', 'GRUPO DE ALMACEN Y SUMINISTROS', TRUE),
        ('822', '822-1', 'GRUPO DE PRESUPUESTO', TRUE),
        ('822', '822-2', 'GRUPO DE CONTABILIDAD', TRUE),
        ('100', '500', 'SUBDIRECCION CENTRO DE INVESTIGACIONES', TRUE),
        ('100', '700', 'SUBDIRRECION DE POSTGRADO', TRUE),
        ('100', '730', 'DIRECCIONES REGIONALES', TRUE),
        ('730', '730.01', 'REGIONAL ANTIOQUIA', TRUE),
        ('730', '730.02', 'REGIONAL ATLÁNTICO', TRUE),
        ('730', '730.03', 'REGIONAL CUNDINAMARCA', TRUE),
        ('730', '730.05', 'REGIONAL SANTANDER', TRUE),
        ('730', '730.06', 'REGIONAL VALLE', TRUE),
        ('730', '730.12', 'REGIONAL NARIÑO', TRUE),
        ('730', '730.14', 'REGIONAL TOLIMA', TRUE),
        ('100', '120', 'INSTITUTO DE ESTUDIOS INTERNACIONALES', TRUE),
        ('100', '130', 'OFICINA DE PLANEACION', TRUE),
        ('100', '140', 'OFICINA DE SISTEMAS', TRUE),
        ('100', '150', 'OFICINA JURIDICA', TRUE),
        ('200', '220', 'CENTRO DE BIBLIOTECA Y DOCUMENTACIÓN', TRUE),
        ('200', '250', 'CENTRO DE BIENESTAR SOCIAL Y UNIVERSITARIO', TRUE),
        ('700', '710', 'DEPARTAMENTO DE CAPACITACION', TRUE),
        ('700', '720', 'DEPARTAMENTO DE ESTUDIOS SUPERIORES', TRUE),
        ('700', '730', 'DIRECCIONES REGIONALES', TRUE),
        ('730', '730.04', 'DIRECCIÓN REGIONAL RISARALDA', TRUE),
        ('730', '730.07', 'DIRECCIÓN REGIONAL BOLIVAR', TRUE),
        ('730', '730.08', 'DIRECCIÓN REGIONAL BOYACA', TRUE),
        ('730', '730.09', 'DIRECCIÓN REGIONAL CALDAS', TRUE),
        ('730', '730.1', 'DIRECCIÓN REGIONAL CAUCA', TRUE),
        ('730', '730.11', 'DIRECCIÓN REGIONAL META', TRUE),
        ('730', '730.13', 'DIRECCIÓN REGIONAL NORTE DE SANTANDER', TRUE),
        ('830', '831', 'SECCIÓN DE PRESUPUESTO', TRUE),
        ('830', '832', 'SECCIÓN DE CONTABILIDAD', TRUE),
        ('830', '833', 'SECCIÓN DE TESORERÍA', TRUE)
) AS datos(codigo_unidad, codigo_oficina, nombre, activo)
INNER JOIN inventario.inv_unidades_administrativas ua
    ON ua.codigo = datos.codigo_unidad
INNER JOIN inventario.inv_entidades_productoras ep
    ON ep.id_entidad_productora = ua.id_entidad_productora
   AND ep.codigo = 'ESAP'
ON CONFLICT (id_unidad_administrativa, codigo)
DO UPDATE SET
    nombre = EXCLUDED.nombre,
    activo = EXCLUDED.activo,
    updated_at = now();

COMMIT;

