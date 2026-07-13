-- ============================================================
--  RAPIDEX COURIER - Sistema de Operaciones OLTP
--  01_mysql_creacion.sql
--  Base: rapidex_operaciones (MySQL 8.4)
-- ============================================================

DROP DATABASE IF EXISTS rapidex_operaciones;
CREATE DATABASE rapidex_operaciones CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE rapidex_operaciones;

-- ============================================================
-- TABLA: Tipos_Servicio
-- Descripción: Catálogo de servicios ofrecidos
-- ============================================================
CREATE TABLE Tipos_Servicio (
    id_tipo_servicio INT PRIMARY KEY AUTO_INCREMENT,
    codigo_servicio VARCHAR(20) NOT NULL UNIQUE,
    nombre_servicio VARCHAR(100) NOT NULL,
    descripcion TEXT,
    peso_maximo_kg DECIMAL(6,2),
    precio_base DECIMAL(8,2) NOT NULL
) ENGINE=InnoDB;

-- ============================================================
-- TABLA: Choferes
-- Descripción: Conductores que realizan entregas
-- ERROR INTENCIONAL: Mismo chofer registrado múltiples veces
--                    con nombres/cédulas inconsistentes
-- ============================================================
CREATE TABLE Choferes (
    id_chofer INT PRIMARY KEY AUTO_INCREMENT,
    cedula VARCHAR(15) NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    licencia VARCHAR(20),
    telefono VARCHAR(15),
    fecha_ingreso DATE,
    estado ENUM('Activo','Inactivo','Licencia') DEFAULT 'Activo',
    INDEX idx_cedula (cedula)
) ENGINE=InnoDB;

-- ============================================================
-- TABLA: Vehiculos
-- Descripción: Flota de vehículos para reparto
-- ============================================================
CREATE TABLE Vehiculos (
    id_vehiculo INT PRIMARY KEY AUTO_INCREMENT,
    placa VARCHAR(10) NOT NULL UNIQUE,
    marca VARCHAR(50),
    modelo VARCHAR(50),
    anio_fabricacion YEAR,
    capacidad_kg DECIMAL(8,2),
    tipo_vehiculo ENUM('Moto','Furgoneta','Camioneta','Camión') NOT NULL,
    estado ENUM('Operativo','Mantenimiento','Fuera de Servicio') DEFAULT 'Operativo'
) ENGINE=InnoDB;

-- ============================================================
-- TABLA: Rutas
-- Descripción: Rutas de entrega definidas
-- ERROR INTENCIONAL: Misma zona escrita de múltiples formas
-- ============================================================
CREATE TABLE Rutas (
    id_ruta INT PRIMARY KEY AUTO_INCREMENT,
    codigo_ruta VARCHAR(20) NOT NULL,
    nombre_ruta VARCHAR(100) NOT NULL,
    zona_cobertura VARCHAR(100) NOT NULL,
    distancia_promedio_km DECIMAL(6,2),
    tiempo_estimado_min INT,
    INDEX idx_zona (zona_cobertura)
) ENGINE=InnoDB;

-- ============================================================
-- TABLA: Guias_Envio
-- Descripción: Envíos realizados (cabecera)
-- ERROR INTENCIONAL: Algunos envíos con precio 0 (promociones)
--                    que distorsionan análisis de ingresos
-- ============================================================
CREATE TABLE Guias_Envio (
    id_guia INT PRIMARY KEY AUTO_INCREMENT,
    numero_guia VARCHAR(25) NOT NULL UNIQUE,
    id_tipo_servicio INT NOT NULL,
    id_chofer INT NOT NULL,
    id_vehiculo INT NOT NULL,
    id_ruta INT NOT NULL,
    fecha_registro DATETIME NOT NULL,
    fecha_despacho DATETIME,
    fecha_entrega DATETIME,
    direccion_origen VARCHAR(200) NOT NULL,
    direccion_destino VARCHAR(200) NOT NULL,
    peso_kg DECIMAL(6,2) NOT NULL,
    precio_envio DECIMAL(8,2) NOT NULL,
    estado_guia ENUM('Registrado','En Transito','Entregado','Devuelto','Cancelado') DEFAULT 'Registrado',
    observaciones TEXT,
    FOREIGN KEY (id_tipo_servicio) REFERENCES Tipos_Servicio(id_tipo_servicio),
    FOREIGN KEY (id_chofer) REFERENCES Choferes(id_chofer),
    FOREIGN KEY (id_vehiculo) REFERENCES Vehiculos(id_vehiculo),
    FOREIGN KEY (id_ruta) REFERENCES Rutas(id_ruta),
    INDEX idx_fecha_registro (fecha_registro),
    INDEX idx_estado (estado_guia),
    INDEX idx_numero_guia (numero_guia)
) ENGINE=InnoDB;

-- ============================================================
-- TABLA: Incidencias
-- Descripción: Problemas ocurridos durante entregas
-- ============================================================
CREATE TABLE Incidencias (
    id_incidencia INT PRIMARY KEY AUTO_INCREMENT,
    id_guia INT NOT NULL,
    fecha_incidencia DATETIME NOT NULL,
    tipo_incidencia ENUM('Direccion Incorrecta','Cliente Ausente','Paquete Dañado','Accidente','Otros') NOT NULL,
    descripcion TEXT,
    resolucion TEXT,
    FOREIGN KEY (id_guia) REFERENCES Guias_Envio(id_guia)
) ENGINE=InnoDB;

-- ============================================================
-- FIN DEL SCRIPT
-- ============================================================
