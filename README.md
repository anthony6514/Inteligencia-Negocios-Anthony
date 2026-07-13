# RAPIDEX COURIER - Proyecto de Inteligencia de Negocios

**Estudiante:** Anthony  
**Actividad:** Actividad-Contacto-Docente  
**Fecha:** 2024

## 📋 Descripción del Proyecto

Sistema de bases de datos para **RAPIDEX COURIER**, empresa de servicios de mensajería y courier. El proyecto implementa un entorno multi-base de datos con:

- **MySQL 8.4**: Sistema OLTP de operaciones diarias (`rapidex_operaciones`)
- **PostgreSQL 16**: Sistema de gestión y administración (`rapidex_gestion`)
- **Mailpit**: Servidor de pruebas de correo electrónico

## 🐳 Instalación y Uso

### Prerrequisitos
- Docker Desktop instalado
- 4GB RAM disponible mínimo
- Puertos 3306, 5432, 1025 y 8025 libres

### Iniciar el entorno

```bash
# Levantar todos los contenedores
docker-compose up -d

# Ver logs en tiempo real
docker-compose logs -f

# Verificar contenedores activos
docker ps
```

### Detener el entorno

```bash
# Detener contenedores (mantiene datos)
docker-compose stop

# Detener y eliminar contenedores (mantiene volúmenes)
docker-compose down

# Eliminar TODO incluyendo datos
docker-compose down -v
```

### Reiniciar datos desde cero

```bash
docker-compose down -v
docker-compose up -d
```

Los scripts SQL se ejecutarán automáticamente al crear los contenedores por primera vez.

## 🔐 Credenciales de Acceso

### MySQL
- **Host:** localhost:3306
- **Base de datos:** rapidex_operaciones
- **Usuario root:** root / root123
- **Usuario aplicación:** rapidex_user / rapidex123

### PostgreSQL
- **Host:** localhost:5432
- **Base de datos:** rapidex_gestion
- **Usuario:** rapidex_admin / admin123

### Mailpit (Interfaz Web)
- **SMTP:** localhost:1025
- **Web UI:** http://localhost:8025

## 📊 Estructura de Bases de Datos

### MySQL - rapidex_operaciones (OLTP)

**Tablas principales:**
- `Tipos_Servicio` - Catálogo de servicios (Express, Standard, Económico, etc.)
- `Choferes` - Conductores ⚠️ Contiene duplicados intencionales
- `Vehiculos` - Flota de vehículos (motos, furgonetas, camionetas, camiones)
- `Rutas` - Rutas de entrega ⚠️ Zonas inconsistentes
- `Guias_Envio` - Envíos realizados (~2,500 registros) ⚠️ 5% con precio $0
- `Incidencias` - Problemas durante entregas

**Datos históricos:** 2022-2024 (3 años)

### PostgreSQL - rapidex_gestion (Gestión)

**Tablas principales:**
- `Zonas_Cobertura` - Tabla maestra de zonas ⚠️ No utilizada como FK
- `Agencias` - Puntos de atención ⚠️ zona_asignada sin FK
- `Segmentos_Cliente` - Tipos de clientes (Corporativo, PYME, Gobierno)
- `Clientes_Empresariales` - Empresas con contratos ⚠️ RUC mal digitado
- `Tarifas_Zona` - Precios por zona ⚠️ zona_destino sin FK
- `Metas_Agencia` - Objetivos mensuales por agencia
- `Mantenimiento_Vehiculos` - Registro de mantenimientos
- `Evaluaciones_Servicio` - Encuestas NPS ⚠️ 30% con calificaciones inválidas

## ⚠️ Errores Intencionales (Para Limpieza de Datos)

Este proyecto contiene **errores intencionales** como ejercicio de limpieza de datos ETL:

### 1. Duplicados en MySQL - Choferes
- Carlos Mendoza registrado 3 veces con cédulas: `1712345678`, `1712345678`, `171234 5678`
- María Fernández registrada 2 veces: con/sin tildes
- Luis Torres registrado 3 veces: cédula con espacios y guiones

### 2. Inconsistencias de Zona (MySQL y PostgreSQL)
Misma zona escrita de múltiples formas:
- Norte de Quito → `Norte de Quito`, `norte quito`, `NORTE QUITO`, `Norte-Quito`
- Sur de Quito → `Sur de Quito`, `sur quito`, `SUR DE QUITO`
- Valle → `Valle de los Chillos`, `valle chillos`

### 3. RUC mal digitado (PostgreSQL)
- Espacios: `179012345600 1` en vez de `1790123456001`
- Guiones en RUC y teléfonos: `173-456-7890`, `098-765-4321`
- Mayúsculas/minúsculas inconsistentes

### 4. Precios en $0 (MySQL)
- 5% de envíos con precio $0.00 marcados como "Envío promocional"
- Distorsionan análisis de ingresos

### 5. Calificaciones inválidas (PostgreSQL)
- 30% de evaluaciones con valores fuera de rango 1-5
- Valores: 0, -1, 6, 8, 10
- Falta constraint CHECK

