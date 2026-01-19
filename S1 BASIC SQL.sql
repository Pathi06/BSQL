create database S1
GO
USE  S1

select*from sales.customers

select*from sales.order_items

SELECT order_id,item_id,discount from sales.order_items

--top--

SELECT TOP(40)  * FROM sales.order_items

SELECT TOP(40)PERCENT  * FROM sales.order_items



--WHERE--

SELECT * FROM sales.order_items
WHERE list_price = 1680.99;

SELECT * FROM sales.order_items
WHERE order_id = 510;

SELECT * FROM sales.order_items
WHERE list_price = 3999.99 AND quantity = 2
SELECT * FROM sales.order_items

SELECT * FROM sales.order_items
WHERE item_id = 5 OR discount = 0.05
SELECT * FROM sales.order_items

SELECT * FROM sales.order_items
WHERE item_id != 3
SELECT * FROM sales.order_items


SELECT * FROM sales.order_items
WHERE list_price>2000 AND list_price>5000
ORDER BY list_price
SELECT * FROM sales.order_items

SELECT * FROM sales.order_items
WHERE 2000 >list_price AND list_price>5000
ORDER BY list_price
SELECT * FROM sales.order_items

SELECT * FROM sales.order_items
WHERE list_price BETWEEN 2000 AND 11000
ORDER BY list_price
SELECT * FROM sales.order_items

SELECT * FROM sales.order_items
WHERE list_price>= 2000
ORDER BY list_price
SELECT * FROM sales.order_items

SELECT * FROM sales.order_items
WHERE list_price <= 5000
ORDER BY list_price
SELECT * FROM sales.order_items

SELECT * FROM sales.order_items
WHERE product_id IN(20)
SELECT * FROM sales.order_items

SELECT * FROM sales.order_items
WHERE product_id IN(20,10)
SELECT * FROM sales.order_items


SELECT * FROM sales.order_items
WHERE product_id LIKE (20)
SELECT * FROM sales.order_items

SELECT * FROM sales.order_items
WHERE list_price LIKE '5%'
SELECT * FROM sales.order_items

SELECT * FROM sales.order_items
WHERE list_price LIKE '%9'
SELECT * FROM sales.order_items

SELECT * FROM sales.order_items
WHERE list_price LIKE '_8%'
SELECT * FROM sales.order_items


--ORDER BY--


SELECT * FROM sales.staffs

SELECT * FROM sales.staffs
WHERE first_name LIKE '[A-M]%'
ORDER BY first_name
SELECT * FROM sales.staffs


SELECT * FROM sales.staffs
WHERE first_name LIKE '[^A-M]%'
ORDER BY first_name
SELECT * FROM sales.staffs

SELECT * FROM sales.staffs
WHERE first_name NOT LIKE '[A-M]%'
ORDER BY first_name


SELECT * FROM sales.customers
ORDER BY   first_name DESC

SELECT * FROM sales.customers
ORDER BY   first_name,last_name

SELECT last_name FROM sales.customers
ORDER BY   first_name DESC

SELECT * FROM sales.staffs

SELECT  email FROM sales.customers
ORDER BY   first_name

SELECT  first_name,email FROM sales.customers
ORDER BY   1,2

SELECT  first_name,email FROM sales.customers
ORDER BY   LEN(first_name)

SELECT
  first_name [First Name],
  last_name [Last Name],
  phone AS Phone,
  email AS 'Phone Number',
  street [Locality],
  city [District],
  state [State],
  zip_code [Pin Code]
FROM sales.customers
order by[Pin Code]

use S1

--JOIN--

select * from production.products
select * from production.brands



-- all column--
SELECT*
FROM production.products pp
INNER JOIN production.brands pb
ON pp.brand_id = pb.brand_id

--specific column 2 column--
SELECT product_name,product_id,list_price
FROM production.products pp
INNER JOIN production.brands pb
ON pp.brand_id = pb.brand_id

--specific column 2 column--
select product_id,product_name,pc.category_id,pc.category_name,list_price 
from production.products pp
INNER JOIN production.categories pc
ON pp.category_id = pc.category_id


--specific column 3 column--


select 
product_id,product_name,
pb.brand_id,pb.brand_name,
pc.category_id,pc.category_name,
list_price 
from production.products pp
INNER JOIN production.brands pb
ON pp.brand_id = pb.brand_id
INNER JOIN production.categories pc
ON pp.category_id = pc.category_id

select*from production.products         --321--
select*from production.brands           --9--
select*from production.categories       --7--

--Left join--
select product_name, soi.order_id 
from production.products pp
LEFT JOIN sales.order_items soi
ON pp.product_id = soi.product_id

--Right join--
select product_name, soi.order_id 
from production.products pp
RIGHT JOIN sales.order_items soi
ON pp.product_id = soi.product_id

select product_name, soi.order_id 
from sales.order_items soi
RIGHT JOIN production.products pp
ON pp.product_id = soi.product_id


--get gross net and loss of 2 column--


SELECT 
soi.product_id, 
product_name, 
SUM(soi.list_price*quantity) AS [Gross Sales],
SUM(soi.list_price*quantity*(1-soi.discount)) AS [Net Sales],
SUM(soi.list_price*quantity) - SUM(soi.list_price*quantity*(1-soi.discount)) AS [Loss Amount]
from sales.order_items soi
INNER JOIN production.products pp
ON pp.product_id = soi.product_id
GROUP BY soi.product_id, 
product_name
ORDER BY soi.product_id

--above same for sales.order_item from orser_id--

SELECT 
soi.order_id, 
SUM(soi.list_price*quantity) AS [Gross Sales],
SUM(soi.list_price*quantity*(1-soi.discount)) AS [Net Sales],
SUM(soi.list_price*quantity) - SUM(soi.list_price*quantity*(1-soi.discount)) AS [Loss Amount]
from sales.order_items soi
GROUP BY soi.order_id 
ORDER BY soi.order_id 

---store wise quantity of product and gross per product--
store wiseproduct store wise
                              quater wise



select*from sales.stores
select*from sales.order_items
select*from sales.orders
select*from sales.customers
select*from sales.staffs

SELECT*FROM sales.stores ss
INNER JOIN sales.order_items soi   
ON soi.order_id = so.order_id
GROUP BY order_id,store_id


---store wise quantity of product and gross per product--

select ss.store_id
GROUP BY ss.store_id
store_name ,
soi.order_id 
ORDER BY soi.order_id,
quantity,
list_price,
Sum (soi.list_price*quantity) AS [Gross Sales]
from
sales.order_items soi
inner join
sales.orders so
on 
soi.order_id = so.order_id
inner join 
sales.stores ss
on 
ss.store_id = so.store_id



