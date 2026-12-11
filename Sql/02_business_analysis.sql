create database superstore_project;
use superstore_project;

select count(*) as total_row from Superstore_orders;

select * from Superstore_orders limit 5;

select
	round(sum(Sales),2) as Total_sale,
	round(sum(Profit),2) as Total_Profit,
	count(*) as Total_Orders
from Superstore_orders
;

select 
	Discount_Bucket,
	count(*) as Total_Orders,
    round(sum(Sales),2) as Total_sale,
	round(sum(Profit),2) as Total_Profit
from Superstore_orders
group by Discount_Bucket
;

select
	`Sub-Category`,
    round(sum(Sales),2) as Total_sale,
	round(sum(Profit),2) as Total_Profit
from Superstore_orders
group by `Sub-Category`
order by Total_Profit
limit 5
;

select
	Region,
	round(sum(Sales),2) as Total_sale,
	round(sum(Profit),2) as Total_Profit,
    round((sum(Profit) / sum(Sales))*100,2) as Profit_Margin_Pct
from Superstore_orders
group by Region
order by Total_Profit desc
;

select
	Order_Year,
    count(*) as Total_Order,
    round(sum(Sales),2) as Total_sale,
	round(sum(Profit),2) as Total_Profit
from Superstore_Orders
group by Order_Year
order by Order_year
;

with Ranked_Products as (
select 
	Category,
    `Product Name`,
	round(sum(Sales),2) as Total_Sale,
	round(sum(Profit),2) as Total_Profit,
    dense_rank() over(partition by Category
	order by sum(Profit) desc) as Profit_Rank
from Superstore_Orders
group by Category ,`Product Name`
order by Category
)

SELECT Category,
		`Product Name`,
		Total_Sale,
        Total_Profit,
        Profit_Rank
from Ranked_Products
where Profit_Rank <=3
order by Category,Profit_Rank;