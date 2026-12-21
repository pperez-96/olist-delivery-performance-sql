# Puntualidad de entregas en e-commerce — Análisis SQL (Olist)

> 🚧 **Proyecto en desarrollo.** Este README se completa fase a fase; los hallazgos y las recomendaciones llegarán al final del análisis.

Diagnóstico del **nivel de servicio logístico** de un marketplace brasileño (~100.000 pedidos reales, 2016–2018) con **SQL (PostgreSQL)**: qué parte de los pedidos llega tarde, en qué etapa del proceso se pierde el tiempo, dónde se concentran los retrasos y cuánto afectan a la valoración del cliente.

## Problema de negocio

Cada pedido pasa por varias etapas —aprobación del pago, preparación por parte del vendedor y transporte hasta el cliente— y al cliente se le promete una **fecha estimada de entrega**. Desde la perspectiva de operaciones y supply chain, este proyecto busca responder:

- ¿Se cumple la fecha prometida? Cuando no, ¿por cuántos días?
- ¿Qué etapa del proceso consume más tiempo?
- ¿Qué regiones y qué vendedores concentran los retrasos?
- ¿Cuánto penaliza un retraso en la puntuación de las reseñas?

## Dataset

**Brazilian E-Commerce Public Dataset by Olist** — [Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).
9 tablas relacionadas: pedidos, líneas de pedido, clientes, vendedores, reseñas, pagos, productos, geolocalización y traducción de categorías.
Licencia [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). Los CSV no se incluyen en el repositorio: ver [`data/README.md`](data/README.md).

## Preguntas de negocio

**Bloque 1 — Nivel de servicio** · [`sql/02_service_level.sql`](sql/02_service_level.sql)
1. % de pedidos entregados después de la fecha estimada, global y por mes.
2. Magnitud del retraso: media, mediana y distribución por tramos.
3. Lead time total y por etapas (aprobación, preparación del vendedor, transporte).

**Bloque 2 — Dónde falla** · [`sql/03_where_it_fails.sql`](sql/03_where_it_fails.sql)
4. Puntualidad por estado de destino (cliente) y de origen (vendedor).
5. Ranking de vendedores con peor puntualidad (con un mínimo de pedidos).
6. Cumplimiento de la fecha límite de envío del vendedor: ¿qué parte del retraso es del vendedor y qué parte del transporte?

**Bloque 3 — Impacto** · [`sql/04_impact.sql`](sql/04_impact.sql)
7. Puntuación media de las reseñas: a tiempo vs con retraso, y por tramos de retraso.
8. Peso del flete sobre el precio por región de destino.

**Bloque 4 — Tendencia** · [`sql/05_trends.sql`](sql/05_trends.sql)
9. Evolución mensual de pedidos y de puntualidad, con media móvil de 3 meses y variación mensual.

## Herramientas

- **PostgreSQL 19** — motor de base de datos
- **DBeaver Community** — cliente SQL y diagrama del modelo de datos
- **Git + GitHub** — control de versiones y publicación

Técnicas SQL: JOINs entre varias tablas, CTEs, `CASE WHEN`, agregaciones con `HAVING`, funciones de fecha, funciones de ventana (`RANK`, `ROW_NUMBER`, `LAG`, `AVG OVER`), percentiles.

## Estructura del repositorio

```
olist-delivery-performance-sql/
├── README.md
├── data/
│   ├── README.md          ← cómo descargar los datos
│   └── raw/               ← CSV de Kaggle (no se suben al repositorio)
├── sql/
│   ├── 00_create_tables.sql
│   ├── 01_data_quality.sql
│   ├── 02_service_level.sql
│   ├── 03_where_it_fails.sql
│   ├── 04_impact.sql
│   └── 05_trends.sql
├── docs/                  ← diagrama del modelo de datos
└── images/                ← capturas de resultados
```

## Cómo reproducir el análisis

1. Instalar PostgreSQL y crear una base de datos llamada `olist` (codificación UTF-8).
2. Descargar los CSV de Kaggle en `data/raw/` (ver [`data/README.md`](data/README.md)).
3. Ejecutar los scripts de `sql/` en orden, de `00` a `05`.

## Hallazgos clave

*Pendiente.*

## Recomendaciones operativas

*Pendiente.*

## Autor

**Pablo [apellido]** — Ingeniero de organización · Supply chain · SQL · Python · Power BI
[LinkedIn](https://www.linkedin.com/in/tu-perfil)
