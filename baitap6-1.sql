CREATE DATABASE ss6;

DROP TABLE IF EXISTS products; 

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

INSERT INTO categories (category_name) VALUES ("Điện thoại");
INSERT INTO categories (category_name) VALUES ("Laptop");
INSERT INTO categories (category_name) VALUES ("Xe ô tô");

INSERT INTO products (pro_name , pro_price , category_id) VALUES ("Iphone16", 500 ,1);
INSERT INTO products (pro_name , pro_price , category_id) VALUES ("Sony", 300 ,2);
INSERT INTO products (pro_name , pro_price , category_id) VALUES ("Toyota", 200 ,3);

UPDATE products SET Pro_price = 800 WHERE pro_id = 3;

DELETE FROM  products WHERE pro_id = 3;

SELECT * FROM products ORDER BY pro_price ASC;

SELECT c.category_name , COUNT(p.pro_id) AS soLuong
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_name ;




