-- Author: NITU KUMARI
-- Schema for the Favorita store sales data
-- Grain of sales: one row per date, store and product family

CREATE TABLE sales (
    id          INTEGER PRIMARY KEY,
    date        DATE,
    store_nbr   INTEGER,
    family      VARCHAR(50),
    sales       NUMERIC,      -- fractional for items sold by weight
    onpromotion INTEGER       -- count of promoted items in the family
);

CREATE TABLE stores (
    store_nbr INTEGER PRIMARY KEY,
    city      VARCHAR(50),
    state     VARCHAR(50),
    type      CHAR(1),
    cluster   INTEGER
);