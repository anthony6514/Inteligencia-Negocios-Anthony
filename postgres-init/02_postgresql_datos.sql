-- ============================================================
--  PRISMA ART GALLERY
--  02_postgresql_datos.sql
--  Datos base con errores intencionales:
--  A) Ciudad inconsistente en duplicados de coleccionistas
--  B) Violación 3FN: ciudad y pais como texto libre en Coleccionistas
--     en lugar de FK a tabla Ciudades
-- ============================================================

-- ============================================================
-- B) TABLA CIUDADES – la forma CORRECTA (3FN)
-- Existe pero Coleccionistas NO la referencia → eso es el error
-- ============================================================
INSERT INTO Ciudades (nombre, pais, codigo_iso) VALUES
('Quito',      'Ecuador',   'EC'),
('Guayaquil',  'Ecuador',   'EC'),
('Cuenca',     'Ecuador',   'EC'),
('Loja',       'Ecuador',   'EC'),
('Cumbayá',    'Ecuador',   'EC'),
('Bogotá',     'Colombia',  'CO'),
('Lima',       'Perú',      'PE'),
('Miami',      'USA',       'US'),
('París',      'Francia',   'FR'),
('Berlín',     'Alemania',  'DE');
-- Si Coleccionistas_Clientes tuviera FK a esta tabla,
-- 'QUITO', 'quito', 'Quito ' serían imposibles de insertar.
-- Como NO tiene FK, entran todas las variantes → violación 3FN.

-- ============================================================
-- ZONAS
-- ============================================================
INSERT INTO Zonas_Mercado (nombre_zona, descripcion, region) VALUES
('Sierra Norte',         'Quito, Cumbayá, valles del norte', 'Nacional'),
('Costa Pacífico',       'Guayaquil y zona costera',         'Nacional'),
('Sierra Sur',           'Cuenca, Loja y austral',           'Nacional'),
('Latinoamérica',        'Colombia, Perú, Chile',            'Internacional'),
('Europa y Norteamérica','USA, Francia, Alemania',           'Internacional');

-- ============================================================
-- SEDES (misma sede, ciudad escrita de múltiples formas)
-- ============================================================
INSERT INTO Sedes_Galerias (codigo_sede, nombre_sede, id_zona, ciudad, direccion, metros_cuadrados, fecha_apertura) VALUES
('SEDE-001','PRISMA Quito Centro',  1,'Quito',     'Av. Amazonas N23-45 y Colón',   850.00,'2018-03-01'), -- CORRECTO
('SEDE-002','Cumbayá',              1,'Cumbayá',   'Av. Interoceánica km 12',        620.00,'2020-06-15'), -- correcto
('SEDE-003','CUMBAYA',              1,'CUMBAYA',   'Av. Interoceanica km 12',        620.00,'2020-06-15'), -- SUCIO ciudad mayúscula sin tilde
('SEDE-004','GALERÍA CUMBAYÁ',      1,'Cumbayá',   'av. interoceanica km 12',        620.00,'2020-06-15'), -- SUCIO nombre distinto
('SEDE-005','galeria cumbaya',      1,'cumbaya',   'Av. Interoceánica Km 12',        620.00,'2020-06-15'), -- SUCIO ciudad minúscula
('SEDE-006','SEDE NORTE',           1,'Cumbayá',   'Av. Interoceánica km 12',        620.00,'2020-06-15'), -- SUCIO nombre inventado
('SEDE-007','PRISMA Guayaquil',     2,'Guayaquil', 'Av. Francisco de Orellana 112',  980.00,'2019-09-10'), -- CORRECTO
('SEDE-008','prisma guayaquil',     2,'guayaquil', 'av. francisco de orellana 112',  980.00,'2019-09-10'), -- SUCIO ciudad minúscula
('SEDE-009','PRISMA GUAYAQUIL',     2,'GUAYAQUIL', 'AV. FRANCISCO DE ORELLANA 112',  980.00,'2019-09-10'), -- SUCIO ciudad todo mayúscula
('SEDE-010','PRISMA Cuenca',        3,'Cuenca',    'Calle Larga y Tomás Ordóñez',    540.00,'2021-02-20'), -- CORRECTO
('SEDE-011','prisma cuenca',        3,'cuenca',    'calle larga y tomas ordonez',    540.00,'2021-02-20'), -- SUCIO ciudad minúscula
('SEDE-012','PRISMA Loja',          3,'Loja',      'Av. Manuel Agustín Aguirre 45',  430.00,'2022-05-10'); -- CORRECTO

-- ============================================================
-- SEGMENTOS
-- ============================================================
INSERT INTO Segmentos_Coleccionistas (nombre_segmento, descripcion, nivel_inversion) VALUES
('Inversionista Corporativo','Empresas y fondos de inversión en arte',       'Alto'),
('Coleccionista VIP',        'Personas naturales con colección consolidada', 'Alto'),
('Comprador Recurrente',     'Clientes con más de 3 compras por año',        'Medio'),
('Nuevo Cliente',            'Primera o segunda compra en la galería',       'Básico');

