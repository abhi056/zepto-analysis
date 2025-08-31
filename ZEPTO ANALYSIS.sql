DROP table if exists zepto;

create table zepto(
ID serial primary key,
Category varchar(120),
Name VARCHAR(150) not null,	
MRP	numeric(8,2),
DiscountPercent	numeric(5,2),
AvailableQuantity	INT,
DiscountedSellingPrice	numeric(8,2),
WeightInGms	int,
OutOfStock	boolean,
Quantity int

);

select * from zepto limit 10;
select count(*) from zepto;

select * from zepto
where name is null
or
category is null;

select distinct category from zepto 
order by category;

SELECT OutOfStock, count(id) from zepto
group by OutOfStock;

--product name preseent multiple time
select name,count(id)as "numbers of id"
from zepto 
group by name
having count(id)>1
order by count(id) desc;


--data cleaning
select * from zepto 
where mrp=0 or DiscountedSellingPrice =0;

delete from zepto 
where mrp = 0;

update zepto
set mrp =mrp/100.0,
DiscountedSellingPrice =DiscountedSellingPrice/100.0;

--Found top 10 best-value products based on discount percentage
select distinct name,mrp,  DiscountPercent
from zepto
order by  DiscountPercent desc limit 10;


--Identified high-MRP products that are currently out of stock
select distinct name, mrp, OutOfStock	
from zepto
where OutOfStock = TRUE	and mrp>100
order by mrp	desc;

--Estimated potential revenue for each product category
select distinct category,
sum(DiscountedSellingPrice	 +AvailableQuantity)as total_revenue
from zepto
group by category
order by total_revenue;


--Filtered expensive products (MRP > ₹500) with minimal discount of 10%

select distinct name, mrp, discountPercent
 from zepto
 where mrp>500 and discountPercent <10
 order by mrp desc, discountpercent desc;

--Ranked top 5 categories offering highest average discounts
select category,  
round(avg(discountpercent),2) as average_discount
from zepto
group by category
order by average_discount desc
limit 5;


--Calculated price per gram to identify value-for-money products

select distinct name, WeightInGms,DiscountedSellingPrice, 
round((DiscountedSellingPrice/WeightInGms),2 )as price_per_gms
from zepto
where WeightInGms >=100
order by price_per_gms desc;


--Grouped products based on weight into Low, Medium, and Bulk categories
select distinct name, WeightInGms,
case when WeightInGms <1000 then 'low' 
	 when WeightInGms <5000 then 'medium'
	 	 else 'Bulk'
		  end as weight_category
from zepto;


--Measured total inventory weight per product category
select category,sum(WeightInGms + availablequantity) as total_weight_per_product
from zepto
group by category
order  by total_weight_per_product desc;
