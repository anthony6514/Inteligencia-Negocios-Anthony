-- ============================================================
--  RAPIDEX COURIER
--  04_postgresql_carga_historial.sql
--  Generación de evaluaciones de servicio (NPS)
-- ============================================================

-- No necesitamos \c porque ya estamos en rapidex_gestion

-- Generar ~1,500 evaluaciones distribuidas en 3 años
DO $$
DECLARE
    contador INT := 1;
    total_evaluaciones INT := 1500;
    anio INT;
    mes INT;
    dia INT;
    num_guia VARCHAR(25);
    calif INT;
    fecha_eval DATE;
BEGIN
    -- Limpiar tabla
    DELETE FROM Evaluaciones_Servicio;
    
    WHILE contador <= total_evaluaciones LOOP
        
        -- Distribuir en 3 años: 2022, 2023, 2024
        anio := 2022 + FLOOR(RANDOM() * 3);
        mes := 1 + FLOOR(RANDOM() * 12);
        dia := 1 + FLOOR(RANDOM() * 28);
        
        fecha_eval := TO_DATE(anio || '-' || LPAD(mes::TEXT, 2, '0') || '-' || LPAD(dia::TEXT, 2, '0'), 'YYYY-MM-DD');
        
        -- Generar número de guía ficticio
        num_guia := 'GE-' || anio || '-' || LPAD(contador::TEXT, 6, '0');
        
        -- Calificación: 70% válida (1-5), 30% con errores
        IF RANDOM() < 0.70 THEN
            -- Calificación válida 1-5 (con sesgo hacia 4-5)
            IF RANDOM() < 0.60 THEN
                calif := 4 + FLOOR(RANDOM() * 2);  -- 4 o 5 (60%)
            ELSE
                calif := 1 + FLOOR(RANDOM() * 4);  -- 1, 2, 3 o 4 (40%)
            END IF;
        ELSE
            -- ERROR INTENCIONAL: calificaciones fuera de rango
            CASE FLOOR(RANDOM() * 5)
                WHEN 0 THEN calif := 0;   -- Error: 0
                WHEN 1 THEN calif := -1;  -- Error: negativo
                WHEN 2 THEN calif := 6;   -- Error: 6
                WHEN 3 THEN calif := 8;   -- Error: 8
                ELSE calif := 10;         -- Error: 10
            END CASE;
        END IF;
        
        -- Insertar evaluación
        INSERT INTO Evaluaciones_Servicio (numero_guia, fecha_evaluacion, calificacion, comentario, canal_respuesta)
        VALUES (
            num_guia,
            fecha_eval,
            calif,
            CASE 
                WHEN calif >= 4 AND calif <= 5 THEN 'Excelente servicio'
                WHEN calif = 3 THEN 'Servicio aceptable'
                WHEN calif >= 1 AND calif <= 2 THEN 'Entrega tardía'
                WHEN calif = 0 THEN 'ERROR - calificación fuera de rango: 0'
                WHEN calif = -1 THEN 'ERROR - calificación fuera de rango: -1'
                WHEN calif = 6 THEN 'ERROR - calificación fuera de rango: 6'
                WHEN calif = 8 THEN 'ERROR - calificación fuera de rango: 8'
                ELSE 'ERROR - calificación fuera de rango: 10'
            END,
            CASE FLOOR(RANDOM() * 3)
                WHEN 0 THEN 'Digital'
                WHEN 1 THEN 'Email'
                ELSE 'Presencial'
            END
        );
        
        contador := contador + 1;
    END LOOP;
    
    RAISE NOTICE '✓ Generadas % evaluaciones de servicio (2022-2024)', total_evaluaciones;
    
END $$;

-- Verificar resultados
SELECT 
    EXTRACT(YEAR FROM fecha_evaluacion) AS anio,
    COUNT(*) AS total_evaluaciones,
    COUNT(*) FILTER (WHERE calificacion BETWEEN 1 AND 5) AS evaluaciones_validas,
    COUNT(*) FILTER (WHERE calificacion NOT BETWEEN 1 AND 5) AS evaluaciones_invalidas,
    ROUND(AVG(calificacion)::NUMERIC, 2) AS promedio_CON_errores,
    ROUND(AVG(calificacion) FILTER (WHERE calificacion BETWEEN 1 AND 5)::NUMERIC, 2) AS promedio_LIMPIO
FROM Evaluaciones_Servicio
GROUP BY EXTRACT(YEAR FROM fecha_evaluacion)
ORDER BY anio;
