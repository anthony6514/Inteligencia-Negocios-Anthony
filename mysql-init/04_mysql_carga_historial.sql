-- ============================================================
--  PRISMA ART GALLERY
--  04_mysql_carga_historial.sql
--  Generación de historial de ventas 2022-2024 (~2500 registros)
-- ============================================================
USE prisma_operaciones;

DELIMITER $$
DROP PROCEDURE IF EXISTS generar_ventas$$
CREATE PROCEDURE generar_ventas()
BEGIN
    DECLARE v_year      INT;
    DECLARE v_month     INT;
    DECLARE v_day       INT;
    DECLARE v_seq       INT DEFAULT 0;
    DECLARE v_contrato  VARCHAR(25);
    DECLARE v_fecha     DATETIME;
    DECLARE v_colec     INT;
    DECLARE v_expo      INT;
    DECLARE v_pago      VARCHAR(40);
    DECLARE v_estado    VARCHAR(20);
    DECLARE v_obra      INT;
    DECLARE v_precio    DECIMAL(12,2);
    DECLARE v_precio2   DECIMAL(12,2);
    DECLARE v_comision  DECIMAL(5,2);
    DECLARE v_seguro    DECIMAL(10,2);
    DECLARE v_nota      VARCHAR(250);
    DECLARE v_mes_ventas INT;
    DECLARE i           INT;

    SET v_year = 2022;
    WHILE v_year <= 2024 DO
        SET v_month = 1;
        WHILE v_month <= 12 DO

            -- Temporada alta: mar, jun, sep, dic
            IF v_month IN (3,6,9,12)     THEN SET v_mes_ventas = 22;
            ELSEIF v_month IN (2,5,8,11) THEN SET v_mes_ventas = 16;
            ELSE                              SET v_mes_ventas = 11;
            END IF;

            -- Crecimiento anual: +22% en 2023, +48% en 2024
            IF v_year = 2023      THEN SET v_mes_ventas = ROUND(v_mes_ventas * 1.22);
            ELSEIF v_year = 2024  THEN SET v_mes_ventas = ROUND(v_mes_ventas * 1.48);
            END IF;

            SET i = 1;
            WHILE i <= v_mes_ventas DO
                SET v_seq      = v_seq + 1;
                SET v_day      = 1 + MOD(v_seq * 7, 27);
                SET v_fecha    = STR_TO_DATE(
                    CONCAT(v_year,'-',LPAD(v_month,2,'0'),'-',LPAD(v_day,2,'0'),' ',
                           LPAD(8+MOD(v_seq,11),2,'0'),':',LPAD(MOD(v_seq*3,60),2,'0'),':00'),
                    '%Y-%m-%d %H:%i:%s');
                SET v_contrato = CONCAT('CONT-',v_year,'-',LPAD(v_seq,4,'0'));
                SET v_colec    = 1 + MOD(v_seq * 3, 15);

                -- Exposición según período
                SET v_expo = CASE
                    WHEN v_year=2022 AND v_month<=3  THEN 1
                    WHEN v_year=2022 AND v_month<=6  THEN 2
                    WHEN v_year=2022 AND v_month<=9  THEN 3
                    WHEN v_year=2022                 THEN 4
                    WHEN v_year=2023 AND v_month<=3  THEN 5
                    WHEN v_year=2023 AND v_month<=6  THEN 6
                    WHEN v_year=2023 AND v_month<=9  THEN 7
                    WHEN v_year=2023                 THEN 8
                    WHEN v_year=2024 AND v_month<=3  THEN 9
                    WHEN v_year=2024 AND v_month<=6  THEN 10
                    WHEN v_year=2024 AND v_month<=10 THEN 11
                    ELSE 12
                END;

                SET v_pago = ELT(1+MOD(v_seq,6),'Transferencia','Tarjeta','Efectivo','Cheque','Transferencia','Tarjeta');

                IF MOD(v_seq,50)=0     THEN SET v_estado='Anulado';
                ELSEIF MOD(v_seq,33)=0 THEN SET v_estado='Pendiente';
                ELSE                        SET v_estado='Pagado';
                END IF;

                INSERT INTO Ventas_Contratos
                    (numero_contrato, id_coleccionista, id_exposicion, fecha_venta, metodo_pago, estado_venta)
                VALUES (v_contrato, v_colec, v_expo, v_fecha, v_pago, v_estado);

                -- Detalle: obra principal
                SET v_obra     = 1 + MOD(v_seq * 11, 30);
                SET v_precio   = (SELECT precio_base FROM Obras_Arte WHERE id_obra = v_obra);
                SET v_comision = 15 + MOD(v_seq, 11);
                SET v_seguro   = ROUND(v_precio * 0.02, 2);

                -- ~5% precio cero = obras donadas (ruido analítico)
                IF MOD(v_seq,20)=0 THEN
                    SET v_precio   = 0.00;
                    SET v_comision = 0.00;
                    SET v_seguro   = 0.00;
                    SET v_nota     = 'Obra donada – precio cero distorsiona promedio';
                ELSE
                    SET v_precio = ROUND(v_precio * (0.85 + MOD(v_seq*7,30)/100.0), 2);
                    SET v_nota   = 'Venta regular';
                END IF;

                INSERT INTO Detalle_Ventas
                    (id_venta, id_obra, precio_galeria, comision_artista, costo_seguro, notas)
                VALUES (LAST_INSERT_ID(), v_obra, v_precio, v_comision, v_seguro, v_nota);

                -- Segunda obra en 30% de contratos
                IF MOD(v_seq,3)=0 THEN
                    SET v_obra    = 1 + MOD(v_seq*13, 30);
                    SET v_precio2 = (SELECT precio_base FROM Obras_Arte WHERE id_obra = v_obra);
                    SET v_precio2 = ROUND(v_precio2*(0.88+MOD(v_seq*5,20)/100.0),2);
                    INSERT INTO Detalle_Ventas
                        (id_venta, id_obra, precio_galeria, comision_artista, costo_seguro, notas)
                    VALUES ((SELECT MAX(id_venta) FROM Ventas_Contratos),
                            v_obra, v_precio2, v_comision, ROUND(v_precio2*0.02,2), '2da obra en contrato');
                END IF;

                SET i = i + 1;
            END WHILE;
        SET v_month = v_month + 1;
        END WHILE;
    SET v_year = v_year + 1;
    END WHILE;
END$$
DELIMITER ;

CALL generar_ventas();
DROP PROCEDURE IF EXISTS generar_ventas;
