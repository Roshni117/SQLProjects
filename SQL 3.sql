--Creating DATABASE
CREATE DATABASE Jomato_DB
GO

USE Jomato_DB
GO

SELECT * FROM Jomato
GO

--TASKS:-
--1. Create a stored procedure to display the restaurant name, type 
-- and cuisine where the table booking is not zero

CREATE OR ALTER PROCEDURE dbo.sp_TableBookingRestaurants
AS
BEGIN
    SELECT
        RestaurantName,
        RestaurantType,
        CuisinesType
    FROM Jomato
    WHERE TableBooking <> 0;
END;

--2. Create a transaction and update the cuisine type ‘Cafe’ to ‘Cafeteria’. Check the result
-- and rollback it.

BEGIN TRANSACTION;

UPDATE Jomato
SET CuisinesType = 'Cafeteria'
WHERE CuisinesType = 'Cafe';

-- Check the result before rollback
SELECT RestaurantName, CuisinesType
FROM Jomato
WHERE CuisinesType = 'Cafeteria';

ROLLBACK TRANSACTION;

--3. Generate a row number column and find the top 5 areas with the highest rating of
-- restaurants

SELECT
    Area,
    RestaurantName,
    Rating,
    ROW_NUMBER() OVER (PARTITION BY Area ORDER BY Rating DESC) AS RowNum
FROM Jomato;

-- Top 5 areas with highest restaurant ratings
SELECT TOP 5
    Area,
    MAX(Rating) AS HighestRating
FROM Jomato
GROUP BY Area
ORDER BY HighestRating DESC;

--4. Use the while loop to display the 1 to 50

DECLARE @i INT = 1;

WHILE @i <= 50
BEGIN
    PRINT @i;
    SET @i = @i + 1;
END;

--5. Write a query to Create a Top rating view to store the generated top 5 highest rating of
-- restaurants.

GO
CREATE OR ALTER VIEW dbo.vw_Top5HighestRatedRestaurants
AS
SELECT TOP 5
    RestaurantName,
    Area,
    Rating
FROM Jomato
ORDER BY Rating DESC;

--6. Create a trigger that give an message whenever a new record is inserted.
GO
CREATE OR ALTER TRIGGER trg_AfterInsert_Jomato
ON Jomato
AFTER INSERT
AS
BEGIN
    PRINT 'A new record has been inserted into the Jomato table';
END;
