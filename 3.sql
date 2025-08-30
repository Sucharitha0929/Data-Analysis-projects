SELECT `Customer ID`,
       SUM(Total) AS total_spent,
       CASE
         WHEN SUM(Total) >= 500 THEN 'High'
         WHEN SUM(Total) >= 200 THEN 'Medium'
         ELSE 'Low'
       END AS spending_segment
FROM sales
GROUP BY `Customer ID`;
