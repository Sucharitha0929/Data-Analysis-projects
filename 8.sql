SELECT DISTINCT s1.`Customer ID`
FROM sales s1, sales s2
WHERE s1.`Customer ID` = s2.`Customer ID`
  AND s1.`Invoice ID` != s2.`Invoice ID`
  AND ABS(DATEDIFF(s1.Date, s2.Date)) <= 30;
