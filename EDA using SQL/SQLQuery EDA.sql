--order table--
SELECT TOP 5 *
FROM orders
--------------------------------------
SELECT COUNT(DISTINCT order_id) AS [number of orders]
FROM orders
WHERE order_status !='canceled';
--------------------------------------

SELECT AVG(Order_arrival_in_days) AS [average of Order_arrival],
	MAX(Order_arrival_in_days) AS [MAX of Order_arrival],
	MIN(Order_arrival_in_days) AS [MIN of Order_arrival]
from orders
WHERE order_status !='canceled';
---------------------------------------
SELECT COUNT(order_status) AS [number of order_status],order_status
FROM orders
GROUP BY order_status 
ORDER BY COUNT(order_status) DESC;
----------------------------------------
SELECT COUNT(*) AS [number evaluation_of_delivery_service] ,[evaluation_of_delivery_service]
FROM orders
WHERE order_status !='canceled'
GROUP BY [evaluation_of_delivery_service]
ORDER BY COUNT([evaluation_of_delivery_service]) DESC;
----------------------------------------
--------------orders item-----------------

SELECT TOP 5 *
FROM [order items]

----------------------------------------
SELECT SUM(price) AS [total price without freight_value],
	AVG(price) AS [averge price without freight_value],
	MAX(price) AS [max price without freight_value],
	MIN(price) AS [min price without freight_value],
	SUM(freight_value) AS [total freight_value],
	AVG(freight_value) AS [average freight_value],
	MAX(freight_value) AS [max freight_value],
	MIN(freight_value) AS [min freight_value],
	SUM(price+freight_value) AS [Total price with freight_value]

FROM [order items] OI
JOIN orders O
ON OI.order_id=O.order_id
WHERE order_status !='canceled';
  
------------------Products -------------------------
SELECT TOP 5 *
FROM products;

----------------------------------------------------
SELECT COUNT(P.product_id) AS [Number of product_category]  , product_category_name_english
FROM products P
LEFT JOIN [category name transaltion] C
ON  P.product_category_name=C.product_category_name
GROUP BY product_category_name_english
ORDER BY COUNT(product_category_name_english) DESC;

--------------------seller--------------------------
SELECT TOP 5 *
FROM seller;

----------------------------------------------------
SELECT COUNT(DISTINCT seller_id) AS [Number of seller]
FROM seller;

---------------------------------------------------
SELECT COUNT(*) AS [Number of  seller by city], seller_city
FROM seller
GROUP BY seller_city
ORDER BY  COUNT(*) DESC;
--------------------------------------------------
SELECT COUNT(*) AS [Number of  seller by city], seller_state
FROM seller
GROUP BY seller_state
ORDER BY  COUNT(*) DESC;


------------------customers-------------------------
SELECT TOP 5 *
FROM customers;
----------------------------------------------------
SELECT COUNT (DISTINCT customer_id)
FROM customers;


--------------------------------------------------
SELECT COUNT (customer_id) AS [ cities by number of customers],customer_city
FROM customers
GROUP BY customer_city
ORDER BY COUNT (customer_id) DESC;

--------------------------------------------------
SELECT COUNT (customer_id) AS [ states by number of customers],customer_state
FROM customers
GROUP BY customer_state
ORDER BY COUNT (customer_id) DESC;

-------------------orders review--------------------
SELECT TOP 5 *
FROM [order review];
-------------------
SELECT COUNT ([OR].order_id) AS [ review by number of orders],[OR].review
FROM  [order review] [OR]
RIGHT JOIN orders O
ON [OR].order_id =O.order_id
WHERE order_status !='canceled'
GROUP BY [OR].review
ORDER BY COUNT ([OR].order_id) DESC;

---------------Order payment-----------------------

SELECT TOP 5 *
FROM [order payment];


SELECT SUM(payment_value) AS [total payment value],
	AVG(payment_value) AS [averge payment value ],
	MAX(payment_value) AS [max price payment value],
	MIN(payment_value) AS [min price payment value]
FROM [order payment] OP
JOIN orders O
ON OP.order_id=O.order_id
WHERE order_status !='canceled' AND payment_value!=0 ;
-----------------------------------------------------
SELECT COUNT (order_id) AS [ payment type by number of orders],payment_type
FROM [order payment]
GROUP BY payment_type
ORDER BY COUNT (order_id) DESC;
--------------------------------------------------
SELECT COUNT (order_id) AS [ payment isntallments by number of orders],payment_installments
FROM [order payment]
GROUP BY payment_installments
ORDER BY COUNT (order_id) DESC;
------------MAYbe payment zero becouse it is voucher--------
SELECT  *
FROM [order payment] OP
JOIN orders O 
ON OP.order_id=O.order_id
WHERE payment_value=0 AND order_status !='canceled';

