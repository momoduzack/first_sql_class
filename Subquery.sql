Show databases;
Use businessmodel;

Show tables;

-- CASE STATEMENT

-- Revenue classification

SELECT Transaction_id, gross_revenue,
CASE
WHEN gross_revenue >=1000 THEN 'High Revenue'
WHEN gross_revenue >=500 THEN 'Medium Revenue'
ELSE 'Low Revenue'
END AS Revenue_Level
FROM Transactions;

select * from transactions;

SELECT 
Transaction_id,
discount_applied,
CASE
WHEN discount_applied =0 THEN 'No Discount'
WHEN discount_applied <=10 THEN 'Low Discount'
WHEN discount_applied <=30 THEN 'Moderate Discount'
Else 'High Discount'
END AS Discont_level
FROM TRANSACTIONS;

SELECT * FROM PRODUCTS;

SELECT Brand, is_premium,
CASE
WHEN is_premium =1 THEN 'Premium Product'
ELSE 'Standard Product'
END AS Product_Type
FROM PRODUCTS;

SELECT * FROM CAMPAIGNS;

SELECT Objective, expected_uplift,
CASE 

WHEN expected_uplift >=30 THEN 'Excellent'
WHEN expected_uplift >=20 THEN 'Good'
WHEN expected_uplift >=10 THEN 'Fair'
ELSE 'Needs Improvemet'
END AS 'Campaign_rating'
FROM Campaigns;

-- Revenue by Brand with performance Rating

SELECT p.brand, sum(t.gross_revenue) AS Revenue,
CASE 
WHEN sum(t.gross_revenue) >= 7000 THEN 'Excellent'
WHEN sum(t.gross_revenue) >= 5000 THEN 'Good'
Else 'Poor'
END AS Performance
FROM Transactions t

INNER JOIN Products p
ON t.product_id = p.product_id

GROUP BY p.brand
ORDER BY Revenue DESC;


--  SUBQUERY
-- Calculate revenue above average

SELECT AVG(gross_revenue)
FROM Transactions;

SELECT 
Transaction_id, gross_revenue
FROM Transactions
WHERE gross_revenue > 
(
SELECT AVG(gross_revenue)
FROM Transactions
);


SELECT product_id,
SUM(gross_revenue) AS Revenue
FROM Transactions
GROUP BY product_id
Having sum(gross_revenue)>
(
SELECT AVG(gross_revenue)
FROM Transactions
)
ORDER BY Revenue DEsc;


-- Transaction with highest revenue

SELECT MAX(GROSS_REVENUE) FROM TRANSACTIONS;

SELECT * FROM TRANSACTIONS
WHERE GROSS_REVENUE =
(SELECT MAX(GROSS_REVENUE)
FROM TRANSACTIONS);







