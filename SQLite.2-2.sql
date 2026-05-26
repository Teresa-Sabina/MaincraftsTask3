select t1.month, t1.monthly_sales, (t1.monthly_sales - t2.monthly_sales) * 100.0 /t2.monthly_sales as Growth_Percentage
from (select strftime('%m', orderdate) as month, sum(sales) as monthly_sales from CustOrderExcelTask3 GROUP BY month) t1
JOIN (select strftime('%m', orderdate) as month, sum(sales) as monthly_sales from CustOrderExcelTask3 GROUP BY month) t2
ON CAST(t1.month AS INTEGER) = CAST(t2.month AS INTEGER) + 1;