### 6. Violación 3FN (PostgreSQL)
- Tabla `Zonas_Cobertura` existe pero NO es referenciada
- `Agencias.zona_asignada` y `Tarifas_Zona.zona_destino` usan texto libre

## 📁 Archivos del Proyecto

```
docker/
├── docker-compose.yml                          # Configuración Docker
├── README.md                                   # Este archivo
├── RAPIDEX_Documentacion_Proyecto.xlsx        # Documentación completa
├── crear_excel_rapidex.py                     # Script generador de Excel
├── mysql-init/
│   ├── 01_mysql_creacion.sql                  # Esquema MySQL
│   ├── 02_mysql_datos.sql                     # Datos maestros
│   └── 04_mysql_carga_historial.sql           # 2,500 envíos históricos
└── postgres-init/
    ├── 01_postgresql_creacion.sql             # Esquema PostgreSQL
    ├── 02_postgresql_datos.sql                # Datos maestros
    └── 04_postgresql_carga_historial.sql      # 1,500 evaluaciones
```

## 📈 Documentación Excel

El archivo **`RAPIDEX_Documentacion_Proyecto.xlsx`** contiene 6 hojas:

1. **Info Proyecto** - Información general, credenciales, comandos
2. **Tablas MySQL** - Descripción de cada tabla y errores
3. **Tablas PostgreSQL** - Descripción de cada tabla y errores
4. **Errores Detallados** - Catálogo completo de errores intencionales
5. **Tareas Limpieza** - Plan de limpieza ETL con prioridades
6. **Modelo Dimensional** - Propuesta de Data Warehouse

## 🔧 Tareas de Limpieza Sugeridas

### Prioridad ALTA
1. ✅ Eliminar duplicados de choferes en MySQL
2. ✅ Estandarizar zonas en MySQL (Rutas)
3. ✅ Estandarizar zonas en PostgreSQL (Agencias, Tarifas)
4. ✅ Limpiar RUC en PostgreSQL (eliminar espacios/guiones)

### Prioridad MEDIA
5. ⚠️ Filtrar/corregir calificaciones fuera de rango
6. ⚠️ Marcar envíos promocionales para análisis diferenciado

### Prioridad BAJA
7. 🔄 Implementar FKs en Agencias y Tarifas hacia Zonas_Cobertura
8. 🔄 Agregar CHECK constraints

## 🎯 Modelo Dimensional Propuesto

### Tabla de Hechos
- `fact_envios` - Todas las métricas de envíos

### Dimensiones
- `dim_fecha` - Dimensión tiempo
- `dim_tipo_servicio` - Tipos de servicio
- `dim_chofer` - Choferes (LIMPIOS)
- `dim_vehiculo` - Vehículos
- `dim_ruta` - Rutas (LIMPIAS)
- `dim_zona` - Zonas (desde PostgreSQL)
- `dim_agencia` - Agencias (LIMPIAS)
- `dim_cliente` - Clientes (LIMPIOS)

### Métricas Calculadas
- Total envíos
- Ingresos totales (excluyendo promocionales)
- Peso total kg
- Tasa de entrega (KPI)
- Tiempo promedio de entrega
- NPS promedio (solo valores válidos 1-5)

## 📞 Conexión desde Herramientas

### DBeaver / MySQL Workbench / pgAdmin

**MySQL:**
```
Host: localhost
Port: 3306
Database: rapidex_operaciones
Username: rapidex_user
Password: rapidex123
```

**PostgreSQL:**
```
Host: localhost
Port: 5432
Database: rapidex_gestion
Username: rapidex_admin
Password: admin123
```

### Python (ejemplo)

```python
# MySQL
import mysql.connector
conn = mysql.connector.connect(
    host="localhost",
    user="rapidex_user",
    password="rapidex123",
    database="rapidex_operaciones"
)

# PostgreSQL
import psycopg2
conn = psycopg2.connect(
    host="localhost",
    database="rapidex_gestion",
    user="rapidex_admin",
    password="admin123"
)
```

## 🚀 Próximos Pasos

1. ✅ Explorar los datos con herramientas de BI (Power BI, Tableau, Metabase)
2. ✅ Implementar proceso ETL para limpieza de datos
3. ✅ Crear Data Warehouse dimensional
4. ✅ Desarrollar dashboards de análisis:
   - Desempeño de choferes
   - Análisis de rutas y zonas
   - Satisfacción del cliente (NPS)
   - Cumplimiento de metas por agencia
   - Análisis de incidencias

## 📝 Notas Adicionales

- Los scripts SQL se ejecutan automáticamente al iniciar por primera vez
- Los datos se generan aleatoriamente con errores intencionales
- Los volúmenes Docker persisten los datos entre reinicios
- Para regenerar datos, usar `docker-compose down -v && docker-compose up -d`

---

**Proyecto académico** - Inteligencia de Negocios  
**Repositorio:** https://github.com/anthony6514/Inteligencia-Negocios-Anthony.git
