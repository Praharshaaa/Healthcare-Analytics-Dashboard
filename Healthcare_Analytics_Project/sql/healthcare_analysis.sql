-- ============================================================
-- PROJECT  : Healthcare Patient & Operations Analysis
-- TOOL     : MySQL
-- DATASET  : Healthcare Dataset (Kaggle) — 55,500 rows
-- AUTHOR   : [Your Name]
-- ============================================================

USE healthcare_project;

-- ============================================================
-- QUERY 1: Medical Condition Ranking
-- Technique: CTE + RANK() Window Function
-- Business Question: Which medical condition is most common?
-- ============================================================

WITH condition_counts AS (
    SELECT Medical_Condition,
           COUNT(*) AS Total_Patients
    FROM healthcare
    GROUP BY Medical_Condition
)
SELECT Medical_Condition,
       Total_Patients,
       RANK() OVER (ORDER BY Total_Patients DESC) AS Rank_Position
FROM condition_counts;


-- ============================================================
-- QUERY 2: Top Doctor per Medical Condition
-- Technique: CTE + ROW_NUMBER() + PARTITION BY
-- Business Question: Who is the best performing doctor per condition?
-- ============================================================

WITH doctor_counts AS (
    SELECT Medical_Condition,
           Doctor,
           COUNT(*) AS Total_Patients,
           ROW_NUMBER() OVER (
               PARTITION BY Medical_Condition
               ORDER BY COUNT(*) DESC
           ) AS Row_Num
    FROM healthcare
    GROUP BY Medical_Condition, Doctor
)
SELECT Medical_Condition,
       Doctor,
       Total_Patients
FROM doctor_counts
WHERE Row_Num = 1;


-- ============================================================
-- QUERY 3: Average Length of Stay per Condition
-- Technique: CTE + DATEDIFF + AVG / MAX / MIN
-- Business Question: How long do patients stay per condition?
-- ============================================================

WITH stay_duration AS (
    SELECT Medical_Condition,
           Name,
           DATEDIFF(Discharge_Date, Date_of_Admission) AS Stay_Days
    FROM healthcare
)
SELECT Medical_Condition,
       ROUND(AVG(Stay_Days), 1) AS Avg_Stay_Days,
       MAX(Stay_Days)           AS Longest_Stay,
       MIN(Stay_Days)           AS Shortest_Stay
FROM stay_duration
GROUP BY Medical_Condition
ORDER BY Avg_Stay_Days DESC;


-- ============================================================
-- QUERY 4: Patient Count by Age Group
-- Technique: CASE WHEN
-- Business Question: Which age group has the most admissions?
-- ============================================================

SELECT 
    CASE 
        WHEN Age BETWEEN 0  AND 20 THEN '0-20'
        WHEN Age BETWEEN 21 AND 40 THEN '21-40'
        WHEN Age BETWEEN 41 AND 60 THEN '41-60'
        ELSE '61+'
    END AS Age_Group,
    COUNT(*) AS Total_Patients
FROM healthcare
GROUP BY Age_Group
ORDER BY Total_Patients DESC;


-- ============================================================
-- QUERY 5: Average Billing Amount per Medical Condition
-- Technique: GROUP BY + ROUND + AVG
-- Business Question: Which condition costs the most to treat?
-- ============================================================

SELECT Medical_Condition,
       ROUND(AVG(Billing_Amount), 2) AS Avg_Billing
FROM healthcare
GROUP BY Medical_Condition
ORDER BY Avg_Billing DESC;


-- ============================================================
-- QUERY 6: Monthly Admission Trend
-- Technique: DATE_FORMAT + GROUP BY
-- Business Question: Which months have the highest admissions?
-- ============================================================

SELECT DATE_FORMAT(Date_of_Admission, '%Y-%m') AS Month,
       COUNT(*) AS Total_Admissions
FROM healthcare
GROUP BY Month
ORDER BY Month;


-- ============================================================
-- QUERY 7: Most Prescribed Medications
-- Technique: GROUP BY + ORDER BY
-- Business Question: Which medicine is prescribed the most?
-- ============================================================

SELECT Medication,
       COUNT(*) AS Total_Prescriptions
FROM healthcare
GROUP BY Medication
ORDER BY Total_Prescriptions DESC;


-- ============================================================
-- QUERY 8: Duplicate Patient Record Detection
-- Technique: CTE + ROW_NUMBER() + PARTITION BY
-- Business Question: Are there any duplicate records in the data?
-- ============================================================

WITH duplicate_check AS (
    SELECT Name,
           Date_of_Admission,
           Medical_Condition,
           COUNT(*) AS Occurrence,
           ROW_NUMBER() OVER (
               PARTITION BY Name, Date_of_Admission, Medical_Condition
               ORDER BY Name
           ) AS Row_Num
    FROM healthcare
    GROUP BY Name, Date_of_Admission, Medical_Condition
)
SELECT Name,
       Date_of_Admission,
       Medical_Condition,
       Occurrence
FROM duplicate_check
WHERE Occurrence > 1;


-- ============================================================
-- QUERY 9: Running Total of Monthly Admissions
-- Technique: CTE + SUM() OVER() Window Function
-- Business Question: What is the cumulative admission trend over time?
-- ============================================================

WITH monthly_admissions AS (
    SELECT 
        DATE_FORMAT(Date_of_Admission, '%Y-%m') AS Month,
        COUNT(*) AS Total_Admissions
    FROM healthcare
    GROUP BY Month
)
SELECT 
    Month,
    Total_Admissions,
    SUM(Total_Admissions) OVER (
        ORDER BY Month
    ) AS Running_Total
FROM monthly_admissions
ORDER BY Month;


-- ============================================================
-- END OF SCRIPT
-- ============================================================
