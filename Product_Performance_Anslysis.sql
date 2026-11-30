/*  TASK 2 - PRODUCT PERFORMANCE ANALYSIS
Business objective: Identify the best-performing and underperforming pharmaceutical products.

7   Which product generates the highest total revenue?	
8	Which product has the highest number of boxes shipped?
9	Which product has the highest average transaction value?
10	What percentage of total revenue does each product contribute?
11	Which products have high shipment volume but relatively low revenue?
12	Rank all products based on revenue.
13	Which products have revenue above the overall average product revenue?
14	Which products have the highest average revenue per box?
*/ 

--7.Which product generates the highest total revenue?	

SELECT
    product,
    ROUND(SUM(amount),2) as total_revenue
FROM sales_data
GROUP BY product
ORDER BY total_revenue DESC;

--8. Which product has the highest number of boxes shipped? 

SELECT 
    product,
    SUM(boxes_shipped) as total_boxes_shipped
FROM sales_data
Group by product
ORDER BY total_boxes_shipped DESC;

--9.Which product has the highest average transaction value?

SELECT
    product,
    ROUND(AVG(amount), 2 ) as Avg_transaction_value
FROM sales_data
GROUP BY product
ORDER BY Avg_transaction_value DESC;

--10. What percentage of total revenue does each product contribute?

SELECT
    product,
    ROUND(SUM(amount), 2) as product_revenue,
    ROUND(SUM(amount) / (SELECT SUM(amount) FROM sales_data) * 100 , 2) as revenue_percentage 
FROM sales_data
GROUP BY product
ORDER BY revenue_percentage DESC;

--11. Which products have high shipment volume but relatively low revenue?

WITH ProductAnalysis AS
(
    SELECT
        Product,
        SUM(Boxes_Shipped) AS Total_Boxes,
        Round(SUM(Amount),2) AS Total_Revenue
    FROM sales_data
    GROUP BY Product
),
RankedProducts AS
(
    SELECT *,
        RANK() OVER (ORDER BY Total_Boxes DESC) AS Shipment_Rank,
        RANK() OVER (ORDER BY Total_Revenue DESC) AS Revenue_Rank
    FROM ProductAnalysis
)
SELECT *,
    Shipment_Rank - Revenue_Rank AS Rank_Gap
FROM RankedProducts
