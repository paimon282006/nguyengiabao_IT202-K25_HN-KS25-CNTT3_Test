CREATE DATABASE IF NOT EXISTS shopManage;
USE shopManage;

DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS Categorie;

CREATE TABLE Categorie (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0,
    category_id INT,
    CONSTRAINT fk_product_category 
    FOREIGN KEY (category_id) REFERENCES Categorie(category_id)
);

INSERT INTO Categorie (category_name) 
VALUES ('Điện tử'), ('Thời trang');

INSERT INTO Product (product_name, price, stock, category_id) 
VALUES 
('iPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Áo sơ mi nam', 500000, 50, 2),
('Giày thể thao', 1200000, 20, 2);

UPDATE Product 
SET price = 26000000 
WHERE product_name = 'iPhone 15';

UPDATE Product 
SET stock = stock + 10 
WHERE category_id = 1;