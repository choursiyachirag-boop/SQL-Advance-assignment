CREATE TABLE Products 
(ProductID INT PRIMARY KEY,
ProductName VARCHAR(100),
Category VARCHAR(50),
Price DECIMAL(10,2));

INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES
(1, 'Laptop', 'Electronics', 50000),
(2, 'Mobile', 'Electronics', 20000),
(3, 'Headphones', 'Electronics', 1500),
(4, 'Chair', 'Furniture', 3000),
(5, 'Table', 'Furniture', 7000),
(6, 'Notebook', 'Stationery', 50),
(7, 'Pen', 'Stationery', 20);

create table sales
(salesid int primary key,
productid int,
quantity int,
saledate date,
foreign key (productid) references products(productid));

insert into sales values
(1,1,4,'2024-01-05'),
(2,2,10,'2024-01-06'),
(3,3,2,'2024-01-10'),
(4,4,1,'2024-01-11');

## Q6.

WITH ProductRevenue AS 
(SELECT 
p.ProductID,
p.ProductName,
p.Price,
s.Quantity,
(p.Price * s.Quantity) AS Revenue
FROM Products p
INNER JOIN Sales s
ON p.ProductID = s.ProductID)
SELECT 
    ProductID,
    ProductName,
    Revenue
FROM ProductRevenue
WHERE Revenue > 3000;

## Q7.

CREATE VIEW vw_CategorySummary AS
SELECT 
    Category,
    COUNT(*) AS TotalProducts,
    AVG(Price) AS AveragePrice
FROM Products
GROUP BY Category;

## Q8.

CREATE VIEW vw_ProductDetails AS
SELECT ProductID, ProductName, Price
FROM Products;

UPDATE vw_ProductDetails
SET Price = 5000
WHERE ProductID = 1;

## Q9.

DELIMITER //

CREATE PROCEDURE GetProductsByCategory(IN cat_name VARCHAR(100))
BEGIN
    SELECT *
    FROM Products
    WHERE Category = cat_name;
END //

DELIMITER ;
CALL GetProductsByCategory('Electronics');

## Q10.

CREATE TABLE ProductArchive 
(ProductID INT,
ProductName VARCHAR(100),
Category VARCHAR(100),
Price DECIMAL(10,2),
DeletedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

DELIMITER //

CREATE TRIGGER after_product_delete
AFTER DELETE ON Products
FOR EACH ROW
BEGIN
    INSERT INTO ProductArchive(ProductID, ProductName, Category, Price, DeletedAt)
    VALUES(OLD.ProductID, OLD.ProductName, OLD.Category, OLD.Price, NOW());
END //

DELIMITER ;







