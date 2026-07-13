# RAPIDEX COURIER - Sistema de Bases de Datos

**Estudiante:** Anthony  
**Actividad:** Actividad-Contacto-Docente

## 📋 Descripción

Sistema de bases de datos para **RAPIDEX COURIER**, empresa de servicios de mensajería y courier en Quito, Ecuador.

## 🐳 Inicio Rápido

```bash
# Iniciar contenedores
docker-compose up -d

# Ver logs
docker-compose logs -f

# Detener
docker-compose down

# Reiniciar datos
docker-compose down -v && docker-compose up -d
```

## 🔐 Credenciales

**MySQL (puerto 3306)**
- Base de datos: `rapidex_operaciones`
- Usuario: `rapidex_user` / `rapidex123`

**PostgreSQL (puerto 5432)**
- Base de datos: `rapidex_gestion`
- Usuario: `rapidex_admin` / `admin123`

## 📊 Excel de Datos Operativos

El archivo **`RAPIDEX_Datos_Operativos.xlsx`** contiene datos ficticios del negocio organizados en 9 hojas:

1. **Choferes** - 10 conductores registrados
2. **Vehiculos** - 10 unidades de flota (motos, furgonetas, camionetas, camión)
3. **Clientes Empresariales** - 10 empresas con contratos corporativos
4. **Guias Envio** - 30 envíos de enero 2024
5. **Agencias** - 8 puntos de atención en Quito
6. **Tarifas** - 14 tarifas por zona y tipo de servicio
7. **Incidencias** - 5 casos de problemas en entregas
8. **Evaluaciones** - 20 encuestas de satisfacción del cliente
9. **Metas Mensuales** - Objetivos por agencia (primer trimestre 2024)

Este Excel simula un **sistema operativo manual** para registro de datos antes de implementar bases de datos.

## 🗄️ Estructura de Bases de Datos

### MySQL - `rapidex_operaciones` (Sistema OLTP)
- Tipos_Servicio
- Choferes ⚠️ *Contiene duplicados intencionales*
- Vehiculos
- Rutas ⚠️ *Zonas inconsistentes*
- Guias_Envio (~2,500 registros históricos 2022-2024) ⚠️ *5% con precio $0*
- Incidencias

### PostgreSQL - `rapidex_gestion` (Sistema de Gestión)
- Zonas_Cobertura
- Agencias
- Segmentos_Cliente
- Clientes_Empresariales ⚠️ *RUC mal digitado*
- Tarifas_Zona
- Metas_Agencia
- Mantenimiento_Vehiculos
- Evaluaciones_Servicio ⚠️ *30% calificaciones inválidas*

## ⚠️ Errores Intencionales

El proyecto incluye errores para prácticas de limpieza ETL:
- Duplicados de choferes
- Inconsistencias en nombres de zonas
- RUC con formatos incorrectos
- Envíos con precio $0
- Calificaciones fuera del rango 1-5

## 📁 Archivos

```
docker/
├── docker-compose.yml                    # Configuración Docker
├── RAPIDEX_Datos_Operativos.xlsx        # Datos ficticios del negocio
├── crear_excel_datos_operativos.py      # Script generador
├── mysql-init/                          # Scripts SQL MySQL
└── postgres-init/                       # Scripts SQL PostgreSQL
```

---

**Repositorio:** https://github.com/anthony6514/Inteligencia-Negocios-Anthony.git
