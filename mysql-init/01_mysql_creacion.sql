-- ============================================================
--  PRISMA ART GALLERY
--  01_mysql_creacion.sql
--  Creación de base de datos y tablas – MySQL
-- ============================================================

CREATE DATABASE IF NOT EXISTS prisma_operaciones
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE prisma_operaciones;

-- TABLA 1: TECNICAS
CREATE TABLE Tecnicas (
    id_tecnica     INT          NOT NULL AUTO_INCREMENT,
    nombre_tecnica VARCHAR(100) NOT NULL,
    descripcion    VARCHAR(250) NULL,
    PRIMARY KEY (id_tecnica)
) ENGINE=InnoDB;

-- TABLA 2: ARTISTAS
CREATE TABLE Artistas (
    id_artista      INT          NOT NULL AUTO_INCREMENT,
    codigo_artista  VARCHAR(15)  NOT NULL UNIQUE,
    nombres         VARCHAR(80)  NOT NULL,
    apellidos       VARCHAR(80)  NOT NULL,
    corriente       VARCHAR(80)  NULL,
    pais_origen     VARCHAR(60)  NULL,
    fecha_nac       DATE         NULL,
    estado          CHAR(1)      NOT NULL DEFAULT 'A',
    fecha_registro  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_artista)
) ENGINE=InnoDB;

-- TABLA 3: OBRAS_ARTE
CREATE TABLE Obras_Arte (
    id_obra        INT            NOT NULL AUTO_INCREMENT,
    codigo_obra    VARCHAR(20)    NOT NULL UNIQUE,
    titulo         VARCHAR(200)   NOT NULL,
    id_artista     INT            NOT NULL,
    id_tecnica     INT            NOT NULL,
    anio_creacion  YEAR           NULL,
    dimensiones    VARCHAR(60)    NULL,
    precio_base    DECIMAL(12,2)  NOT NULL DEFAULT 0.00,
    estado_obra    VARCHAR(20)    NOT NULL DEFAULT 'Disponible',
    descripcion    TEXT           NULL,
    fecha_ingreso  DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_obra),
    FOREIGN KEY (id_artista) REFERENCES Artistas(id_artista),
    FOREIGN KEY (id_tecnica) REFERENCES Tecnicas(id_tecnica)
) ENGINE=InnoDB;

-- TABLA 4: EXPOSICIONES
CREATE TABLE Exposiciones (
    id_exposicion  INT          NOT NULL AUTO_INCREMENT,
    nombre_expo    VARCHAR(150) NOT NULL,
    id_sede        INT          NULL,
    fecha_inicio   DATE         NOT NULL,
    fecha_fin      DATE         NOT NULL,
    tema_curaduria VARCHAR(200) NULL,
    estado_expo    VARCHAR(20)  NOT NULL DEFAULT 'Planificada',
    aforo_maximo   INT          NULL,
    PRIMARY KEY (id_exposicion)
) ENGINE=InnoDB;

-- TABLA 5: VENTAS_CONTRATOS
CREATE TABLE Ventas_Contratos (
    id_venta         INT          NOT NULL AUTO_INCREMENT,
    numero_contrato  VARCHAR(25)  NOT NULL UNIQUE,
    id_coleccionista INT          NULL,
    id_exposicion    INT          NULL,
    fecha_venta      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metodo_pago      VARCHAR(40)  NULL,
    estado_venta     VARCHAR(20)  NOT NULL DEFAULT 'Pendiente',
    observaciones    TEXT         NULL,
    PRIMARY KEY (id_venta),
    FOREIGN KEY (id_exposicion) REFERENCES Exposiciones(id_exposicion)
) ENGINE=InnoDB;

-- TABLA 6: DETALLE_VENTAS
CREATE TABLE Detalle_Ventas (
    id_detalle          INT            NOT NULL AUTO_INCREMENT,
    id_venta            INT            NOT NULL,
    id_obra             INT            NOT NULL,
    precio_galeria      DECIMAL(12,2)  NOT NULL DEFAULT 0.00,
    comision_artista    DECIMAL(5,2)   NOT NULL DEFAULT 0.00,
    monto_comision      DECIMAL(12,2)  GENERATED ALWAYS AS
                        (precio_galeria * comision_artista / 100) STORED,
    costo_seguro        DECIMAL(10,2)  NOT NULL DEFAULT 0.00,
    notas               VARCHAR(250)   NULL,
    PRIMARY KEY (id_detalle),
    FOREIGN KEY (id_venta) REFERENCES Ventas_Contratos(id_venta),
    FOREIGN KEY (id_obra)  REFERENCES Obras_Arte(id_obra)
) ENGINE=InnoDB;
