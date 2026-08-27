

use PakistanEcommerce
--1
select Order_Status,Total_sales, sum(Quantity_Ordered) as Total_Quantity, count(distinct Order_ID) as Number_of_Order 
from [Pakistan_E-Commerce_Clean]
group by Order_Status, Total_Sales
order by [Total_Sales] desc;


--2
select Payment_Method, AVG(Total_Sales) as Average_Total_Sales, AVG(Discount_Amount) as Average_Discount_Amount
from [Pakistan_E-Commerce_Clean]
group by Payment_Method
having COUNT(distinct Order_ID) >100;



--3
select top 5 Category_Name, SUM(Quantity_Ordered) as Total_Quantity
from [Pakistan_E-Commerce_Clean]


--4
select Order_ID, Order_Status, Category_Name, Payment_Method, Customer_ID 
from [Pakistan_E-Commerce_Clean]
where Total_Sales >(select AVG(Total_Sales) from [Pakistan_E-Commerce_Clean])



--5
-- This Result is more understanding can i other anther
select Category_Name, SKU, sum(Total_Sales) as Total_Sales_Per_Category 
from [Pakistan_E-Commerce_Clean]
group by Category_Name, SKU
order by [Total_Sales_Per_Category] desc;

--5
select Category_Name, sum(Total_Sales) as Total_Sales_Per_Category 
from [Pakistan_E-Commerce_Clean]
group by Category_Name, SKU
order by [Total_Sales_Per_Category] desc; 



--6
select Category_Name, sum(Total_Sales) as Total_Sales_Per_Category
from [Pakistan_E-Commerce_Clean]
group by Category_Name
having sum(Total_Sales) >100000
order by [Total_Sales_Per_Category] desc;



--7
select Customer_ID, count(distinct Order_ID) as Number_Orders, sum(Total_Sales) as Total_Spending, sum(Total_Sales) / count(distinct Order_ID) as AOV
from [Pakistan_E-Commerce_Clean]
group by Customer_ID
order by [Total_Spending] desc;



--8
select SKU
from [Pakistan_E-Commerce_Clean]
where Unit_Price >(select avg(Unit_Price) from [Pakistan_E-Commerce_Clean]);



--9
--The Oreginal Project requaires classification based on grand Total However the grand Total field in this dataset contains inconsistant values after data validation
--therefore Total Sales was used as the reliable alternative for the classification
select Order_ID, Total_Sales,
case 
when Total_Sales <500 then 'Lows'
when Total_Sales between 500 and 1999 then 'Medium'
else 'High'
end as Sales_Performance 
from [Pakistan_E-Commerce_Clean];



--10
select SKU, count(Order_ID) as Number_Orders
from [Pakistan_E-Commerce_Clean]
group by SKU
having count(Order_ID) <=10;


--10
select Category_Name, Total_Sales
from [Pakistan_E-Commerce_Clean]
where Total_Sales >(select AVG(Total_Sales) from [Pakistan_E-Commerce_Clean])



--11
select Category_Name, Total_Sales, Order_ID,
RANK() over(partition by Category_Name order by total_Sales desc) as RN
from [Pakistan_E-Commerce_Clean]
order by Total_Sales desc;



--12
select Payment_Method, Total_Sales,
DENSE_RANK() over(partition by Payment_Method order by Total_Sales desc) as 'Pay Rank'
from [Pakistan_E-Commerce_Clean]



--13
select Customer_ID,Item_ID, Total_Sales,
sum(Total_Sales) over(partition by Customer_ID order by Item_ID desc) as 'Running Total'
from [Pakistan_E-Commerce_Clean];



--14
select Customer_ID, Total_Sales,
ROW_NUMBER() over(partition by Customer_ID order by Total_Sales desc) as Ranking
from [Pakistan_E-Commerce_Clean]
order by Total_Sales desc;



--15
select Order_ID, Category_Name, Total_Sales,
Total_Sales - AVG(Total_Sales) over(partition by Category_Name) as AVG_Category
from [Pakistan_E-Commerce_Clean]



--16
select YEAR(Order_Date) as 'Sales by Year', count(Order_ID) as Number_of_Orders, sum(Total_Sales) as Total_Sales
from [Pakistan_E-Commerce_Clean]
group by YEAR(Order_Date)
order by [Sales by Year] desc;



--17
select YEAR(Order_Date) as 'Sales by Year', MONTH(Order_Date) as 'Sales by Month', count(Order_ID) as Number_Orders, sum(Total_Sales) as sum_of_Sales
from [Pakistan_E-Commerce_Clean]
group by YEAR(Order_Date), MONTH(Order_Date);



--18
select min(Order_Date) as First_Order, max(Order_Date) as Last_Order
from [Pakistan_E-Commerce_Clean];



--19
select YEAR(Order_Date) as 'Sals by Month', MONTH(Order_Date) as 'Sales by Year', sum((Quantity_Ordered * Unit_Price) - Discount_Amount) as Net_Sales,
       (sum((Quantity_Ordered * Unit_Price) - Discount_Amount) - lag(sum((Quantity_Ordered * Unit_Price) - Discount_Amount)) over(
       order by YEAR(Order_Date), MONTH(Order_Date) asc) * 100) / lag(sum((Quantity_Ordered * Unit_Price) - Discount_Amount)) over(
       order by YEAR(Order_Date), MONTH(Order_Date) asc) as 'Growth'
from [Pakistan_E-Commerce_Clean]
group by YEAR(Order_Date), MONTH(Order_Date)
order by [Sals by Month];



--20
select MONTH(Order_Date) as 'Sales by Month', YEAR(Order_Date) as 'Sales by Yaer', sum(Total_Sales) as Total_Sales,
       DENSE_RANK() over(order by sum(Total_Sales) desc) as Sales_Rank
from [Pakistan_E-Commerce_Clean]
group by MONTH(Order_Date), YEAR(Order_Date) 
order by [Sales_Rank];
