create database jack;
use jack;
show databases;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10,2)
);
desc Employees;

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2)
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Employees VALUES
(1, 'John', 'Smith', 5000),
(2, 'Sara', 'Miller', 6500),
(3, 'David', 'Lee', 5500),
(4, 'Emma', 'Jones', 7000);

INSERT INTO Products VALUES
(1, 'Laptop', 900),
(2, 'Keyboard', 50),
(3, 'Phone', 600),
(4, 'Monitor', 200);

INSERT INTO Customers VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'Diana');

INSERT INTO Orders VALUES
(1, 1, 1200),
(2, 1, 300),
(3, 2, 150),
(4, 3, 600);

INSERT INTO OrderDetails VALUES
(1, 1, 1, 1),
(2, 2, 2, 2),
(3, 3, 3, 1),
(4, 4, 4, 1);

SELECT 
    EmployeeID, FirstName, LastName, Salary
FROM Employees
WHERE Salary > (
        SELECT AVG(Salary)
        FROM Employees
      );

SELECT 
    ProductID, ProductName, Price
FROM Products
WHERE Price > (
        SELECT MIN(TotalAmount)
        FROM Orders
      );

SELECT 
    CustomerID, CustomerName
FROM Customers
WHERE CustomerID IN (
        SELECT DISTINCT CustomerID
        FROM Orders
      );

SELECT 
    C.CustomerID,
    C.CustomerName,
    (
        SELECT COUNT(*)
        FROM Orders O
        WHERE O.CustomerID = C.CustomerID
    ) AS TotalOrders
FROM Customers C;


SELECT *
FROM Products
WHERE EXISTS (
        SELECT 1
        FROM Products
        WHERE ProductName = 'Laptop'
      );
