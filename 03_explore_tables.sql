-- Praktični rad: Databricks Free Edition
-- Izdvojeni SQL upiti iz rada na kursu Get Started with Databricks for Data Warehousing.
-- Pokretati pojedinačno u katalogu kursa, u šemi vintage_audio, nakon odgovarajućeg Setup-a.

-- Pregled prvih 10 proizvoda
SELECT *
FROM products
LIMIT 10;

-- Broj proizvoda po kategoriji
SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category
ORDER BY product_count DESC;

-- Pet najskupljih proizvoda
SELECT product_name, brand, list_price
FROM products
ORDER BY list_price DESC
LIMIT 5;

-- Poređenje A: broj prodavnica po regionu
-- Query A
SELECT
  region,
  COUNT(*) AS store_count
FROM stores
GROUP BY region
ORDER BY store_count DESC;

-- Poređenje B: broj prodavnica po regionu i državi
-- Query B
SELECT
  region,
  state,
  COUNT(*) AS store_count
FROM stores
GROUP BY region, state
ORDER BY store_count DESC;

-- Podaci za kružni grafikon: region i store_count
SELECT
  region,
  COUNT(*) AS store_count
FROM stores
GROUP BY region
ORDER BY store_count DESC;