----------------------Overview--------------------------------
SELECT ROUND(SUM(payment_value),2) AS [Total Money]
FROM [order payment] OP
JOIN orders O
on O.order_id=OP.order_id
WHERE order_status !='canceled';

----------------------------------------------
SELECT order_status,ROUND(SUM(payment_value),2) AS [Total Money]
FROM orders O
JOIN [order payment] OP
on O.order_id=OP.order_id
GROUP BY order_status
ORDER BY ROUND(SUM(payment_value),2) DESC;

--------------------------------------------------------
SELECT CNT.product_category_name_english,ROUND(SUM(payment_value),2) AS [Total Money]
FROM [category name transaltion] CNT
JOIN Products P
ON CNT.product_category_name=P.product_category_name
JOIN [order items] OI
on P.product_id=OI.product_id
JOIN orders O
ON O.order_id=OI.order_id
JOIN [order payment] OP
ON O.order_id=OP.order_id
WHERE order_status!='canceled'
GROUP BY CNT.product_category_name_english
ORDER BY ROUND(SUM(payment_value),2) DESC;

-------------------------------------------------
SELECT S.seller_city,ROUND(SUM(OP.payment_value),2) AS [Total Money]
FROM seller S
JOIN [order items] OI
on S.seller_id=OI.seller_id
JOIN orders O
ON O.order_id=OI.order_id
JOIN [order payment] OP
ON O.order_id=OP.order_id
WHERE order_status!='canceled'
GROUP BY S.seller_city
ORDER BY ROUND(SUM(payment_value),2) DESC;
-----------
SELECT S.seller_id,ROUND(SUM(OP.payment_value),2) AS [Total Money]
FROM seller S
JOIN [order items] OI
on S.seller_id=OI.seller_id
JOIN orders O
ON O.order_id=OI.order_id
JOIN [order payment] OP
ON O.order_id=OP.order_id
WHERE order_status!='canceled'
GROUP BY S.seller_id
ORDER BY ROUND(SUM(payment_value),2) DESC;
------------
SELECT S.seller_state,ROUND(SUM(OP.payment_value),2) AS [Total Money]
FROM seller S
JOIN [order items] OI
on S.seller_id=OI.seller_id
JOIN orders O
ON O.order_id=OI.order_id
JOIN [order payment] OP
ON O.order_id=OP.order_id
WHERE order_status!='canceled'
GROUP BY S.seller_state
ORDER BY ROUND(SUM(payment_value),2) DESC;
--------------------------------------------------------
SELECT C.customer_id,ROUND(SUM(OP.payment_value),2) AS [Total Money]
FROM customers C
JOIN orders O
ON C.customer_id=O.customer_id
JOIN [order payment] OP
ON O.order_id=OP.order_id
WHERE order_status!='canceled'
GROUP BY C.customer_id
ORDER BY ROUND(SUM(payment_value),2) DESC;
-----------
SELECT C.customer_city,ROUND(SUM(OP.payment_value),2) AS [Total Money]
FROM customers C
JOIN orders O
ON O.order_id=O.order_id
JOIN [order payment] OP
ON O.order_id=OP.order_id
WHERE order_status!='canceled'
GROUP BY C.customer_city
ORDER BY ROUND(SUM(payment_value),2) DESC;
-------------
SELECT C.customer_state,ROUND(SUM(OP.payment_value),2) AS [Total Money]
FROM customers C
JOIN orders O
ON O.order_id=O.order_id
JOIN [order payment] OP
ON O.order_id=OP.order_id
WHERE order_status!='canceled'
GROUP BY C.customer_state
ORDER BY ROUND(SUM(payment_value),2) DESC;
------------------------------------------
SELECT [OR].review,ROUND(SUM(OP.payment_value),2) AS [Total Money]
FROM [order review ] [OR]
JOIN orders O
ON [OR].order_id=O.order_id
JOIN [order payment] OP
ON O.order_id=OP.order_id
WHERE order_status!='canceled'
GROUP BY [OR].review
ORDER BY ROUND(SUM(payment_value),2) DESC;
------------------------------------------
SELECT COUNT(*) AS [order_purchase_timestamp] ,YEAR([order_purchase_timestamp]) AS Year
FROM orders
WHERE order_status !='canceled'
GROUP BY  YEAR([order_purchase_timestamp])
ORDER BY COUNT ([order_purchase_timestamp]) DESC;
-----------------------------------------
SELECT COUNT(*) AS [order_purchase_timestamp] ,MONTH([order_purchase_timestamp]) AS MOnth
FROM orders
WHERE order_status !='canceled'
GROUP BY  MONTH([order_purchase_timestamp])
ORDER BY COUNT ([order_purchase_timestamp]) DESC;
-----------------------------------------------

