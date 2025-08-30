SELECT s.*
FROM sales s
JOIN (
  SELECT `Product line`, AVG(Total) AS avg_total
  FROM sales
  GROUP BY `Product line`
) p ON s.`Product line` = p.`Product line`
WHERE s.Total > p.avg_total * 1.5 OR s.Total < p.avg_total * 0.5;
