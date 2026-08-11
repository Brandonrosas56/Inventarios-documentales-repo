-- =============================================================
-- MODELO FUID - V2 (esquema unico, alineado al diagrama del nuevo
-- ingeniero de sistemas)
-- Proyecto: Sistema de Inventarios Documentales FUID ESAP
--
-- CAMBIOS RESPECTO AL MODELO ANTERIOR (admin / inventario en UUID):
-- - Se elimina la separacion en esquemas admin / inventario, todo
--   queda en un unico esquema (public).
-- - Las llaves primarias pasan de uuid a int/bigint autoincremental,
--   excepto "usuario" que conserva uuid.
-- - Se renombran las tablas quitando los prefijos inv_ / admin_ y
--   pasandolas a singular (inv_series -> serie, admin_usuarios -> usuario).
-- - Se agregan tablas nuevas: inventario_estado_historial,
--   unidad_conservacion, inventario_conservacion, formato_atributo,
--   consecutivo_transferencia, consecutivo_oficina, nivel, ccdu, serie_ccdu.
--
-- CORRECCIONES INCORPORADAS (acordadas durante el desarrollo):
-- - inventario.vigencia_id: se agrega como NULLABLE. La carga masiva
--   (Excel FUID) no trae dato de periodo/vigencia, asi que solo se
--   exige obligatoria cuando el registro NO viene de carga masiva
--   (ver CHECK chk_inventario_vigencia_origen).
-- - inventario.codigo_serie_trd: columna agregada (precargada desde
--   el catalogo TRD, no se captura en el formulario).
-- - UNIQUE(codigo) agregado a vigencia, serie, trd y tvd: necesario
--   para que los seeds de precarga puedan usar ON CONFLICT (codigo).
--
-- IMPORTANTE:
-- - Pensado para BASE LIMPIA / ambiente de desarrollo.
-- - Si hay datos productivos en el modelo anterior, este script NO
--   los migra; solo crea la nueva estructura. Pedime aparte el script
--   de migracion de datos si lo necesitas.
-- =============================================================

BEGIN;

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- Si el modelo anterior ya existe en esta misma base, descomenta
-- estas dos lineas para eliminarlo antes de crear el nuevo (CUIDADO:
-- esto borra todos los datos de esos esquemas).
-- DROP SCHEMA IF EXISTS inventario CASCADE;
-- DROP SCHEMA IF EXISTS admin CASCADE;

-- =============================================================
-- 1. CATALOGOS BASE
-- =============================================================

CREATE TABLE IF NOT EXISTS vigencia (
    id              integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo          varchar(8) UNIQUE,
    nombre          varchar(64) NOT NULL,
    tipo            varchar(16),
    fecha_inicial   date,
    fecha_final     date,
    habilitado      boolean NOT NULL DEFAULT true
);

CREATE TABLE IF NOT EXISTS entidad_productora (
    id      integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo  varchar(8) UNIQUE,
    nombre  varchar(128) NOT NULL
);

CREATE TABLE IF NOT EXISTS unidad_administrativa (
    id            integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo        varchar(8),
    nombre        varchar(128) NOT NULL,
    vigencia_id   integer REFERENCES vigencia(id),
    entidad_id    integer REFERENCES entidad_productora(id),
    habilitado    boolean NOT NULL DEFAULT true,
    CONSTRAINT uq_unidad_admin_entidad_codigo UNIQUE (entidad_id, codigo)
);

CREATE TABLE IF NOT EXISTS oficina_productora (
    id                        integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo                    varchar(8),
    nombre                    varchar(128) NOT NULL,
    unidad_administrativa_id  integer REFERENCES unidad_administrativa(id),
    vigencia_id               integer REFERENCES vigencia(id),
    habilitado                boolean NOT NULL DEFAULT true,
    CONSTRAINT uq_oficina_unidad_codigo UNIQUE (unidad_administrativa_id, codigo)
);

CREATE TABLE IF NOT EXISTS nivel (
    id      integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nivel   smallint,
    codigo  varchar(32),
    nombre  varchar(128) NOT NULL
);

CREATE TABLE IF NOT EXISTS ccdu (
    id        integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo    varchar(32) UNIQUE,
    nombre    varchar(128) NOT NULL,
    nivel_id  integer REFERENCES nivel(id)
);

CREATE TABLE IF NOT EXISTS serie (
    id                     integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo                 varchar(16) UNIQUE,
    nombre                 varchar(128) NOT NULL,
    oficina_productora_id  integer REFERENCES oficina_productora(id),
    vigencia_id            integer REFERENCES vigencia(id),
    habilitado             boolean NOT NULL DEFAULT true
);

CREATE TABLE IF NOT EXISTS subserie (
    id          integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo      varchar(16),
    nombre      varchar(128) NOT NULL,
    serie_id    integer NOT NULL REFERENCES serie(id),
    habilitado  boolean NOT NULL DEFAULT true,
    CONSTRAINT uq_subserie_serie_codigo UNIQUE (serie_id, codigo)
);

