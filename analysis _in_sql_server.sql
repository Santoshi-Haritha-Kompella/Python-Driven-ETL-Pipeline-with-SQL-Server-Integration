--1. SELECT TOP 10 HIGHEST REVENUE GENERATING PRODUCTS.
select top 10 (product_id), sum(sales_price) as sales 
from PROJECT1.dbo.df_orders
group by product_id
order by sales desc;

-- 2.SELECT TOP 5 HIGHEST SELLING PRODUCTS IN EACH REGION.
--select distinct region from PROJECT1.dbo.df_orders
WITH cte AS (
    SELECT
        region,
        product_id,
        SUM(sales_price) AS sales
    FROM PROJECT1.dbo.df_orders
    GROUP BY region, product_id
)
SELECT *
FROM (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY region ORDER BY sales DESC) AS rn
    FROM cte
) A
WHERE rn <= 5;

--3. MONTH WISE SALES COMPARISION FOR 2022 AND 2023

with cte as (
select year(order_date) as yr, month(order_date) as mn, sum(sales_price) as sales
from PROJECT1.dbo.df_orders
group by year(order_date), month(order_date)
--order by year(order_date), month(order_date)
)
select mn,
sum(case when yr=2022 then sales else 0 end) as sales_2022,
sum(case  when yr=2023 then sales else 0 end) as sales_2023
from cte
group by mn
order by mn

-- 4.FOR EACH CATEGORY WHICH MONTH HAS HIGHEST SALES

WITH cte AS (
    SELECT
        category,
        FORMAT(order_date, 'yyyyMM') AS order_year_month,
        sum(sales_price) as sales
    FROM PROJECT1.dbo.df_orders
    GROUP BY
        category,
        FORMAT(order_date, 'yyyyMM')
)
SELECT *
FROM (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY category ORDER BY sales DESC) AS rn
    FROM cte
) a
WHERE rn = 1;

--


