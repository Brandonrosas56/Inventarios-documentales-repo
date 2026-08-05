-- =============================================================
-- SEED ROLES
-- Portado del seed viejo (admin.admin_roles) al modelo nuevo (rol)
-- NOTA: admin_permisos NO se porta: el modelo nuevo no tiene
-- tabla de permisos granulares, solo 'rol'. Si se necesita control
-- de permisos por accion/modulo, hay que agregar esa tabla aparte.
-- =============================================================

BEGIN;

INSERT INTO rol (codigo, nombre, descripcion, habilitado)
VALUES
    ('ADMIN', 'Administrador', 'Acceso completo al sistema', TRUE),
    ('SUPERVISOR', 'Supervisor', 'Validación, consulta y reportes', TRUE),
    ('OPERATIVO', 'Operativo', 'Carga y consulta de inventarios', TRUE)
ON CONFLICT (codigo) DO UPDATE SET
    nombre = EXCLUDED.nombre,
    descripcion = EXCLUDED.descripcion,
    habilitado = EXCLUDED.habilitado;

COMMIT;