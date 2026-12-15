# Optimización de Ventas e Inventario con SQL

## Problema de negocio
Los registros operativos diarios contenían filas duplicadas, nombres inconsistentes y valores nulos, lo que impedía calcular ingresos reales y detectar productos a punto de agotarse.

## Proceso realizado
1. **Limpieza de datos (ETL en SQL):** Eliminación de duplicados (`DISTINCT`), estandarización de texto (`TRIM`, `INITCAP`) y filtrado de registros incompletos.
2. **Análisis de rentabilidad:** Cálculo de ingresos totales por categoría.
3. **Control de stock:** Identificación automática de artículos con inventario crítico (≤ 3 unidades) frente a su demanda reciente.

## Hallazgos clave
* **Decoración** y **Persianas** concentran los mayores ingresos de ventas.
* Productos de alta demanda como *Persiana Enrollable Blanca* y *Tapiz Vinílico Mármol* quedaron con 1 unidad en existencia, requiriendo orden de compra inmediata.
