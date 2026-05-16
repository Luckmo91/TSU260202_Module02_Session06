CREATE DATABASE ss64 ;

CREATE TABLE orders (
or_id INT PRIMARY KEY AUTO_INCREMENT,
or_date DATE NOT NULL 
);


CREATE TABLE or_details (
or_id INT ,
pro_id INT ,
quantity INT NOT NULL,
price DOUBLE ,
FOREIGN KEY (or_id) REFERENCES orders(or_id)
);

INSERT INTO orders (or_date , or_id) 
VALUES ("2026-04-30", 1),
       ("2026-05-2", 2),
       ("2026-06-11", 3),
        ("2026-07-15", 4),
         ("2026-08-11", 5);
INSERT INTO or_details  (or_id , pro_id , quantity , price) 
VALUES (1,1,10,1000),
       (2,2,30,2000),
      (3,3,5,4000),
       (4,2,8,6000),
        (5,4,20,8000);

INSERT INTO orders (or_date , or_id) VALUES ("2026-12-01", 6);
INSERT INTO or_details  (or_id , pro_id , quantity , price)  VALUES (1,2,30,5000);

SELECT SUM(od.quantity * od.price) as Total 
FROM or_details as od ;

SELECT AVG (total_tungdon) AS doanh_thu_trung_binh
FROM (
SELECT or_id , SUM(quantity * price) AS total_tungdon
FROM or_details 
GROUP BY or_id
) AS Doanh_thu_moi_don ;


SELECT MAX(total_tungdon) AS doanhthucaonhat
FROM (
SELECT or_id , SUM(quantity * price) total_tungdon
FROM or_details 
GROUP BY or_id 
) AS donhang ;

SELECT or_id , SUM(quantity * price) total_tungdon
FROM or_details 
GROUP BY or_id 
ORDER BY total_tungdon DESC
LIMIT 3 ;

