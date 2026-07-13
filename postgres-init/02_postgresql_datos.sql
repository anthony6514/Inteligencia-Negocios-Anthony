-- ============================================================
--  RAPIDEX COURIER
--  02_postgresql_datos.sql
--  Datos base con ERRORES INTENCIONALES
-- ============================================================

-- No necesitamos \c porque ya estamos en rapidex_gestion

-- ============================================================
-- ZONAS_COBERTURA (tabla maestra CORRECTA - pero no se usa)
-- ============================================================
INSERT INTO Zonas_Cobertura (codigo_zona, nombre_zona, ciudad, provincia) VALUES
('ZON-001', 'Norte de Quito',       'Quito', 'Pichincha'),
('ZON-002', 'Sur de Quito',         'Quito', 'Pichincha'),
('ZON-003', 'Valle de los Chillos', 'Quito', 'Pichincha'),
('ZON-004', 'Centro Quito',         'Quito', 'Pichincha'),
('ZON-005', 'Cumbayá',              'Quito', 'Pichincha'),
('ZON-006', 'Tumbaco',              'Quito', 'Pichincha');

-- ============================================================
-- AGENCIAS
-- ERROR: zona_asignada como texto libre (inconsistencias)
--        Norte de Quito / norte quito / NORTE QUITO
-- ============================================================
INSERT INTO Agencias (codigo_agencia, nombre_agencia, zona_asignada, direccion, telefono, fecha_apertura, estado) VALUES
-- Agencia Norte (4 variantes de zona)
('AG-001', 'RAPIDEX Norte Principal',   'Norte de Quito',    'Av. 6 de Diciembre N34-120',      '022456789', '2018-01-15', 'Activa'),
('AG-002', 'RAPIDEX Norte Secundaria',  'norte quito',       'Av. Eloy Alfaro y Los Shyris',    '022456790', '2019-06-10', 'Activa'),  -- SUCIO minúscula
('AG-003', 'RAPIDEX Norte Express',     'NORTE QUITO',       'Av. De los Shirys N45-200',       '022456791', '2020-03-20', 'Activa'),  -- SUCIO mayúscula
('AG-004', 'RAPIDEX Norte-Centro',      'Norte-Quito',       'Av. 10 de Agosto y Naciones',     '022456792', '2021-02-05', 'Activa'),  -- SUCIO con guión

-- Agencia Sur (3 variantes de zona)
('AG-005', 'RAPIDEX Sur Principal',     'Sur de Quito',      'Av. Maldonado y Av. Teniente Hugo Ortiz', '022567890', '2018-05-20', 'Activa'),
('AG-006', 'RAPIDEX Sur Quitumbe',      'sur quito',         'Terminal Quitumbe Local 45',      '022567891', '2020-08-10', 'Activa'),  -- SUCIO
('AG-007', 'RAPIDEX Sur Express',       'SUR DE QUITO',      'Av. Morán Valverde y Cutuglagua', '022567892', '2021-11-15', 'Activa'),  -- SUCIO

-- Agencias únicas
('AG-008', 'RAPIDEX Valle',             'Valle de los Chillos', 'Av. General Rumiñahui km 3',   '022678901', '2019-09-01', 'Activa'),
('AG-009', 'RAPIDEX Centro',            'Centro Quito',      'García Moreno y Sucre',           '022789012', '2018-03-10', 'Activa'),
('AG-010', 'RAPIDEX Cumbayá',           'Cumbayá',           'Av. Interoceánica km 12',         '022890123', '2020-07-18', 'Activa');

-- ============================================================
-- SEGMENTOS_CLIENTE
-- ============================================================
INSERT INTO Segmentos_Cliente (codigo_segmento, nombre_segmento, descripcion, descuento_porcentaje) VALUES
('SEG-001', 'Corporativo Premium', 'Empresas con más de 500 envíos/mes',   15.00),
('SEG-002', 'Corporativo Standard','Empresas con 100-500 envíos/mes',      10.00),
('SEG-003', 'PYME',                'Pequeñas empresas con hasta 100 envíos', 5.00),
('SEG-004', 'Gobierno',            'Instituciones públicas',                8.00);

-- ============================================================
-- CLIENTES_EMPRESARIALES
-- ERROR: RUC mal digitado (espacios, guiones)
-- ============================================================
INSERT INTO Clientes_Empresariales (ruc, razon_social, nombre_comercial, id_segmento, email_contacto, telefono, direccion_facturacion, fecha_contrato, volumen_mensual_estimado) VALUES
-- Cliente 1 (3 variantes de RUC)
('1790123456001',   'TIENDA VIRTUAL SA',      'TiendaVirtual.ec',  1, 'logistica@tiendavirtual.ec', '0987654321', 'Av. Amazonas N24-120', '2020-01-15', 800),  -- CORRECTO
('1790123456001',   'tienda virtual sa',      'tiendavirtual.ec',  1, 'logistica@tiendavirtual.ec', '0987654321', 'Av. Amazonas N24-120', '2020-01-15', 800),  -- SUCIO minúscula
('179012345600 1',  'TIENDA VIRTUAL S.A.',    'TiendaVirtual',     1, 'LOGISTICA@TIENDAVIRTUAL.EC', '098-765-4321','Av. Amazonas N24-120','2020-01-15', 800),  -- SUCIO espacio en RUC

