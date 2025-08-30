SELECT `Customer type`, `Product line`, SUM(Total) AS total_sales
FROM sales
GROUP BY `Customer type`, `Product line`
ORDER BY `Customer type`, total_sales DESC;
