-- =============================================================
-- SEED ADMIN
-- Roles, permisos y relaciones de usuarios
-- =============================================================

BEGIN;

-- ===================================
-- ROLES
-- ===================================
INSERT INTO admin.admin_roles
(nombre, descripcion)
VALUES
('Administrador', 'Acceso completo al sistema'),
('Supervisor', 'Validación, consulta y reportes'),
('Operativo', 'Carga y consulta de inventarios')
ON CONFLICT (nombre) DO NOTHING;

-- ===================================
-- PERMISOS
-- ===================================
INSERT INTO admin.admin_permisos
(codigo, nombre, modulo, accion, descripcion)
VALUES
('USUARIO_CREAR', 'Crear usuarios', 'USUARIO', 'CREAR', 'Permite crear usuarios'),
('USUARIO_EDITAR', 'Editar usuarios', 'USUARIO', 'EDITAR', 'Permite modificar usuarios'),
('CARGA_MASIVA', 'Carga masiva FUID', 'INVENTARIO', 'CREAR', 'Permite cargar archivos FUID'),
('CONSULTA_INVENTARIO', 'Consultar inventario', 'INVENTARIO', 'CONSULTAR', 'Permite consultar inventarios'),
('REPORTE_INVENTARIO', 'Generar reportes', 'REPORTE', 'CONSULTAR', 'Permite generar reportes')
ON CONFLICT (codigo) DO NOTHING;

-- ===================================
-- ASIGNACIÓN DE ROLES A USUARIOS (vacío, solo estructura)
-- ===================================
-- Ejemplo: INSERT INTO admin.admin_usuarios_roles (id_usuario, id_rol)
-- VALUES ('UUID_USUARIO', 'UUID_ROL');

COMMIT;