-- Cliente 2 (2 variantes)
('1792345678001',   'IMPORT EXPORT CIA LTDA', 'ImportExport',      2, 'ventas@importexport.com',    '0998765432', 'Av. 6 de Diciembre N35-80', '2019-06-20', 350),  -- CORRECTO
('1792345678001',   'import export cia ltda', 'importexport',      2, 'ventas@importexport.com',    '0998765432', 'Av. 6 de Diciembre N35-80', '2019-06-20', 350),  -- SUCIO

-- Clientes únicos
('1793456789001', 'FARMACEUTICA DEL NORTE SA',   'FarmaNorte',        1, 'compras@farmanorte.ec',   '0976543210', 'Av. Eloy Alfaro y Portete',     '2018-03-10', 650),
('1794567890001', 'RESTAURANTE SABOR ANDINO',    'Sabor Andino',      3, 'admin@saborandino.com',   '0965432109', 'Av. Shyris N34-155',            '2021-02-18', 80),
('1795678901001', 'ELECTRÓNICA MODERNA CIA',     'ElectroModerna',    2, 'logistica@electromoderna.ec','0954321098','Av. Naciones Unidas E8-22',  '2020-09-05', 420),
('1796789012001', 'MUEBLES Y DECORACIÓN SA',     'MueblesyDeco',      3, 'ventas@mueblesydeco.com', '0943210987', 'Av. 10 de Agosto N18-45',       '2021-11-12', 95),
('1797890123001', 'HOSPITAL METROPOLITANO',      'Hospital Metro',    4, 'suministros@hospitalmetro.ec','0932109876','Av. Mariana de Jesús E7-120','2019-05-22', 280),
('1798901234001', 'UNIVERSIDAD TECNOLÓGICA',     'UniTec',            4, 'compras@unitec.edu.ec',   '0921098765', 'Av. Occidental N45-200',        '2020-08-30', 150);

-- ============================================================
-- TARIFAS_ZONA
-- ERROR: zona_destino como texto libre (inconsistencias)
-- ============================================================
INSERT INTO Tarifas_Zona (zona_destino, tipo_servicio, tarifa_base, tarifa_kg_adicional, tiempo_entrega_horas) VALUES
-- Norte de Quito (múltiples variantes)
('Norte de Quito',      'Express 24h',    5.50, 0.80, 24),
('norte quito',         'Standard 48h',   3.50, 0.50, 48),  -- SUCIO
('NORTE QUITO',         'Económico 72h',  2.00, 0.30, 72),  -- SUCIO

-- Sur de Quito
('Sur de Quito',        'Express 24h',    6.00, 0.85, 24),
('sur quito',           'Standard 48h',   4.00, 0.55, 48),  -- SUCIO

-- Valle
('Valle de los Chillos','Express 24h',    7.50, 1.00, 30),
('valle chillos',       'Standard 48h',   5.00, 0.70, 54),  -- SUCIO abreviado

-- Centro y Cumbayá
('Centro Quito',        'Express 24h',    4.50, 0.70, 18),
('Cumbayá',             'Express 24h',    6.50, 0.90, 28);

-- ============================================================
-- METAS_AGENCIA (36 metas: 10 agencias × 12 meses × 3 años NO, simplificado)
-- Generar solo para 2024
-- ============================================================
DO $$
DECLARE
    ag_id INT;
    m INT;
BEGIN
    FOR ag_id IN 1..10 LOOP
        FOR m IN 1..12 LOOP
            INSERT INTO Metas_Agencia (id_agencia, anio, mes, meta_envios, meta_ingresos, envios_reales, ingresos_reales)
            VALUES (
                ag_id,
                2024,
                m,
                80 + FLOOR(RANDOM() * 120),  -- Meta: 80-200 envíos/mes
                8000 + FLOOR(RANDOM() * 12000),  -- Meta: $8K-$20K/mes
                0,
                0.00
            );
        END LOOP;
    END LOOP;
END $$;

-- ============================================================
-- MANTENIMIENTO_VEHICULOS (algunos registros de ejemplo)
-- ============================================================
INSERT INTO Mantenimiento_Vehiculos (placa_vehiculo, fecha_mantenimiento, tipo_mantenimiento, kilometraje, costo, mecanico, observaciones) VALUES
('PBX-1234', '2024-01-15', 'Cambio de aceite',         15000, 45.00, 'Taller Norte',      'Mantenimiento preventivo'),
('PCR-5678', '2024-02-20', 'Revisión general',         48000, 280.00,'Chevrolet Oficial', 'Cambio filtros y frenos'),
('PCT-9012', '2024-03-10', 'Reparación suspensión',    92000, 520.00,'Taller Mazda',      'Reemplazo amortiguadores'),
('PBX-1235', '2024-04-05', 'Cambio llantas',           22000, 180.00,'Taller Norte',      'Llantas desgastadas'),
('PCR-5679', '2024-05-12', 'Mantenimiento 50,000 km',  50000, 350.00,'Chevrolet Oficial', 'Mantenimiento programado');

