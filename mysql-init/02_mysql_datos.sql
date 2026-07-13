-- ============================================================
--  RAPIDEX COURIER
--  02_mysql_datos.sql
--  Datos base con ERRORES INTENCIONALES
-- ============================================================
USE rapidex_operaciones;

-- ============================================================
-- TIPOS DE SERVICIO
-- ============================================================
INSERT INTO Tipos_Servicio (codigo_servicio, nombre_servicio, descripcion, peso_maximo_kg, precio_base) VALUES
('SRV-001', 'Express 24h',        'Entrega en 24 horas',      10.00,  5.50),
('SRV-002', 'Standard 48h',       'Entrega en 48 horas',      25.00,  3.50),
('SRV-003', 'Económico 72h',      'Entrega en 3-5 días',      50.00,  2.00),
('SRV-004', 'Documentos Urgente', 'Solo documentos express',   2.00,  4.00),
('SRV-005', 'Carga Pesada',       'Más de 50kg',             200.00, 15.00);

-- ============================================================
-- CHOFERES
-- ERROR: Mismo chofer registrado múltiples veces
--        Carlos Mendoza = carlos mendoza = CARLOS MENDOZA
--        Cédulas mal digitadas (espacios, guiones)
-- ============================================================
INSERT INTO Choferes (cedula, nombres, apellidos, licencia, telefono, fecha_ingreso, estado) VALUES
-- Carlos Mendoza (3 variantes - MISMO CHOFER)
('1712345678',   'Carlos',  'Mendoza',      'LIC-2018-001', '0987654321', '2018-05-10', 'Activo'),  -- CORRECTO
('1712345678',   'carlos',  'mendoza',      'lic-2018-001', '0987654321', '2018-05-10', 'Activo'),  -- SUCIO minúscula
('171234 5678',  'CARLOS',  'MENDOZA',      'LIC 2018 001', '0987-654321','2018-05-10', 'Activo'),  -- SUCIO cédula con espacio

-- María Fernández (2 variantes)
('1723456789',   'María',   'Fernández',    'LIC-2019-002', '0998765432', '2019-03-15', 'Activo'),  -- CORRECTO
('1723456789',   'Maria',   'Fernandez',    'lic-2019-002', '0998765432', '2019-03-15', 'Activo'),  -- SUCIO sin tildes

-- Luis Torres (3 variantes)
('1734567890',   'Luis',    'Torres Silva', 'LIC-2020-003', '0976543210', '2020-01-20', 'Activo'),  -- CORRECTO
('1734567890',   'luis',    'torres',       'LIC-2020-003', '0976543210', '2020-01-20', 'Activo'),  -- SUCIO minúscula + apellido incompleto
('173-456-7890', 'LUIS',    'TORRES SILVA', 'LIC 2020 003', '097-654-3210','2020-01-20','Activo'),  -- SUCIO cédula con guiones

-- Choferes únicos (sin duplicados)
('1745678901', 'Andrea',    'Morales',  'LIC-2020-004', '0965432109', '2020-06-10', 'Activo'),
('1756789012', 'Jorge',     'Ramírez',  'LIC-2021-005', '0954321098', '2021-02-05', 'Activo'),
('1767890123', 'Paola',     'Castro',   'LIC-2021-006', '0943210987', '2021-08-12', 'Activo'),
('1778901234', 'Roberto',   'Vargas',   'LIC-2022-007', '0932109876', '2022-01-18', 'Activo'),
('1789012345', 'Daniela',   'Jiménez',  'LIC-2022-008', '0921098765', '2022-05-22', 'Activo'),
('1790123456', 'Fernando',  'Salazar',  'LIC-2023-009', '0910987654', '2023-03-01', 'Activo'),
('1701234567', 'Gabriela',  'Paredes',  'LIC-2023-010', '0909876543', '2023-07-15', 'Activo');

-- ============================================================
-- VEHÍCULOS
-- ============================================================
INSERT INTO Vehiculos (placa, marca, modelo, anio_fabricacion, capacidad_kg, tipo_vehiculo, estado) VALUES
('PBX-1234', 'Suzuki',     'GN125',    2019, 50.00,   'Moto',      'Operativo'),
('PBX-1235', 'Honda',      'CBR150',   2020, 50.00,   'Moto',      'Operativo'),
('PBX-1236', 'Yamaha',     'FZ16',     2020, 50.00,   'Moto',      'Operativo'),
('PCR-5678', 'Chevrolet',  'N300',     2019, 800.00,  'Furgoneta', 'Operativo'),
('PCR-5679', 'Chevrolet',  'N300',     2020, 800.00,  'Furgoneta', 'Operativo'),
('PCR-5680', 'DFSK',       'K01H',     2021, 900.00,  'Furgoneta', 'Operativo'),
('PCT-9012', 'Mazda',      'BT-50',    2018, 1200.00, 'Camioneta', 'Operativo'),
('PCT-9013', 'Toyota',     'Hilux',    2019, 1200.00, 'Camioneta', 'Operativo'),
('PCT-9014', 'Nissan',     'Frontier', 2020, 1200.00, 'Camioneta', 'Mantenimiento'),
('PCM-3456', 'Hino',       '300',      2017, 3000.00, 'Camión',    'Operativo');

-- ============================================================
-- RUTAS
-- ERROR: Misma zona escrita de múltiples formas
--        Norte de Quito = norte quito = NORTE QUITO = Norte-Quito
-- ============================================================
INSERT INTO Rutas (codigo_ruta, nombre_ruta, zona_cobertura, distancia_promedio_km, tiempo_estimado_min) VALUES
-- Norte de Quito (4 variantes - MISMA ZONA)
('RUT-001', 'Ruta Norte Express',     'Norte de Quito',      15.5, 45),  -- CORRECTO
('RUT-002', 'Ruta Norte Económica',   'norte quito',         15.5, 60),  -- SUCIO minúscula
('RUT-003', 'Ruta Norte Nocturna',    'NORTE QUITO',         15.5, 50),  -- SUCIO mayúscula
('RUT-004', 'Ruta Norte Especial',    'Norte-Quito',         15.5, 45),  -- SUCIO con guión

-- Sur de Quito (3 variantes)
('RUT-005', 'Ruta Sur Rápida',        'Sur de Quito',        18.0, 55),  -- CORRECTO
('RUT-006', 'Ruta Sur Standard',      'sur quito',           18.0, 70),  -- SUCIO
('RUT-007', 'Ruta Sur Nocturna',      'SUR DE QUITO',        18.0, 60),  -- SUCIO

-- Valle de los Chillos (2 variantes)
('RUT-008', 'Ruta Valle Express',     'Valle de los Chillos',22.0, 65),  -- CORRECTO
('RUT-009', 'Ruta Valle Económica',   'valle chillos',       22.0, 80),  -- SUCIO abreviado

-- Rutas únicas
('RUT-010', 'Ruta Centro Histórico',  'Centro Quito',        8.0,  30),
('RUT-011', 'Ruta La Mariscal',       'La Mariscal',        10.0,  35),
('RUT-012', 'Ruta Cumbayá',           'Cumbayá',            12.0,  40),
('RUT-013', 'Ruta Tumbaco',           'Tumbaco',            20.0,  60);

