#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
RAPIDEX COURIER - Excel de Datos Operativos Ficticios
Sistema para ingresar datos manualmente antes de implementar bases de datos
"""

from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side
from datetime import datetime, timedelta
import random

def crear_excel_operativo():
    wb = Workbook()
    
    # Estilos reutilizables
    header_fill = PatternFill(start_color="1F4E78", end_color="1F4E78", fill_type="solid")
    header_font = Font(color="FFFFFF", bold=True, size=11)
    alt_row_fill = PatternFill(start_color="F2F2F2", end_color="F2F2F2", fill_type="solid")
    border = Border(
        left=Side(style='thin'),
        right=Side(style='thin'),
        top=Side(style='thin'),
        bottom=Side(style='thin')
    )
    
    def aplicar_formato_tabla(ws, start_row, end_row, num_cols):
        """Aplica formato de tabla con bordes y filas alternadas"""
        for row in range(start_row, end_row + 1):
            for col in range(1, num_cols + 1):
                cell = ws.cell(row=row, column=col)
                cell.border = border
                if row == start_row:
                    cell.fill = header_fill
                    cell.font = header_font
                    cell.alignment = Alignment(horizontal='center', vertical='center')
                elif row > start_row and (row - start_row) % 2 == 0:
                    cell.fill = alt_row_fill
    
    # ========================================
    # HOJA 1: CHOFERES
    # ========================================
    ws1 = wb.active
    ws1.title = "Choferes"
    
    ws1['A1'] = "REGISTRO DE CHOFERES - RAPIDEX COURIER"
    ws1['A1'].font = Font(bold=True, size=14, color="1F4E78")
    ws1.merge_cells('A1:H1')
    
    headers_choferes = ["ID", "Cédula", "Nombres", "Apellidos", "Licencia", "Teléfono", "Fecha Ingreso", "Estado"]
    for col, header in enumerate(headers_choferes, start=1):
        ws1.cell(row=3, column=col, value=header)
    
    # Datos ficticios de choferes
    choferes_data = [
        [1, "1712345678", "Carlos", "Mendoza García", "LIC-2018-001", "0987654321", "2018-05-10", "Activo"],
        [2, "1723456789", "María", "Fernández López", "LIC-2019-002", "0998765432", "2019-03-15", "Activo"],
        [3, "1734567890", "Luis", "Torres Silva", "LIC-2020-003", "0976543210", "2020-01-20", "Activo"],
        [4, "1745678901", "Andrea", "Morales Castro", "LIC-2020-004", "0965432109", "2020-06-10", "Activo"],
        [5, "1756789012", "Jorge", "Ramírez Vega", "LIC-2021-005", "0954321098", "2021-02-05", "Activo"],
        [6, "1767890123", "Paola", "Castro Ruiz", "LIC-2021-006", "0943210987", "2021-08-12", "Activo"],
        [7, "1778901234", "Roberto", "Vargas Núñez", "LIC-2022-007", "0932109876", "2022-01-18", "Activo"],
        [8, "1789012345", "Daniela", "Jiménez Paredes", "LIC-2022-008", "0921098765", "2022-05-22", "Activo"],
        [9, "1790123456", "Fernando", "Salazar Méndez", "LIC-2023-009", "0910987654", "2023-03-01", "Activo"],
        [10, "1701234567", "Gabriela", "Paredes Ortiz", "LIC-2023-010", "0909876543", "2023-07-15", "Activo"],
    ]
    
    for row_idx, row_data in enumerate(choferes_data, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            ws1.cell(row=row_idx, column=col_idx, value=value)
    
    aplicar_formato_tabla(ws1, 3, 13, 8)
    ws1.column_dimensions['A'].width = 6
    ws1.column_dimensions['B'].width = 12
    ws1.column_dimensions['C'].width = 15
    ws1.column_dimensions['D'].width = 20
    ws1.column_dimensions['E'].width = 15
    ws1.column_dimensions['F'].width = 12
    ws1.column_dimensions['G'].width = 15
    ws1.column_dimensions['H'].width = 10
    
    # ========================================
    # HOJA 2: VEHÍCULOS
    # ========================================
    ws2 = wb.create_sheet("Vehiculos")
    
    ws2['A1'] = "REGISTRO DE VEHÍCULOS - FLOTA RAPIDEX"
    ws2['A1'].font = Font(bold=True, size=14, color="1F4E78")
    ws2.merge_cells('A1:H1')
    
    headers_vehiculos = ["ID", "Placa", "Marca", "Modelo", "Año", "Capacidad (kg)", "Tipo", "Estado"]
    for col, header in enumerate(headers_vehiculos, start=1):
        ws2.cell(row=3, column=col, value=header)
    
    vehiculos_data = [
        [1, "PBX-1234", "Suzuki", "GN125", 2019, 50, "Moto", "Operativo"],
        [2, "PBX-1235", "Honda", "CBR150", 2020, 50, "Moto", "Operativo"],
        [3, "PBX-1236", "Yamaha", "FZ16", 2020, 50, "Moto", "Operativo"],
        [4, "PCR-5678", "Chevrolet", "N300", 2019, 800, "Furgoneta", "Operativo"],
        [5, "PCR-5679", "Chevrolet", "N300", 2020, 800, "Furgoneta", "Operativo"],
        [6, "PCR-5680", "DFSK", "K01H", 2021, 900, "Furgoneta", "Operativo"],
        [7, "PCT-9012", "Mazda", "BT-50", 2018, 1200, "Camioneta", "Operativo"],
        [8, "PCT-9013", "Toyota", "Hilux", 2019, 1200, "Camioneta", "Operativo"],
        [9, "PCT-9014", "Nissan", "Frontier", 2020, 1200, "Camioneta", "Mantenimiento"],
        [10, "PCM-3456", "Hino", "300", 2017, 3000, "Camión", "Operativo"],
    ]
    
    for row_idx, row_data in enumerate(vehiculos_data, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            ws2.cell(row=row_idx, column=col_idx, value=value)
    
    aplicar_formato_tabla(ws2, 3, 13, 8)
    ws2.column_dimensions['A'].width = 6
    ws2.column_dimensions['B'].width = 12
    ws2.column_dimensions['C'].width = 15
    ws2.column_dimensions['D'].width = 12
    ws2.column_dimensions['E'].width = 8
    ws2.column_dimensions['F'].width = 15
    ws2.column_dimensions['G'].width = 12
    ws2.column_dimensions['H'].width = 15
    
    # ========================================
    # HOJA 3: CLIENTES EMPRESARIALES
    # ========================================
    ws3 = wb.create_sheet("Clientes Empresariales")
    
    ws3['A1'] = "REGISTRO DE CLIENTES EMPRESARIALES"
    ws3['A1'].font = Font(bold=True, size=14, color="1F4E78")
    ws3.merge_cells('A1:I1')
    
    headers_clientes = ["ID", "RUC", "Razón Social", "Nombre Comercial", "Segmento", "Email", "Teléfono", "Dirección", "Volumen Mensual"]
    for col, header in enumerate(headers_clientes, start=1):
        ws3.cell(row=3, column=col, value=header)
    
    clientes_data = [
        [1, "1790123456001", "TIENDA VIRTUAL SA", "TiendaVirtual.ec", "Corporativo Premium", "logistica@tiendavirtual.ec", "0987654321", "Av. Amazonas N24-120", 800],
        [2, "1792345678001", "IMPORT EXPORT CIA LTDA", "ImportExport", "Corporativo Standard", "ventas@importexport.com", "0998765432", "Av. 6 de Diciembre N35-80", 350],
        [3, "1793456789001", "FARMACEUTICA DEL NORTE SA", "FarmaNorte", "Corporativo Premium", "compras@farmanorte.ec", "0976543210", "Av. Eloy Alfaro y Portete", 650],
        [4, "1794567890001", "RESTAURANTE SABOR ANDINO", "Sabor Andino", "PYME", "admin@saborandino.com", "0965432109", "Av. Shyris N34-155", 80],
        [5, "1795678901001", "ELECTRÓNICA MODERNA CIA", "ElectroModerna", "Corporativo Standard", "logistica@electromoderna.ec", "0954321098", "Av. Naciones Unidas E8-22", 420],
        [6, "1796789012001", "MUEBLES Y DECORACIÓN SA", "MueblesyDeco", "PYME", "ventas@mueblesydeco.com", "0943210987", "Av. 10 de Agosto N18-45", 95],
        [7, "1797890123001", "HOSPITAL METROPOLITANO", "Hospital Metro", "Gobierno", "suministros@hospitalmetro.ec", "0932109876", "Av. Mariana de Jesús E7-120", 280],
        [8, "1798901234001", "UNIVERSIDAD TECNOLÓGICA", "UniTec", "Gobierno", "compras@unitec.edu.ec", "0921098765", "Av. Occidental N45-200", 150],
        [9, "1799012345001", "SUPERMERCADOS LA ECONOMÍA", "SuperEco", "Corporativo Premium", "logistica@supereco.ec", "0910987654", "Av. Maldonado S24-80", 550],
        [10, "1791234567001", "LIBRERÍA CULTURAL SA", "LibreCultura", "PYME", "ventas@librecultura.com", "0909876543", "García Moreno N8-49", 65],
    ]
    
    for row_idx, row_data in enumerate(clientes_data, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            ws3.cell(row=row_idx, column=col_idx, value=value)
    
    aplicar_formato_tabla(ws3, 3, 13, 9)
    ws3.column_dimensions['A'].width = 6
    ws3.column_dimensions['B'].width = 15
    ws3.column_dimensions['C'].width = 30
    ws3.column_dimensions['D'].width = 20
    ws3.column_dimensions['E'].width = 20
    ws3.column_dimensions['F'].width = 28
    ws3.column_dimensions['G'].width = 12
    ws3.column_dimensions['H'].width = 30
    ws3.column_dimensions['I'].width = 15
    
    # ========================================
    # HOJA 4: GUÍAS DE ENVÍO
    # ========================================
    ws4 = wb.create_sheet("Guias Envio")
    
    ws4['A1'] = "REGISTRO DE GUÍAS DE ENVÍO - ENERO 2024"
    ws4['A1'].font = Font(bold=True, size=14, color="1F4E78")
    ws4.merge_cells('A1:L1')
    
    headers_guias = ["Nº Guía", "Fecha Registro", "Cliente", "Dirección Origen", "Dirección Destino", 
                     "Tipo Servicio", "Peso (kg)", "Chofer", "Vehículo", "Precio ($)", "Estado", "Observaciones"]
    
    for col, header in enumerate(headers_guias, start=1):
        ws4.cell(row=3, column=col, value=header)
    
    # Generar 30 envíos de ejemplo para enero 2024
    tipos_servicio = ["Express 24h", "Standard 48h", "Económico 72h", "Documentos Urgente"]
    estados = ["Entregado", "En Tránsito", "Registrado"]
    choferes = ["Carlos Mendoza", "María Fernández", "Luis Torres", "Andrea Morales", "Jorge Ramírez"]
    vehiculos = ["PBX-1234", "PBX-1235", "PCR-5678", "PCT-9012", "PCT-9013"]
    
    guias_data = []
    fecha_base = datetime(2024, 1, 2)
    
    for i in range(1, 31):
        fecha = fecha_base + timedelta(days=i-1)
        guia_num = f"GE-2024-{i:06d}"
        cliente = random.choice(["TiendaVirtual.ec", "ImportExport", "FarmaNorte", "SuperEco", "ElectroModerna"])
        origen = f"Agencia Norte - Av. 6 de Diciembre N{random.randint(20,50)}-{random.randint(10,99)}"
        destino = f"Calle {random.choice(['Amazonas', 'Patria', 'Colón', 'Shyris'])} N{random.randint(10,45)}-{random.randint(10,99)}"
        tipo_serv = random.choice(tipos_servicio)
        peso = round(random.uniform(0.5, 25.0), 2)
        chofer = random.choice(choferes)
        vehiculo = random.choice(vehiculos)
        
        # Calcular precio base
        if "Express" in tipo_serv:
            precio_base = 5.50
        elif "Standard" in tipo_serv:
            precio_base = 3.50
        elif "Documentos" in tipo_serv:
            precio_base = 4.00
        else:
            precio_base = 2.00
        
        precio = round(precio_base + (peso * 0.15), 2)
        estado = random.choice(estados)
        obs = "" if estado == "Entregado" else "Pendiente confirmación" if estado == "En Tránsito" else "Por despachar"
        
        guias_data.append([guia_num, fecha.strftime("%Y-%m-%d"), cliente, origen, destino, 
                          tipo_serv, peso, chofer, vehiculo, precio, estado, obs])
    
    for row_idx, row_data in enumerate(guias_data, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            ws4.cell(row=row_idx, column=col_idx, value=value)
    
    aplicar_formato_tabla(ws4, 3, 33, 12)
    ws4.column_dimensions['A'].width = 15
    ws4.column_dimensions['B'].width = 14
    ws4.column_dimensions['C'].width = 18
    ws4.column_dimensions['D'].width = 35
    ws4.column_dimensions['E'].width = 35
    ws4.column_dimensions['F'].width = 18
    ws4.column_dimensions['G'].width = 10
    ws4.column_dimensions['H'].width = 18
    ws4.column_dimensions['I'].width = 12
    ws4.column_dimensions['J'].width = 10
    ws4.column_dimensions['K'].width = 12
    ws4.column_dimensions['L'].width = 25
    
    # ========================================
    # HOJA 5: AGENCIAS
    # ========================================
    ws5 = wb.create_sheet("Agencias")
    
    ws5['A1'] = "REGISTRO DE AGENCIAS RAPIDEX"
    ws5['A1'].font = Font(bold=True, size=14, color="1F4E78")
    ws5.merge_cells('A1:H1')
    
    headers_agencias = ["ID", "Código", "Nombre Agencia", "Zona", "Dirección", "Teléfono", "Fecha Apertura", "Estado"]
    
    for col, header in enumerate(headers_agencias, start=1):
        ws5.cell(row=3, column=col, value=header)
    
    agencias_data = [
        [1, "AG-001", "RAPIDEX Norte Principal", "Norte de Quito", "Av. 6 de Diciembre N34-120", "022456789", "2018-01-15", "Activa"],
        [2, "AG-002", "RAPIDEX Sur Principal", "Sur de Quito", "Av. Maldonado y Teniente Hugo Ortiz", "022567890", "2018-05-20", "Activa"],
        [3, "AG-003", "RAPIDEX Valle", "Valle de los Chillos", "Av. General Rumiñahui km 3", "022678901", "2019-09-01", "Activa"],
        [4, "AG-004", "RAPIDEX Centro", "Centro Quito", "García Moreno y Sucre", "022789012", "2018-03-10", "Activa"],
        [5, "AG-005", "RAPIDEX Cumbayá", "Cumbayá", "Av. Interoceánica km 12", "022890123", "2020-07-18", "Activa"],
        [6, "AG-006", "RAPIDEX Tumbaco", "Tumbaco", "Av. Interoceánica km 18", "022901234", "2021-02-10", "Activa"],
        [7, "AG-007", "RAPIDEX Quitumbe", "Sur de Quito", "Terminal Quitumbe Local 45", "022012345", "2020-08-10", "Activa"],
        [8, "AG-008", "RAPIDEX La Mariscal", "La Mariscal", "Av. Amazonas N30-45", "022123456", "2019-11-05", "Activa"],
    ]
    
    for row_idx, row_data in enumerate(agencias_data, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            ws5.cell(row=row_idx, column=col_idx, value=value)
    
    aplicar_formato_tabla(ws5, 3, 11, 8)
    ws5.column_dimensions['A'].width = 6
    ws5.column_dimensions['B'].width = 10
    ws5.column_dimensions['C'].width = 25
    ws5.column_dimensions['D'].width = 20
    ws5.column_dimensions['E'].width = 35
    ws5.column_dimensions['F'].width = 12
    ws5.column_dimensions['G'].width = 15
    ws5.column_dimensions['H'].width = 10
    
    # ========================================
    # HOJA 6: TARIFAS
    # ========================================
    ws6 = wb.create_sheet("Tarifas")
    
    ws6['A1'] = "TARIFARIO RAPIDEX COURIER 2024"
    ws6['A1'].font = Font(bold=True, size=14, color="1F4E78")
    ws6.merge_cells('A1:F1')
    
    headers_tarifas = ["ID", "Zona Destino", "Tipo Servicio", "Tarifa Base ($)", "$ por Kg Adicional", "Tiempo Entrega (hrs)"]
    
    for col, header in enumerate(headers_tarifas, start=1):
        ws6.cell(row=3, column=col, value=header)
    
    tarifas_data = [
        [1, "Norte de Quito", "Express 24h", 5.50, 0.80, 24],
        [2, "Norte de Quito", "Standard 48h", 3.50, 0.50, 48],
        [3, "Norte de Quito", "Económico 72h", 2.00, 0.30, 72],
        [4, "Sur de Quito", "Express 24h", 6.00, 0.85, 24],
        [5, "Sur de Quito", "Standard 48h", 4.00, 0.55, 48],
        [6, "Sur de Quito", "Económico 72h", 2.50, 0.35, 72],
        [7, "Valle de los Chillos", "Express 24h", 7.50, 1.00, 30],
        [8, "Valle de los Chillos", "Standard 48h", 5.00, 0.70, 54],
        [9, "Centro Quito", "Express 24h", 4.50, 0.70, 18],
        [10, "Centro Quito", "Standard 48h", 3.00, 0.45, 36],
        [11, "Cumbayá", "Express 24h", 6.50, 0.90, 28],
        [12, "Cumbayá", "Standard 48h", 4.50, 0.65, 48],
        [13, "Tumbaco", "Express 24h", 8.00, 1.10, 36],
        [14, "Tumbaco", "Standard 48h", 5.50, 0.75, 60],
    ]
    
    for row_idx, row_data in enumerate(tarifas_data, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            ws6.cell(row=row_idx, column=col_idx, value=value)
    
    aplicar_formato_tabla(ws6, 3, 17, 6)
    ws6.column_dimensions['A'].width = 6
    ws6.column_dimensions['B'].width = 22
    ws6.column_dimensions['C'].width = 18
    ws6.column_dimensions['D'].width = 16
    ws6.column_dimensions['E'].width = 18
    ws6.column_dimensions['F'].width = 20
    
    # ========================================
    # HOJA 7: INCIDENCIAS
    # ========================================
    ws7 = wb.create_sheet("Incidencias")
    
    ws7['A1'] = "REGISTRO DE INCIDENCIAS - ENERO 2024"
    ws7['A1'].font = Font(bold=True, size=14, color="C00000")
    ws7.merge_cells('A1:F1')
    
    headers_incidencias = ["ID", "Nº Guía", "Fecha", "Tipo Incidencia", "Descripción", "Resolución"]
    
    for col, header in enumerate(headers_incidencias, start=1):
        ws7.cell(row=3, column=col, value=header)
    
    tipos_incidencias = ["Dirección Incorrecta", "Cliente Ausente", "Paquete Dañado", "Accidente", "Otros"]
    
    incidencias_data = [
        [1, "GE-2024-000005", "2024-01-05", "Cliente Ausente", "Cliente no se encontraba en domicilio", "Reprogramado para día siguiente"],
        [2, "GE-2024-000012", "2024-01-12", "Dirección Incorrecta", "Numeración de casa no existe", "Cliente actualizó dirección"],
        [3, "GE-2024-000018", "2024-01-18", "Paquete Dañado", "Caja llegó con esquinas golpeadas", "Indemnización parcial procesada"],
        [4, "GE-2024-000023", "2024-01-23", "Cliente Ausente", "Oficina cerrada por feriado", "Entregado el lunes siguiente"],
        [5, "GE-2024-000027", "2024-01-27", "Otros", "Congestión vehicular extrema", "Entrega con 3 horas de retraso"],
    ]
    
    for row_idx, row_data in enumerate(incidencias_data, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            ws7.cell(row=row_idx, column=col_idx, value=value)
    
    aplicar_formato_tabla(ws7, 3, 8, 6)
    ws7.column_dimensions['A'].width = 6
    ws7.column_dimensions['B'].width = 16
    ws7.column_dimensions['C'].width = 12
    ws7.column_dimensions['D'].width = 20
    ws7.column_dimensions['E'].width = 40
    ws7.column_dimensions['F'].width = 35
    
    # ========================================
    # HOJA 8: EVALUACIONES DE SERVICIO
    # ========================================
    ws8 = wb.create_sheet("Evaluaciones")
    
    ws8['A1'] = "EVALUACIONES DE SATISFACCIÓN DEL CLIENTE - ENERO 2024"
    ws8['A1'].font = Font(bold=True, size=14, color="1F4E78")
    ws8.merge_cells('A1:F1')
    
    headers_evaluaciones = ["ID", "Nº Guía", "Fecha", "Calificación (1-5)", "Comentario", "Canal"]
    
    for col, header in enumerate(headers_evaluaciones, start=1):
        ws8.cell(row=3, column=col, value=header)
    
    comentarios = {
        5: ["Excelente servicio, muy rápido", "Muy satisfecho con la entrega", "Chofer muy amable y profesional"],
        4: ["Buen servicio en general", "Llegó a tiempo", "Servicio confiable"],
        3: ["Servicio aceptable", "Cumplió con lo básico", "Regular"],
        2: ["Entrega con retraso", "Paquete llegó maltratado", "Esperaba mejor atención"],
        1: ["Muy insatisfecho", "Nunca llegó a tiempo", "Pésimo servicio"]
    }
    
    evaluaciones_data = []
    for i in range(1, 21):
        guia = f"GE-2024-{i:06d}"
        fecha = (datetime(2024, 1, 2) + timedelta(days=i-1)).strftime("%Y-%m-%d")
        calif = random.choices([5, 4, 3, 2, 1], weights=[40, 35, 15, 7, 3])[0]
        comentario = random.choice(comentarios[calif])
        canal = random.choice(["Digital", "Email", "Presencial"])
        evaluaciones_data.append([i, guia, fecha, calif, comentario, canal])
    
    for row_idx, row_data in enumerate(evaluaciones_data, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            ws8.cell(row=row_idx, column=col_idx, value=value)
    
    aplicar_formato_tabla(ws8, 3, 23, 6)
    ws8.column_dimensions['A'].width = 6
    ws8.column_dimensions['B'].width = 16
    ws8.column_dimensions['C'].width = 12
    ws8.column_dimensions['D'].width = 18
    ws8.column_dimensions['E'].width = 40
    ws8.column_dimensions['F'].width = 12
    
    # ========================================
    # HOJA 9: METAS MENSUALES
    # ========================================
    ws9 = wb.create_sheet("Metas Mensuales")
    
    ws9['A1'] = "METAS POR AGENCIA - AÑO 2024"
    ws9['A1'].font = Font(bold=True, size=14, color="1F4E78")
    ws9.merge_cells('A1:G1')
    
    headers_metas = ["Agencia", "Mes", "Meta Envíos", "Envíos Realizados", "Meta Ingresos ($)", "Ingresos Reales ($)", "Cumplimiento (%)"]
    
    for col, header in enumerate(headers_metas, start=1):
        ws9.cell(row=3, column=col, value=header)
    
    meses = ["Enero", "Febrero", "Marzo"]
    agencias_metas = ["AG-001 Norte", "AG-002 Sur", "AG-003 Valle", "AG-004 Centro", "AG-005 Cumbayá"]
    
    metas_data = []
    row_num = 1
    for agencia in agencias_metas:
        for mes in meses:
            meta_envios = random.randint(80, 200)
            envios_reales = random.randint(60, meta_envios + 20)
            meta_ingresos = random.randint(8000, 20000)
            ingresos_reales = random.randint(6000, meta_ingresos + 3000)
            cumplimiento = round((envios_reales / meta_envios) * 100, 1) if meta_envios > 0 else 0
            metas_data.append([agencia, mes, meta_envios, envios_reales, meta_ingresos, ingresos_reales, cumplimiento])
    
    for row_idx, row_data in enumerate(metas_data, start=4):
        for col_idx, value in enumerate(row_data, start=1):
            cell = ws9.cell(row=row_idx, column=col_idx, value=value)
            # Colorear cumplimiento
            if col_idx == 7 and isinstance(value, (int, float)):
                if value >= 100:
                    cell.fill = PatternFill(start_color="C6EFCE", end_color="C6EFCE", fill_type="solid")
                elif value >= 80:
                    cell.fill = PatternFill(start_color="FFEB9C", end_color="FFEB9C", fill_type="solid")
                else:
                    cell.fill = PatternFill(start_color="FFC7CE", end_color="FFC7CE", fill_type="solid")
    
    aplicar_formato_tabla(ws9, 3, 18, 7)
    ws9.column_dimensions['A'].width = 18
    ws9.column_dimensions['B'].width = 12
    ws9.column_dimensions['C'].width = 14
    ws9.column_dimensions['D'].width = 18
    ws9.column_dimensions['E'].width = 18
    ws9.column_dimensions['F'].width = 20
    ws9.column_dimensions['G'].width = 18
    
    # Guardar archivo
    filename = "RAPIDEX_Datos_Operativos_Ficticios.xlsx"
    wb.save(filename)
    print(f"\n✓ Archivo Excel creado exitosamente: {filename}")
    print(f"\n📊 CONTENIDO DEL ARCHIVO:")
    print(f"   1. Choferes - 10 registros")
    print(f"   2. Vehiculos - 10 unidades de flota")
    print(f"   3. Clientes Empresariales - 10 empresas")
    print(f"   4. Guias Envio - 30 envíos de enero 2024")
    print(f"   5. Agencias - 8 puntos de atención")
    print(f"   6. Tarifas - 14 tarifas por zona/servicio")
    print(f"   7. Incidencias - 5 casos registrados")
    print(f"   8. Evaluaciones - 20 encuestas de satisfacción")
    print(f"   9. Metas Mensuales - Objetivos por agencia")
    print(f"\n💡 Este archivo simula un sistema operativo manual")
    print(f"   para ingresar datos antes de tener bases de datos.")

if __name__ == "__main__":
    crear_excel_operativo()
