-- Ecommerce DBMS Project Queries

-- Basic Commands
SELECT * FROM customer;
SELECT * FROM orders LIMIT 5;
SELECT name, description FROM product;
DROP TABLE cart;
INSERT INTO customer(name,email,phone,address)
VALUES('Suresh Kumar','suresh.kumar@example.com','9876543211','Chennai, Tamil Nadu');

-- Row & Column Queries
SELECT * FROM orders WHERE status='Completed';
SELECT * FROM payment ORDER BY payment_id DESC LIMIT 10;
SELECT customer_id,total_amount FROM orders WHERE total_amount>20000;
SELECT name FROM product WHERE description='Latest Apple smartphone';

-- Modifying Commands
UPDATE customer SET phone='9123456780' WHERE customer_id=5;
ALTER TABLE product ADD COLUMN rating DECIMAL(2,1) CHECK (rating>=0 AND rating<=5);
ALTER TABLE product RENAME COLUMN description TO notes;
UPDATE product SET price=price*1.10;
DELETE FROM orders WHERE status='Completed';

-- Compound Conditions
SELECT * FROM product WHERE price>=100 AND price<=20000;
SELECT * FROM customer WHERE name LIKE 'A%';
SELECT * FROM product WHERE price=87998.90 AND stock=10;
SELECT * FROM orders WHERE status NOT IN ('Completed','Delivered');
SELECT * FROM product WHERE price BETWEEN 1500 AND 20000;

-- Aggregate Functions
SELECT AVG(total_amount) AS average_order_price FROM orders;
SELECT SUM(total_amount) AS total_order_price FROM orders;
SELECT COUNT(*) AS total_customers FROM customer;
SELECT MIN(total_amount),MAX(total_amount) FROM orders;

-- ORDER BY / GROUP BY
SELECT * FROM orders ORDER BY total_amount;
SELECT * FROM orders ORDER BY total_amount DESC;
SELECT * FROM product ORDER BY name;
SELECT status,COUNT(*) FROM orders GROUP BY status;
SELECT category_id,COUNT(*) FROM product GROUP BY category_id;

-- JOINS
SELECT c.customer_id,c.name,o.order_id,o.total_amount,o.status
FROM customer c INNER JOIN orders o USING(customer_id);
SELECT c.customer_id,c.name,o.order_id,o.total_amount,o.status
FROM customer c LEFT JOIN orders o USING(customer_id);
SELECT c.customer_id,c.name,o.order_id,o.total_amount,o.status
FROM customer c RIGHT JOIN orders o USING(customer_id);
SELECT c.customer_id,c.name,o.order_id,o.total_amount,o.status
FROM customer c FULL OUTER JOIN orders o USING(customer_id);
SELECT p.product_id,p.name,p.price,p.stock,c.name AS category_name,c.description
FROM product p LEFT JOIN category c USING(category_id);
SELECT customer.name AS customer_name,orders.order_id,orders.total_amount,
product.name AS product_name,cart.quantity
FROM customer
JOIN orders ON customer.customer_id=orders.customer_id
JOIN cart ON customer.customer_id=cart.customer_id
JOIN product ON cart.product_id=product.product_id;

-- Constraints / Keys
ALTER TABLE cart ADD CONSTRAINT fk_cart_customer FOREIGN KEY(customer_id) REFERENCES customer(customer_id);
ALTER TABLE customer ADD CONSTRAINT unique_customer_phone UNIQUE(phone);

-- Aliases
SELECT product_id,name,price AS fare,stock,category_id FROM product;
SELECT name AS full_name,phone AS contact,email,address FROM customer;
SELECT name AS product_name,price AS cost,stock AS available_quantity,details FROM product;

-- Views
CREATE VIEW order_summary AS
SELECT c.customer_id,c.name AS customer_name,o.order_id,o.total_amount,o.status
FROM orders o JOIN customer c USING(customer_id);

CREATE VIEW product_info AS
SELECT p.product_id,p.name AS product_name,p.price,p.stock,c.name AS category_name
FROM product p JOIN category c USING(category_id);

-- DCL
CREATE USER customer_user WITH PASSWORD 'securepassword';
GRANT SELECT ON customer TO customer_user;
SELECT grantee,privilege_type
FROM information_schema.role_table_grants
WHERE table_name = 'customer';
SELECT grantee,table_schema,table_name,privilege_type
FROM information_schema.role_table_grants
WHERE table_name = 'customer';
REVOKE ALL PRIVILEGES ON TABLE product FROM customer_user;
DROP ROLE customer_user;
CREATE ROLE read_only_user;
GRANT SELECT ON product TO read_only_user;

-- TCL
BEGIN;
COMMIT;
ROLLBACK;
SAVEPOINT sp1;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

-- Indexing
CREATE INDEX idx_customer_email ON customer(email);
CREATE INDEX idx_product_category_price ON product(category_id,price);
DROP INDEX idx_product_category_price;
