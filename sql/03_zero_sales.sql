-- Author: NITU KUMARI
-- Zero-sales analysis
-- Findings: BOOKS (97%) and BABY CARE (94.1%) are mostly zeros;
-- some stores record their first sale years after 2013

-- Zero-sales share by product family
SELECT family,
       ROUND(100.0 * COUNT(*) FILTER (WHERE sales = 0) / COUNT(*), 1) AS zero_pct
FROM sales
GROUP BY family
ORDER BY zero_pct DESC
LIMIT 10;

-- Latest-starting stores
SELECT store_nbr,
       MIN(date) AS first_sale_date
FROM sales
WHERE sales > 0
GROUP BY store_nbr
ORDER BY first_sale_date DESC
LIMIT 10;