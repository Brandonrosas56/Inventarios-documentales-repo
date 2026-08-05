-- =============================================================
-- SEED USUARIO DE PRUEBA
-- Crea un usuario administrador para poder loguearse desde el
-- primer arranque, sin tener que correr ningún script manual.
--
-- NOTA IMPORTANTE:
-- - Usa pgcrypto (crypt + gen_salt('bf', ...)) para generar un hash
--   bcrypt directamente en SQL. Este hash es compatible con
--   passlib[bcrypt] del backend (mismo formato $2a$/$2b$), así que
--   el login funciona igual que si el hash se hubiera generado
--   con hashear_password() en Python.
-- - Cambiar la contraseña 'Admin123*' antes de ir a producción.
-- =============================================================

BEGIN;

CREATE EXTENSION IF NOT EXISTS pgcrypto;

INSERT INTO usuario (nombre_completo, correo, clave_hash, rol_id, activo)
SELECT
    'Administrador FUID',
    'admin@esap.edu.co',
    crypt('Admin123*', gen_salt('bf', 10)),
    r.id,
    TRUE
FROM rol r
WHERE r.codigo = 'ADMIN'
ON CONFLICT (correo) DO NOTHING;

COMMIT;