--store wise qutarely sales and  gross sales--


select*from sales.stores
select*from sales.order_items
select*from sales.orders



--store_id,product_id,quantity,list_price--
use s1

select * from sales.stores

select * from sales.orders
select * from sales.order_items


select store_id,product_id,quantity,list_price,shipped_date
from sales.orders so
inner join sales.order_items soi
on so.order_id = soi.order_id
where order_date BETWEEN '2016-01-03' AND '2016-04-29' AND store_id = 1


select ss.store_id,ss.store_name,so.order_date,so.order_id,
SUM(soi.list_price)
from sales.stores ss
INNER JOIN  sales.orders so
ON ss.store_id = so.store_id
INNER JOIN sales.order_items soi
ON so.order_id = soi.order_id
GROUP BY
ss.store_id,ss.store_name,so.order_date,so.order_id



--Store ID, Store Name, Gross Sale, Net Sales, Loss Amount 2016-1-1 to 2016-04-30

select ss.store_id,ss.store_name,
SUM(soi.list_price * soi.quantity) AS [Gross Sales],
SUM(soi.list_price * soi.quantity*(1-soi.discount)) AS [Net Sales],
SUM(soi.list_price * soi.quantity) - SUM(soi.list_price * soi.quantity*(1-soi.discount)) AS [Loss Amount]
from sales.stores ss
INNER JOIN  sales.orders so
ON ss.store_id = so.store_id
INNER JOIN sales.order_items soi
ON so.order_id = soi.order_id
where so.order_date BETWEEN '2016-01-01' AND '2016-04-30'
GROUP BY
ss.store_id,ss.store_name













select ss.store_id,ss.store_name,
SUM(soi.list_price * soi.quantity) AS [Gross Sales],
SUM(soi.list_price * soi.quantity*(1-soi.discount)) AS [Net Sales],
SUM(soi.list_price * soi.quantity) - SUM(soi.list_price * soi.quantity*(1-soi.discount)) AS [Loss Amount]
from sales.stores ss
INNER JOIN  sales.orders so
ON ss.store_id = so.store_id
INNER JOIN sales.order_items soi
ON so.order_id = soi.order_id
where so.order_date BETWEEN '2016-01-01' AND '2016-04-30'
GROUP BY
ss.store_id,ss.store_name



select ss.store_id,ss.store_name,
SUM(soi.list_price * soi.quantity) AS [Gross Sales],
SUM(soi.list_price * soi.quantity*(1-soi.discount)) AS [Net Sales],
SUM(soi.list_price * soi.quantity) - SUM(soi.list_price * soi.quantity*(1-soi.discount)) AS [Loss Amount]
from sales.stores ss
INNER JOIN  sales.orders so
ON ss.store_id = so.store_id
INNER JOIN sales.order_items soi
ON so.order_id = soi.order_id
where so.order_date BETWEEN '2016-01-01' AND '2016-04-30'
GROUP BY
ss.store_id,ss.store_name






select ss.store_id,ss.store_name,
SUM(soi.list_price * soi.quantity) AS [Gross Sales],
SUM(soi.list_price * soi.quantity*(1-soi.discount)) AS [Net Sales],
SUM(soi.list_price * soi.quantity) - SUM(soi.list_price * soi.quantity*(1-soi.discount)) AS [Loss Amount]
from sales.stores ss
INNER JOIN  sales.orders so
ON ss.store_id = so.store_id
INNER JOIN sales.order_items soi
ON so.order_id = soi.order_id
where YEAR(so.order_date) = '2016'
GROUP BY
ss.store_id,ss.store_name

select ss.store_id,ss.store_name,
SUM(soi.list_price * soi.quantity) AS [Gross Sales],
SUM(soi.list_price * soi.quantity*(1-soi.discount)) AS [Net Sales],
SUM(soi.list_price * soi.quantity) - SUM(soi.list_price * soi.quantity*(1-soi.discount)) AS [Loss Amount]
from sales.stores ss
INNER JOIN  sales.orders so
ON ss.store_id = so.store_id
INNER JOIN sales.order_items soi
ON so.order_id = soi.order_id
where MONTH(so.order_date) = '01'
GROUP BY
ss.store_id,ss.store_name

select ss.store_id,ss.store_name,
SUM(soi.list_price * soi.quantity) AS [Gross Sales],
SUM(soi.list_price * soi.quantity*(1-soi.discount)) AS [Net Sales],
SUM(soi.list_price * soi.quantity) - SUM(soi.list_price * soi.quantity*(1-soi.discount)) AS [Loss Amount]
from sales.stores ss
INNER JOIN  sales.orders so
ON ss.store_id = so.store_id
INNER JOIN sales.order_items soi
ON so.order_id = soi.order_id
where DAY(so.order_date) = '01'
GROUP BY
ss.store_id,ss.store_name

--Join sales.orders with sales.customers to fetch order details with customer names.--

select* from sales.orders
select*from sales.customers

select 
order_id,
sc.customer_id,
sc.first_name +' '+sc.last_name AS [Customer Name],
city
from
sales.orders ss
inner join
sales.customers sc
on 
ss.customer_id = sc.customer_id
group by
order_id,
sc.customer_id,
first_name,
city,
last_name


--Fetch all customers and their order details (if available).--
--Fetch all orders and their respective customer names (if customers exist).--


SELECT * FROM sales.customers
SELECT * FROM sales.orders

select 
   so. customer_id,
   first_name+' '+last_name as [Costumer_name],
   order_status,
   order_date,
   shipped_date
from 
   sales.customers sc
inner join 
   sales.orders so
on  
   sc.customer_id = so.customer_id
order by
   so. customer_id,
   first_name,
   last_name,
   order_status,
   order_date,
   shipped_date
    
--List all combinations of products and stores (Cartesian product).--













--Find managers and their subordinates in the sales.staffs table--

select* from sales.staffs 
select* FROM sales.stores





--Fetch order details along with product names and customer names.--

SELECT * FROM sales.order_items
SELECT * FROM sales.customers
SELECT * FROM sales.orders

SELECT * FROM production.products
SELECT * FROM sales.order_items
SELECT * FROM sales.customers
SELECT * FROM sales.orders

	select 
	pp.product_id,
	pp.product_name,
	soi.order_id,
	so.customer_id,
	order_status,
	order_date,
	shipped_date,
	first_name+'  '+last_name as[Costumer_Name]
	from
	   production.products pp
	inner join
	   sales.order_items soi
	on 
	   pp.product_id = soi.product_id
	inner join 
	  sales.orders so
	on 
	   soi.order_id = so.order_id
	inner join 
	   sales.customers sc
	on 
	   so.customer_id = sc.customer_id
	order by
	pp.product_id,
	pp.product_name,
	soi.order_id,
	so.customer_id,
	order_status,
	order_date,
	shipped_date,
	first_name,
	last_name


	--Find the total quantity of products sold by each store.--

	SELECT * FROM sales.stores
	SELECT * FROM sales.orders
	SELECT * FROM sales.order_items


