-- =============================================================
-- MODELO FUID - 2 ESQUEMAS
-- Proyecto: Sistema de Inventarios Documentales FUID ESAP
-- Esquemas:
--   admin      -> seguridad: usuarios, roles, permisos
--   inventario -> dominio FUID: catalogos, validaciones, cargas, registros
--
-- IMPORTANTE:
-- - Script pensado para BASE LIMPIA o ambiente de desarrollo.
-- - No ejecutarlo sobre una BD con datos productivos sin backup.
-- - Usa nombres limpios en PostgreSQL, manteniendo la estructura funcional
--   del diccionario de datos entregado por el cliente.
-- =============================================================

BEGIN;

CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE SCHEMA IF NOT EXISTS admin;
CREATE SCHEMA IF NOT EXISTS inventario;

-- =============================================================
-- 1. SCHEMA ADMIN - SEGURIDAD DEL SISTEMA
-- =============================================================

CREATE TABLE IF NOT EXISTS admin.admin_usuarios (
    id_usuario              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    nombres                 varchar(128) NOT NULL,
    apellidos               varchar(128),
    tipo_documento          varchar(20),
    numero_documento        varchar(50),
    correo                  varchar(255) NOT NULL UNIQUE,
    password_hash           varchar(255),
    activo                  boolean NOT NULL DEFAULT true,
    ultimo_login_at         timestamp without time zone,
    created_at              timestamp without time zone NOT NULL DEFAULT now(),
    updated_at              timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS admin.admin_roles (
    id_rol                  uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    nombre                  varchar(100) NOT NULL UNIQUE,
    descripcion             varchar(500),
    activo                  boolean NOT NULL DEFAULT true,
    created_at              timestamp without time zone NOT NULL DEFAULT now(),
    updated_at              timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS admin.admin_permisos (
    id_permiso              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    codigo                  varchar(150) NOT NULL UNIQUE,
    nombre                  varchar(150) NOT NULL,
    modulo                  varchar(100) NOT NULL,
    accion                  varchar(100) NOT NULL,
    descripcion             varchar(500),
    activo                  boolean NOT NULL DEFAULT true,
    created_at              timestamp without time zone NOT NULL DEFAULT now(),
    updated_at              timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS admin.admin_usuarios_roles (
    id_usuario              uuid NOT NULL,
    id_rol                  uuid NOT NULL,
    created_at              timestamp without time zone NOT NULL DEFAULT now(),
    PRIMARY KEY (id_usuario, id_rol),
    CONSTRAINT fk_admin_usuarios_roles_usuario
        FOREIGN KEY (id_usuario) REFERENCES admin.admin_usuarios(id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_admin_usuarios_roles_rol
        FOREIGN KEY (id_rol) REFERENCES admin.admin_roles(id_rol) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS admin.admin_roles_permisos (
    id_rol                  uuid NOT NULL,
    id_permiso              uuid NOT NULL,
    created_at              timestamp without time zone NOT NULL DEFAULT now(),
    PRIMARY KEY (id_rol, id_permiso),
    CONSTRAINT fk_admin_roles_permisos_rol
        FOREIGN KEY (id_rol) REFERENCES admin.admin_roles(id_rol) ON DELETE CASCADE,
    CONSTRAINT fk_admin_roles_permisos_permiso
        FOREIGN KEY (id_permiso) REFERENCES admin.admin_permisos(id_permiso) ON DELETE CASCADE
);

-- =============================================================
-- 2. SCHEMA INVENTARIO - CATALOGOS FUID
-- =============================================================

CREATE TABLE IF NOT EXISTS inventario.inv_entidades_productoras (
    id_entidad_productora   uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    codigo                  varchar(50),
    nombre                  varchar(128) NOT NULL UNIQUE,
    nit                     varchar(50),
    activo                  boolean NOT NULL DEFAULT true,
    created_at              timestamp without time zone NOT NULL DEFAULT now(),
    updated_at              timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS inventario.inv_periodos (
    id_periodo              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    codigo                  varchar(50) UNIQUE,
    nombre                  varchar(100) NOT NULL,
    fecha_inicio            date,
    fecha_fin               date,
    activo                  boolean NOT NULL DEFAULT true,
    created_at              timestamp without time zone NOT NULL DEFAULT now(),
    updated_at              timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS inventario.inv_tipos_vigencia (
    id_tipo_vigencia        uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    codigo                  varchar(50) UNIQUE,
    nombre                  varchar(100) NOT NULL UNIQUE,
    descripcion             varchar(500),
    activo                  boolean NOT NULL DEFAULT true,
    created_at              timestamp without time zone NOT NULL DEFAULT now(),
    updated_at              timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS inventario.inv_vigencias (
    id_vigencia             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_tipo_vigencia        uuid NOT NULL,
    codigo                  varchar(50),
    nombre                  varchar(100) NOT NULL,
    fecha_inicio            date,
    fecha_fin               date,
    activo                  boolean NOT NULL DEFAULT true,
    created_at              timestamp without time zone NOT NULL DEFAULT now(),
    updated_at              timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_inv_vigencias_tipo
        FOREIGN KEY (id_tipo_vigencia) REFERENCES inventario.inv_tipos_vigencia(id_tipo_vigencia)
);

CREATE TABLE IF NOT EXISTS inventario.inv_unidades_administrativas (
    id_unidad_administrativa uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_entidad_productora    uuid NOT NULL,
    codigo                   varchar(128),
    nombre                   varchar(128) NOT NULL,
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_inv_unidades_entidad
        FOREIGN KEY (id_entidad_productora) REFERENCES inventario.inv_entidades_productoras(id_entidad_productora),
    CONSTRAINT uq_inv_unidades_entidad_codigo UNIQUE (id_entidad_productora, codigo),
    CONSTRAINT uq_inv_unidades_entidad_nombre UNIQUE (id_entidad_productora, nombre)
);

CREATE TABLE IF NOT EXISTS inventario.inv_oficinas_productoras (
    id_oficina_productora    uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_unidad_administrativa uuid NOT NULL,
    codigo                   varchar(128),
    nombre                   varchar(128) NOT NULL,
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_inv_oficinas_unidad
        FOREIGN KEY (id_unidad_administrativa) REFERENCES inventario.inv_unidades_administrativas(id_unidad_administrativa),
    CONSTRAINT uq_inv_oficinas_unidad_codigo UNIQUE (id_unidad_administrativa, codigo),
    CONSTRAINT uq_inv_oficinas_unidad_nombre UNIQUE (id_unidad_administrativa, nombre)
);

CREATE TABLE IF NOT EXISTS inventario.inv_periodo_dependencia (
    id_periodo_dependencia   uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_periodo               uuid NOT NULL,
    id_unidad_administrativa uuid NOT NULL,
    id_oficina_productora    uuid,
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_inv_periodo_dep_periodo
        FOREIGN KEY (id_periodo) REFERENCES inventario.inv_periodos(id_periodo),
    CONSTRAINT fk_inv_periodo_dep_unidad
        FOREIGN KEY (id_unidad_administrativa) REFERENCES inventario.inv_unidades_administrativas(id_unidad_administrativa),
    CONSTRAINT fk_inv_periodo_dep_oficina
        FOREIGN KEY (id_oficina_productora) REFERENCES inventario.inv_oficinas_productoras(id_oficina_productora),
    CONSTRAINT uq_inv_periodo_dependencia UNIQUE (id_periodo, id_unidad_administrativa, id_oficina_productora)
);

CREATE TABLE IF NOT EXISTS inventario.inv_estados_inventario (
    id_estado_inventario     uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    codigo                   varchar(50) NOT NULL UNIQUE,
    nombre                   varchar(100) NOT NULL UNIQUE,
    descripcion              varchar(500),
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS inventario.inv_tipos_objeto (
    id_tipo_objeto           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    codigo                   varchar(50) UNIQUE,
    nombre                   varchar(128) NOT NULL UNIQUE,
    descripcion              varchar(500),
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS inventario.inv_tipos_formato (
    id_tipo_formato          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    codigo                   varchar(50) UNIQUE,
    nombre                   varchar(128) NOT NULL UNIQUE,
    descripcion              varchar(500),
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS inventario.inv_tipos_soporte (
    id_tipo_soporte          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    codigo                   varchar(50) UNIQUE,
    nombre                   varchar(128) NOT NULL UNIQUE,
    descripcion              varchar(500),
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now()
);

-- =============================================================
-- 3. ESTRUCTURA DOCUMENTAL FUID / DICCIONARIO
-- =============================================================

CREATE TABLE IF NOT EXISTS inventario.inv_niveles_ccdu (
    id_nivel_ccdu            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    codigo                   varchar(50) UNIQUE,
    nombre                   varchar(128) NOT NULL UNIQUE,
    orden                    integer,
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS inventario.inv_ccdu (
    id_ccdu                  uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_nivel_ccdu            uuid,
    id_ccdu_padre            uuid,
    codigo                   varchar(64) NOT NULL,
    nombre                   varchar(255) NOT NULL,
    descripcion              varchar(500),
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_inv_ccdu_nivel
        FOREIGN KEY (id_nivel_ccdu) REFERENCES inventario.inv_niveles_ccdu(id_nivel_ccdu),
    CONSTRAINT fk_inv_ccdu_padre
        FOREIGN KEY (id_ccdu_padre) REFERENCES inventario.inv_ccdu(id_ccdu),
    CONSTRAINT uq_inv_ccdu_codigo UNIQUE (codigo)
);

CREATE TABLE IF NOT EXISTS inventario.inv_series (
    id_serie                 uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    codigo                   varchar(64),
    nombre                   varchar(128) NOT NULL,
    descripcion              varchar(500),
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT uq_inv_series_codigo UNIQUE (codigo),
    CONSTRAINT uq_inv_series_nombre UNIQUE (nombre)
);

CREATE TABLE IF NOT EXISTS inventario.inv_subseries (
    id_subserie              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_serie                 uuid NOT NULL,
    codigo                   varchar(64),
    nombre                   varchar(128) NOT NULL,
    descripcion              varchar(500),
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_inv_subseries_serie
        FOREIGN KEY (id_serie) REFERENCES inventario.inv_series(id_serie),
    CONSTRAINT uq_inv_subseries_serie_codigo UNIQUE (id_serie, codigo),
    CONSTRAINT uq_inv_subseries_serie_nombre UNIQUE (id_serie, nombre)
);

CREATE TABLE IF NOT EXISTS inventario.inv_series_ccdu (
    id_serie_ccdu            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_ccdu                  uuid NOT NULL,
    id_serie                 uuid NOT NULL,
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_inv_series_ccdu_ccdu
        FOREIGN KEY (id_ccdu) REFERENCES inventario.inv_ccdu(id_ccdu),
    CONSTRAINT fk_inv_series_ccdu_serie
        FOREIGN KEY (id_serie) REFERENCES inventario.inv_series(id_serie),
    CONSTRAINT uq_inv_series_ccdu UNIQUE (id_ccdu, id_serie)
);

CREATE TABLE IF NOT EXISTS inventario.inv_trd (
    id_trd                   uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_periodo               uuid NOT NULL,
    id_unidad_administrativa uuid,
    id_oficina_productora    uuid,
    id_serie                 uuid,
    id_subserie              uuid,
    codigo_trd               varchar(64) NOT NULL,
    nombre                   varchar(255) NOT NULL,
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),

    CONSTRAINT fk_inv_trd_periodo FOREIGN KEY (id_periodo)
        REFERENCES inventario.inv_periodos(id_periodo),
    CONSTRAINT fk_inv_trd_unidad  FOREIGN KEY (id_unidad_administrativa)
        REFERENCES inventario.inv_unidades_administrativas(id_unidad_administrativa),
    CONSTRAINT fk_inv_trd_oficina FOREIGN KEY (id_oficina_productora)
        REFERENCES inventario.inv_oficinas_productoras(id_oficina_productora),
    CONSTRAINT fk_inv_trd_serie FOREIGN KEY (id_serie)
        REFERENCES inventario.inv_series(id_serie),
    CONSTRAINT fk_inv_trd_subserie FOREIGN KEY (id_subserie)
        REFERENCES inventario.inv_subseries(id_subserie),
    CONSTRAINT uq_inv_trd_codigo_periodo
        UNIQUE (codigo_trd, id_periodo)
);

CREATE TABLE IF NOT EXISTS inventario.inv_tvd (
    id_tvd                   uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_periodo               uuid NOT NULL,
    id_unidad_administrativa uuid,
    id_oficina_productora    uuid,
    id_serie                 uuid,
    id_subserie              uuid,
    codigo_tvd               varchar(64) NOT NULL,
    nombre                   varchar(255) NOT NULL,
    activo                   boolean NOT NULL DEFAULT true,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),

    CONSTRAINT fk_inv_tvd_periodo FOREIGN KEY (id_periodo)
        REFERENCES inventario.inv_periodos(id_periodo),
    CONSTRAINT fk_inv_tvd_unidad FOREIGN KEY (id_unidad_administrativa)
        REFERENCES inventario.inv_unidades_administrativas(id_unidad_administrativa),
    CONSTRAINT fk_inv_tvd_oficina FOREIGN KEY (id_oficina_productora)
        REFERENCES inventario.inv_oficinas_productoras(id_oficina_productora),
    CONSTRAINT fk_inv_tvd_serie FOREIGN KEY (id_serie)
        REFERENCES inventario.inv_series(id_serie),
    CONSTRAINT fk_inv_tvd_subserie FOREIGN KEY (id_subserie)
        REFERENCES inventario.inv_subseries(id_subserie),
    CONSTRAINT uq_inv_tvd_codigo_periodo
        UNIQUE (codigo_tvd, id_periodo)
);

-- =============================================================
-- 4. INVENTARIO - CARGA MASIVA
-- =============================================================

CREATE TABLE IF NOT EXISTS inventario.inv_carga_masiva (
    id_carga_masiva          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_usuario               uuid,
    nombre_archivo_original  varchar(255) NOT NULL,
    nombre_archivo_sistema   varchar(255),
    ruta_archivo             varchar(500),
    total_registros          integer NOT NULL DEFAULT 0,
    registros_ok             integer NOT NULL DEFAULT 0,
    registros_error          integer NOT NULL DEFAULT 0,
    registros_actualizados   integer NOT NULL DEFAULT 0,
    estado                   varchar(100) NOT NULL DEFAULT 'PENDIENTE',
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    started_at               timestamp without time zone,
    finished_at              timestamp without time zone,
    CONSTRAINT fk_inv_carga_masiva_usuario
        FOREIGN KEY (id_usuario) REFERENCES admin.admin_usuarios(id_usuario),
    CONSTRAINT chk_inv_carga_masiva_totales
        CHECK (total_registros >= 0 AND registros_ok >= 0 AND registros_error >= 0 AND registros_actualizados >= 0)
);

CREATE TABLE IF NOT EXISTS inventario.inv_carga_masiva_error (
    id_carga_masiva_error    uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_carga_masiva          uuid NOT NULL,
    numero_fila              integer NOT NULL,
    nombre_columna           varchar(255),
    valor_recibido           text,
    tipo_error               varchar(100),
    mensaje_error            text NOT NULL,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_inv_carga_masiva_error_carga
        FOREIGN KEY (id_carga_masiva) REFERENCES inventario.inv_carga_masiva(id_carga_masiva) ON DELETE CASCADE,
    CONSTRAINT chk_inv_carga_masiva_error_fila CHECK (numero_fila > 0)
);


CREATE TABLE IF NOT EXISTS inventario.inv_carga_masiva_log (
    id_log UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_carga_masiva UUID NOT NULL,
    estado varchar(50) NOT NULL,
    detalle text,
    id_usuario uuid,
    created_at timestamp without time zone NOT NULL DEFAULT now(),

    CONSTRAINT fk_inv_carga_log_carga
        FOREIGN KEY (id_carga_masiva)
        REFERENCES inventario.inv_carga_masiva(id_carga_masiva)
        ON DELETE CASCADE,

    CONSTRAINT fk_inv_carga_log_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES admin.admin_usuarios(id_usuario)
);

CREATE INDEX IF NOT EXISTS idx_inv_carga_log_carga
    ON inventario.inv_carga_masiva_log(id_carga_masiva);

CREATE INDEX IF NOT EXISTS idx_inv_carga_log_estado
    ON inventario.inv_carga_masiva_log(estado);

-- =============================================================
-- 5. INVENTARIO - OPERACION FUID
-- =============================================================


CREATE TABLE IF NOT EXISTS inventario.inv_inventarios (
    id_inventario              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_carga_masiva            uuid,
    id_entidad_productora      uuid NOT NULL,
    id_periodo                 uuid,
    id_unidad_administrativa   uuid NOT NULL,
    id_oficina_productora      uuid NOT NULL,
    id_tipo_objeto             uuid,
    id_estado_inventario       uuid NOT NULL,
    id_tipo_formato            uuid,
    id_serie                   uuid,
    id_subserie                uuid,

    numero_orden               integer NOT NULL,
    numero_transferencia       integer,
    anio                       integer,
    mes                        integer,
    dia                        integer,

    codigo_oficina_productora  varchar(128),
    identificacion_unidad_documental varchar(128),
    nombre_unidad_documental   varchar(128),
    descriptor_identificacion  varchar(1024),
    fecha_inicial              date NOT NULL,
    fecha_final                date NOT NULL,
    codigo_serie_ccdu          varchar(64),
    codigo_serie_trd           varchar(64),

    tiene_soporte_fisico       boolean NOT NULL DEFAULT false,
    tiene_soporte_electronico  boolean NOT NULL DEFAULT false,
    notas_observaciones        varchar(1024),
    rotulo                     varchar(1024),

    creado_por                 uuid,
    actualizado_por            uuid,
    created_at                 timestamp without time zone NOT NULL DEFAULT now(),
    updated_at                 timestamp without time zone NOT NULL DEFAULT now(),

    CONSTRAINT fk_inv_inventarios_carga
        FOREIGN KEY (id_carga_masiva)
        REFERENCES inventario.inv_carga_masiva(id_carga_masiva),

    CONSTRAINT fk_inv_inventarios_entidad
        FOREIGN KEY (id_entidad_productora)
        REFERENCES inventario.inv_entidades_productoras(id_entidad_productora),

    CONSTRAINT fk_inv_inventarios_periodo
        FOREIGN KEY (id_periodo)
        REFERENCES inventario.inv_periodos(id_periodo),

    CONSTRAINT fk_inv_inventarios_unidad
        FOREIGN KEY (id_unidad_administrativa)
        REFERENCES inventario.inv_unidades_administrativas(id_unidad_administrativa),

    CONSTRAINT fk_inv_inventarios_oficina
        FOREIGN KEY (id_oficina_productora)
        REFERENCES inventario.inv_oficinas_productoras(id_oficina_productora),

    CONSTRAINT fk_inv_inventarios_objeto
        FOREIGN KEY (id_tipo_objeto)
        REFERENCES inventario.inv_tipos_objeto(id_tipo_objeto),

    CONSTRAINT fk_inv_inventarios_estado
        FOREIGN KEY (id_estado_inventario)
        REFERENCES inventario.inv_estados_inventario(id_estado_inventario),

    CONSTRAINT fk_inv_inventarios_tipo_formato
        FOREIGN KEY (id_tipo_formato)
        REFERENCES inventario.inv_tipos_formato(id_tipo_formato),

    CONSTRAINT fk_inv_inventarios_serie
        FOREIGN KEY (id_serie)
        REFERENCES inventario.inv_series(id_serie),

    CONSTRAINT fk_inv_inventarios_subserie
        FOREIGN KEY (id_subserie)
        REFERENCES inventario.inv_subseries(id_subserie),

    CONSTRAINT fk_inv_inventarios_creado_por
        FOREIGN KEY (creado_por)
        REFERENCES admin.admin_usuarios(id_usuario),

    CONSTRAINT fk_inv_inventarios_actualizado_por
        FOREIGN KEY (actualizado_por)
        REFERENCES admin.admin_usuarios(id_usuario),

    CONSTRAINT uq_inv_inventarios_numero_orden
        UNIQUE (numero_orden),

    CONSTRAINT chk_inv_inventarios_fecha
        CHECK (fecha_final >= fecha_inicial),

    CONSTRAINT chk_inv_inventarios_soporte
        CHECK (
            tiene_soporte_fisico = true
            OR tiene_soporte_electronico = true
        ),

    CONSTRAINT chk_inv_inventarios_mes
        CHECK (
            mes IS NULL
            OR mes BETWEEN 1 AND 12
        ),

    CONSTRAINT chk_inv_inventarios_dia
        CHECK (
            dia IS NULL
            OR dia BETWEEN 1 AND 31
        )
);

CREATE TABLE IF NOT EXISTS inventario.inv_detalle_inventarios (
    id_detalle_inventario    uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_inventario            uuid NOT NULL,
    nombre                   varchar(128) NOT NULL,
    valor                    varchar(1024),
    descripcion              varchar(1024),
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_inv_detalle_inventario
        FOREIGN KEY (id_inventario) REFERENCES inventario.inv_inventarios(id_inventario) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS inventario.inv_soporte_fisico (
    id_soporte_fisico        uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_inventario            uuid NOT NULL UNIQUE,
    caja                     integer,
    carpeta                  integer,
    tomo_libro               varchar(16),
    numero_folios            varchar(16),
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_inv_soporte_fisico_inventario
        FOREIGN KEY (id_inventario) REFERENCES inventario.inv_inventarios(id_inventario) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS inventario.inv_soporte_electronico (
    id_soporte_electronico   uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_inventario            uuid NOT NULL UNIQUE,
    ubicacion                varchar(256),
    cantidad_documentos_electronicos integer,
    tamano_documentos_electronicos varchar(128),
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_inv_soporte_electronico_inventario
        FOREIGN KEY (id_inventario) REFERENCES inventario.inv_inventarios(id_inventario) ON DELETE CASCADE,
    CONSTRAINT chk_inv_soporte_electronico_cantidad
        CHECK (cantidad_documentos_electronicos IS NULL OR cantidad_documentos_electronicos >= 0)
);

CREATE TABLE IF NOT EXISTS inventario.inv_qr_inventario (
    id_qr_inventario         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    id_inventario            uuid NOT NULL UNIQUE,
    codigo_qr                varchar(1024) NOT NULL,
    ruta_imagen_qr           varchar(500),
    generado_at              timestamp without time zone NOT NULL DEFAULT now(),
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    updated_at               timestamp without time zone NOT NULL DEFAULT now(),
    CONSTRAINT fk_inv_qr_inventario
        FOREIGN KEY (id_inventario) REFERENCES inventario.inv_inventarios(id_inventario) ON DELETE CASCADE
);

-- Relacion admin usuario -> oficinas productoras del dominio inventario.
CREATE TABLE IF NOT EXISTS admin.admin_usuarios_oficinas_productoras (
    id_usuario               uuid NOT NULL,
    id_oficina_productora    uuid NOT NULL,
    created_at               timestamp without time zone NOT NULL DEFAULT now(),
    PRIMARY KEY (id_usuario, id_oficina_productora),
    CONSTRAINT fk_admin_usuarios_oficinas_usuario
        FOREIGN KEY (id_usuario) REFERENCES admin.admin_usuarios(id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_admin_usuarios_oficinas_oficina
        FOREIGN KEY (id_oficina_productora) REFERENCES inventario.inv_oficinas_productoras(id_oficina_productora) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_inv_inventarios_serie_subserie
    ON inventario.inv_inventarios(id_serie, id_subserie);

CREATE INDEX IF NOT EXISTS idx_inv_inventarios_numero_orden
    ON inventario.inv_inventarios(numero_orden);

CREATE INDEX IF NOT EXISTS idx_inv_inventarios_periodo
    ON inventario.inv_inventarios(id_periodo);

-- =============================================================
-- 6. INDICES 
-- =============================================================

CREATE INDEX IF NOT EXISTS idx_inv_oficinas_unidad
    ON inventario.inv_oficinas_productoras(id_unidad_administrativa);

CREATE INDEX IF NOT EXISTS idx_inv_subseries_serie
    ON inventario.inv_subseries(id_serie);

CREATE INDEX IF NOT EXISTS idx_inv_inventarios_oficina
    ON inventario.inv_inventarios(id_oficina_productora);

CREATE INDEX IF NOT EXISTS idx_inv_inventarios_unidad
    ON inventario.inv_inventarios(id_unidad_administrativa);

CREATE INDEX IF NOT EXISTS idx_inv_inventarios_serie
    ON inventario.inv_inventarios(id_serie);

CREATE INDEX IF NOT EXISTS idx_inv_inventarios_subserie
    ON inventario.inv_inventarios(id_subserie);

CREATE INDEX IF NOT EXISTS idx_inv_inventarios_fechas
    ON inventario.inv_inventarios(fecha_inicial, fecha_final);

CREATE INDEX IF NOT EXISTS idx_inv_carga_masiva_estado
    ON inventario.inv_carga_masiva(estado);

CREATE INDEX IF NOT EXISTS idx_inv_carga_masiva_error_carga
    ON inventario.inv_carga_masiva_error(id_carga_masiva);


COMMIT;