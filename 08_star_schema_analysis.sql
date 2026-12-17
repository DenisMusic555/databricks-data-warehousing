-- Praktični rad: Databricks Free Edition
-- Izdvojeni SQL upiti iz rada na kursu Get Started with Databricks for Data Warehousing.
-- Pokretati pojedinačno u katalogu kursa, u šemi vintage_audio, nakon odgovarajućeg Setup-a.

-- Kvartalni prihod po kategoriji za Gold i Platinum kupce
SELECT
    d.quarter,
    p.category,
    ROUND(SUM(f.total_amount), 2) AS revenue
FROM fact_orders f
JOIN dim_customer c
    ON f.customer_key = c.customer_key
JOIN dim_product p
    ON f.product_key = p.product_key
JOIN dim_date d
    ON f.date_key = d.date_key
WHERE d.year = 2024
    AND c.loyalty_tier IN ('Gold', 'Platinum')
GROUP BY d.quarter, p.category
ORDER BY d.quarter, p.category;