select
 ss.store_id,
 store_name,
 so.order_id,
 quantity,
 list_price,
sum 
 (soi.quantity) as [Total Quantity]
from 
 sales.stores ss
 inner join 
 sales.orders so
on
 ss.store_id = so.store_id
 inner join 
 sales.order_items soi
on
 so.order_id = soi.order_id
 group by
 ss.store_id,
 store_name,
 so.order_id,
 quantity,
 list_price
order by
 ss.store_id,
 store_name,
 so.order_id,
 quantity,
 list_price

 


 --Join with Multiple Foreign Keys--

 SELECT * FROM production.categories
SELECT * FROM production.brands
SELECT * FROM production.products
SELECT * FROM production.stocks

SELECT * FROM sales.customers
SELECT * FROM sales.stores
SELECT * FROM sales.staffs
SELECT * FROM sales.orders
SELECT * FROM sales.order_items

select * 
from production.categories pc
inner join production.products pp
on pc.category_id = pp.category_id
inner join production.brands pb
on pp.brand_id = pb.brand_id
inner join production.stocks ps
on pp.product_id = ps.product_id
inner join sales.orders so
on so.store_id = ps.store_id
inner join sales.order_items soi
on so.order_id = soi.order_id
inner join sales.staffs ss
on so.staff_id = ss.staff_id
inner join sales.stores sss
on so.store_id = sss.store_id
inner join sales.customers sc
on so.customer_id = sc.customer_id

--clause--
--16/1/25--

--1. GROUP BY Example Find the total quantity of products available in each store from the production.stocks table.--

SELECT*FROM production.stocks

SELECT store_id,sum(quantity) AS [Total Quantity]
FROM production.stocks
GROUP BY store_id


--2. HAVING Clause Example Find stores where the total quantity of products exceeds 500.--

SELECT*FROM production.stocks


SELECT store_id,sum(quantity) AS [Total Quantity]
FROM production.stocks
GROUP BY store_id
HAVING SUM(quantity)>500


--3. Subquery Example 1: Scalar Subquery Find the name of the store that has the highest total product quantity.--

SELECT*FROM sales.stores
SELECT*FROM sales.orders
SELECT*FROM sales.order_items

SELECT
   ss.store_name
FROM 
  sales.stores
WHERE
    ss.store_id = (SELECT so.store_id
	            FROM sales.orders
			    WHERE so.order_id =(SELECT soi.order_id
				                      WHERE SUM(quantity)
									 ORDER BY   ss.store_name)
									  )

				--


--Subquery Example 2: Correlated Subquery Find all products that are sold in more than one store.-
				    

   

select*from sales.customers
select*from sales.order_items
select*from sales.orders
select*from sales.stores

select*from production.products
select*from production.brands
select*from production.categories
select*from production.stocks

select prodduct_id,product_name
from production.products pp
where pp.production_id = (select  ps.production_id
                              from production.stocks 
							   where  )

--incomplete--

-- CROSS JOIN Example List all possible combinations of product names and store names.--

SELECT pp.product_name,ss.store_name
FROM production.products pp
CROSS JOIN sales.stores ss

--8. FULL OUTER JOIN Example Find all products and their stock quantities in stores, including products that are not stocked in any store and stores that have no stock.--



SELECT pp.product_name,
       pp.product_id,
       ps.store_id
FROM 
       production.products pp
FULL OUTER JOIN
      production.stocks ps
ON
      pp.product_id = ps.product_id

--. Self Join Example: Staff and Their Managers Find the names of staff members along with their managers from the sales.staffs table.

select* from sales.staffs 
select 
       staff_id,
	   manger_id,
	   ss.first_name+' '+ss.last_name AS [NAME]
from 
       sales.staffs ss
inner join
        sales.staffs s
on
   ss.first_name = s.first_name
group by
   staff_id,
	manger_id,
	first_name
   



SELECT 
    column1,
    column2,
    ...
FROM 
    table_name alias1
JOIN 
    table_name alias2
ON 
    alias1.column = alias2.column;

------------incomplete------------------- 16/1/25--------------------

-------------------17/1/25-------------------

CTE SYNTAX

/*
WITH expression_name [ ( column_name [,...n] ) ] 
AS 
( CTE_query_definition )
*/


------------- find product name, brand name,category name ------------
select* from production.products
select*from production.brands
select*from production.categories

WITH CTE_ProductionINfo(product_name,brand_name,category_name)
AS
(
SELECT product_name,brand_name,category_name
FROM production.products PP
INNER JOIN production.brands pb
ON pp.brand_id = pb.brand_id
INNER JOIN production.categories pc
on pp.category_id = pc.category_id
group by product_name,brand_name,category_name
)
SELECT*FROM CTE_ProductionINfo

------------find the total amount of sales done by each staff in particular year-------------

SELECT*FROM sales.orders
SELECT*FROM sales.order_items
SELECT*FROM sales.staffs



WITH CTE_Sales_Info(staff,sales,year)
AS
(
SELECT first_name+' '+last_name AS [Staff Name],
SUM(quantity * list_price * (1-discount)),
YEAR(order_date)
FROM sales.orders so
INNER JOIN sales.order_items soi
ON so.order_id = soi.order_id
INNER JOIN sales.staffs ss
ON so.staff_id = ss.staff_id
GROUP BY 
first_name + ' ' + last_name,
year(order_date)
)
SELECT *FROM CTE_Sales_Info

----find the average number of order delivered by staff----

SELECT * FROM sales.orders

WITH CTE_Sales
AS
(
SELECT staff_id,
		COUNT(*) order_count
		FROM sales.orders
		WHERE YEAR(order_date) = 2016
		GROUP BY staff_id
)
SELECT AVG(order_count) AS [Average_number_of_order]
FROM CTE_Sales;

/*
WITH cte_First()
AS
(query),
cte_Second()
AS
(query),
cte_Third()
AS
(query)
*/

