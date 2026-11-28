#. Retrieve customer names and emails for email marketing
select name, email
from customers;

#View complete product catalog with all available details
select* from products;

#List all unique product categories
SELECT DISTINCT category
FROM products
ORDER BY category;

#Show all products priced above ₹1,000
select* from products
where price>1000;

# Display products within a mid-range price bracket (₹2,000 to ₹5,000)
select* from products
where price between 2000 and 5000;

 #Fetch data for specific customer IDs (e.g., from loyalty program list)
 SELECT customer_id, name, email, phone
FROM customers
WHERE customer_id IN (101, 205, 309, 412);

#dentify customers whose names start with the letter ‘A’
SELECT *
FROM customers
WHERE name LIKE 'A%';

#List electronics products priced under ₹3,000
SELECT product_id, name, category, price
FROM products
WHERE category = 'Electronics'
  AND price < 3000
ORDER BY price ASC;

 #Display product names and prices in descending order of price
 SELECT name, price
FROM products
ORDER BY price DESC;

# Display product names and prices, sorted by price and then by name
SELECT name, price
FROM products
ORDER BY price ASC, name ASC;

#Retrieve orders where customer information is missing (possibly due to data migration ordeletion)
SELECT order_id, order_date, status, total_amount
FROM orders 
LEFT JOIN customers 
ON customer_id = customer_id
WHERE customer_id IS NULL; 

#Display customer names and emails using column aliases for frontend readability
SELECT 
    name AS customer_name,
    email AS customer_email
FROM customers;

# Calculate total value per item ordered by multiplying quantity and item price
SELECT
    order_item_id,
    order_id,
    product_id,
    quantity,
    item_price,
    quantity * item_price AS total_value
FROM order_items;

#Combine customer name and phone number in a single column
SELECT
    CONCAT(name, ' - ', phone) AS customer_contact
FROM customers;

#Extract only the date part from order timestamps for date-wise reporting
SELECT
    order_id,
    customer_id,
    DATE(order_date) AS order_date
FROM orders;

#List products that do not have any stock left
SELECT product_id, name, category, stock_quantity
FROM products
WHERE stock_quantity = 0;

#Count the total number of orders placed
select COUNT(*)
AS total_orders
FROM orders;

#Calculate the total revenue collected from all orders
select SUM(total_amount)
AS total_revenue
from orders;

#Calculate the average order value
select AVG(total_amount)
AS average_order_value
FROM orders;

#Count the number of customers who have placed at least one order
SELECT COUNT(DISTINCT customer_id) AS customer_count
FROM orders;

#Find the number of orders placed by each customer
SELECT customer_id,
 COUNT(order_id) AS total_orders 
 FROM orders 
 GROUP BY customer_id;

#Find total sales amount made by each customer
SELECT customer_id,
sum(total_amount) AS total_sales
 FROM orders 
 GROUP BY customer_id;
 
 #List the number of products sold per category
 SELECT
    p.category,
    COUNT(DISTINCT p.product_id) AS unique_products_sold
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY unique_products_sold DESC;

# Find the average item price per category
select category, avg(price) as average_item_price
from products
group by category
order by category;

#Show number of orders placed per day
SELECT
    DATE(order_date) AS order_day,
    COUNT(*) AS number_of_orders
FROM orders
GROUP BY DATE(order_date)
ORDER BY order_day;

# List total payments received per payment method
SELECT
    method,
    SUM(amount_paid) AS total_payments_received
FROM payments
GROUP BY method
ORDER BY total_payments_received DESC;

#Retrieve order details along with the customer name (INNER JOIN)
SELECT
    o.order_id,
    o.order_date,
    o.status,
    o.total_amount,
    c.customer_id,
    c.name AS customer_name
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_id;

#. Get list of products that have been sold (INNER JOIN with order_items
SELECT
    p.product_id,
    p.name AS product_name,
    oi.quantity,
    oi.item_price
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
ORDER BY p.product_id;

