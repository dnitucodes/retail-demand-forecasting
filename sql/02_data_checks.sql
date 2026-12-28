-- Author: NITU KUMARI
-- Data quality checks
-- Findings: no nulls or negative sales; 939,130 zero-sales rows;
-- 25 December is absent for 2013-2016

-- Null check
SELECT COUNT(*) - COUNT(date)        AS missing_date,
       COUNT(*) - COUNT(store_nbr)   AS missing_store,
       COUNT(*) - COUNT(family)      AS missing_family,
       COUNT(*) - COUNT(sales)       AS missing_sales,
       COUNT(*) - COUNT(onpromotion) AS missing_promo
FROM sales;

-- Negative and zero sales
SELECT COUNT(*) FILTER (WHERE sales < 0) AS negative_rows,
       COUNT(*) FILTER (WHERE sales = 0) AS zero_rows
FROM sales;

-- Missing calendar dates
SELECT d::date AS missing_date
FROM generate_series('2013-01-01'::date,
                     '2017-08-15'::date,
                     INTERVAL '1 day') AS d
WHERE NOT EXISTS (
    SELECT 1 FROM sales s WHERE s.date = d::date
);