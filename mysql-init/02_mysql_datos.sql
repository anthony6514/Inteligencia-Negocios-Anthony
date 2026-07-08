-- ============================================================
--  PRISMA ART GALLERY
--  02_mysql_datos.sql
--  Datos base: Técnicas, Artistas, Obras, Exposiciones
--  Incluye errores intencionales de calidad de datos
-- ============================================================
USE prisma_operaciones;

-- ── TÉCNICAS (con duplicados sucios para ETL) ──
INSERT INTO Tecnicas (nombre_tecnica, descripcion) VALUES
('Óleo sobre lienzo',    'Pintura al óleo sobre tela tensada'),   -- CORRECTO
('oleo',                 'oleo sin especificar soporte'),          -- SUCIO abreviado
('OLEO LONA',            'OLEO EN LONA'),                          -- SUCIO mayúsculas
('Acuarela',             'Pigmentos diluidos en agua'),            -- CORRECTO
('acuarela',             'acuarela sin normalizar'),               -- SUCIO minúscula
('ACUARELA',             'ACUARELA PURA'),                         -- SUCIO mayúscula
('Escultura en bronce',  'Fundición y moldeado en bronce'),        -- CORRECTO
('escultura bronce',     'bronce sin normalizar'),                 -- SUCIO abreviado
('Fotografía artística', 'Impresión fotográfica alta resolución'), -- CORRECTO
('fotografia artistica', 'foto art sin tildes'),                   -- SUCIO sin tildes
('Arte digital',         'Creación mediante medios digitales'),    -- CORRECTO
('arte Digital',         'digital art capitalización mixta'),      -- SUCIO mixto
('Grabado',              'Técnica de impresión artística'),        -- CORRECTO
('grabado',              'grabado sin normalizar'),                -- SUCIO
('Acrílico sobre tela',  'Pintura acrílica sobre lienzo'),         -- CORRECTO
('Acrilico',             'acrilico sin tilde'),                    -- SUCIO
('Acrilico sobre tela',  'variante sin tilde');                    -- SUCIO

-- ── ARTISTAS (mismo artista escrito de múltiples formas) ──
INSERT INTO Artistas (codigo_artista, nombres, apellidos, corriente, pais_origen, fecha_nac) VALUES
('ART-001', 'Oswaldo',    'Guayasamín',     'Expresionismo',      'Ecuador',   '1919-07-06'), -- CORRECTO
('ART-002', 'Guayasamín', 'Oswaldo',        'expresionismo',      'ecuador',   '1919-07-06'), -- SUCIO orden invertido
('ART-003', 'O.',         'Guayasamin',     'Expresionismo',      'Ecuador',   '1919-07-06'), -- SUCIO abreviado
('ART-004', 'Diego',      'Hernández',      'Arte Contemporáneo', 'Ecuador',   '1985-03-22'), -- CORRECTO
('ART-005', 'diego',      'hernandez',      'arte contemporaneo', 'ecuatoriano','1985-03-22'),-- SUCIO minúsculas
('ART-006', 'DIEGO',      'HERNANDEZ',      'ARTE CONTEMPORANEO', 'ECUADOR',   '1985-03-22'), -- SUCIO mayúsculas
('ART-007', 'Valentina',  'Torres Medina',  'Abstraccionismo',    'Colombia',  '1990-07-14'), -- CORRECTO
('ART-008', 'valentina',  'torres',         'abstraccionismo',    'colombia',  '1990-07-14'), -- SUCIO incompleto
('ART-009', 'VALENTINA',  'TORRES MEDINA',  'ABSTRACCIONISMO',    'COLOMBIA',  '1990-07-14'), -- SUCIO mayúsculas
('ART-010', 'Marco',      'Salazar',        'Realismo Mágico',    'Ecuador',   '1978-11-05'), -- CORRECTO
('ART-011', 'marco',      'salazar',        'realismo magico',    'ecuador',   '1978-11-05'), -- SUCIO
('ART-012', 'Sofía',      'Medina',         'Arte Urbano',        'Perú',      '1995-01-30'), -- CORRECTO
('ART-013', 'Sofia',      'Medina',         'Arte Urbano',        'Peru',      '1995-01-30'), -- SUCIO sin tilde
('ART-014', 'SOFIA',      'MEDINA',         'ARTE URBANO',        'PERU',      '1995-01-30'), -- SUCIO mayúsculas
('ART-015', 'Carolina',   'Vega',           'Fotografía',         'Ecuador',   '1988-11-02'),
('ART-016', 'Andrés',     'Páez',           'Escultura',          'Ecuador',   '1975-05-18'),
('ART-017', 'Mariela',    'Ríos',           'Grabado',            'Venezuela', '1992-09-25'),
('ART-018', 'Jorge',      'Castillo',       'Pintura Clásica',    'Ecuador',   '1980-02-14'),
('ART-019', 'Lucía',      'Bermúdez',       'Arte Digital',       'México',    '1993-06-11'),
('ART-020', 'Felipe',     'Andrade',        'Abstraccionismo',    'Ecuador',   '1983-08-30');