------------------------------------find catgory id,catgory name,product name ans sales--------------------------
SELECT*FROM sales.orders
SELECT*FROM sales.order_items
SELECT* FROM production.products
SELECT* FROM production.categories
--1--
WITH cte_category_counts (
    category_id, 
    category_name, 
    product_count
)
AS (
    SELECT 
        c.category_id, 
        c.category_name, 
        COUNT(p.product_id)
    FROM 
        production.products p
        INNER JOIN production.categories c 
            ON c.category_id = p.category_id
    GROUP BY 
        c.category_id, 
        c.category_name
),
cte_category_sales(category_id, sales) AS (
    SELECT    
        p.category_id, 
        SUM(i.quantity * i.list_price * (1 - i.discount))
    FROM    
        sales.order_items i
        INNER JOIN production.products p 
            ON p.product_id = i.product_id
        INNER JOIN sales.orders o 
            ON o.order_id = i.order_id
    WHERE order_status = 4 -- completed
    GROUP BY 
        p.category_id
) 

SELECT 
    c.category_id, 
    c.category_name, 
    c.product_count, 
    s.sales
FROM
    cte_category_counts c
    INNER JOIN cte_category_sales s 
        ON s.category_id = c.category_id
ORDER BY 
    c.category_name;
------------------------------------------------------------------------------------------------------------------------------------------

CREATE TABLE SourceData
(
    ID INT PRIMARY KEY,
    Name NVARCHAR(100),
    Amount DECIMAL(10, 2)
);

CREATE TABLE TargetData
(
    TargetID INT PRIMARY KEY,
    TargetName NVARCHAR(100),
    TargetAmount DECIMAL(10, 2)
);


INSERT INTO SourceData (ID, Name, Amount)
VALUES
(5, 'Alice', 110.00),
(6, 'Bob', 210.00),
(7, 'Charlie', 350.00),
(8, 'David', 400.00);



select * from SourceData;


select * from TargetData;
----------------------------7. Cross Apply and Outer Apply"  H/W-----------------------------

use S1

select*from sales.customers
select*from sales.order_items
select*from sales.orders
select*from sales.stores

select*from production.products
select*from production.brands
select*from production.categories
select*from production.stocks

--- Cross join---

/*
SELECT columns
FROM Table1
CROSS APPLY FunctionOrSubquery(Table1.Column) AS Alias;
*/



select soi.order_id 
from sales.order_items soi
cross apply 
( select customer_id
from sales.orders so
where so.order_id = soi. order_id)
AS ID

select product_name product_id
from production.products pp
cross apply
(select quantity 
from production.stocks ps
where ps.product_id = pp.product_id)
AS P


---------------Outer Apply-----------------------------
/*
SELECT columns
FROM Table1
OUTER APPLY FunctionOrSubquery(Table1.Column) AS Alias;
*/

select*
from production.products pp
outer apply
(select quantity 
from production.stocks ps
where ps.product_id = pp.product_id)
AS P

------------------------------------------------------------------------



--------------------------2. String Functions-------------------------------------------------------------------------------------------------

--LEN()--

/*
SELECT LEN('Hello') AS Length; -- SQL Server
SELECT LENGTH('Hello') AS Length; -- MySQL/Oracle/PostgreSQL
*/

SELECT  first_name, LEN(first_name) FROM sales.customers;
SELECT first_name FROM sales.customers;

---UPPER/LOWER CASE----------
/*
SELECT UPPER('hello') AS Uppercase;

SELECT LOWER('HELLO') AS Lowercase;

*/


SELECT UPPER(first_name) FROM sales.customers;


SELECT LOWER(first_name) FROM sales.customers;

--------------SUBSTRING-------------
/*
SELECT SUBSTRING('Hello World', 1, 5) AS Substring; -- SQL Server
*/

SELECT first_name,SUBSTRING(first_name,2,2) FROM AS[NAME] sales.customers;

---------REPLACE----------------

SELECT product_name,REPLACE(product_name, 'Surly', 'PRATHAM') AS [NEW]FROM production.products;

--------------------------------------3. Date and Time Functions-------------------------------------------------------------------------------------------------------------------

----Get Current Date and Time--

/*
SELECT GETDATE() AS CurrentDateTime;
*/

SELECT GETDATE() AS [Current Date];

---Extracting Parts of Date and Time-------

/*year
SELECT YEAR(GETDATE()) AS Year;
*/

SELECT YEAR ( GETDATE() ) AS Year;

/*month 
SELECT MONTH(GETDATE()) AS Month;
*/

SELECT MONTH(GETDATE()) AS Month;

/* date
SELECT DAY(GETDATE()) AS Day;
*/

SELECT DAY(GETDATE()) AS Day;

-------Formatting Date and Time-----
/*
SELECT FORMAT(GETDATE(), 'yyyy-MM-dd') AS FormattedDate;
SELECT FORMAT(GETDATE(), 'MM/dd/yyyy HH:mm:ss') AS FormattedDateTime;
*/

SELECT FORMAT(GETDATE(), 'yyyy-MM-dd') AS FormattedDate;
SELECT FORMAT(GETDATE(), 'MM/dd/yyyy HH:mm:ss') AS FormattedDateTime;

--------Date Arithmetic---------------

---ADDDATE--------
/* 
SELECT DATEADD(DAY, 7, GETDATE()) AS Add7Days;
SELECT DATEADD(MONTH, -1, GETDATE()) AS Subtract1Month;
*/

SELECT DATEADD(DAY, 7, GETDATE()) AS Add7Days;
SELECT DATEADD(MONTH, -1, GETDATE()) AS Subtract1Month;

-----DIFFDATE--------

/*
SELECT DATEDIFF(DAY, '2025-01-01', GETDATE()) AS DaysDifference;
SELECT DATEDIFF(YEAR, '2000-01-01', GETDATE()) AS YearsDifference;
*/

SELECT DATEDIFF(DAY, '2025-01-01', GETDATE()) AS DaysDifference;
SELECT DATEDIFF(YEAR, '2000-01-01', GETDATE()) AS YearsDifference;

------------------------------------------------------------------
-- DATEFROMPARTS
SELECT DATEFROMPARTS(2025, 1, 10) AS ConstructedDate;

-- DATETIME2FROMPARTS
SELECT DATETIME2FROMPARTS(2025, 1, 10, 14, 30, 0, 0, 7) AS ConstructedDateTime2;

-- DATETIMEOFFSETFROMPARTS
SELECT DATETIMEOFFSETFROMPARTS(2025, 1, 10, 14, 30, 0, 0, -300, 7) AS DateTimeOffset;

-- TIMEFROMPARTS
SELECT TIMEFROMPARTS(14, 30, 0, 0, 0) AS ConstructedTime;
--------------------------------------------------------------------------------
-- ISDATE
SELECT ISDATE('2025-01-01') AS IsValid;  -- Returns 1 if valid, 0 otherwise

