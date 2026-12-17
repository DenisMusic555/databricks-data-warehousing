-- Praktični rad: Databricks Free Edition
-- Izdvojeni SQL upiti iz rada na kursu Get Started with Databricks for Data Warehousing.
-- Pokretati pojedinačno u katalogu kursa, u šemi vintage_audio, nakon odgovarajućeg Setup-a.

-- Provjera broja prodavnica u dimenziji
SELECT COUNT(*) AS row_count
FROM dim_store;

-- Prihod po regionima tokom 2024.
SELECT
    s.region,
    ROUND(SUM(f.total_amount), 2) AS revenue
FROM fact_orders f
JOIN dim_store s
    ON f.store_key = s.store_key
JOIN dim_date d
    ON f.date_key = d.date_key
WHERE d.year = 2024
GROUP BY s.region
ORDER BY revenue DESC;

-- Dodavanje i popunjavanje price_tier (ALTER izvršiti samo jednom)
ALTER TABLE dim_product
ADD COLUMNS (price_tier STRING);

UPDATE dim_product
SET price_tier = CASE
    WHEN list_price < 1000 THEN 'Budget'
    WHEN list_price BETWEEN 1000 AND 3000 THEN 'Mid-range'
    WHEN list_price > 3000 THEN 'Premium'
END;

-- Provjera raspodjele proizvoda prema cijeni
SELECT price_tier, COUNT(*) AS product_count
FROM dim_product
GROUP BY price_tier
ORDER BY product_count DESC;

-- Upit izvršen posebno u SQL Editoru (Task 4), sačuvan prema radu u razgovoru.
SELECT
    p.price_tier,
    COUNT(*) AS order_count,
    ROUND(SUM(f.total_amount), 2) AS revenue
FROM fact_orders f
JOIN dim_product p
    ON f.product_key = p.product_key
JOIN dim_date d
    ON f.date_key = d.date_key
WHERE d.year = 2024
GROUP BY p.price_tier
ORDER BY revenue DESC;
