/* TASK 3 -: Geographical sales analysis
Business objective: Identify which markets are performing well and which need attention.

15  Which country generates the highest revenue?
16	What is the revenue contribution percentage of each country?	
17	Which country has the highest shipment volume?
18	Which products are most popular in each country?	
19	Which country has the highest average transaction value?	
20	Rank countries according to their total revenue.
21	Which countries generate below-average revenue?	
22	Which product-country combination generates the highest revenue?	
*/

--15  Which country generates the highest revenue?	

SELECT 
    country, 
    CAST(SUM(amount) AS DECIMAL(18, 2)) AS total_revenue,
    CAST((SUM(amount) * 100.0) / SUM(SUM(amount)) OVER () AS DECIMAL(5, 2)) AS percentage_contribution
FROM Sales_data
GROUP BY country
ORDER BY total_revenue DESC;

--17	Which country has the highest shipment volume?
SELECT
    country,
    SUM(boxes_shipped) AS total_boxes_shipped
FROM sales_data
GROUP BY Country
ORDER BY total_boxes_shipped DESC;

--18	Which products are most popular in each country?

WITH Product_Sales AS
(
    SELECT
        Country,
        Product,
        SUM(Boxes_Shipped) AS Total_Boxes
    FROM sales_data
    GROUP BY Country, Product
),
Product_Ranking AS
(
    SELECT
        Country,
        Product,
        Total_Boxes,
        DENSE_RANK() OVER
        (
            PARTITION BY Country
            ORDER BY Total_Boxes DESC
        ) AS Product_Rank
    FROM Product_Sales
)
SELECT *
FROM Product_Ranking
WHERE Product_Rank = 1
ORDER BY Country;

-- 19	Which country has the highest average transaction value?	

SELECT TOP 1
    Country,
    CAST(AVG(amount) AS Decimal(10,2)) AS Avg_transaction_value
FROM sales_data
GROUP BY Country
ORDER BY Avg_transaction_value DESC;

-- 20	Rank countries according to their total revenue.
SELECT
    Country,
    CAST(SUM(amount) AS Decimal(10,2)) AS country_revenue,
    RANK () OVER 
    (
        ORDER BY SUM(amount) DESC
    ) AS Country_rank
FROM sales_data
GROUP BY Country;

--21	Which countries generate below-average revenue?	--

WITH Country_Revenue AS
(
    SELECT
        Country,
        SUM(Amount) AS Total_Revenue
    FROM sales_data
    GROUP BY Country
),
Revenue_Analysis AS
(
    SELECT
        Country,
        Total_Revenue,
        AVG(Total_Revenue) OVER() AS Average_Revenue
    FROM Country_Revenue
)
SELECT
    Country,
    CAST(Total_Revenue AS DECIMAL(10,2)) AS Total_Revenue,
    CAST(Average_Revenue AS DECIMAL(10,2)) AS Average_Revenue
FROM Revenue_Analysis
WHERE Total_Revenue < Average_Revenue;

--22  Which product-country combination generates the highest revenue?

SELECT TOP 1
    Product,
    Country,
    CAST(SUM(Amount) AS DECIMAL(10,2)) AS Total_Revenue
FROM sales_data
GROUP BY Product,
        Country
ORDER BY Total_Revenue DESC;