-- ── OBRAS DE ARTE (títulos informales, duplicados, sin código oficial) ──
INSERT INTO Obras_Arte (codigo_obra, titulo, id_artista, id_tecnica, anio_creacion, dimensiones, precio_base, estado_obra) VALUES
('OBR-2022-001','Huacayñán - El Camino del Llanto', 4, 1,2021,'120x90 cm',  15000.00,'Vendida'),
('OBR-2022-002','Fragmentos de Luz',                 7, 4,2021,'80x60 cm',    4800.00,'Vendida'),
('OBR-2022-003','Tiempo Suspendido',                10, 1,2021,'150x120 cm',  7200.00,'Vendida'),
('OBR-2022-004','Esencia Urbana I',                 12, 1,2021,'100x100 cm',  5100.00,'Vendida'),
('OBR-2022-005','Raíces Andinas',                   10, 7,2021,'45x35x20 cm',11000.00,'Vendida'),
('OBR-2022-006','Visión Nocturna',                  15, 1,2021,'90x70 cm',    4800.00,'Vendida'),
('OBR-2022-007','Luz de Medianoche',                16, 4,2021,'110x85 cm',   6200.00,'Vendida'),
('OBR-2022-008','El Último Horizonte',              17, 7,2021,'60x40x15 cm', 9100.00,'Vendida'),
('OBR-2022-009','Memoria Colectiva',                18, 1,2022,'130x100 cm',  5900.00,'Vendida'),
('OBR-2022-010','Jardín Eterno',                     7, 4,2022,'75x55 cm',    3800.00,'Vendida'),
-- TÍTULOS SUCIOS
('OBR-2022-011','Cuadro azul grande',                4, 2,2022,NULL,          1200.00,'Disponible'), -- informal
('OBR-2022-012','obra sin nombre',                  10, 3,2022,NULL,             0.00,'Disponible'), -- genérico
('OBR-2022-013','sin titulo',                       12, 5,2022,NULL,             0.00,'Disponible'), -- genérico
('OBR-2022-014','Cuadro rojo mediano',               7, 6,2022,NULL,           980.00,'Disponible'), -- informal
('OBR-2022-015','pintura nueva',                    15, 2,2022,NULL,           750.00,'Disponible'), -- informal
-- Obras correctas
('OBR-2022-016','Dualidad',                         10,11,2022,'95x95 cm',    5100.00,'Vendida'),
('OBR-2022-017','Sin Fronteras',                    12,13,2022,'200x150 cm', 12500.00,'Vendida'),
('OBR-2022-018','Cosmos Interior',                  19,11,2022,'80x80 cm',    4700.00,'Vendida'),
('OBR-2022-019','Tierra Viva',                      15, 9,2022,'50x40 cm',    7800.00,'Vendida'),
('OBR-2022-020','Fuego Sagrado',                    16, 4,2022,'120x90 cm',   6500.00,'Vendida'),
('OBR-2023-001','Silencio Urbano',                  17,11,2023,'140x110 cm',  5300.00,'Vendida'),
('OBR-2023-002','El Despertar',                     20, 1,2023,'100x75 cm',   4600.00,'Vendida'),
('OBR-2023-003','Abstracción No.1',                  4,11,2023,'60x60 cm',    3200.00,'Vendida'),
('OBR-2023-004','Identidad Rota',                    7, 1,2023,'110x90 cm',   5700.00,'Vendida'),
('OBR-2023-005','El Camino de Regreso',             10, 4,2023,'90x70 cm',    4400.00,'Vendida'),
('OBR-2023-006','Naturaleza Muerta No.3',           12,15,2023,'85x65 cm',    6800.00,'Vendida'),
('OBR-2023-007','Reflejo del Alma',                 19, 1,2023,'100x100 cm',  5200.00,'Vendida'),
('OBR-2023-008','Arquitectura del Sueño',           15,11,2023,'160x120 cm',  8800.00,'Vendida'),
('OBR-2023-009','Origen',                           16, 7,2023,'55x45x20 cm',10200.00,'Vendida'),
('OBR-2023-010','Crónica Visual',                   17,13,2023,'120x95 cm',   4900.00,'Vendida'),
('OBR-2023-011','silencio urbano',                  17,12,2023,'140x110 cm',  5300.00,'Disponible'), -- SUCIO dup
('OBR-2023-012','IDENTIDAD ROTA',                    7, 2,2023,'110x90 cm',   5700.00,'Disponible'), -- SUCIO dup
('OBR-2024-001','Pasaje de Luz',                    20, 1,2024,'75x60 cm',    5600.00,'Vendida'),
('OBR-2024-002','Renacimiento',                      4, 4,2024,'130x100 cm',  6300.00,'Vendida'),
('OBR-2024-003','El Eco del Valle',                 12,15,2024,'95x75 cm',    5100.00,'Vendida'),
('OBR-2024-004','Tejido Ancestral',                 19, 1,2024,'70x70 cm',    4800.00,'Vendida'),
('OBR-2024-005','La Gran Migración',                15, 4,2024,'180x140 cm', 14500.00,'Vendida'),
('OBR-2024-006','Umbral',                           16,11,2024,'90x90 cm',    5900.00,'Vendida'),
('OBR-2024-007','Herencia',                         17, 7,2024,'65x50x18 cm', 8300.00,'Vendida'),
('OBR-2024-008','Nuevo Amanecer',                   20, 1,2024,'110x85 cm',   5400.00,'Vendida'),
('OBR-2024-009','Cronicas del Sur',                 18,13,2024,'130x100 cm',  6100.00,'Vendida'),
('OBR-2024-010','La Ultima Luz',                    10, 1,2024,'100x80 cm',   7200.00,'Vendida');

