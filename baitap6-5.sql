CREATE DATABASE ss65;

CREATE TABLE customers (
cus_id INT PRIMARY KEY AUTO_INCREMENT,
cus_name VARCHAR(255) NOT NULL , 
cus_email VARCHAR(255) UNIQUE 
);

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

SELECT * FROM categories ;
SELECT * FROM customers ;
SELECT * FROM orders ;
SELECT * FROM or_details ;
SELECT * FROM products ;

SELECT p.pro_id , p.pro_name , c.category_id , c.category_name 
FROM products AS p
INNER JOIN categories AS c ON p.category_id = c.category_id ;

SELECT c.cus_name, c.cus_id, COUNT(o.or_id) AS soluongdonhang
FROM customers AS c
INNER JOIN orders AS o ON c.cus_id = o.cus_id
GROUP BY c.cus_id ;
  
SELECT SUM(quantity * price) AS total , c.cus_name , c.cus_id
FROM customers AS c
INNER JOIN orders AS o ON c.cus_id = o.cus_id
INNER JOIN or_details AS od ON o.or_id = od.or_id
GROUP BY c.cus_id , c.cus_name
ORDER BY total DESC
LIMIT 3 ;

