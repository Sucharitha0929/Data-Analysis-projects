SELECT Branch, `Product line`, 
       SUM(`gross income`) - SUM(cogs) AS profit
FROM sales
GROUP BY Branch, `Product line`
ORDER BY Branch, profit DESC;

