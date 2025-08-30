SELECT City, Payment, COUNT(*) AS count
FROM sales
GROUP BY City, Payment
ORDER BY City, count DESC;
