SELECT DAYNAME(Date) AS weekday, SUM(Total) AS total_sales
FROM sales
GROUP BY weekday
ORDER BY FIELD(weekday, 'Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday');
