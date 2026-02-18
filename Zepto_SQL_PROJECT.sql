

-- CREATING DATABASE

create database zepto_project

use zepto_project

-- CREATING TABLE

create table zepto(
sku_id int identity(1,1) primary key,
category varchar(120),
name varchar(150) not null,
mrp decimal(8,2),
discountPercent decimal(5,2),
availableQunatity int,
discountSellingPrice decimal(8,2),
weightInGms int,
outOfStock bit,
quantity int
);

-- DATA EXPLORATION

select top 10 * from zepto

select count (*) from zepto

-- CHECKING FOR NULL VALUE

select * from zepto
where name is NULL
or
category is NULL
or
mrp is NULL
or
discountPercent is NULL
or
availableQunatity is NULL
or
discountSellingPrice is NULL
or
weightInGms is NULL
or
outOfStock is NULL
or
quantity is NULL


-- DIFFERENT PRODUCT CATEGORY

select distinct category from zepto
order by category


-- PRODUCT OUT OF STOCK VS IN STOCK

select outOfStock , count(sku_id) as item_in_stock from zepto
group by outOfStock


-- PRODUCT NAME PRESENT MULTIPLE TIMES

select name , count(sku_id) as count_of_name from zepto
group by name
having count(sku_id) > 1
order by count(sku_id) desc

-- DATA CLEANING

select * from zepto where mrp = 0 or discountSellingPrice = 0;

delete from zepto where mrp = 0;

update zepto
set mrp = mrp/100.0,
discountSellingPrice = discountSellingPrice/100.0;

-- Bussiness Insights

-- 1. Find top 10 best-value products based on discount percentage

select top 10 name,mrp,discountPercent,discountSellingPrice from zepto
order by discountPercent desc;

-- 2. Identify high-MRP products that are currently out of stock

select distinct name,mrp from zepto
where outOfStock = 1 and mrp > 300
order by mrp desc;


-- 3. Estimate potential revenue for each product category

select category, sum(discountSellingPrice*availableQunatity) total_revenue from zepto
group by category
order by total_revenue desc;

-- 4. Filter expensive products (MRP > ₹500) with minimal discount

select Distinct name,mrp,discountPercent from zepto
where mrp > 500 and discountPercent < 5
order by mrp,discountPercent desc;

-- 5. Rank top 5 categories offering highest average discounts

with cte as (
select category , avg(discountPercent) as avg_discount,
row_number() over (order by avg(discountPercent)desc) row
from zepto
group by category
)
select * from cte where row <=5


-- 6. Calculate price per gram for product above 100 gm and sort by best value

select distinct name, discountSellingPrice, 
(discountSellingPrice/weightInGms) as price_per_gram from zepto
where weightInGms>100
order by price_per_gram;

-- 7. Group products based on weight into Low, Medium, and Bulk categories

select distinct name,weightInGms,
case when weightInGms < 1000 then 'Low'
	 when weightInGms < 5000 then 'Medium'
	 else 'Bulk'
end as weight_category
from zepto

-- 8. Measured total inventory weight per product category

select category,sum(weightInGms*availableQunatity) total_weight from zepto
group by category
order by total_weight desc