-----------------------------------------------------------------
-- DATEADD
SELECT DATEADD(DAY, 7, GETDATE()) AS Add7Days;

-- EOMONTH
SELECT EOMONTH(GETDATE(), 1) AS EndOfNextMonth;

-- SWITCHOFFSET
SELECT SWITCHOFFSET(SYSDATETIMEOFFSET(), '+05:30') AS AdjustedTime;

-- TODATETIMEOFFSET
SELECT TODATETIMEOFFSET(SYSDATETIME(), '+02:00') AS WithOffset;
------------------------------------

-------------------------------------------4. Mathematical Functions-------------------------------------------------------------------------------------------------------------------


------ABS-------


SELECT ABS(-15) AS AbsoluteValue;


----CELEING--------


SELECT CEILING(4.2) AS CeilingValue; 
SELECT CEILING(-4.2) AS CeilingValue; 


---FLOOR--------------


SELECT FLOOR(4.8) AS FloorValue; 
SELECT FLOOR(-4.8) AS FloorValue; 



---ROUND-------------


SELECT ROUND(123.4567, 2) AS RoundedValue; 

------------AVG-------------

SELECT AVG(list_price) FROM sales.order_items;
SELECT ROUND(AVG(list_price),3) FROM sales.order_items;
SELECT ROUND(123.4567, -1) AS RoundedValue; 


-------------------------------------------------- 5. System Functions---------------------------------------------------------------



-----------1.CAST--

	   SELECT CAST('123' AS INT) AS ConvertedValue;
  

---------2.CONVERT--------
 
	   SELECT CONVERT(VARCHAR, GETDATE(), 103) AS ConvertedDate;
 

-----------3.CHOOSE-----
   
	   SELECT CHOOSE(2, 'Apple', 'Banana', 'Cherry') AS Fruit;
   
---------------4.ISNULL---------------------
  
	   SELECT ISNULL(NULL, 'Default Value') AS Result;

------------5. ISNUMERIC-----------

	   SELECT ISNUMERIC('1234') AS IsNumeric;

----------------6.IIF----------------
 
	   SELECT IIF(5 > 3, 'True', 'False') AS Result;
   

----------7.-TRY_CAST-----------------
 
	   SELECT TRY_CAST('abc' AS INT) AS TryCastResult;

------------------8.TRY_CONVERT----------
  
	   SELECT TRY_CONVERT(INT, '123') AS TryConvertResult;
   

------------------9.TRY_PARSE--------------------
   
	   SELECT TRY_PARSE('2025-01-20' AS DATE) AS TryParseResult;


--------------10.Convert datetime to string------------

		SELECT CONVERT(VARCHAR, GETDATE(), 120) AS DateTimeToString;
    

---------------11.Convert string to datetime----------------
   
		SELECT CONVERT(DATETIME, '2025-01-20 10:00:00', 120) AS StringToDateTime;
 


------------------12.Convert datetime to date-------------
  
		SELECT CONVERT(DATE, GETDATE()) AS DateOnly;
   

----------13.GENERATE_SERIES()** (for systems like PostgreSQL or certain other SQL variants)-------
   
		SELECT * FROM GENERATE_SERIES(1, 5) AS numbers;
   
----------- 6. Sorting and Partitioning using Over Clause H/W--------------------------------------------------------------------
SELECT*FROM sales.order_items
-----------sorting---------------------
SELECT 
    Order_id
    list_price,
    RANK() OVER (ORDER BY list_price DESC) AS OrderRank
FROM sales.order_items;

-----------------------Partitioning----------------------

SELECT 
    Order_id
    list_price,
    RANK() OVER (PARTITION BY item_id ORDER BY list_price DESC) AS OrderRank
FROM sales.order_items;

-----------------------------------------------------7. Window Functions--------------------------------------------------------------------------

-------CUME_DIST – Cumulative Distribution---

SELECT 
    Order_id
    list_price,
    CUME_DIST () OVER (PARTITION BY item_id ORDER BY list_price DESC) AS OrderRank
FROM sales.order_items;

---DENSE_RANK – Dense Ranking---
SELECT 
    Order_id
    list_price,
    DENSE_RANK() OVER (PARTITION BY item_id ORDER BY list_price DESC) AS OrderRank
FROM sales.order_items;

------FIRST_VALUE – First Value in Partition--------------------

SELECT 
    Order_id
    list_price,
    FIRST_VALUE (list_price) OVER (PARTITION BY item_id ORDER BY list_price DESC) AS OrderRank
FROM sales.order_items;

-------------LAG – Access to Previous Row----------

SELECT 
    Order_id
    list_price,
   LAG(list_price) OVER (PARTITION BY item_id ORDER BY list_price DESC) AS OrderRank
FROM sales.order_items;

-------------LAST_VALUE – Last Value in Partition----------------

SELECT 
    Order_id
    list_price,
    LAST_VALUE (list_price) OVER (PARTITION BY item_id ORDER BY list_price DESC) AS OrderRank
FROM sales.order_items;

--------------- LEAD – Access to Next Row------------------

SELECT 
    Order_id
    list_price,
    LEAD (list_price) OVER (PARTITION BY item_id ORDER BY list_price DESC) AS OrderRank
FROM sales.order_items;

------------------NTILE – Distribute Rows into Buckets-----

SELECT 
    Order_id
    list_price,
    NTILE (10) OVER (ORDER BY list_price ASC) AS OrderRank
FROM sales.order_items;


-------------PERCENT_RANK-------------

SELECT 
    Order_id
    list_price,
    PERCENT_RANK () OVER ( ORDER BY list_price ASC) AS OrderRank
FROM sales.order_items;


-----------------RANK---------------------


SELECT 
    Order_id
    list_price,
    RANK () OVER ( ORDER BY list_price ASC) AS OrderRank
FROM sales.order_items;


--------------------ROW_NUMBER-------------


SELECT 
    Order_id
    list_price,
    ROW_NUMBER () OVER (PARTITION BY item_id ORDER BY list_price DESC) AS OrderRank
FROM sales.order_items;







---------------------------------------M7----------------------------------------------------------------------------------------
	----------------------CASE---------------

/*
1 THEN 'Pending'
2 THEN 'Processing'
3 THEN 'Rejected'
4 THEN 'Completed'
*/

SELECT 
	CASE order_status
		WHEN 1 THEN 'Pending'
		WHEN 2 THEN 'Processing'
		WHEN 3 THEN 'Rejected'
		WHEN 4 THEN 'Completed'
	END
	AS [Order status],
	COUNT (order_id) Order_count

FROM sales.orders
WHERE YEAR(order_date)=2018
GROUP BY order_status;



