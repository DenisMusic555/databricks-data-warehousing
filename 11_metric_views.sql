-- Praktični rad: Databricks Free Edition
-- Izdvojeni SQL upiti iz rada na kursu Get Started with Databricks for Data Warehousing.
-- Pokretati pojedinačno u katalogu kursa, u šemi vintage_audio, nakon odgovarajućeg Setup-a.

-- Kreiranje metrike performansi prodavnica
CREATE OR REPLACE VIEW vw_store_metrics
WITH METRICS
LANGUAGE YAML
AS $$
version: 1.1
source: fact_orders

joins:
  - name: store
    source: dim_store
    on: source.store_key = store.store_key

dimensions:
  - name: region
    expr: store.region
  - name: state
    expr: store.state

measures:
  - name: total_revenue
    expr: SUM(total_amount)
  - name: order_count
    expr: COUNT(order_id)
$$;

-- Provjera postojanja metric view-a
SHOW VIEWS LIKE 'vw_store_metrics';

-- Prihod i broj narudžbina po regionu
SELECT
  region,
  MEASURE(total_revenue) AS revenue,
  MEASURE(order_count)   AS orders
FROM vw_store_metrics
GROUP BY ALL
ORDER BY revenue DESC;

-- Deset država sa najvećim prihodom
SELECT
  state,
  MEASURE(total_revenue) AS revenue,
  MEASURE(order_count)   AS orders
FROM vw_store_metrics
GROUP BY ALL
ORDER BY revenue DESC
LIMIT 10;
