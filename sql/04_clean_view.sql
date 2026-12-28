-- Author: NITU KUMARI
-- Modelling view: drops rows before each store-family's first sale,
-- so pre-launch zeros are not treated as zero demand.
-- Later zeros are retained.
-- Result: 3,000,888 rows reduced to 2,444,680.

CREATE OR REPLACE VIEW sales_clean AS
WITH first_sale AS (
    SELECT store_nbr,
           family,
           MIN(date) AS first_date
    FROM sales
    WHERE sales > 0
    GROUP BY store_nbr, family
)
SELECT s.*
FROM sales s
JOIN first_sale f
  ON s.store_nbr = f.store_nbr
 AND s.family = f.family
WHERE s.date >= f.first_date;

-- Row count before and after
SELECT (SELECT COUNT(*) FROM sales)       AS original_rows,
       (SELECT COUNT(*) FROM sales_clean) AS clean_rows;