SELECT 
	CASE store_id
		WHEN 1 THEN 'Santa Cruz Bikes'
		WHEN 2 THEN 'Baldwin Bikes'
		WHEN 3 THEN 'Rowlett Bikes'
	END
	AS [Store],
	COUNT (order_id) Order_count

FROM sales.orders
WHERE YEAR(order_date)=2018
GROUP BY store_id;

SELECT    
    SUM(CASE
            WHEN order_status = 1
            THEN 1
            ELSE 0
        END) AS 'Pending', 
    SUM(CASE
            WHEN order_status = 2
            THEN 1
            ELSE 0
        END) AS 'Processing', 
    SUM(CASE
            WHEN order_status = 3
            THEN 1
            ELSE 0
        END) AS 'Rejected', 
    SUM(CASE
            WHEN order_status = 4
            THEN 1
            ELSE 0
        END) AS 'Completed', 
    COUNT(*) AS Total
FROM    
    sales.orders
WHERE 
    YEAR(order_date) = 2018;




select * from sales.order_items



SELECT    
    o.order_id, 
    SUM(quantity * list_price) order_value,
    CASE
        WHEN SUM(quantity * list_price) <= 500 
            THEN 'Very Low'
        WHEN SUM(quantity * list_price) > 500 AND 
            SUM(quantity * list_price) <= 1000 
            THEN 'Low'
        WHEN SUM(quantity * list_price) > 1000 AND 
            SUM(quantity * list_price) <= 5000 
            THEN 'Medium'
        WHEN SUM(quantity * list_price) > 5000 AND 
            SUM(quantity * list_price) <= 10000 
            THEN 'High'
        WHEN SUM(quantity * list_price) > 10000 
            THEN 'Very High'
    END order_priority
FROM    
    sales.orders o
INNER JOIN sales.order_items i ON i.order_id = o.order_id
WHERE 
    YEAR(order_date) = 2018
GROUP BY 
    o.order_id
ORDER BY order_value desc;



--------------------------------------------------------------------------------------------------------------------------------
----------------------------------21-01-2025--------------------------------------

----------------------------------------M7-------------------------------------

--UNION---

USE  S1

select * from production.brands
select * from production.categories
select * from production.products
select * from production.stocks

select * from sales.customers
select * from sales.orders
select * from sales.order_items
select * from sales.staffs
select * from sales.stores

SELECT
    phone
FROM
    sales.customers
--UNION--
UNION ALL
SELECT
   phone
FROM
    sales.staffs;

---
--INTERSECT----

SELECT
    zip_code
FROM
    sales.customers
INTERSECT
SELECT
    zip_code
FROM
    sales.stores
ORDER BY
    zip_code;

-------EXCEPT----

SELECT
    product_id
FROM
    production.products 
EXCEPT
SELECT
    product_id
FROM
    sales.order_items ORDER BY product_id;
------------------------------------Pivot Operator-----------------------------------------------------------------------------------
/*
-SQL Server PIVOT operator to convert rows to columns.
-SQL Server PIVOT operator rotates a table-valued expression. It turns the unique values in one column into multiple columns in the output and performs aggregations on any remaining column values.

You follow these steps to make a query a pivot table:
1. First, select a base dataset for pivoting.
2. Second, create a temporary result by using a derived table or common table expression (CTE)
3. Third, apply the PIVOT operator.

*/

SELECT*FROM
(
SELECT category_name, 
        product_id
FROM production.products pp
INNER JOIN production.categories pc
ON pp.category_id = pc.category_id
) T
PIVOT (
    COUNT(product_id) 
    FOR category_name IN (
        [Children Bicycles], 
        [Comfort Bicycles], 
        [Cruisers Bicycles], 
        [Cyclocross Bicycles], 
        [Electric Bikes], 
        [Mountain Bikes], 
        [Road Bikes])
) AS pivot_table;

----Generating column values--------------------
/*
In the above query, you had to type each category name in the parentheses after the IN operator manually. To avoid this, you can use the QUOTENAME() function to generate the category name list and copy them over the query

-The QUOTENAME() function wraps the category name by the square brackets e.g., [Children Bicycles]
-The LEFT() function removes the last comma from the @columns string.
*/

DECLARE  @columns NVARCHAR(MAX) = '';
SELECT @columns += QUOTENAME(category_name) + ','
FROM production.categories
ORDER BY category_name;
SET @columns = LEFT(@columns, LEN(@columns) - 1);
PRINT @columns;



DECLARE @columns NVARCHAR(MAX) = '';
SELECT @columns += QUOTENAME(category_name) + ','
FROM  production.categories
ORDER BY category_name;
SET @columns=@columns
PRINT @columns;


---Dynamic pivot tables---
DECLARE @columns NVARCHAR(MAX) = '', @sql     NVARCHAR(MAX) = '';

-- select the category names
SELECT @columns+=QUOTENAME(category_name) + ','
FROM production.categories
ORDER BY category_name;

-- remove the last comma
SET @columns = LEFT(@columns, LEN(@columns) - 1);

-- construct dynamic SQL  
SET @sql ='
SELECT * FROM   
(
SELECT category_name, model_year,product_id 
FROM production.products pINNER JOIN production.categories c 
ON c.category_id = p.category_id
) t 
PIVOT
(
COUNT(product_id) 
FOR category_name IN ('+ @columns +')
) AS pivot_table;';

-- execute the dynamic SQL
EXECUTE sp_executesql @sql;

-----------Update and Delete with Joins---------------------------------------------------------------------

--Update

--SQL Server UPDATE JOIN statement to perform a cross-table update.

/*
Syntax

UPDATE 
    t1
SET 
    t1.c1 = t2.c2,
    t1.c2 = expression,
    ...   
FROM 
    t1
    [INNER | LEFT] JOIN t2 ON join_predicate
WHERE 
    where_predicate;



1. First, specify the name of the table (t1) that you want to update in the UPDATE clause.
2. Next, specify the new value for each column of the updated table.
3. Then, again specify the table from which you want to update in the FROM clause.
4. After that, use either INNER JOIN or LEFT JOIN to join to another table (t2) using a join predicate specified after the ON keyword.
5. Finally, add an optional WHERE clause to specify rows to be updated.

*/

CREATE TABLE sales.targets
(
    target_id  INT	PRIMARY KEY, 
    percentage DECIMAL(4, 2) 
        NOT NULL DEFAULT 0
);

INSERT INTO 
    sales.targets(target_id, percentage)
VALUES
    (1,0.2),
    (2,0.3),
    (3,0.5),
    (4,0.6),
    (5,0.8);



