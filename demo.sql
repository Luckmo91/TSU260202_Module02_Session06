CREATE DATABASE IF NOT exists ss06_tsu202;
USE ss06_tsu202; -- Sử dụng dtb
-- Cơ sở dữ liệu của cửa hàng có thông tin từng danh mục (quần áo , điện tử ...)
-- và thông tin từng sản phẩm trong danh mục đó (áo sơ mi , laptop ...)
CREATE TABLE categories (
cat_id INT PRIMARY KEY ,
cat_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE products (
pro_id INT PRIMARY KEY ,
pro_name VARCHAR(100) NOT NULL ,
pro_price DECIMAL(15,2) NOT NULL CHECK(pro_price >= 0),
pro_quantity INT DEFAULT 0 CHECK (pro_quantity >= 0),
pro_brand VARCHAR(200) NOT NULL ,
pro_date DATE DEFAULT (CURRENT_DATE),
cat_id INT ,
FOREIGN KEY (cat_id) REFERENCES categories(cat_id)
);

INSERT INTO categories 
VALUES (1,"Quần áo"),
 (2,"Điện tử"),
 (3,"Gia dụng"),
 (4,"Thực phẩm"),
 (5,"Nội thất");
 
 INSERT INTO products 
 VALUES (1,"Áo sơ mi" ,2000,20,"VIệt tiến","2026-4-30",1),
 (2,"Áo thun" ,1000,10,"Dell","2026-5-1",2),
 (3,"Laptop" ,3000,3,"Samsung","2026-7-25",3),
 (4,"Tủ lạnh" ,5000,15,"sanyo","2026-6-30",4),
 (5,"Máy giặt" ,8000,35,"LG","2026-5-2",5);
 
 SELECT pro_name , pro_price
 FROM products
 WHERE pro_price > 2000 ;
 -- truy vấn nhiều điều kiện 
SELECT c.cat_name , COUNT(p.pro_id)  AS "số lượng"
FROM categories as c
INNER JOIN products as p
ON c.cat_id = p.cat_id  
GROUP BY c.cat_name ;

SELECT c.cat_name , c.cat_id ,count(p.pro_id) as "số lượng"
FROM categories as c
INNER JOIN products as p
ON c.cat_id = p.cat_id  
GROUP BY c.cat_name , c.cat_id
HAVING count(p.pro_id) >= 2 ;

SELECT c.cat_id,c.cat_name , p.pro_price 
FROM categories as c
INNER JOIN products as p
ON c.cat_id = p.cat_id  
WHERE p.pro_price > 2000 ;


 
 
 
 
-- WHERE pro_price > 2000
-- WHERE NOT cat_id = 1;
-- WHERE pro_name LIKE "L%"
-- gom nhóm dữ liệu

 
 
 
