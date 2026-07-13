-- ============================================================
--  RAPIDEX COURIER - Sistema de Gestión
--  01_postgresql_creacion.sql
--  Base: rapidex_gestion (PostgreSQL 16)
-- ============================================================

-- No hacemos DROP/CREATE porque docker-compose ya crea la base

-- ============================================================
-- TABLA: Zonas_Cobertura
-- Descripción: Zonas geográficas de cobertura
-- Tabla maestra para evitar inconsistencias (PERO NO SE USA COMO FK)
-- ERROR 3FN: Rutas no referencian esta tabla → valores libres
-- ============================================================
CREATE TABLE Zonas_Cobertura (
    id_zona SERIAL PRIMARY KEY,
    codigo_zona VARCHAR(10) UNIQUE NOT NULL,
    nombre_zona VARCHAR(100) NOT NULL,
    ciudad VARCHAR(50) NOT NULL,
    provincia VARCHAR(50) NOT NULL
);

COMMENT ON TABLE Zonas_Cobertura IS 'Tabla maestra de zonas - CORRECTA según 3FN. 
Pero las tablas Agencias y Tarifas NO la referencian como FK → Violación 3FN intencional.';

-- ============================================================
-- TABLA: Agencias
-- Descripción: Puntos de atención al cliente
-- ERROR: zona_asignada como texto libre (no FK a Zonas_Cobertura)
-- ============================================================
CREATE TABLE Agencias (
    id_agencia SERIAL PRIMARY KEY,
    codigo_agencia VARCHAR(20) UNIQUE NOT NULL,
    nombre_agencia VARCHAR(100) NOT NULL,
    zona_asignada VARCHAR(100) NOT NULL,  -- DEBERÍA SER FK pero no lo es
    direccion VARCHAR(200),
    telefono VARCHAR(15),
    fecha_apertura DATE,
    estado VARCHAR(20) DEFAULT 'Activa'
);

-- ============================================================
-- TABLA: Segmentos_Cliente
-- Descripción: Tipos de clientes
-- ============================================================
CREATE TABLE Segmentos_Cliente (
    id_segmento SERIAL PRIMARY KEY,
    codigo_segmento VARCHAR(10) UNIQUE NOT NULL,
    nombre_segmento VARCHAR(50) NOT NULL,
    descripcion TEXT,
    descuento_porcentaje DECIMAL(5,2) DEFAULT 0.00
);

-- ============================================================
-- TABLA: Clientes_Empresariales
-- Descripción: Empresas con contratos corporativos
-- ERROR: RUC mal digitado (espacios, guiones)
-- ============================================================
CREATE TABLE Clientes_Empresariales (
    id_cliente_emp SERIAL PRIMARY KEY,
    ruc VARCHAR(15) NOT NULL,
    razon_social VARCHAR(150) NOT NULL,
    nombre_comercial VARCHAR(150),
    id_segmento INT REFERENCES Segmentos_Cliente(id_segmento),
    email_contacto VARCHAR(100),
    telefono VARCHAR(15),
    direccion_facturacion VARCHAR(200),
    fecha_contrato DATE,
    volumen_mensual_estimado INT
);

CREATE INDEX idx_ruc ON Clientes_Empresariales(ruc);

-- ============================================================
-- TABLA: Tarifas_Zona
-- Descripción: Precios por zona de cobertura
-- ERROR: zona_destino como texto libre (no FK a Zonas_Cobertura)
-- ============================================================
CREATE TABLE Tarifas_Zona (
    id_tarifa SERIAL PRIMARY KEY,
    zona_destino VARCHAR(100) NOT NULL,  -- DEBERÍA SER FK pero no lo es
    tipo_servicio VARCHAR(50) NOT NULL,
    tarifa_base DECIMAL(8,2) NOT NULL,
    tarifa_kg_adicional DECIMAL(6,2) DEFAULT 0.00,
    tiempo_entrega_horas INT
);

-- ============================================================
-- TABLA: Metas_Agencia
-- Descripción: Objetivos mensuales por agencia
-- ============================================================
CREATE TABLE Metas_Agencia (
    id_meta SERIAL PRIMARY KEY,
    id_agencia INT REFERENCES Agencias(id_agencia),
    anio INT NOT NULL,
    mes INT NOT NULL CHECK (mes BETWEEN 1 AND 12),
    meta_envios INT NOT NULL,
    meta_ingresos DECIMAL(12,2) NOT NULL,
    envios_reales INT DEFAULT 0,
    ingresos_reales DECIMAL(12,2) DEFAULT 0.00,
    UNIQUE (id_agencia, anio, mes)
);

-- ============================================================
-- TABLA: Mantenimiento_Vehiculos
-- Descripción: Registro de mantenimientos programados
-- ============================================================
CREATE TABLE Mantenimiento_Vehiculos (
    id_mantenimiento SERIAL PRIMARY KEY,
    placa_vehiculo VARCHAR(10) NOT NULL,
    fecha_mantenimiento DATE NOT NULL,
    tipo_mantenimiento VARCHAR(50) NOT NULL,
    kilometraje INT,
    costo DECIMAL(8,2),
    mecanico VARCHAR(100),
    observaciones TEXT
);

CREATE INDEX idx_placa_vehiculo ON Mantenimiento_Vehiculos(placa_vehiculo);

-- ============================================================
-- TABLA: Evaluaciones_Servicio
-- Descripción: Encuestas de satisfacción (NPS)
-- ERROR: calificacion fuera del rango 1-5
-- ============================================================
CREATE TABLE Evaluaciones_Servicio (
    id_evaluacion SERIAL PRIMARY KEY,
    numero_guia VARCHAR(25) NOT NULL,
    fecha_evaluacion DATE NOT NULL,
    calificacion INT NOT NULL,  -- DEBERÍA estar entre 1-5 pero acepta cualquier valor
    comentario TEXT,
    canal_respuesta VARCHAR(20) DEFAULT 'Digital'
);

COMMENT ON COLUMN Evaluaciones_Servicio.calificacion IS 'Escala 1-5. ERROR: sin CHECK constraint → acepta valores inválidos';

-- ============================================================
-- FIN DEL SCRIPT
-- ============================================================