#List all orders with their payment method (INNER JOIN)
SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    o.total_amount,
    p.method AS payment_method,
    p.amount_paid
FROM orders o
INNER JOIN payments p
    ON o.order_id = p.order_id
ORDER BY o.order_id;

# Get list of customers and their orders (LEFT JOIN)
SELECT
    c.customer_id,
    c.name AS customer_name,
    o.order_id,
    o.order_date,
    o.status,
    o.total_amount
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id, o.order_id;

# List all products along with order item quantity (LEFT JOIN)
SELECT 
    p.product_id,
    p.name AS product_name,
    p.category,
    p.price,
    oi.quantity
FROM products p
LEFT JOIN order_items oi 
    ON p.product_id = oi.product_id
ORDER BY p.product_id;

#List all payments including those with no matching orders (RIGHT JOIN)
SELECT 
    pay.payment_id,
    pay.payment_date,
    pay.amount_paid,
    pay.method,
    o.order_id,
    o.status,
    o.total_amount
FROM orders o
RIGHT JOIN payments pay 
    ON o.order_id = pay.order_id
ORDER BY pay.payment_id;

#Combine data from three tables: customer, order, and payment
SELECT 
    c.customer_id,
    c.name AS customer_name,
    c.email,
    o.order_id,
    o.order_date,
    o.status,
    o.total_amount,
    pay.payment_id,
    pay.payment_date,
    pay.amount_paid,
    pay.method
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
JOIN payments pay 
    ON o.order_id = pay.order_id
ORDER BY c.customer_id, o.order_id;

# List all products priced above the average product price
SELECT 
    product_id,
    name,
    category,
    price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

#Find customers who have placed at least one orde
SELECT DISTINCT
    c.customer_id,
    c.name,
    c.email,
    c.phone
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id;
    
#Show orders whose total amount is above the average for that customer
SELECT 
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    o.total_amount
FROM orders o
WHERE o.total_amount > (
    SELECT AVG(o2.total_amount)
    FROM orders o2
    WHERE o2.customer_id = o.customer_id
)
ORDER BY o.customer_id, o.total_amount DESC;

# Display customers who haven’t placed any orders
SELECT 
    c.customer_id,
    c.name,
    c.email,
    c.phone
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

#Show products that were never ordered
SELECT 
    p.product_id,
    p.name,
    p.category,
    p.price,
    p.stock_quantity
FROM products p
LEFT JOIN order_items oi 
    ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL;

# Show highest value order per custome
SELECT 
    order_id,
    customer_id,
    order_date,
    status,
    total_amount
FROM (
    SELECT 
        order_id,
        customer_id,
        order_date,
        status,
        total_amount,
        RANK() OVER (PARTITION BY customer_id ORDER BY total_amount DESC) AS rnk
    FROM orders
) t
WHERE rnk = 1
ORDER BY customer_id;

#Highest Order Per Customer (Including Names)
SELECT 
    c.customer_id,
    c.name AS customer_name,
    t.order_id,
    t.order_date,
    t.status,
    t.total_amount
FROM (
    SELECT 
        order_id,
        customer_id,
        order_date,
        status,
        total_amount,
        RANK() OVER (PARTITION BY customer_id ORDER BY total_amount DESC) AS rnk
    FROM orders
) t
JOIN customers c 
    ON c.customer_id = t.customer_id
WHERE t.rnk = 1
ORDER BY c.customer_id;

#List all customers who have either placed an order or written a product review
SELECT DISTINCT
    c.customer_id,
    c.name,
    c.email
FROM customers c
WHERE c.customer_id IN (SELECT customer_id FROM orders)
   OR c.customer_id IN (SELECT customer_id FROM product_reviews);
   
#List all customers who have placed an order as well as reviewed a product [intersect notsupported]
SELECT 
    c.customer_id,
    c.name,
    c.email
FROM customers c
WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id)
  AND EXISTS (SELECT 1 FROM product_reviews pr WHERE pr.customer_id = c.customer_id);