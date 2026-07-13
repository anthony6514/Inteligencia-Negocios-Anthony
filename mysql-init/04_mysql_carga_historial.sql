-- ============================================================
--  RAPIDEX COURIER
--  04_mysql_carga_historial.sql
--  Generación de ~2,500 envíos en 3 años (2022-2024)
-- ============================================================
USE rapidex_operaciones;

DELIMITER $$

DROP PROCEDURE IF EXISTS generar_envios_historicos$$

CREATE PROCEDURE generar_envios_historicos()
BEGIN
    DECLARE contador INT DEFAULT 1;
    DECLARE anio INT;
    DECLARE mes INT;
    DECLARE dia INT;
    DECLARE hora INT;
    DECLARE minuto INT;
    
    DECLARE tipo_srv INT;
    DECLARE chofer INT;
    DECLARE vehiculo INT;
    DECLARE ruta INT;
    DECLARE peso DECIMAL(6,2);
    DECLARE precio DECIMAL(8,2);
    DECLARE estado VARCHAR(20);
    DECLARE fecha_reg DATETIME;
    DECLARE fecha_desp DATETIME;
    DECLARE fecha_ent DATETIME;
    
    DECLARE total_registros INT DEFAULT 2500;
    
    -- Limpiar tabla antes de cargar
    DELETE FROM Incidencias;
    DELETE FROM Guias_Envio;
    
    WHILE contador <= total_registros DO
        
        -- Distribuir en 3 años: 2022, 2023, 2024
        SET anio = 2022 + FLOOR(RAND() * 3);
        SET mes = 1 + FLOOR(RAND() * 12);
        SET dia = 1 + FLOOR(RAND() * 28);
        SET hora = 7 + FLOOR(RAND() * 12); -- Horario 7am-7pm
        SET minuto = FLOOR(RAND() * 60);
        
        SET fecha_reg = CONCAT(anio, '-', LPAD(mes,2,'0'), '-', LPAD(dia,2,'0'), ' ',
                               LPAD(hora,2,'0'), ':', LPAD(minuto,2,'0'), ':00');
        
        -- Asignar tipo de servicio (1-5)
        SET tipo_srv = 1 + FLOOR(RAND() * 5);
        
        -- Asignar chofer (algunos duplicados: 1,2,3 son el mismo; 4,5 son el mismo; 6,7,8 son el mismo)
        SET chofer = 1 + FLOOR(RAND() * 13);
        
        -- Asignar vehículo (1-10)
        SET vehiculo = 1 + FLOOR(RAND() * 10);
        
        -- Asignar ruta (1-13, varias duplicadas intencionalmente)
        SET ruta = 1 + FLOOR(RAND() * 13);
        
        -- Peso aleatorio según tipo de servicio
        IF tipo_srv = 1 THEN
            SET peso = 0.5 + (RAND() * 9.5); -- Express: 0.5-10 kg
        ELSEIF tipo_srv = 2 THEN
            SET peso = 1.0 + (RAND() * 24.0); -- Standard: 1-25 kg
        ELSEIF tipo_srv = 3 THEN
            SET peso = 5.0 + (RAND() * 45.0); -- Económico: 5-50 kg
        ELSEIF tipo_srv = 4 THEN
            SET peso = 0.1 + (RAND() * 1.9); -- Documentos: 0.1-2 kg
        ELSE
            SET peso = 50.0 + (RAND() * 150.0); -- Carga pesada: 50-200 kg
        END IF;
        
        -- Precio base según servicio
        SET precio = (SELECT precio_base FROM Tipos_Servicio WHERE id_tipo_servicio = tipo_srv);
        
        -- Ajustar precio por peso
        SET precio = precio + (peso * 0.15);
        
        -- ERROR INTENCIONAL: 5% de envíos con precio 0 (promociones/bonos)
        IF RAND() < 0.05 THEN
            SET precio = 0.00;
        END IF;
        
        -- Estado del envío (80% entregados, 15% en tránsito, 5% otros)
        SET estado = CASE 
            WHEN RAND() < 0.80 THEN 'Entregado'
            WHEN RAND() < 0.95 THEN 'En Transito'
            WHEN RAND() < 0.98 THEN 'Devuelto'
            ELSE 'Cancelado'
        END;
        
        -- Fechas de despacho y entrega
        IF estado = 'Entregado' THEN
            SET fecha_desp = DATE_ADD(fecha_reg, INTERVAL FLOOR(1 + RAND() * 3) HOUR);
            SET fecha_ent = DATE_ADD(fecha_desp, INTERVAL FLOOR(20 + RAND() * 100) HOUR);
        ELSEIF estado = 'En Transito' THEN
            SET fecha_desp = DATE_ADD(fecha_reg, INTERVAL FLOOR(1 + RAND() * 5) HOUR);
            SET fecha_ent = NULL;
        ELSE
            SET fecha_desp = NULL;
            SET fecha_ent = NULL;
        END IF;
        
        -- Insertar guía de envío
        INSERT INTO Guias_Envio (
            numero_guia, id_tipo_servicio, id_chofer, id_vehiculo, id_ruta,
            fecha_registro, fecha_despacho, fecha_entrega,
            direccion_origen, direccion_destino,
            peso_kg, precio_envio, estado_guia, observaciones
        ) VALUES (
            CONCAT('GE-', anio, '-', LPAD(contador, 6, '0')),
            tipo_srv,
            chofer,
            vehiculo,
            ruta,
            fecha_reg,
            fecha_desp,
            fecha_ent,
            CONCAT('Origen ', FLOOR(RAND() * 1000), ' Quito'),
            CONCAT('Destino ', FLOOR(RAND() * 1000), ' Quito'),
            ROUND(peso, 2),
            ROUND(precio, 2),
            estado,
            IF(precio = 0, 'Envío promocional - Precio $0', NULL)
        );
        
        -- Generar incidencias aleatorias (5% de probabilidad)
        IF RAND() < 0.05 AND estado IN ('Devuelto', 'En Transito') THEN
            INSERT INTO Incidencias (id_guia, fecha_incidencia, tipo_incidencia, descripcion)
            VALUES (
                LAST_INSERT_ID(),
                DATE_ADD(fecha_reg, INTERVAL FLOOR(5 + RAND() * 20) HOUR),
                CASE FLOOR(RAND() * 4)
                    WHEN 0 THEN 'Direccion Incorrecta'
                    WHEN 1 THEN 'Cliente Ausente'
                    WHEN 2 THEN 'Paquete Dañado'
                    ELSE 'Otros'
                END,
                'Incidencia registrada durante entrega'
            );
        END IF;
        
        SET contador = contador + 1;
    END WHILE;
    
    SELECT CONCAT('✓ Generados ', total_registros, ' envíos históricos (2022-2024)') AS Resultado;
    
END$$

DELIMITER ;

-- Ejecutar el procedimiento
CALL generar_envios_historicos();

-- Verificar resultados
SELECT 
    YEAR(fecha_registro) AS anio,
    COUNT(*) AS total_envios,
    SUM(CASE WHEN estado_guia = 'Entregado' THEN 1 ELSE 0 END) AS entregados,
    SUM(CASE WHEN precio_envio = 0 THEN 1 ELSE 0 END) AS envios_precio_cero,
    ROUND(SUM(precio_envio), 2) AS ingresos_totales
FROM Guias_Envio
GROUP BY YEAR(fecha_registro)
ORDER BY anio;
