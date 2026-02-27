--Creating Database
CREATE DATABASE ABC_Fashion_DB;
GO

USE ABC_Fashion_DB;
GO

-- Creating table for Salesman
CREATE TABLE Salesman (
    SalesmanId INT,
    SalesmanName VARCHAR(50),
    Commission INT,
    City VARCHAR(50),
    Age INT
);

-- Creating table for Customer
CREATE TABLE Customer (
    SalesmanId INT,
    CustomerId INT,
    CustomerName VARCHAR(50),
    PurchaseAmount INT
);

-- Creating table for Orders
CREATE TABLE Orders (
    OrderId INT,
    CustomerId INT,
    SalesmanId INT,
    OrderDate DATE,
    Amount INT
);

--Inserting data into Salesman
INSERT INTO Salesman VALUES
(101, 'Joe', 50, 'California', 17),
(102, 'Simon', 75, 'Texas', 25),
(103, 'Jessie', 105, 'Florida', 35),
(104, 'Danny', 100, 'Texas', 22),
(105, 'Lia', 65, 'New Jersy', 30);
SELECT * FROM Salesman

--Insterting data into Customer
INSERT INTO Customer VALUES
(101, 2345, 'Andrew', 550),
(103, 1575, 'Lucky', 4500),
(104, 2345, 'Andrew', 4000),
(107, 3747, 'Remona', 2700),
(110, 4004, 'Julia', 4545);
SELECT * FROM Customer

--Inserting data into Orders
INSERT INTO Orders VALUES
(5001, 2345, 101, '2021-07-04', 550),
(5003, 1234, 105, '2022-02-15', 1500);
SELECT * FROM Orders

--TASKS:-
--1. Insert a new record in your Orders table.
INSERT INTO Orders (OrderId, CustomerId, SalesmanId, OrderDate, Amount)
VALUES (5006, 1575, 103, '2023-03-12', 900);

SELECT * FROM Orders;

--2. Add Primary key constraint for SalesmanId column in Salesman table. 
-- Add default constraint for City column in Salesman table. 
-- Add Foreign key constraint for SalesmanId column in Customer table. 
-- Add not null constraint in Customer_name column for the Customer table.

ALTER TABLE Salesman
ALTER COLUMN SalesmanId INT NOT NULL;

ALTER TABLE Salesman
ADD CONSTRAINT PK_Salesman PRIMARY KEY (SalesmanId);

ALTER TABLE Salesman
ADD CONSTRAINT DF_Salesman_City DEFAULT 'Unknown' FOR City;

ALTER TABLE Customer
ALTER COLUMN CustomerName VARCHAR(50) NOT NULL;

SELECT DISTINCT SalesmanId
FROM Customer
WHERE SalesmanId NOT IN (SELECT SalesmanId FROM Salesman);

INSERT INTO Salesman VALUES
(107, 'Temp_Salesman1', 0, 'Unknown', 30),
(110, 'Temp_Salesman2', 0, 'Unknown', 30);

ALTER TABLE Customer
ADD CONSTRAINT FK_Customer_Salesman
FOREIGN KEY (SalesmanId) REFERENCES Salesman(SalesmanId);

--3. Fetch the data where the Customer’s name is ending with ‘N’ 
-- also get the purchase amount value greater than 500

SELECT CustomerName, PurchaseAmount
FROM Customer
WHERE CustomerName LIKE '%n'AND PurchaseAmount > 500;

--4. Using SET operators, retrieve the first result with unique SalesmanId 
-- values from two tables, and the other result containing SalesmanId with duplicates 
-- from two tables

SELECT SalesmanId FROM Salesman
UNION
SELECT SalesmanId FROM Customer;

SELECT SalesmanId FROM Salesman
UNION ALL
SELECT SalesmanId FROM Customer;

--5. Display the below columns which has the matching data.
-- Orderdate, Salesman Name, Customer Name, Commission, and City 
-- which has the range of Purchase Amount between 500 to 1500

SELECT 
    o.OrderDate,
    s.SalesmanName,
    c.CustomerName,
    s.Commission,
    s.City
FROM Orders o
INNER JOIN Salesman s 
    ON o.SalesmanId = s.SalesmanId
INNER JOIN Customer c 
    ON o.CustomerId = c.CustomerId
WHERE c.PurchaseAmount BETWEEN 500 AND 1500;

--6. Using right join fetch all the results from Salesman and Orders table

SELECT *
FROM Salesman s
RIGHT JOIN Orders o
ON s.SalesmanId = o.SalesmanId;