select * from sales.targets
select * from sales.commissions

CREATE TABLE sales.commissions
(
    staff_id    INT PRIMARY KEY, 
    target_id   INT, 
    base_amount DECIMAL(10, 2) 
        NOT NULL DEFAULT 0, 
    commission  DECIMAL(10, 2) 
        NOT NULL DEFAULT 0, 
    FOREIGN KEY(target_id) 
        REFERENCES sales.targets(target_id), 
    FOREIGN KEY(staff_id) 
        REFERENCES sales.staffs(staff_id),
);

INSERT INTO 
    sales.commissions(staff_id, base_amount, target_id)
VALUES
    (1,100000,2),
    (2,120000,1),
    (3,80000,3),
    (4,900000,4),
    (5,950000,5);

---A) SQL Server UPDATE INNER JOIN example

UPDATE
    sales.commissions
SET
    sales.commissions.commission = 
        c.base_amount * t.percentage
FROM 
    sales.commissions c
    INNER JOIN sales.targets t
        ON c.target_id = t.target_id;




select * from sales.targets
select * from sales.commissions


--B) SQL Server UPDATE LEFT JOIN example
INSERT INTO 
    sales.commissions(staff_id, base_amount, target_id)
VALUES
    (6,100000,NULL),
    (7,120000,NULL);
UPDATE 
    sales.commissions
SET  
    sales.commissions.commission = 
        c.base_amount  * COALESCE(t.percentage,0.1)
FROM  
    sales.commissions c
    LEFT JOIN sales.targets t 
        ON c.target_id = t.target_id;

SELECT * FROM sales.commissions;

--Delete with Joins

--Example 1: Basic DELETE with INNER JOIN

-- Tables
-- Customers (CustomerID, CustomerName)
-- Orders (OrderID, CustomerID, OrderDate)

DELETE o
FROM sales.orders o
INNER JOIN sales.customers c
ON o.customer_id = c.customer_id
WHERE c.first_name = 'Robby';

select * from sales.customers where first_name='Robby'

select first_name from sales.customers
select * from sales.orders where customer_id=12


DELETE sc FROM sales.commissions sc
INNER JOIN sales.targets st ON sc.target_id = st.target_id
WHERE st.target_id=5


--Example 2: DELETE with LEFT JOIN

DELETE o
FROM sales.orders o
LEFT  JOIN sales.customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;




------------------Advance Grouping: Grouping Sets, Cube, Rollup--------------------------------------------------------
----------SQL Server GROUPING SETS to generate multiple grouping sets.------------------


SELECT
    b.brand_name AS brand,
    c.category_name AS category,
    p.model_year,
    round(
        SUM (
            quantity * i.list_price * (1 - discount)
        ),
        0
    ) sales INTO sales.sales_summary
FROM
    sales.order_items i
INNER JOIN production.products p ON p.product_id = i.product_id
INNER JOIN production.brands b ON b.brand_id = p.brand_id
INNER JOIN production.categories c ON c.category_id = p.category_id
GROUP BY
    b.brand_name,
    c.category_name,
    p.model_year
ORDER BY
    b.brand_name,
    c.category_name,
    p.model_year;

SELECT*FROM sales.sales_summary


---------------SQL Server GROUPING SETS-----------------------------------------
/*
By definition, a grouping set is a group of columns by which you group. Typically, a single query with an aggregate defines a single grouping set.
For example, the following query defines a grouping set that includes brand and category which is denoted as (brand, category).
The query returns the sales amount grouped by brand and category:
*/

SELECT
    brand,
    category,
    SUM (sales) sales
FROM
    sales.sales_summary
GROUP BY
    brand,
    category
ORDER BY
    brand,
    category;
	

--The following query returns the sales amount by brand. It defines a grouping set (brand):
SELECT
    brand,
    SUM (sales) sales
FROM
    sales.sales_summary
GROUP BY
    brand
ORDER BY
    brand;


--The following query returns the sales amount by category. It defines a grouping set (category):

SELECT
    category,
    SUM (sales) sales
FROM
    sales.sales_summary
GROUP BY
    category
ORDER BY
    category;

--The following query defines an empty grouping set (). It returns the sales amount for all brands and categories.

SELECT
    SUM (sales) sales
FROM
    sales.sales_summary;


-------------------The GROUPING SETS defines multiple grouping sets in the same query. The following shows the general syntax of the GROUPING SETS:----------------------------------------------------------------

/*
SYNTAX

SELECT
    column1,
    column2,
    aggregate_function (column3)
FROM
    table_name
GROUP BY
    GROUPING SETS (
        (column1, column2),
        (column1),
        (column2),
        ()
);
*/
SELECT
	brand,
	category,
	SUM (sales) sales
FROM
	sales.sales_summary
GROUP BY
	GROUPING SETS (
		(brand, category),
		(brand),
		(category),
		()
	)
ORDER BY
	brand,
	category;


----GROUPING function

/*
The GROUPING function indicates whether a specified column in a GROUP BY clause is aggregated or not. It returns 1 for aggregated or 0 for not aggregated in the result set.
*/
SELECT
    GROUPING(brand) grouping_brand,
    GROUPING(category) grouping_category,
    brand,
    category,
    SUM (sales) sales
FROM
    sales.sales_summary
GROUP BY
    GROUPING SETS (
        (brand, category),
        (brand),
        (category),
        ()
    )
ORDER BY
    brand,
    category;
----GROUPING function

/*
The GROUPING function indicates whether a specified column in a GROUP BY clause is aggregated or not. It returns 1 for aggregated or 0 for not aggregated in the result set.
*/
SELECT
    GROUPING(brand) grouping_brand,
    GROUPING(category) grouping_category,
    brand,
    category,
    SUM (sales) sales
FROM
    sales.sales_summary
GROUP BY
    GROUPING SETS (
        (brand, category),
        (brand),
        (category),
        ()
    )
ORDER BY
    brand,
    category;



--GROUPING function----------------------------------------------------------

/*
The GROUPING function indicates whether a specified column in a GROUP BY clause is aggregated or not. It returns 1 for aggregated or 0 for not aggregated in the result set.
*/
SELECT
    GROUPING(brand) grouping_brand,
    GROUPING(category) grouping_category,
    brand,
    category,
    SUM (sales) sales
FROM
    sales.sales_summary
GROUP BY
    GROUPING SETS (
        (brand, category),
        (brand),
        (category),
        ()
    )
ORDER BY
    brand,
    category;


-----------SQL Server CUBE

--SQL Server CUBE to generate multiple grouping sets.
--Grouping sets specify groupings of data in a single query. For example, the following query defines a single grouping set represented as (brand):

