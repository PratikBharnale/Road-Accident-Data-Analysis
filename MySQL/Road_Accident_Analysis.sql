CREATE DATABASE road_accident_analysis;
USE road_accident_analysis;
USE road_accident_analysis;

SELECT COUNT(*) 
FROM india_road_accidents_synthetic_5000;
USE road_accident_analysis;

SHOW TABLES;
RENAME TABLE india_road_accidents_synthetic_5000
TO road_accidents;
SELECT COUNT(*) AS Total_Accidents
FROM road_accidents;
SELECT 
    Severity,
    COUNT(*) AS Accident_Count
FROM road_accidents
GROUP BY Severity
ORDER BY Accident_Count DESC;

SELECT
    State,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY State
ORDER BY Total_Accidents DESC;

SELECT
    Year,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Year
ORDER BY Year;

SELECT
    Month,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Month
ORDER BY Total_Accidents DESC;

SELECT
    Accident_Cause,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Accident_Cause
ORDER BY Total_Accidents DESC;

SELECT
    Weather_Condition,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Weather_Condition
ORDER BY Total_Accidents DESC;

SELECT
    Vehicle_Type,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Vehicle_Type
ORDER BY Total_Accidents DESC;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(Vehicle_Type) AS Non_Empty_Records,
    SUM(Vehicle_Type IS NULL OR TRIM(Vehicle_Type) = '') AS Blank_Records
FROM road_accidents;

SELECT
    CASE
        WHEN TRIM(Vehicle_Type) = '' THEN 'Unknown'
        ELSE TRIM(Vehicle_Type)
    END AS Vehicle_Type,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY 1
ORDER BY Total_Accidents DESC;

SELECT
    Time_Band,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Time_Band
ORDER BY Total_Accidents DESC;

SELECT
    State,
    SUM(Fatalities) AS Total_Fatalities
FROM road_accidents
GROUP BY State
ORDER BY Total_Fatalities DESC;

SELECT
    State,
    SUM(Injuries) AS Total_Injuries
FROM road_accidents
GROUP BY State
ORDER BY Total_Injuries DESC;

SELECT
    Road_Type,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Road_Type
ORDER BY Total_Accidents DESC;

SELECT
    Light_Condition,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Light_Condition
ORDER BY Total_Accidents DESC;

SELECT
    Day_of_Week,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Day_of_Week
ORDER BY Total_Accidents DESC;

SELECT
    Severity,
    COUNT(*) AS Total_Accidents,
    SUM(Injuries) AS Total_Injuries,
    SUM(Fatalities) AS Total_Fatalities
FROM road_accidents
GROUP BY Severity
ORDER BY Total_Fatalities DESC;

SELECT
    State,
    ROUND(AVG(Estimated_Speed_kmph), 2) AS Average_Speed
FROM road_accidents
GROUP BY State
ORDER BY Average_Speed DESC;
SELECT
    State,
    City,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY State, City
ORDER BY Total_Accidents DESC
LIMIT 10;

SELECT
    Severity,
    COUNT(*) AS Total_Accidents,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM road_accidents),
        2
    ) AS Percentage
FROM road_accidents
GROUP BY Severity
ORDER BY Percentage DESC;

SELECT
    COUNT(*) AS High_Speed_Accidents,
    ROUND(AVG(Estimated_Speed_kmph), 2) AS Average_Speed
FROM road_accidents
WHERE Estimated_Speed_kmph > Speed_Limit_kmph;
SELECT
    ROUND(AVG(Injuries), 2) AS Average_Injuries,
    ROUND(AVG(Fatalities), 2) AS Average_Fatalities
FROM road_accidents;

SELECT
    Month,
    Severity,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Month, Severity
ORDER BY Month, Severity;

SELECT
    Accident_Cause,
    COUNT(*) AS Fatal_Accidents
FROM road_accidents
WHERE Severity = 'Fatal'
GROUP BY Accident_Cause
ORDER BY Fatal_Accidents DESC;

SELECT
    State,
    City,
    COUNT(*) AS Fatal_Accidents
FROM road_accidents
WHERE Severity = 'Fatal'
GROUP BY State, City
ORDER BY Fatal_Accidents DESC
LIMIT 10;
SELECT
    Vehicle_Type,
    Severity,
    COUNT(*) AS Total_Accidents
FROM road_accidents
WHERE TRIM(Vehicle_Type) <> ''
GROUP BY Vehicle_Type, Severity
ORDER BY Vehicle_Type, Total_Accidents DESC;

SELECT
    Road_Type,
    Severity,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Road_Type, Severity
ORDER BY Road_Type, Total_Accidents DESC;

SELECT
    Light_Condition,
    Severity,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Light_Condition, Severity
ORDER BY Light_Condition, Total_Accidents DESC;

SELECT
    Day_of_Week,
    Severity,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Day_of_Week, Severity
ORDER BY Day_of_Week, Total_Accidents DESC;

SELECT
    Severity,
    ROUND(AVG(Driver_Age), 2) AS Average_Driver_Age,
    MIN(Driver_Age) AS Minimum_Age,
    MAX(Driver_Age) AS Maximum_Age
FROM road_accidents
GROUP BY Severity
ORDER BY Average_Driver_Age;
DESCRIBE road_accidents;

SELECT
    Vehicles_Involved,
    Severity,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Vehicles_Involved, Severity
ORDER BY Vehicles_Involved, Total_Accidents DESC;

SELECT
    Severity,
    ROUND(AVG(Vehicles_Involved), 2) AS Avg_Vehicles,
    MIN(Vehicles_Involved) AS Min_Vehicles,
    MAX(Vehicles_Involved) AS Max_Vehicles
FROM road_accidents
GROUP BY Severity;

SELECT
    Vehicle_Type,
    Accident_Cause,
    COUNT(*) AS Total_Accidents
FROM road_accidents
WHERE TRIM(Vehicle_Type) <> ''
GROUP BY Vehicle_Type, Accident_Cause
ORDER BY Vehicle_Type, Total_Accidents DESC;

SELECT
    Road_Type,
    Accident_Cause,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY Road_Type, Accident_Cause
ORDER BY Road_Type, Total_Accidents DESC;

SELECT
    State,
    Severity,
    COUNT(*) AS Total_Accidents
FROM road_accidents
GROUP BY State, Severity
ORDER BY State, Total_Accidents DESC;

SELECT
    COUNT(*) AS Total_Accidents,
    SUM(CASE WHEN Severity = 'Minor' THEN 1 ELSE 0 END) AS Minor_Accidents,
    SUM(CASE WHEN Severity = 'Serious' THEN 1 ELSE 0 END) AS Serious_Accidents,
    SUM(CASE WHEN Severity = 'Fatal' THEN 1 ELSE 0 END) AS Fatal_Accidents,
    SUM(Injuries) AS Total_Injuries,
    SUM(Fatalities) AS Total_Fatalities,
    ROUND(AVG(Estimated_Speed_kmph), 2) AS Avg_Speed
FROM road_accidents;