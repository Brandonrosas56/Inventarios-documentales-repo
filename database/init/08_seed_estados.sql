-- =============================================================
-- Agrega los estados que exige la HU4 (flujo de revision/aprobacion
-- de registros individuales) y que no estaban en el catalogo
-- portado del seed viejo (que solo traia BORRADOR, VALIDADO,
-- ACTIVO, CON_ERROR, ANULADO).
-- =============================================================

BEGIN;

INSERT INTO estado_inventario (codigo, nombre, orden)
VALUES
    ('PENDIENTE', 'Pendiente', 0),
    ('RECHAZADO', 'Rechazado', 6)
ON CONFLICT (codigo) DO NOTHING;

COMMIT;