SELECT 
    brand, 
    SUM(sales)
FROM 
    sales.sales_summary
GROUP BY 
    brand;


---------------The CUBE is a subclause of the GROUP BY clause that allows you to generate multiple grouping sets. The following illustrates the general syntax of the CUBE------------------

/*

SELECT
    d1,
    d2,
    d3,
    aggregate_function (c4)
FROM
    table_name
GROUP BY
    CUBE (d1, d2, d3);     

In this syntax, the CUBE generates all possible grouping sets based on the dimension columns d1, d2, and d3 that you specify in the CUBE clause.
*/


/*
The above query returns the same result set as the following query, which uses the  GROUPING SETS:
SELECT
    d1,
    d2,
    d3,
    aggregate_function (c4)
FROM
    table_name
GROUP BY
    GROUPING SETS (
        (d1,d2,d3), 
        (d1,d2),
        (d1,d3),
        (d2,d3),
        (d1),
        (d2),
        (d3), 
        ()
     );
-If you have N dimension columns specified in the CUBE, you will have 2N grouping sets.
-It is possible to reduce the number of grouping sets by using the CUBE partially as shown in the following query:
SELECT
    d1,
    d2,
    d3,
    aggregate_function (c4)
FROM
    table_name
GROUP BY
    d1,
    CUBE (d2, d3);

*/

SELECT
    brand,
    category,
    SUM (sales) sales
FROM
    sales.sales_summary
GROUP BY
    CUBE(brand, category);



SELECT
    category,
    brand,
    SUM (sales) sales
FROM
    sales.sales_summary
GROUP BY
    ROLLUP (category, brand);

--The following statement shows how to perform a partial roll-up:

SELECT
    brand,
    category,
    SUM (sales) sales
FROM
    sales.sales_summary
GROUP BY
    brand,
    ROLLUP (category);


-----------------------------VIEW---------------------------------

CREATE VIEW sales.product_info
AS
SELECT
    product_name, 
    brand_name, 
    list_price
FROM
    production.products p
INNER JOIN production.brands b 
        ON b.brand_id = p.brand_id;

SELECT * FROM sales.product_info

---- 1. CREATE VIEW--

CREATE VIEW sales.daily_sales
AS
SELECT
    year(order_date) AS y,
    month(order_date) AS m,
    day(order_date) AS d,
    p.product_id,
    product_name,
    quantity * i.list_price AS sales
FROM
    sales.orders AS o
INNER JOIN sales.order_items AS i
    ON o.order_id = i.order_id
INNER JOIN production.products AS p
    ON p.product_id = i.product_id;


SELECT * FROM 
    sales.daily_sales
ORDER BY
    y, m, d, product_name;


---- 2. DROP VIEW----

drop view sales.daily_sales


------Redefining the view example---------------------
--To add the customer name column to the sales.daily_sales view, you use the CREATE VIEW OR ALTER---------------------------


CREATE OR ALTER VIEW sales.daily_sales (
    year,
    month,
    day,
    customer_name,
	phone,
    product_id,
    product_name,
    sales
)
AS
SELECT
    year(order_date),
    month(order_date),
    day(order_date),
    concat(
        first_name,
        ' ',
        last_name
    ),
	phone,
    p.product_id,
    product_name,
    quantity * i.list_price
FROM
    sales.orders AS o
    INNER JOIN
        sales.order_items AS i
    ON o.order_id = i.order_id
    INNER JOIN
        production.products AS p
    ON p.product_id = i.product_id
    INNER JOIN sales.customers AS c
    ON c.customer_id = o.customer_id;


-------------Creating a view using aggregate functions example---------------------------------
--The following statement creates a view named staff_sales those summaries the sales by staffs and years using the SUM() aggregate function------

CREATE VIEW 
sales.staff_sales (
        first_name, 
        last_name,
        year, 
        amount
)
AS 
   SELECT 
        first_name,
        last_name,
        YEAR(order_date),
        SUM(list_price * quantity) amount
    FROM
        sales.order_items i
    INNER JOIN sales.orders o
        ON i.order_id = o.order_id
    INNER JOIN sales.staffs s
        ON s.staff_id = o.staff_id
    GROUP BY 
        first_name, 
        last_name, 
        YEAR(order_date);
SELECT  * FROM 
    sales.staff_sales
ORDER BY 
	first_name,
	last_name;






--View view

SELECT * FROM sys.views;

----------SQL Server DROP VIEW
--Removing one view
DROP VIEW IF EXISTS sales.sales.products;

--Removing multiple views
DROP VIEW IF EXISTS 
    sales.staff_sales, 
    sales.product_info;




--SQL Server Rename View

EXEC sp_rename 
    @objname = 'sales.daily_sales',
    @newname = 'sales_daily';

--Merge Statement----------

/*
MERGE target_table USING source_table
ON merge_condition
WHEN MATCHED
    THEN update_statement
WHEN NOT MATCHED
    THEN insert_statement
WHEN NOT MATCHED BY SOURCE
    THEN DELETE;
*/


---MERGE statement example
CREATE TABLE sales.category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    amount DECIMAL(10 , 2 )
);

 INSERT INTO sales.category(category_id, category_name, amount)
VALUES(1,'Children Bicycles',15000),
    (2,'Comfort Bicycles',25000),
    (3,'Cruisers Bicycles',13000),
    (4,'Cyclocross Bicycles',10000);


CREATE TABLE sales.category_staging (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    amount DECIMAL(10 , 2 )
);


INSERT INTO sales.category_staging(category_id, category_name, amount)
VALUES(1,'Children Bicycles',15000),
    (3,'Cruisers Bicycles',13000),
    (4,'Cyclocross Bicycles',20000),
    (5,'Electric Bikes',10000),
    (6,'Mountain Bikes',10000);


-----------To update data to the sales.category (target table) with the values from the sales.category_staging (source table), you use the following MERGE statement:------------

/*
MERGE target_table USING source_table
ON merge_condition
WHEN MATCHED
    THEN update_statement
WHEN NOT MATCHED
    THEN insert_statement
WHEN NOT MATCHED BY SOURCE
    THEN DELETE;
*/

select * from sales.category
select * from sales.category_staging

MERGE sales.category t 
    USING sales.category_staging s
ON (s.category_id = t.category_id)
WHEN MATCHED
    THEN UPDATE SET 
        t.category_name = s.category_name,
        t.amount = s.amount
WHEN NOT MATCHED BY TARGET 
    THEN INSERT (category_id, category_name, amount)
         VALUES (s.category_id, s.category_name, s.amount)
WHEN NOT MATCHED BY SOURCE 
    THEN DELETE;
