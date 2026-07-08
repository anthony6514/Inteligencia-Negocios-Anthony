-- ============================================================
--  PRISMA ART GALLERY
--  01_postgresql_creacion.sql
--  Creación de tablas – PostgreSQL
-- ============================================================

-- ============================================================
-- TABLA EXTRA: CIUDADES
-- Demuestra violación de 3FN:
-- En Coleccionistas_Clientes el campo ciudad y pais_origen
-- dependen del coleccionista, no de la clave primaria directamente.
-- La forma correcta sería tener esta tabla y referenciarla.
-- En los datos verás ciudad y pais escritos de múltiples formas
-- dentro de Coleccionistas porque no hay tabla maestra que los controle.
-- ============================================================
CREATE TABLE Ciudades (
    id_ciudad   SERIAL       PRIMARY KEY,
    nombre      VARCHAR(80)  NOT NULL UNIQUE,  -- forma normalizada
    pais        VARCHAR(60)  NOT NULL,
    codigo_iso  VARCHAR(5)   NULL
);
-- NOTA: Coleccionistas_Clientes NO usa esta tabla como FK
-- (eso es la violación — ciudad/pais van libres como texto)

CREATE TABLE Zonas_Mercado (
    id_zona     SERIAL       PRIMARY KEY,
    nombre_zona VARCHAR(80)  NOT NULL,
    descripcion VARCHAR(200) NULL,
    region      VARCHAR(40)  NULL,
    activo      BOOLEAN      NOT NULL DEFAULT TRUE
);

CREATE TABLE Sedes_Galerias (
    id_sede          SERIAL        PRIMARY KEY,
    codigo_sede      VARCHAR(15)   NOT NULL UNIQUE,
    nombre_sede      VARCHAR(120)  NOT NULL,
    id_zona          INT           NOT NULL REFERENCES Zonas_Mercado(id_zona),
    ciudad           VARCHAR(80)   NOT NULL,
    direccion        VARCHAR(200)  NULL,
    telefono         VARCHAR(20)   NULL,
    email_sede       VARCHAR(100)  NULL,
    metros_cuadrados NUMERIC(8,2)  NULL,
    fecha_apertura   DATE          NULL,
    estado           VARCHAR(20)   NOT NULL DEFAULT 'Activa'
);

CREATE TABLE Segmentos_Coleccionistas (
    id_segmento     SERIAL       PRIMARY KEY,
    nombre_segmento VARCHAR(80)  NOT NULL,
    descripcion     VARCHAR(250) NULL,
    nivel_inversion VARCHAR(30)  NULL
);

CREATE TABLE Coleccionistas_Clientes (
    id_coleccionista   SERIAL        PRIMARY KEY,
    numero_pasaporte   VARCHAR(30)   NOT NULL,
    nombres            VARCHAR(80)   NOT NULL,
    apellidos          VARCHAR(80)   NOT NULL,
    id_segmento        INT           NOT NULL REFERENCES Segmentos_Coleccionistas(id_segmento),
    pais_origen        VARCHAR(60)   NULL,
    email              VARCHAR(120)  NULL,
    telefono           VARCHAR(25)   NULL,
    preferencia_arte   VARCHAR(100)  NULL,
    presupuesto_max    NUMERIC(14,2) NULL,
    fecha_registro     DATE          NOT NULL DEFAULT CURRENT_DATE,
    estado_vip         BOOLEAN       NOT NULL DEFAULT TRUE
);

CREATE TABLE Metas_Comerciales_Sede (
    id_meta         SERIAL        PRIMARY KEY,
    id_sede         INT           NOT NULL REFERENCES Sedes_Galerias(id_sede),
    anio            SMALLINT      NOT NULL,
    mes             SMALLINT      NOT NULL CHECK (mes BETWEEN 1 AND 12),
    meta_ventas_usd NUMERIC(14,2) NOT NULL DEFAULT 0,
    meta_obras_mes  INT           NOT NULL DEFAULT 0,
    meta_asistentes INT           NOT NULL DEFAULT 0,
    real_ventas_usd NUMERIC(14,2) NULL,
    UNIQUE (id_sede, anio, mes)
);

CREATE TABLE Feedback_Eventos (
    id_feedback       SERIAL       PRIMARY KEY,
    id_exposicion     INT          NOT NULL,
    id_sede           INT          NOT NULL REFERENCES Sedes_Galerias(id_sede),
    fecha_encuesta    DATE         NOT NULL DEFAULT CURRENT_DATE,
    calificacion      SMALLINT     NULL,
    nps_score         SMALLINT     NULL,
    comentario        TEXT         NULL,
    canal_respuesta   VARCHAR(30)  NULL
);
