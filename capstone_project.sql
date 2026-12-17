-- Praktični rad: Databricks Free Edition
-- Izdvojeni SQL upiti iz rada na kursu Get Started with Databricks for Data Warehousing.
-- Pokretati pojedinačno u katalogu kursa, u šemi vintage_audio, nakon odgovarajućeg Setup-a.

-- Kontrola početnog stanja: fact i dimenzione tabele
SELECT 'fact_orders'  AS table_name, COUNT(*) AS row_count FROM fact_orders
UNION ALL SELECT 'dim_customer', COUNT(*) FROM dim_customer
UNION ALL SELECT 'dim_product',  COUNT(*) FROM dim_product
UNION ALL SELECT 'dim_store',    COUNT(*) FROM dim_store
UNION ALL SELECT 'dim_date',     COUNT(*) FROM dim_date
ORDER BY row_count DESC;

-- Prihod, broj redova narudžbina i prosječna vrijednost po kategoriji
SELECT
    p.category,
    ROUND(SUM(f.total_amount), 2) AS revenue,
    COUNT(*) AS order_count,
    ROUND(SUM(f.total_amount) / COUNT(*), 2) AS avg_order_value
FROM fact_orders f
JOIN dim_product p
    ON f.product_key = p.product_key
JOIN dim_date d
    ON f.date_key = d.date_key
WHERE d.year = 2024
GROUP BY p.category
ORDER BY revenue DESC;

-- Optimizovana tabela za kvartalno izvještavanje
CREATE OR REPLACE TABLE store_quarterly_revenue
CLUSTER BY AUTO
AS
SELECT
    s.store_id,
    s.store_name,
    s.region,
    s.state,
    d.year,
    d.quarter,
    COUNT(*) AS order_count,
    ROUND(SUM(f.total_amount), 2) AS total_revenue
FROM fact_orders f
JOIN dim_store s
    ON f.store_key = s.store_key
JOIN dim_date d
    ON f.date_key = d.date_key
WHERE d.year = 2024
GROUP BY
    s.store_id,
    s.store_name,
    s.region,
    s.state,
    d.year,
    d.quarter;

-- Provjera broja redova izvještajne tabele
SELECT COUNT(*) AS row_count FROM store_quarterly_revenue;

-- Centralno definisanje poslovnih metrika
CREATE OR REPLACE VIEW vw_quarterly_metrics
WITH METRICS
LANGUAGE YAML
AS $$
version: 1.1
source: fact_orders

joins:
  - name: store
    source: dim_store
    on: source.store_key = store.store_key

  - name: product
    source: dim_product
    on: source.product_key = product.product_key

  - name: date
    source: dim_date
    on: source.date_key = date.date_key

dimensions:
  - name: region
    expr: store.region

  - name: category
    expr: product.category

  - name: year
    expr: date.year

  - name: quarter
    expr: date.quarter

measures:
  - name: total_revenue
    expr: SUM(total_amount)

  - name: order_count
    expr: COUNT(order_id)

  - name: avg_order_value
    expr: AVG(total_amount)
$$;

-- Provjera postojanja metric view-a
SHOW VIEWS LIKE 'vw_quarterly_metrics';

-- Kvartalni rezultati za 2024. (podaci za stubičasti grafikon)
SELECT
  quarter,
  MEASURE(total_revenue)   AS revenue,
  MEASURE(order_count)     AS orders,
  MEASURE(avg_order_value) AS avg_order_value
FROM vw_quarterly_metrics
WHERE year = 2024
GROUP BY ALL
ORDER BY quarter;
