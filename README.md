# TP Final - dbt + MotherDuck - Chinook

## Arquitectura

Source (main schema)  
↓  
analytics.stg_*  
↓  
analytics.int_*  
↓  
analytics.obt_chinook_sales  

## Tecnologías
- dbt 1.11
- MotherDuck (DuckDB)
- GitHub

## Ejecutar proyecto

Instalar dependencias:

pip install dbt-duckdb

Configurar token de conexion al MOTHERDUCK

Ejecutar:

dbt debug
dbt build
dbt test
dbt docs generate

## Modelo OBT

Grano: invoice_line_id  
Métricas: line_total  
Dimensiones: customer, track, billing, fecha