-- EXPOSICIONES (12 en total, 4 por año)
INSERT INTO Exposiciones (nombre_expo, id_sede, fecha_inicio, fecha_fin, tema_curaduria, estado_expo, aforo_maximo) VALUES
('Raíces del Ecuador 2022',       1,'2022-01-10','2022-03-15','Arte ancestral ecuatoriano',    'Finalizada',200),
('Luz y Sombra 2022',             2,'2022-04-01','2022-06-30','Contraste y claroscuro',        'Finalizada',150),
('Naturaleza Salvaje 2022',       3,'2022-07-15','2022-09-30','Arte y naturaleza',             'Finalizada',180),
('Visiones Contemporáneas 2022',  4,'2022-10-01','2022-12-15','Arte contemporáneo',           'Finalizada',220),
('Identidad Latinoamericana',     1,'2023-01-15','2023-03-31','Identidad y cultura',          'Finalizada',200),
('Geometría y Forma 2023',        2,'2023-04-10','2023-06-30','Arte geométrico abstracto',    'Finalizada',160),
('El Cuerpo y el Alma',           3,'2023-07-01','2023-09-15','Arte figurativo',              'Finalizada',175),
('Horizonte Digital 2023',        4,'2023-10-01','2023-12-20','Arte y tecnología digital',    'Finalizada',200),
('Nuevas Voces del Arte',         1,'2024-01-20','2024-03-31','Artistas emergentes',          'Finalizada',210),
('Abstracción Total 2024',        2,'2024-04-05','2024-06-30','Arte abstracto puro',          'Finalizada',155),
('Naturaleza Viva 2024',          1,'2024-08-01','2024-10-31','Arte naturalista',             'Finalizada',180),
('Identidad Digital 2024',        3,'2024-11-01','2024-12-31','Arte y tecnología',            'Finalizada',120);
