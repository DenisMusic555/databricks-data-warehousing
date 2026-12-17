# Databricks Data Warehousing – praktični rad

## Opis

U okviru drugog dijela domaćeg zadatka radio sam na platformi Databricks Free Edition i prošao kurs *Get Started with Databricks for Data Warehousing*. Cilj praktičnog rada bio je da se upoznam sa pripremom podataka za skladište podataka, obradom podataka, SQL analizom i izradom poslovnih izvještaja. Koristio sam podatke kompanije Vintage Audio Co. iz nastavnog okruženja kursa.

## Tehnologije

- Databricks Free Edition (Serverless compute)
- SQL i Python/PySpark
- Unity Catalog i Delta tabele
- Auto Loader, Liquid Clustering i Time Travel
- Star Schema i Metric Views

## Sadržaj repozitorijuma

| Fajl | Sadržaj |
| --- | --- |
| [03_explore_tables.sql](03_explore_tables.sql) | Pregled proizvoda, grupisanje, najskuplji proizvodi i broj prodavnica po regionima. |
| [05_optimize_products.sql](05_optimize_products.sql) | Pregled i optimizacija Delta tabele, izmjene, istorija verzija i Time Travel. |
| [07_incremental_loading.py](07_incremental_loading.py) | Databricks notebook sa Auto Loader kodom i upitima za provjeru broja redova. |
| [08_star_schema_analysis.sql](08_star_schema_analysis.sql) | Analiza prihoda iz zvjezdaste šeme za određene kategorije kupaca. |
| [09_star_schema.sql](09_star_schema.sql) | Analiza prihoda po regionima i cjenovnim kategorijama. |
| [11_metric_views.sql](11_metric_views.sql) | Definisanje i korišćenje metrika za analizu prodavnica. |
| [capstone_project.sql](capstone_project.sql) | Završna analiza kategorija i kvartalnih prihoda, izvještajna tabela i Metric View. |

## Praktični rezultati

U prvoj vježbi analizirao sam 250 proizvoda i 30 prodavnica raspoređenih u četiri regiona. Kreirao sam upite za analizu prihoda po kategorijama, regionima i kvartalima. Pomoću Auto Loadera obrađivao sam nove CSV fajlove i koristio kontrolu broja redova za provjeru ponovnog učitavanja. Zvjezdasta šema povezuje centralnu tabelu narudžbina sa dimenzijama kupaca, proizvoda, prodavnica i datuma. U završnom projektu koristio sam Metric View za prikaz kvartalnih poslovnih rezultata za 2024. godinu.

## Kako pregledati i pokrenuti kod

Ovo je izdvojeni kod iz izabranih praktičnih vježbi, a ne samostalan paket podataka. Za izvršavanje je potreban Databricks Free Edition sa pripremljenim tabelama kursa u šemi `vintage_audio` i odgovarajućim Setup ćelijama originalnih notebook-ova.

1. Otvoriti originalni kurs i pripremiti radno okruženje pomoću njegove Setup ćelije za odgovarajuću vježbu.
2. Izabrati katalog kursa i šemu `vintage_audio`. SQL upite izvršavati pojedinačno u SQL Editoru ili notebook-u. Python fajl je u Databricks notebook source formatu.
3. Naredbe koje mijenjaju tabele ne pokretati više puta bez provjere trenutnog stanja. Za Time Travel provjeriti verziju iz istorije konkretne tabele. U vježbi 07 ponoviti samo Auto Loader ćeliju i uporediti broj redova prije i poslije.
4. Za vizualizaciju iz završnog projekta koristiti posljednji upit i stubičasti grafikon sa kvartalom na x-osi i prihodom na y-osi.

U repozitorijumu se nalazi izbor sačuvanih praktičnih rješenja. Originalni nastavni materijal, pomoćne skripte i CSV podaci nijesu ponovo distribuirani. Izvorni izvoz notebook-ova ne sadrži izvršene rezultate ćelija; za njih je potreban originalni workspace.

## Potvrda završetka kursa

Databricks Learning označio je kurs kao **Completed**. Ispod je isječak snimka ekrana sa oznakom završetka.

![Završen kurs u Databricks Learning-u](course_completed.png)

## Izvor

Databricks Academy / Databricks Learning – *Get Started with Databricks for Data Warehousing*, dostupan kroz [Databricks Free Edition](https://www.databricks.com/learn/free-edition). Kod je izdvojen i organizovan na osnovu praktičnih vježbi sa kursa; materijali i podaci kursa pripadaju njihovim nosiocima prava.
