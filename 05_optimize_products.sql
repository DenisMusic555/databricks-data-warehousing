-- Praktični rad: Databricks Free Edition
-- Izdvojeni SQL upiti iz rada na kursu Get Started with Databricks for Data Warehousing.
-- Pokretati pojedinačno u katalogu kursa, u šemi vintage_audio, nakon odgovarajućeg Setup-a.

-- Pregled tabele i metapodataka
DESCRIBE TABLE EXTENDED products;

-- Automatski izbor kolona za liquid clustering
ALTER TABLE products
CLUSTER BY AUTO;

-- Ručna optimizacija
OPTIMIZE products;

-- Istorija prije izmjena (zabilježiti trenutnu verziju)
-- The latest version number is the largest value in the 'version' column
DESCRIBE HISTORY products;

-- Dodavanje dva probna proizvoda (izvršiti samo jednom)
INSERT INTO products (product_id, product_name, category, list_price)
VALUES
('DEMO-A', 'Demo Turntable', 'Turntables', 999),
('DEMO-B', 'Demo Amplifier', 'Amplifiers', 999);

-- Dodavanje nove kolone (izvršiti samo jednom)
ALTER TABLE products
ADD COLUMNS (price_tier STRING);

-- Istorija poslije izmjena
-- Re-read the history to see your new versions
DESCRIBE HISTORY products;

-- Broj redova u trenutnoj verziji
-- Current row count (includes DEMO-A and DEMO-B)
SELECT COUNT(*) AS row_count_now FROM products;

-- Time Travel: verzija 3 iz sačuvanog notebook-a; po potrebi zamijeniti zabilježenom verzijom prije upisa
-- Row count as of version 3 (before the inserts)
SELECT COUNT(*) AS row_count_before FROM products VERSION AS OF 3;
