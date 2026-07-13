#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script para generar documentación Excel del proyecto RAPIDEX COURIER
"""

from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side
from openpyxl.utils import get_column_letter

def crear_excel_rapidex():
    wb = Workbook()
    
    # ========================================
    # HOJA 1: INFORMACIÓN DEL PROYECTO
    # ========================================
    ws1 = wb.active
    ws1.title = "Info Proyecto"
    
    # Estilos
    header_fill = PatternFill(start_color="1F4E78", end_color="1F4E78", fill_type="solid")
    header_font = Font(color="FFFFFF", bold=True, size=12)
    section_fill = PatternFill(start_color="D9E1F2", end_color="D9E1F2", fill_type="solid")
    section_font = Font(bold=True, size=11)
    
    # Título principal
    ws1['A1'] = "RAPIDEX COURIER - Proyecto de Inteligencia de Negocios"
    ws1['A1'].font = Font(bold=True, size=16, color="1F4E78")
    ws1['A1'].alignment = Alignment(horizontal='left', vertical='center')
    
    # Información general
    data_info = [
        ["", "", "", ""],
        ["INFORMACIÓN GENERAL", "", "", ""],
        ["Empresa:", "RAPIDEX COURIER", "", ""],
        ["Giro:", "Servicios de mensajería y courier", "", ""],
        ["Estudiante:", "Anthony", "", ""],
        ["Actividad:", "Actividad-Contacto-Docente", "", ""],
        ["Fecha:", "2024", "", ""],
        ["", "", "", ""],
        ["BASES DE DATOS", "", "", ""],
        ["MySQL 8.4:", "rapidex_operaciones (OLTP)", "Puerto 3306", ""],
        ["PostgreSQL 16:", "rapidex_gestion (Gestión)", "Puerto 5432", ""],
        ["Mailpit:", "Servidor email de pruebas", "Puerto 8025", ""],
        ["", "", "", ""],
        ["CREDENCIALES", "", "", ""],
        ["MySQL Root:", "root / root123", "", ""],
        ["MySQL User:", "rapidex_user / rapidex123", "", ""],
        ["PostgreSQL:", "rapidex_admin / admin123", "", ""],
        ["", "", "", ""],
        ["COMANDOS DOCKER", "", "", ""],
        ["Iniciar:", "docker-compose up -d", "", ""],
        ["Detener:", "docker-compose down", "", ""],
        ["Ver logs:", "docker-compose logs -f", "", ""],
        ["Reiniciar datos:", "docker-compose down -v && docker-compose up -d", "", ""],
    ]
    
    for row_idx, row_data in enumerate(data_info, start=1):
        for col_idx, value in enumerate(row_data, start=1):
            cell = ws1.cell(row=row_idx, column=col_idx)
            cell.value = value
            if row_idx in [2, 9, 14, 19] and col_idx == 1:
                cell.fill = section_fill
                cell.font = section_font
    
    # Ajustar anchos
    ws1.column_dimensions['A'].width = 25
    ws1.column_dimensions['B'].width = 40
    ws1.column_dimensions['C'].width = 25
    ws1.column_dimensions['D'].width = 15
    
    # ========================================
    # HOJA 2: TABLAS MYSQL
    # ========================================
    ws2 = wb.create_sheet("Tablas MySQL")
    
    ws2.merge_cells('A1:E1')
    ws2['A1'] = "MYSQL - rapidex_operaciones (Sistema OLTP)"
    ws2['A1'].font = Font(bold=True, size=14, color="1F4E78")
    ws2['A1'].alignment = Alignment(horizontal='center')
    
    # Headers
    headers_mysql = ["Tabla", "Descripción", "Registros Aprox.", "Errores Intencionales", "Propósito"]
    for col_idx, header in enumerate(headers_mysql, start=1):
        cell = ws2.cell(row=3, column=col_idx)
        cell.value = header
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal='center', vertical='center')
    
    tablas_mysql = [
        ["Tipos_Servicio", "Catálogo de servicios", "5", "Ninguno", "Tabla maestra"],
        ["Choferes", "Conductores", "13", "DUPLICADOS: Mismo chofer con diferentes nombres/cédulas (Carlos Mendoza x3, María Fernández x2, Luis Torres x3)", "Datos sucios para limpieza"],
        ["Vehiculos", "Flota de vehículos", "10", "Ninguno", "Tabla maestra"],
        ["Rutas", "Rutas de entrega", "13", "INCONSISTENCIAS: Misma zona con diferentes escrituras (Norte de Quito, norte quito, NORTE QUITO, Norte-Quito)", "Datos sucios para limpieza"],
        ["Guias_Envio", "Envíos realizados", "~2,500", "PRECIO CERO: 5% de envíos con precio $0 (promocionales) que distorsionan análisis", "Transaccional - Historia 3 años"],
        ["Incidencias", "Problemas en entregas", "~125", "Ninguno", "Seguimiento de problemas"],
    ]
    
    for row_idx, row_data in enumerate(tablas_mysql, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            cell = ws2.cell(row=row_idx, column=col_idx)
            cell.value = value
            if "DUPLICADOS" in str(value) or "INCONSISTENCIAS" in str(value) or "PRECIO CERO" in str(value):
                cell.fill = PatternFill(start_color="FFC7CE", end_color="FFC7CE", fill_type="solid")
                cell.font = Font(color="9C0006")
    
    ws2.column_dimensions['A'].width = 20
    ws2.column_dimensions['B'].width = 25
    ws2.column_dimensions['C'].width = 15
    ws2.column_dimensions['D'].width = 60
    ws2.column_dimensions['E'].width = 25
    
    # ========================================
    # HOJA 3: TABLAS POSTGRESQL
    # ========================================
    ws3 = wb.create_sheet("Tablas PostgreSQL")
    
    ws3.merge_cells('A1:E1')
    ws3['A1'] = "POSTGRESQL - rapidex_gestion (Sistema de Gestión)"
    ws3['A1'].font = Font(bold=True, size=14, color="1F4E78")
    ws3['A1'].alignment = Alignment(horizontal='center')
    
    # Headers
    for col_idx, header in enumerate(headers_mysql, start=1):
        cell = ws3.cell(row=3, column=col_idx)
        cell.value = header
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal='center', vertical='center')
    
    tablas_postgres = [
        ["Zonas_Cobertura", "Zonas geográficas", "6", "VIOLACIÓN 3FN: Tabla maestra CORRECTA pero NO referenciada por Agencias ni Tarifas (usan texto libre)", "Tabla maestra no utilizada"],
        ["Agencias", "Puntos de atención", "10", "TEXTO LIBRE: zona_asignada debería ser FK a Zonas_Cobertura pero usa texto libre", "Datos sucios para limpieza"],
        ["Segmentos_Cliente", "Tipos de clientes", "4", "Ninguno", "Tabla maestra"],
        ["Clientes_Empresariales", "Empresas corporativas", "10", "RUC MAL DIGITADO: Espacios, guiones, mayúsculas/minúsculas inconsistentes", "Datos sucios para limpieza"],
        ["Tarifas_Zona", "Precios por zona", "9", "TEXTO LIBRE: zona_destino debería ser FK a Zonas_Cobertura pero usa texto libre", "Datos sucios para limpieza"],
        ["Metas_Agencia", "Objetivos mensuales", "120", "Ninguno", "Seguimiento de KPIs"],
        ["Mantenimiento_Vehiculos", "Mantenimientos", "5", "Ninguno", "Control de flota"],
        ["Evaluaciones_Servicio", "Encuestas NPS", "~1,500", "CALIFICACIONES INVÁLIDAS: 30% fuera de rango (0, -1, 6, 8, 10) en vez de 1-5", "Datos sucios para limpieza"],
    ]
    
    for row_idx, row_data in enumerate(tablas_postgres, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            cell = ws3.cell(row=row_idx, column=col_idx)
            cell.value = value
            if any(x in str(value) for x in ["VIOLACIÓN", "TEXTO LIBRE", "RUC MAL", "CALIFICACIONES INVÁLIDAS"]):
                cell.fill = PatternFill(start_color="FFC7CE", end_color="FFC7CE", fill_type="solid")
                cell.font = Font(color="9C0006")
    
    ws3.column_dimensions['A'].width = 25
    ws3.column_dimensions['B'].width = 25
    ws3.column_dimensions['C'].width = 15
    ws3.column_dimensions['D'].width = 60
    ws3.column_dimensions['E'].width = 25
    
    # ========================================
    # HOJA 4: ERRORES DETALLADOS
    # ========================================
    ws4 = wb.create_sheet("Errores Detallados")
    
    ws4.merge_cells('A1:D1')
    ws4['A1'] = "CATÁLOGO DE ERRORES INTENCIONALES PARA LIMPIEZA DE DATOS"
    ws4['A1'].font = Font(bold=True, size=14, color="C00000")
    ws4['A1'].alignment = Alignment(horizontal='center')
    
    error_headers = ["Base de Datos", "Tabla", "Error", "Descripción Detallada"]
    for col_idx, header in enumerate(error_headers, start=1):
        cell = ws4.cell(row=3, column=col_idx)
        cell.value = header
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal='center', vertical='center')
    
    errores = [
        ["MySQL", "Choferes", "Duplicados", "Carlos Mendoza registrado 3 veces: '1712345678', '1712345678', '171234 5678' con nombres CARLOS/carlos/Carlos"],
        ["MySQL", "Choferes", "Duplicados", "María Fernández registrada 2 veces: con y sin tildes (María/Maria, Fernández/Fernandez)"],
        ["MySQL", "Choferes", "Duplicados", "Luis Torres registrado 3 veces: cédula con espacios y guiones '1734567890', '173-456-7890'"],
        ["MySQL", "Rutas", "Inconsistencias", "Norte de Quito escrito 4 formas: 'Norte de Quito', 'norte quito', 'NORTE QUITO', 'Norte-Quito'"],
        ["MySQL", "Rutas", "Inconsistencias", "Sur de Quito escrito 3 formas: 'Sur de Quito', 'sur quito', 'SUR DE QUITO'"],
        ["MySQL", "Rutas", "Inconsistencias", "Valle escrito 2 formas: 'Valle de los Chillos', 'valle chillos'"],
        ["MySQL", "Guias_Envio", "Precio $0", "5% de envíos con precio $0.00 marcados como 'Envío promocional' distorsionan análisis de ingresos"],
        ["", "", "", ""],
        ["PostgreSQL", "Agencias", "Violación 3FN", "zona_asignada es texto libre. Debería ser FK a Zonas_Cobertura. Mismas inconsistencias que Rutas MySQL"],
        ["PostgreSQL", "Tarifas_Zona", "Violación 3FN", "zona_destino es texto libre. Debería ser FK a Zonas_Cobertura. Mismas inconsistencias que Rutas MySQL"],
        ["PostgreSQL", "Clientes_Empresariales", "RUC sucio", "RUCs con espacios '179012345600 1' en vez de '1790123456001'"],
        ["PostgreSQL", "Clientes_Empresariales", "RUC sucio", "RUCs con guiones, teléfonos con guiones '098-765-4321'"],
        ["PostgreSQL", "Clientes_Empresariales", "RUC sucio", "Razón social en minúsculas 'tienda virtual sa' vs 'TIENDA VIRTUAL SA'"],
        ["PostgreSQL", "Evaluaciones_Servicio", "Rango inválido", "Calificaciones fuera de 1-5: valores 0, -1, 6, 8, 10 (30% de registros)"],
        ["PostgreSQL", "Evaluaciones_Servicio", "Sin constraint", "Falta CHECK constraint para validar rango 1-5"],
    ]
    
    for row_idx, row_data in enumerate(errores, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            cell = ws4.cell(row=row_idx, column=col_idx)
            cell.value = value
            if row_idx != 11:  # No colorear fila vacía
                cell.fill = PatternFill(start_color="FFE699", end_color="FFE699", fill_type="solid")
    
    ws4.column_dimensions['A'].width = 15
    ws4.column_dimensions['B'].width = 25
    ws4.column_dimensions['C'].width = 20
    ws4.column_dimensions['D'].width = 80
    
    # ========================================
    # HOJA 5: TAREAS DE LIMPIEZA
    # ========================================
    ws5 = wb.create_sheet("Tareas Limpieza")
    
    ws5.merge_cells('A1:E1')
    ws5['A1'] = "PLAN DE LIMPIEZA Y TRANSFORMACIÓN ETL"
    ws5['A1'].font = Font(bold=True, size=14, color="1F4E78")
    ws5['A1'].alignment = Alignment(horizontal='center')
    
    tarea_headers = ["Prioridad", "Base de Datos", "Tabla", "Tarea", "Solución SQL/ETL"]
    for col_idx, header in enumerate(tarea_headers, start=1):
        cell = ws5.cell(row=3, column=col_idx)
        cell.value = header
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal='center', vertical='center')
    
    tareas = [
        ["ALTA", "MySQL", "Choferes", "Eliminar duplicados", "Identificar id_chofer canónico, UPDATE Guias_Envio, DELETE duplicados"],
        ["ALTA", "MySQL", "Rutas", "Estandarizar zonas", "UPDATE con UPPER/TRIM, unificar a valores maestros"],
        ["ALTA", "PostgreSQL", "Agencias", "Estandarizar zona_asignada", "UPDATE con UPPER/TRIM, crear FK a Zonas_Cobertura"],
        ["ALTA", "PostgreSQL", "Tarifas_Zona", "Estandarizar zona_destino", "UPDATE con UPPER/TRIM, crear FK a Zonas_Cobertura"],
        ["ALTA", "PostgreSQL", "Clientes_Empresariales", "Limpiar RUC", "REPLACE espacios/guiones, UPPER razón social"],
        ["MEDIA", "PostgreSQL", "Evaluaciones_Servicio", "Filtrar calificaciones", "DELETE/UPDATE calificaciones fuera 1-5, agregar CHECK constraint"],
        ["MEDIA", "MySQL", "Guias_Envio", "Marcar promocionales", "Separar envíos precio $0 para análisis diferenciado"],
        ["BAJA", "PostgreSQL", "Zonas_Cobertura", "Implementar FKs", "ALTER TABLE Agencias/Tarifas ADD CONSTRAINT FK"],
    ]
    
    priority_colors = {
        "ALTA": PatternFill(start_color="C00000", end_color="C00000", fill_type="solid"),
        "MEDIA": PatternFill(start_color="FFC000", end_color="FFC000", fill_type="solid"),
        "BAJA": PatternFill(start_color="00B050", end_color="00B050", fill_type="solid"),
    }
    
    for row_idx, row_data in enumerate(tareas, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            cell = ws5.cell(row=row_idx, column=col_idx)
            cell.value = value
            if col_idx == 1:  # Columna Prioridad
                cell.fill = priority_colors.get(value, PatternFill())
                cell.font = Font(color="FFFFFF", bold=True)
                cell.alignment = Alignment(horizontal='center')
    
    ws5.column_dimensions['A'].width = 12
    ws5.column_dimensions['B'].width = 15
    ws5.column_dimensions['C'].width = 25
    ws5.column_dimensions['D'].width = 30
    ws5.column_dimensions['E'].width = 60
    
    # ========================================
    # HOJA 6: MODELO DIMENSIONAL
    # ========================================
    ws6 = wb.create_sheet("Modelo Dimensional")
    
    ws6.merge_cells('A1:D1')
    ws6['A1'] = "PROPUESTA DE DATA WAREHOUSE - MODELO DIMENSIONAL"
    ws6['A1'].font = Font(bold=True, size=14, color="1F4E78")
    ws6['A1'].alignment = Alignment(horizontal='center')
    
    ws6['A3'] = "TABLA DE HECHOS PRINCIPAL"
    ws6['A3'].font = section_font
    ws6['A3'].fill = section_fill
    
    ws6['A4'] = "fact_envios"
    ws6['B4'] = "Tabla de hechos con todas las métricas de envíos"
    
    dim_headers = ["Dimensión", "Descripción", "Atributos Clave"]
    for col_idx, header in enumerate(dim_headers, start=1):
        cell = ws6.cell(row=6, column=col_idx)
        cell.value = header
        cell.fill = header_fill
        cell.font = header_font
    
    dimensiones = [
        ["dim_fecha", "Dimensión tiempo", "fecha, año, mes, trimestre, semana, día_semana"],
        ["dim_tipo_servicio", "Tipos de servicio", "codigo_servicio, nombre, peso_max, precio_base"],
        ["dim_chofer", "Choferes (LIMPIA)", "cedula, nombre_completo, licencia, estado"],
        ["dim_vehiculo", "Vehículos", "placa, marca, modelo, tipo, capacidad_kg"],
        ["dim_ruta", "Rutas (LIMPIA)", "codigo_ruta, nombre, zona_cobertura_std, distancia_km"],
        ["dim_zona", "Zonas (desde PostgreSQL)", "codigo_zona, nombre_zona, ciudad, provincia"],
        ["dim_agencia", "Agencias (LIMPIA)", "codigo_agencia, nombre, zona_fk, telefono"],
        ["dim_cliente", "Clientes (LIMPIO)", "ruc_limpio, razon_social_std, segmento"],
    ]
    
    for row_idx, row_data in enumerate(dimensiones, start=7):
        for col_idx, value in enumerate(row_data, start=1):
            cell = ws6.cell(row=row_idx, column=col_idx)
            cell.value = value
    
    ws6['A17'] = "MÉTRICAS CALCULADAS"
    ws6['A17'].font = section_font
    ws6['A17'].fill = section_fill
    
    metricas = [
        ["total_envios", "COUNT(*)", ""],
        ["ingresos_totales", "SUM(precio_envio) WHERE precio > 0", "Excluye promocionales"],
        ["peso_total_kg", "SUM(peso_kg)", ""],
        ["tasa_entrega", "COUNT(*) WHERE estado='Entregado' / COUNT(*)", "KPI principal"],
        ["tiempo_promedio_entrega", "AVG(fecha_entrega - fecha_registro)", "En horas"],
        ["nps_promedio", "AVG(calificacion) WHERE calificacion BETWEEN 1 AND 5", "Score limpio"],
    ]
    
    for row_idx, row_data in enumerate(metricas, start=18):
        for col_idx, value in enumerate(row_data, start=1):
            cell = ws6.cell(row=row_idx, column=col_idx)
            cell.value = value
    
    ws6.column_dimensions['A'].width = 30
    ws6.column_dimensions['B'].width = 50
    ws6.column_dimensions['C'].width = 40
    
    # Guardar archivo
    filename = "RAPIDEX_Documentacion_Proyecto.xlsx"
    wb.save(filename)
    print(f"✓ Archivo Excel creado exitosamente: {filename}")
    print(f"  - 6 hojas: Info Proyecto, Tablas MySQL, Tablas PostgreSQL, Errores Detallados, Tareas Limpieza, Modelo Dimensional")
    print(f"  - Documentación completa del proyecto RAPIDEX COURIER")

if __name__ == "__main__":
    crear_excel_rapidex()
