---Monthly performance analysis
SELECT
	EXTRACT(YEAR FROM order_date) as year,
	EXTRACT(MONTH FROM order_date) as month,
	sum(sales) as monthly_sales,
	sum(profit) as monthly_profit
From ordertable
group by year,month
order by year,month;

---Growth rate calculating using subquery

SELECT t1.month,
	   t1.monthly_sales,
	   (t1.monthly_sales - t2.monthly_sales)/t2.monthly_sales*100 as growth_percentage
FROM 
	(select extract(month from order_date )as month,
	 sum(sales) as monthly_sales
	 from ordertable
	 group by month) as t1 

JOIN 
	(select extract(month from order_date )as month,
	 sum(sales) as monthly_sales
	 from ordertable
	 group by month)as t2
ON t1.month=t2.month +1;
	   
---using Case for business calculation

SELECT 
	  order_id ,
	  sales,
	  CASE 
	  	  when sales > 1000 then 'hig value'
		  when sales between 500 and 1000 then 'medium value'
		  else 'low value'
	  end as order_type
FROM ordertable;

---identify underperforming regions

select c.region,
	   sum(o.profit) as total_profit
from ordertable o
join customertable c
on o.customer_id =c.customer_id
group by c.region
having total_profit <10000;
