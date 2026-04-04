-- Basic KPIs --
SELECT 
	ROUND(SUM(Revenue), 2) AS Total_Revenue,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    COUNT(DISTINCT CustomerID) AS Total_Customers,
    COUNT(DISTINCT StockCode) AS Total_Products,
    ROUND(SUM(Revenue) / COUNT(DISTINCT InvoiceNo), 2) AS Avg_Order_Value
FROM retail_sales;

-- Monthly Revenue with MoM Growth
    SELECT Month, Monthly_Revenue, Prev_Month_Revenue,
    ROUND((Monthly_Revenue - Prev_Month_Revenue) * 100.0 / Prev_Month_Revenue, 1) AS MoM_Growth_Pct
    FROM ( 
		SELECT Month,
			ROUND(SUM(Revenue), 2) AS Monthly_Revenue,
            LAG(ROUND(SUM(Revenue), 2)) OVER (ORDER BY Month) AS Prev_Month_Revenue
		FROM retail_sales
        GROUP BY Month ) AS monthly_data
        ORDER BY Month;
        
-- Top Countries By Revenue
SELECT Country,
	COUNT(DISTINCT CustomerID) AS Total_Customers,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Revenue) * 100.0 / (SELECT SUM(Revenue) FROM retail_sales), 1) AS Revenue_Pct
FROM retail_sales
GROUP BY Country
ORDER BY Total_Revenue DESC 
LIMIT 10;

-- Top Products by Revenue
SELECT StockCode, Description,
	SUM(Quantity) AS Total_Quantity_Sold,
    COUNT(DISTINCT InvoiceNo) AS Times_Ordered,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(AVG(UnitPrice), 2) AS Avg_Price
FROM retail_sales
GROUP BY StockCode, Description
ORDER BY Total_Revenue DESC 
LIMIT 10;

-- At Risk Customers
SELECT r.CustomerID, r.Segment, r.Recency, r.Frequency,
	ROUND(r.Monetary, 2) AS Total_Spent,
    MAX(s.InvoiceDate) AS Last_Purchase_Date
FROM rfm_segments r 
JOIN retail_sales s 
ON r.CustomerID = s.CustomerID
WHERE r.Segment IN ("At Risk", "Lost")
GROUP BY r.CustomerID, r.Segment, r.Recency, r.Frequency, r.Monetary
ORDER BY r.Monetary DESC 
LIMIT 10;

-- RFM Segment Summary
SELECT Segment,
    COUNT(DISTINCT CustomerID)  AS Total_Customers,
    ROUND(AVG(Recency), 0)      AS Avg_Recency_Days,
    ROUND(AVG(Frequency), 1)    AS Avg_Frequency,
    ROUND(AVG(Monetary), 2)     AS Avg_Spend,
    ROUND(SUM(Monetary), 2)     AS Total_Revenue,
    ROUND(SUM(Monetary) * 100.0 /
        (SELECT SUM(Monetary) FROM rfm_segments), 1) AS Revenue_Pct
FROM rfm_segments 
GROUP BY Segment
ORDER BY Total_Revenue DESC;
