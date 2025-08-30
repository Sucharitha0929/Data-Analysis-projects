WITH monthly_sales AS (
  SELECT 
    Branch,
    MONTH(STR_TO_DATE(Date, '%d-%m-%Y')) AS Month,
    SUM(Total) AS Monthly_Total
  FROM sales
  GROUP BY Branch, MONTH(STR_TO_DATE(Date, '%d-%m-%Y'))
),
ranked_sales AS (
  SELECT *,
    ROW_NUMBER() OVER (PARTITION BY Branch ORDER BY Month) AS month_rank
  FROM monthly_sales
),
pivot_sales AS (
  SELECT 
    Branch,
    MAX(CASE WHEN month_rank = 1 THEN Monthly_Total END) AS first_month_sales,
    MAX(CASE WHEN month_rank = 2 THEN Monthly_Total END) AS second_month_sales
  FROM ranked_sales
  GROUP BY Branch
)
SELECT 
  Branch,
  first_month_sales,
  second_month_sales,
  ROUND(((second_month_sales - first_month_sales)/first_month_sales) * 100, 2) AS growth_rate
FROM pivot_sales
ORDER BY growth_rate DESC
LIMIT 1;
