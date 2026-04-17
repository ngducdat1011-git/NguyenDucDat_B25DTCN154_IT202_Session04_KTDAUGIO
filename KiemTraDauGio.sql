CREATE DATABASE ShopManager;
USE ShopManager;

CREATE TABLE categories(
	category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE products(
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
	price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL CHECK(stock > 0) ,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

INSERT INTO categories(category_id, category_name)
VALUES	
	(1,'Điện tử'),
    (2,'Thời trang');
    
INSERT INTO products (product_id, product_name, price, stock, category_id)
VALUES			
	(1,'iPHONE 15',25000000,10,1),
	(2,'SAMSUNG S23',20000000,5,1),
	(3,'Áo sơ mi nam',500000,50,2),
    (4,'Giày thể thao',1200000,20,2);

UPDATE products
SET 
	price = 26000000
WHERE 
	product_name = 'iPHONE 15';
    
UPDATE products
SET 
	stock = stock + 10
WHERE 
	category_id = 1;
    
DELETE FROM products
WHERE
	product_id = 4;
    
DELETE FROM products
WHERE 
	price < 1000000;
    
SELECT * FROM products;
SELECT * FROM products 
WHERE
	stock > 15;
    
SELECT * FROM products
WHERE 	
	price >= 1000000 
    AND price <= 25000000;

SELECT * FROM products
WHERE 
	product_name <> 'iPHONE 15'
    AND stock > 0;
    
SELECT * FROM products
WHERE 
	category_id <> 1
    AND price > 500000;
