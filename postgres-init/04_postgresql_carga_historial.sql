-- ============================================================
--  PRISMA ART GALLERY
--  04_postgresql_carga_historial.sql
--  Generación de Metas (144 filas) y Feedback (~1440 encuestas)
--  3 años: 2022, 2023, 2024
-- ============================================================

-- ── METAS COMERCIALES: 4 sedes x 12 meses x 3 años = 144 filas ──
DO $$
DECLARE
    s        INT;
    v_sede   INT;
    v_year   INT;
    v_month  INT;
    v_base   NUMERIC;
    v_factor NUMERIC;
    sedes    INT[]    := ARRAY[1,2,7,10];
    bases    NUMERIC[] := ARRAY[42000,28000,36000,20000];
BEGIN
    FOR s IN 1..4 LOOP
        v_sede := sedes[s];
        v_base := bases[s];
        FOR v_year IN 2022..2024 LOOP
            FOR v_month IN 1..12 LOOP
                v_factor := CASE v_month
                    WHEN 3  THEN 1.25 WHEN 6  THEN 1.18
                    WHEN 9  THEN 1.20 WHEN 12 THEN 1.35
                    WHEN 2  THEN 1.05 WHEN 5  THEN 1.08
                    WHEN 8  THEN 1.10 WHEN 11 THEN 1.12
                    ELSE 0.92
                END;
                v_factor := v_factor * CASE v_year
                    WHEN 2022 THEN 1.00
                    WHEN 2023 THEN 1.18
                    WHEN 2024 THEN 1.40
                END;
                INSERT INTO Metas_Comerciales_Sede
                    (id_sede, anio, mes, meta_ventas_usd, meta_obras_mes, meta_asistentes)
                VALUES (v_sede, v_year, v_month,
                        ROUND(v_base * v_factor, 2),
                        ROUND(v_base * v_factor / 3500),
                        ROUND(v_base * v_factor / 55));
            END LOOP;
        END LOOP;
    END LOOP;
END $$;


-- ── FEEDBACK: 12 exposiciones x 120 encuestas = 1440 filas ──
-- 20% con calificaciones fuera de rango (ERROR CALIDAD)
DO $$
DECLARE
    v_expo  INT;
    v_sede  INT;
    v_base  DATE;
    v_fecha DATE;
    v_calif SMALLINT;
    v_nps   SMALLINT;
    v_canal VARCHAR(30);
    v_com   TEXT;
    i       INT;
    comentarios TEXT[] := ARRAY[
        'Excelente exposición, muy bien curada',
        'Me encantaron las obras presentadas',
        'Buena selección de artistas locales',
        'El espacio es muy cómodo y bien iluminado',
        'Las obras son de muy buena calidad',
        'Interesante propuesta artística',
        'Regular, esperaba más variedad',
        'Buena experiencia en general',
        'Las piezas son impresionantes',
        'Volvería sin dudarlo',
        'Precios de obras muy elevados',
        'Excelente atención del personal',
        'Poco estacionamiento disponible',
        'La muestra fue muy inspiradora',
        'Me gustaría ver más artistas internacionales'
    ];
    canales   TEXT[] := ARRAY['Presencial','Digital','Email','Presencial','Digital'];
    sedes_expo INT[] := ARRAY[1,2,3,4,1,2,3,4,1,2,1,3];
BEGIN
    FOR v_expo IN 1..12 LOOP
        v_sede := sedes_expo[v_expo];
        v_base := CASE v_expo
            WHEN 1  THEN '2022-01-10'::DATE  WHEN 2  THEN '2022-04-01'::DATE
            WHEN 3  THEN '2022-07-15'::DATE  WHEN 4  THEN '2022-10-01'::DATE
            WHEN 5  THEN '2023-01-15'::DATE  WHEN 6  THEN '2023-04-10'::DATE
            WHEN 7  THEN '2023-07-01'::DATE  WHEN 8  THEN '2023-10-01'::DATE
            WHEN 9  THEN '2024-01-20'::DATE  WHEN 10 THEN '2024-04-05'::DATE
            WHEN 11 THEN '2024-08-01'::DATE  ELSE    '2024-11-01'::DATE
        END;
        FOR i IN 1..120 LOOP
            v_fecha := v_base + (i % 60);
            v_canal := canales[1 + (i % 5)];
            -- 20% datos sucios fuera de rango
            IF i % 5 = 0 THEN
                v_calif := CASE (i % 4) WHEN 0 THEN 0 WHEN 1 THEN 6 WHEN 2 THEN 8 ELSE -1 END;
                v_nps   := CASE (i % 3) WHEN 0 THEN -5 WHEN 1 THEN 11 ELSE 15 END;
                v_com   := 'ERROR – calificación fuera de rango: ' || v_calif;
            ELSE
                v_calif := CASE (i % 10)
                    WHEN 0 THEN 5 WHEN 1 THEN 5 WHEN 2 THEN 5
                    WHEN 3 THEN 4 WHEN 4 THEN 4 WHEN 5 THEN 4
                    WHEN 6 THEN 3 WHEN 7 THEN 3 WHEN 8 THEN 2 ELSE 1
                END;
                v_nps := 6 + (i % 5);
                v_com := comentarios[1 + (i % 15)];
            END IF;
            INSERT INTO Feedback_Eventos
                (id_exposicion, id_sede, fecha_encuesta, calificacion, nps_score, comentario, canal_respuesta)
            VALUES (v_expo, v_sede, v_fecha, v_calif, v_nps, v_com, v_canal);
        END LOOP;
    END LOOP;
END $$;