CREATE TABLE IF NOT EXISTS serie_ccdu (
    serie_id  integer NOT NULL REFERENCES serie(id),
    ccdu_id   integer NOT NULL REFERENCES ccdu(id),
    PRIMARY KEY (serie_id, ccdu_id)
);

CREATE TABLE IF NOT EXISTS trd (
    id           integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo       varchar(8) UNIQUE,
    nombre       varchar(64) NOT NULL,
    vigencia_id  integer REFERENCES vigencia(id)
);

CREATE TABLE IF NOT EXISTS tvd (
    id             integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo         varchar(8) UNIQUE,
    nombre         varchar(64) NOT NULL,
    vigencia_id    integer REFERENCES vigencia(id),
    fecha_inicial  date,
    fecha_final    date
);

-- =============================================================
-- 2. CONSECUTIVOS
-- =============================================================

CREATE TABLE IF NOT EXISTS consecutivo_transferencia (
    id            integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    anio          smallint NOT NULL UNIQUE,
    ultimo_valor  integer NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS consecutivo_oficina (
    id                     integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    oficina_productora_id  integer NOT NULL REFERENCES oficina_productora(id),
    anio                   smallint NOT NULL,
    ultimo_valor           integer NOT NULL DEFAULT 0,
    CONSTRAINT uq_consecutivo_oficina_anio UNIQUE (oficina_productora_id, anio)
);

-- =============================================================
-- 3. SEGURIDAD: USUARIOS Y ROLES
-- =============================================================

CREATE TABLE IF NOT EXISTS rol (
    id           integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo       varchar(32) UNIQUE,
    nombre       varchar(64) NOT NULL,
    descripcion  varchar(255),
    habilitado   boolean NOT NULL DEFAULT true
);

CREATE TABLE IF NOT EXISTS usuario (
    id                       uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    nombre_completo          text NOT NULL,
    correo                   text NOT NULL UNIQUE,
    clave_hash               text,
    cargo                    text,
    tipo_documento           varchar(4),
    numero_documento         text,
    rol_id                   integer REFERENCES rol(id),
    oficina_productora_id    integer REFERENCES oficina_productora(id),
    activo                   boolean NOT NULL DEFAULT true,
    creado_el                timestamptz NOT NULL DEFAULT now()
);

-- =============================================================
-- 4. CARGA MASIVA
-- =============================================================

CREATE TABLE IF NOT EXISTS carga (
    id              bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tipo            varchar(16) NOT NULL,
    nombre_archivo  text NOT NULL,
    usuario_id      uuid REFERENCES usuario(id),
    fecha           timestamptz NOT NULL DEFAULT now(),
    total_filas     integer NOT NULL DEFAULT 0,
    filas_validas   integer NOT NULL DEFAULT 0,
    filas_error     integer NOT NULL DEFAULT 0,
    estado          varchar(32) NOT NULL DEFAULT 'PENDIENTE',
    CONSTRAINT chk_carga_totales CHECK (total_filas >= 0 AND filas_validas >= 0 AND filas_error >= 0)
);

CREATE TABLE IF NOT EXISTS carga_error (
    id        bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    carga_id  bigint NOT NULL REFERENCES carga(id) ON DELETE CASCADE,
    fila      integer NOT NULL,
    columna   varchar(64),
    valor_recibido  varchar(255),
    mensaje   text NOT NULL,
    CONSTRAINT chk_carga_error_fila CHECK (fila > 0)
);

-- =============================================================
-- 5. CATALOGOS DE INVENTARIO
-- =============================================================

CREATE TABLE IF NOT EXISTS objeto (
    id          integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo      varchar(8) UNIQUE,
    nombre      varchar(128) NOT NULL,
    habilitado  boolean NOT NULL DEFAULT true
);

CREATE TABLE IF NOT EXISTS estado_inventario (
    id      integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo  varchar(16) UNIQUE,
    nombre  varchar(32) NOT NULL,
    orden   smallint
);

CREATE TABLE IF NOT EXISTS unidad_conservacion (
    id       integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo   varchar(16) UNIQUE,
    nombre   varchar(64) NOT NULL,
    es_otro  boolean NOT NULL DEFAULT false
);

CREATE TABLE IF NOT EXISTS formato_atributo (
    id                      integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    unidad_conservacion_id  integer NOT NULL REFERENCES unidad_conservacion(id),
    clave                   varchar(64) NOT NULL,
    etiqueta                varchar(128) NOT NULL,
    tipo_dato               varchar(16),
    obligatorio             boolean NOT NULL DEFAULT false,
    orden                   smallint,
    CONSTRAINT uq_formato_atributo_clave UNIQUE (unidad_conservacion_id, clave)
);

-- =============================================================
-- 6. INVENTARIO (tabla principal)
-- =============================================================

CREATE TABLE IF NOT EXISTS inventario (
    id                     bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    numero_orden           integer NOT NULL,
    anio                   smallint,
    vigencia_id            integer REFERENCES vigencia(id),
    numero_transferencia   integer,
    anio_transferencia     smallint,
    objeto_id              integer REFERENCES objeto(id),
    oficina_productora_id  integer NOT NULL REFERENCES oficina_productora(id),
    serie_id               integer REFERENCES serie(id),
    subserie_id            integer REFERENCES subserie(id),
    codigo_serie_ccdu      varchar(32),
    codigo_serie_trd       varchar(64),
    identificacion_ud      varchar(128),
    nombre_ud              varchar(1024),
    descriptor             varchar(1024),
    fecha_inicial          date NOT NULL,
    fecha_final            date NOT NULL,
    soporte_fisico         boolean NOT NULL DEFAULT false,
    soporte_electronico    boolean NOT NULL DEFAULT false,
    caja                   varchar(32),
    carpeta                varchar(32),
    tomo_libro             varchar(32),
    numero_folios          varchar(32),
    consecutivo_bodega     varchar(64),
    ubicacion_electronica  varchar(256),
    cantidad_docs_elec     integer,
    tamano_docs_elec       varchar(64),
    estado_id              integer NOT NULL REFERENCES estado_inventario(id),
    observaciones          varchar(1024),
    origen                 varchar(16),
    carga_id               bigint REFERENCES carga(id),
    qr_cadena              varchar(1024),
    qr_generado_el         timestamptz,
    creado_por             uuid REFERENCES usuario(id),
    creado_el              timestamptz NOT NULL DEFAULT now(),
    actualizado_por        uuid REFERENCES usuario(id),
    actualizado_el         timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT uq_inventario_numero_orden UNIQUE (numero_orden),
    CONSTRAINT chk_inventario_fechas CHECK (fecha_final >= fecha_inicial),
    CONSTRAINT chk_inventario_soporte CHECK (soporte_fisico = true OR soporte_electronico = true),
    CONSTRAINT chk_inventario_cantidad_docs CHECK (cantidad_docs_elec IS NULL OR cantidad_docs_elec >= 0),
    CONSTRAINT chk_inventario_vigencia_origen CHECK (vigencia_id IS NOT NULL OR origen = 'CARGA_MASIVA')
);

-- =============================================================
-- Secuencia para numero_orden en la creacion individual (HU3).
-- En una base nueva/vacia no hace falta setval: arranca en 1.
-- Si en algun momento se migra un dato existente a este esquema,
-- habria que hacer setval() por encima del maximo real.
-- =============================================================

CREATE SEQUENCE IF NOT EXISTS seq_inventario_numero_orden;

CREATE TABLE IF NOT EXISTS inventario_conservacion (
    id                      bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    inventario_id           bigint NOT NULL REFERENCES inventario(id) ON DELETE CASCADE,
    unidad_conservacion_id  integer NOT NULL REFERENCES unidad_conservacion(id),
    cantidad                integer,
    detalle                 jsonb,
    CONSTRAINT chk_inv_conservacion_cantidad CHECK (cantidad IS NULL OR cantidad >= 0)
);

CREATE TABLE IF NOT EXISTS inventario_estado_historial (
    id                  bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    inventario_id       bigint NOT NULL REFERENCES inventario(id) ON DELETE CASCADE,
    estado_anterior_id  integer REFERENCES estado_inventario(id),
    estado_nuevo_id     integer REFERENCES estado_inventario(id),
    usuario_id          uuid REFERENCES usuario(id),
    fecha               timestamptz NOT NULL DEFAULT now(),
    observaciones       text
);

-- =============================================================
-- 7. INDICES
-- =============================================================

CREATE INDEX IF NOT EXISTS idx_oficina_unidad ON oficina_productora(unidad_administrativa_id);
CREATE INDEX IF NOT EXISTS idx_subserie_serie ON subserie(serie_id);
CREATE INDEX IF NOT EXISTS idx_serie_oficina ON serie(oficina_productora_id);

CREATE INDEX IF NOT EXISTS idx_inventario_oficina ON inventario(oficina_productora_id);
CREATE INDEX IF NOT EXISTS idx_inventario_serie_subserie ON inventario(serie_id, subserie_id);
CREATE INDEX IF NOT EXISTS idx_inventario_numero_orden ON inventario(numero_orden);
CREATE INDEX IF NOT EXISTS idx_inventario_fechas ON inventario(fecha_inicial, fecha_final);
CREATE INDEX IF NOT EXISTS idx_inventario_estado ON inventario(estado_id);
CREATE INDEX IF NOT EXISTS idx_inventario_carga ON inventario(carga_id);
CREATE INDEX IF NOT EXISTS idx_inventario_vigencia ON inventario(vigencia_id);

CREATE INDEX IF NOT EXISTS idx_carga_error_carga ON carga_error(carga_id);
CREATE INDEX IF NOT EXISTS idx_carga_estado ON carga(estado);

CREATE INDEX IF NOT EXISTS idx_inv_conservacion_inventario ON inventario_conservacion(inventario_id);
CREATE INDEX IF NOT EXISTS idx_inv_estado_historial_inventario ON inventario_estado_historial(inventario_id);

COMMIT;