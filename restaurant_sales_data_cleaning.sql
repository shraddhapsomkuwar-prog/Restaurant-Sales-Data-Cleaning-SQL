create database restaurant_analytics;
use restaurant_analytics;

use restaurant_analytics;
show tables;

use restaurant_analytics;

select count(*) from restaurant_sales_data;

-- DATA CLEANING

select *
from restaurant_sales_data;

-- 1. Remove Duplicates
-- 2. Standardize the Data
-- 3. NULL values or Blank values
-- 4. REMOVE COLUMNS

-- STAGING

CREATE TABLE restaurant_sales_data_staging
like restaurant_sales_data;

insert restaurant_sales_data_staging
select *
from restaurant_sales_data 
;

select *,
   row_number () over (partition by `Order ID`, `Customer ID`, `Category`, `Item`, `Price`, `Quantity`, `Order Total`, `Order Date`, `Payment Method`) AS row_num
   from restaurant_sales_data_staging;
   
   
with duplicate_cte as 
( select *,
   row_number () over (partition by `Order ID`, `Customer ID`, `Category`, `Item`, `Price`, `Quantity`, `Order Total`, `Order Date`, `Payment Method`) AS row_num
   from restaurant_sales_data_staging)
   
select *
from duplicate_cte
where row_num > 1
;

with duplicate_cte as 
( select *,
   row_number () over (partition by `Order ID`, `Customer ID`, `Category`, `Item`, `Price`, `Quantity`, `Order Total`, `Order Date`, `Payment Method`) AS row_num
   from restaurant_sales_data_staging)
   
delete 
from duplicate_cte
where row_num > 1;

CREATE TABLE `restaurant_sales_data_staging2` (
  `Order ID` text,
  `Customer ID` text,
  `Category` text,
  `Item` text,
  `Price` text,
  `Quantity` double DEFAULT NULL,
  `Order Total` double DEFAULT NULL,
  `Order Date` text,
  `Payment Method` text,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *
from restaurant_sales_data_STAGING2;

INSERT INTO restaurant_sales_data_STAGING2
select *,
   row_number () over (partition by `Order ID` , `Customer ID`, `Category`, `Item`, `Price`, `Quantity`, `Order Total` , `Order Date` , `Payment Method`) AS row_num
   from restaurant_sales_data_staging;
   
select *
from restaurant_sales_data_STAGING2
where row_num > 1
;

DELETE 
from restaurant_sales_data_STAGING2
where row_num > 1
;

select *
from restaurant_sales_data_STAGING2
where row_num > 1
;

select *
from restaurant_sales_data_STAGING2
;

-- STANDARDIZING DATA

SELECT Category, TRIM(Category) , Item, TRIM(Item), `Payment method` , trim(`payment method`)
FROM restaurant_sales_data_staging2;

UPDATE restaurant_sales_data_staging2
SET 
    Category = trim(Category),
    Item = TRIM(Item),
    `Payment Method`= TRIM(`Payment Method`) ;
    
SELECT DISTINCT Category 
from restaurant_sales_data_staging2 
order by 1 ;

SELECT DISTINCT `payment method`
from restaurant_sales_data_staging2 
order by 1 ;

SELECT DISTINCT Item
from restaurant_sales_data_staging2 
order by 1 ;

select distinct item
from restaurant_sales_data_staging2
where item like '%Chil%';

update restaurant_sales_data_staging2
set item = 'Beef Chilli'
where item like 'beef chil%';

select distinct item
from restaurant_sales_data_staging2
where item like '%Cheese%';

update restaurant_sales_data_staging2
set item = 'Cheese cake'
where item like 'cheese%cake%';

SELECT *
FROM restaurant_sales_data_staging2
WHERE Category LIKE 'Main%' ;

update restaurant_sales_data_staging2
set category = 'Main Course'
where category like 'main%' ;

select `order date` , str_to_date(`ORDER DATE` , '%Y-%m-%d')
FROM restaurant_sales_data_staging2 ;

update restaurant_sales_data_staging2
set `order date` = str_to_date(`order date` , '%Y-%m-%d') ;

select `order date`
from restaurant_sales_data_staging2;

ALTER TABLE restaurant_sales_data_staging2
MODIFY COLUMN `ORDER DATE` DATE ;

SELECT *
FROM restaurant_sales_data_staging2;

SELECT *
FROM restaurant_sales_data_staging2
where 
     `order id` is null or `order id` = ''
      or `customer id` is null or `customer id` = ''
      or category is null or category = ''
      or item is null or item = ''
      or price is null 
      or quantity is null
      or `order total` is null 
      or `order date` is null
      or `payment method` is null or `payment method` = '' ;
      
select r1.category, r1.price, r1.item, r2.item
from restaurant_sales_data_staging2 r1
join restaurant_sales_data_staging2 r2
on r1.Category = r2.Category
and r1.price = r2.price
where (r1.item is null or r1.item = '')
and r2.item is not null;

update restaurant_sales_data_staging2
set item = null
where item = '' ;

update restaurant_sales_data_staging2
set `payment method` = null where `payment method` = '' ;

update restaurant_sales_data_staging2 r1
join restaurant_sales_data_staging r2
  on r1.category = r2.category
and r1.price = r2.price 
set r1.item = r2.item
where r1.item is null
and r2.item is not null ;

select *
from restaurant_sales_data_staging2
where item is null ;

update restaurant_sales_data_staging2
set item = null  
where trim(item) = '';

update restaurant_sales_data_staging2
set price = null
where trim(price) = '' ;

select *
from restaurant_sales_data_staging2;

update restaurant_sales_data_staging2
set price = `order total`/Quantity
where price is null
and quantity is not null
and `order total` is not null;



alter table restaurant_sales_data_staging2
drop column row_num;
