/*
INNER JOIN, LEFT JOIN, JOIN
DISTINCT, SELECT, ORDER BY ASC DESC, WHERE, HAVING, GROUP BY, FROM 
INSERT INTO VALUES, UPDATE, DELETE, BETWEEN - IN, AND, OR, AS, SUM, AVG, COUNT, MIN, MAX 

- Nhom cau lenh DDL (Data Definition Language): CREATE, DROP, ALTER,....
- Nhom cau lenh DML (Data Manipulation Language): SELECT, INSERT INTO,...
*/
-- 1. Tao  va su dung CSDL 
CREATE DATABASE IF NOT EXISTS session06_db;
USE session06_db;
-- 2. Tao bang 2 thuc the category va product (MQH 1-N )
CREATE TABLE IF NOT EXISTS category(
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    category_status BIT DEFAULT(1)
);
 
CREATE TABLE products(
	 product_id INT PRIMARY KEY AUTO_INCREMENT,
     product_name VARCHAR(100) NOT NULL UNIQUE,
	 product_price DECIMAL(10,2) CHECK (product_price >0),
	 product_quantity INT CHECK (product_quantity >= 0),
	 product_status BIT DEFAULT(1)
);

ALTER TABLE products 
	ADD COLUMN categories_id INT;
ALTER TABLE products
	ADD FOREIGN KEY (categories_id) REFERENCES category(category_id);
    
/* 3 Them du lieu 
Syntax: INSERT INTO table_name (cl1, cl2, cl3,....) 
VALUES (vl1, vl2, vl3,...) => recommend

INSERT INTO table_name 
VALUES (vl1, vl2, vl3,...) => sai lech cot , sai lech ve kieu du lieu 

INSERT INTO table_name (cl1,cl2,...)
VALUE (vl1, vl2, vl3,....) => Khong su dung
*/
-- Them du lieu vao bang category va product 
INSERT INTO category (category_name,category_status)
VALUES ("DIEN THOAI", 1),
	   ("MAY TINH", 1),
	   ("MAY TINH BANG", 0);

INSERT INTO products (product_name, product_price, product_quantity, product_status, categories_id)
VALUES ("IPHONE 18 PRO", 30000 , 10, 1, 1),
("SAMSUNG GALAXY S23", 10000 , 20, 1, 1),
("IPAD MINI", 5000 , 5, 1, 3);

-- 4. UPDATE va DELETE 
/* Syntax: 
UPDATE table_name SET column_name = new_value WHERE condition 
DELETE FROM table_name WHERE condition 
*/
-- Cap nhat lai trang thai cua san pham IPad MIni ve 0 
SET SQL_SAFE_UPDATES = 0;
UPDATE products SET product_status = 1 WHERE product_name = "IPAD MINI";
SET SQL_SAFE_UPDATES = 1;

-- Xoa san pham co id 2 
DELETE FROM products WHERE product_id = 2;

-- 5. Viet cau lenh truy van 
/*Syntax: 
SELECT * FROM table_name: truy van tat ca cac cot
SELECT cl1, cl2, FROM table_name truy van theo tung cot 
*/ 
-- Lay tat ca thong tin cua bang category 
SELECT * FROM category;
-- Lay thong tin ten danh muc va id danh muc
SELECT c.category_id, c.category_name FROM category AS c;

-- 6. Truy van nang cao 
/* AGGREGATE FUNCTION (Ham tong hop): SUM, AVG, COUNT, MIN, MAX 
	SELECT SUM(column_name) FROM table_name
    SELECT COUNT (*) FROM table_name
    SELECT COUNT (column_name) FROM table_name => so luong ban ghi khong chua gia tri null 
    SELECT AVG(column_name) FROM table_name
*/
-- Tinh tong gia tien cac san pham dang co trong product 
SELECT SUM(product_price) FROM products;

-- 7. JOIN 
SELECT * FROM category LEFT JOIN products ON category.category_id = products.categories_id;
SELECT * FROM category RIGHT JOIN products ON category.category_id = products.categories_id;
SELECT * FROM category INNER JOIN products ON category.category_id = products.categories_id;
SELECT * FROM category JOIN products;

-- 8 BETWEEN va IN 
SELECT * FROM products WHERE product_price BETWEEN 5000 AND 35000; 
SELECT * FROM products WHERE product_price IN(5000,35000,30000);

-- 9. LIKE 
/* Dung de so sanh chuoi ky tu (tim kiem) 
	%a: tim chuoi ket thuc bang chu a
    a%: tim chuoi bat dau bang chu a
    %a%: tim chuoi co chu a o vi tri bat ky
    _ _a% (2 gach lien): tim chuoi co ky tu thu 3 la chu a
*/
SELECT * FROM products WHERE product_name = "IPAD MINI";
SELECT * FROM category WHERE category_name LIKE '___N%';

-- 10 LIMIT, OFFSET, ASC, DESC, ORDER BY 
INSERT INTO products (product_name, product_price, product_quantity, product_status, categories_id)
VALUES ("IPHONE 5", 2000 , 10, 1, 1),
("SAMSUNG GALAXY S23", 10000 , 20, 1, 1),
("IPAD AIR", 25000 , 5, 1, 3);
-- Lay thong tin san pham theo muc gia tang dan 
SELECT * FROM products
ORDER BY product_price;
-- Lay thong tin san pham theo muc gia giam dan 
SELECT * FROM products
ORDER BY product_price DESC;
-- Lay thong tin 2 san pham co gia cao nhat 
SELECT * FROM products
ORDER BY product_price DESC LIMIT 2;
-- Lay thong tin 3 san pham co gia gan cao nhat 
SELECT * FROM products
ORDER BY product_price DESC LIMIT 3 OFFSET 1;

-- 1 trang co 10 ban ghi, muon hien thi trang thu 2 thi LIMIT 10 OFFSET 10 

-- 11 Thu tu thuc thi (SELECT, FROM , HAVING, GROUP BY, WHERE)
/* Khi viet truy van: SELECT FROM WHERE GROUP BY HAVING 
Khi SQL thuc thi: FROM (thuc thi o bang)  - WHERE (dieu kien) - GROUP BY (gom nhom) - HAVING (loc cac nhom sau khi gom) - SELECT 
*/
-- Thong ke gia trung binh theo tung danh muc 
/* B1: Tinh gia trung binh => AVG -  SELECT AVG(column_name) FROM table_name
B2: Gom theo tung danh muc => GROUP BY 
*/
SELECT categories_id, AVG(product_price) FROM products GROUP BY categories_id;

-- Thong ke cac danh muc co tong tien san pham lon 35000
/* B1 Tong tien SELECT SUM(column_name) FROM table_name
B2 Gom danh muc GROUP BY 
B3 So sanh lon hon 35000 => Loc du lieu sau khi gom lon hon 35000
*/
SELECT categories_id, SUM(product_price) FROM products GROUP BY categories_id HAVING SUM(product_price) >35000;

-- 12. Subquery (CTE- Common Table Expresssion)
-- Lay ra cac san pham co gia tri lon hon hoac bang gia tri trung binh cua cac san pham 
/*B1: Tinh gia tri trung binh cac san pham 
B2: Cam gia san pham so sanh voi gia trung binh phia tren 
*/
 SELECT * FROM products 
 WHERE product_price >= (SELECT AVG(product_price) FROM products);







