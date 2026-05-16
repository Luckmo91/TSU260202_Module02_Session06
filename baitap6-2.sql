CREATE DATABASE ss62 ;
CREATE TABLE categories (
category_id INT PRIMARY KEY  AUTO_INCREMENT,
category_name VARCHAR(255) NOT NULL
);

CREATE TABLE products (
pro_id INT PRIMARY KEY AUTO_INCREMENT,
pro_name VARCHAR(255) NOT NULL ,
pro_price DOUBLE ,
category_id INT , 
FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE customers (
cus_id INT PRIMARY KEY AUTO_INCREMENT,
cus_name VARCHAR(255) NOT NULL , 
cus_email VARCHAR(255) UNIQUE 
);

CREATE TABLE orders (
or_id INT PRIMARY KEY AUTO_INCREMENT,
or_date DATE NOT NULL ,
cus_id INT ,
FOREIGN KEY (cus_id) REFERENCES customers(cus_id)
);


CREATE TABLE or_details (
or_id INT ,
pro_id INT ,
quantity INT NOT NULL,
price DOUBLE ,
PRIMARY KEY (or_id , pro_id),
FOREIGN KEY (or_id) REFERENCES orders(or_id),
FOREIGN KEY (pro_id) REFERENCES products(pro_id)
);

INSERT INTO categories (category_name) VALUES ("Điện thoại");
INSERT INTO categories (category_name) VALUES ("Laptop");
INSERT INTO categories (category_name) VALUES ("Xe ô tô");

INSERT INTO products (pro_name , pro_price , category_id) VALUES ("Iphone16", 500 ,1);
INSERT INTO products (pro_name , pro_price , category_id) VALUES ("Sony", 300 ,2);
INSERT INTO products (pro_name , pro_price , category_id) VALUES ("Toyota", 200 ,3);


INSERT INTO customers (cus_name , cus_email) VALUES ("NGUYEN VAN A", "yahoo@gmail.com");
INSERT INTO customers (cus_name , cus_email) VALUES ("TRAN DUC B", "lucky@gmail.com");
INSERT INTO customers (cus_name , cus_email) VALUES ("HOANG C", "123@gmail.com");


INSERT INTO orders (or_date , cus_id) VALUES ("2026-04-30", 1);
INSERT INTO orders (or_date , cus_id) VALUES ("2026-04-30", 2);

SELECT cus_name FROM customers
WHERE cus_id IN (SELECT cus_id FROM orders);

SELECT c.cus_name
FROM customers c
LEFT JOIN  orders o ON c.cus_id = o.cus_id
WHERE o.or_id IS NULL;

SELECT cus_name FROM customers
WHERE cus_id NOT IN (SELECT cus_id FROM orders);

SELECT customers.cus_name , customers.cus_id ,
SUM(or_details.quantity * or_details.price) AS total
FROM customers 
JOIN orders  ON customers.cus_id = orders.or_id
JOIN or_details  ON orders.or_id = or_details.or_id
GROUP BY cus_id, cus_name;


SELECT customers.cus_name , customers.cus_id 
FROM customers 
JOIN orders ON customers.cus_id = orders.or_id
JOIN or_details  ON orders.or_id = or_details.or_id
ORDER BY or_details.price DESC
LIMIT 1;