-- ============================================================
-- COLECCIONISTAS
-- A) Pasaportes mal digitados
-- A) Ciudad inconsistente entre duplicados del mismo cliente
-- B) pais_origen y ciudad como texto libre (sin FK a Ciudades)
--    → violación 3FN: ciudad depende del coleccionista pero
--      no hay tabla maestra que garantice consistencia
-- ============================================================
INSERT INTO Coleccionistas_Clientes
    (numero_pasaporte, nombres, apellidos, id_segmento,
     pais_origen, email, preferencia_arte, presupuesto_max) VALUES

-- ── Andrés Villacís: 4 variantes, ciudad inconsistente ──
('PA-100001', 'Andrés',  'Villacís', 2,
 'Ecuador',  'avillacis@email.com', 'Óleo, Escultura', 75000.00),  -- CORRECTO ciudad=Ecuador

('PA 100001', 'Andres',  'Villacis', 2,
 'ECUADOR',  'avillacis@email.com', 'Oleo, Escultura', 75000.00),  -- SUCIO pais mayúscula

('PA100001',  'ANDRES',  'VILLACIS', 2,
 'ecuador',  'AVILLACIS@EMAIL.COM', 'OLEO',            75000.00),  -- SUCIO pais minúscula

(' PA-100001','Andrés',  'Villacís', 2,
 'Ecuadorrr','avillacis@email.com', 'Óleo',            75000.00),  -- SUCIO pais con typo

-- ── Carolina Benalcázar: 3 variantes, ciudad inconsistente ──
('PB-200002', 'Carolina','Benalcázar', 2,
 'Ecuador',  'cbenalcazar@email.com', 'Fotografía',    28000.00),  -- CORRECTO

('PB 200002', 'carolina','benalcazar', 2,
 'ECUADOR',  'cbenalcazar@email.com', 'fotografia',    28000.00),  -- SUCIO pais mayúscula

('PB200002',  'CAROLINA','BENALCAZAR', 2,
 'ecuador',  'CBENALCAZAR@EMAIL.COM', 'FOTOGRAFIA',    28000.00),  -- SUCIO pais minúscula

-- ── James Crawford: 3 variantes, pais inconsistente ──
('PC-300003', 'James',   'Crawford',  1,
 'USA',      'jcrawford@art.com', 'Escultura, Arte Moderno', 120000.00), -- CORRECTO

('PC-300003B','james',   'crawford',  1,
 'usa',      'jcrawford@art.com', 'escultura',              120000.00), -- SUCIO pais minúscula

('PC 300 003','JAMES',   'CRAWFORD',  1,
 'Estados Unidos', 'jcrawford@art.com', 'Arte Moderno',     120000.00), -- SUCIO pais diferente nombre

-- ── Isabelle Fontaine: 3 variantes ──
('PD-400004', 'Isabelle','Fontaine',  2,
 'Francia',  'ifontaine@email.com', 'Impresionismo',  35000.00),   -- CORRECTO

('PD- 400004','Isabelle ','Fontaine ',2,
 'FRANCIA',  'ifontaine@email.com', 'impresionismo',  35000.00),   -- SUCIO guión+espacio, pais mayúscula

('PD400004',  'ISABELLE','FONTAINE',  2,
 'france',   'IFONTAINE@EMAIL.COM', 'IMPRESIONISMO',  35000.00),   -- SUCIO pais en inglés minúscula

-- ── Clientes únicos limpios ──
('PE-500005', 'Rodrigo',   'Andrade',       3, 'Ecuador',  'randrade@email.com',  'Arte Contemporáneo', 22000.00),
('PF-600006', 'Sofía',     'Ramírez',       3, 'Ecuador',  'sramirez@email.com',  'Acuarela, Grabado',  18000.00),
('PG-700007', 'Carlos',    'Mendoza',       4, 'Ecuador',  'cmendoza@email.com',  'Pintura Clásica',     9000.00),
('PH-800008', 'Museo Arte','Contemporáneo', 1, 'Ecuador',  'info@museoarte.ec',   'Todas',             250000.00),
('PI-900009', 'Valentina', 'Mora',          2, 'Colombia', 'vmora@email.com',     'Arte Abstracto',     88000.00),
('PJ-100010', 'Felipe',    'Guzmán',        3, 'Ecuador',  'fguzman@email.com',   'Fotografía',         31000.00),
('PK-110011', 'Elena',     'Vargas',        4, 'Ecuador',  'evargas@email.com',   'Acuarela',            7500.00),
('PL-120012', 'Hans',      'Mueller',       1, 'Alemania', 'hmueller@email.com',  'Escultura, Bronce', 145000.00),
('PM-130013', 'Marie',     'Dubois',        2, 'Francia',  'mdubois@email.com',   'Impresionismo',      42000.00);
