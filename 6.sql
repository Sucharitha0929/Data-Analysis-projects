SELECT MONTH(Date) AS month, Gender, SUM(Total) AS total_sales
FROM sales
GROUP BY MONTH(Date), Gender
ORDER BY month, Gender;
