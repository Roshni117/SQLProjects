--Creating DATABASE
CREATE DATABASE Jomato_DB
GO

USE Jomato_DB
GO

SELECT * FROM Jomato
GO

--TASKS:-
--1. Create a user-defined functions to stuff the Chicken into ‘Quick Bites’. 
-- Eg: ‘Quick Bites’ → ‘Quick Chicken Bites’

CREATE FUNCTION dbo.fn_QuickChickenBites (@RestaurantType NVARCHAR(MAX))
RETURNS NVARCHAR(MAX)
AS
BEGIN
    RETURN
    (
        CASE 
            WHEN @RestaurantType = 'Quick Bites'
            THEN 'Quick Chicken Bites'
            ELSE @RestaurantType
        END
    );
END;

SELECT name
FROM sys.objects
WHERE type = 'FN'
AND name = 'fn_QuickChickenBites';
GO

--2. Use the function to display the restaurant name and cuisine type 
-- which has the maximum number of rating

SELECT 
    RestaurantName,
    CuisinesType,
    dbo.fn_QuickChickenBites(RestaurantType) AS RestaurantType
FROM Jomato
WHERE Rating = (
    SELECT MAX(Rating)
    FROM Jomato
);

--3. Create a Rating Status column to display the rating as 
-- ‘Excellent’ if it has more than 4 star rating,
-- ‘Good’ if it has above 3.5 and below 5 star rating,
-- ‘Average’ if it is above 3 and below 3.5
-- and ‘Bad’ if it is below 3 star rating

SELECT 
    RestaurantName,
    Rating,
    CASE
        WHEN Rating > 4 THEN 'Excellent'
        WHEN Rating > 3.5 AND Rating <= 4 THEN 'Good'
        WHEN Rating > 3 AND Rating <= 3.5 THEN 'Average'
        ELSE 'Bad'
    END AS RatingStatus
FROM Jomato;

--4. Find the Ceil, floor and absolute values of the rating column 
-- and display the current date and separately display the year, month_name and day

SELECT
    CAST(ROUND(Rating, 2) AS DECIMAL(4,2)) AS Rating,
    CEILING(Rating) AS CeilRating,
    FLOOR(Rating) AS FloorRating,
    ABS(Rating) AS AbsoluteRating,
    GETDATE() AS CurrentDate,
    YEAR(GETDATE()) AS CurrentYear,
    DATENAME(MONTH, GETDATE()) AS CurrentMonth,
    DAY(GETDATE()) AS CurrentDay
FROM Jomato;

--5. Display the restaurant type and total average cost using rollup

SELECT
    RestaurantType,
    SUM(AverageCost) AS TotalAverageCost
FROM Jomato
GROUP BY ROLLUP (RestaurantType);