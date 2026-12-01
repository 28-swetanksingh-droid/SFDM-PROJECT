-- BankChurners analysis (SQLite)

-- 0. Table structure and total customers
PRAGMA table_info(BankChurners);

SELECT COUNT(*) AS Total_Customers
FROM BankChurners;

-- 1. Attrition counts
SELECT
    Attrition_Flag,
    COUNT(*) AS Customer_Count
FROM BankChurners
GROUP BY Attrition_Flag;

-- 2. Attrition percentage
SELECT
    Attrition_Flag,
    COUNT(*) AS Customer_Count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM BankChurners),
        2
    ) AS Percentage
FROM BankChurners
GROUP BY Attrition_Flag;

-- 3. Attrition by gender
SELECT
    Gender,
    Attrition_Flag,
    COUNT(*) AS Customer_Count
FROM BankChurners
GROUP BY Gender, Attrition_Flag
ORDER BY Gender;

-- 4. Customers by age
SELECT
    Customer_Age,
    COUNT(*) AS Customer_Count
FROM BankChurners
GROUP BY Customer_Age
ORDER BY Customer_Age;

-- 5. Attrition by income category
SELECT
    Income_Category,
    Attrition_Flag,
    COUNT(*) AS Customer_Count
FROM BankChurners
GROUP BY Income_Category, Attrition_Flag
ORDER BY Income_Category;

-- 6. Attrition by card category
SELECT
    Card_Category,
    Attrition_Flag,
    COUNT(*) AS Customer_Count
FROM BankChurners
GROUP BY Card_Category, Attrition_Flag
ORDER BY Card_Category;

-- 7. Attrition by education level
SELECT
    Education_Level,
    Attrition_Flag,
    COUNT(*) AS Customer_Count
FROM BankChurners
GROUP BY Education_Level, Attrition_Flag
ORDER BY Education_Level;

-- 8. Attrition by marital status
SELECT
    Marital_Status,
    Attrition_Flag,
    COUNT(*) AS Customer_Count
FROM BankChurners
GROUP BY Marital_Status, Attrition_Flag
ORDER BY Marital_Status;

-- 9. Attrition by age group
SELECT
    CASE
        WHEN Customer_Age < 30 THEN 'Below 30'
        WHEN Customer_Age BETWEEN 30 AND 40 THEN '30-40'
        WHEN Customer_Age BETWEEN 41 AND 50 THEN '41-50'
        ELSE 'Above 50'
    END AS Age_Group,
    Attrition_Flag,
    COUNT(*) AS Customer_Count
FROM BankChurners
GROUP BY Age_Group, Attrition_Flag
ORDER BY Age_Group;

-- 10. Average credit limit by attrition
SELECT
    Attrition_Flag,
    ROUND(AVG(Credit_Limit), 2) AS Average_Credit_Limit
FROM BankChurners
GROUP BY Attrition_Flag;

-- 11. Average transaction amount and count by attrition
SELECT
    Attrition_Flag,
    ROUND(AVG(Total_Trans_Amt), 2) AS Average_Transaction_Amount,
    ROUND(AVG(Total_Trans_Ct), 2) AS Average_Transaction_Count
FROM BankChurners
GROUP BY Attrition_Flag;

-- 12. Inactivity and contacts (check column names with PRAGMA above if this errors)
SELECT
    Attrition_Flag,
    ROUND(AVG(Months_Inactive_12_mon), 2) AS Average_Inactive_Months,
    ROUND(AVG(Contacts_Count_12_mon), 2) AS Average_Contacts
FROM BankChurners
GROUP BY Attrition_Flag;

-- 13. Average relationship length by attrition
SELECT
    Attrition_Flag,
    ROUND(AVG(Months_on_book), 2) AS Average_Relationship_Months
FROM BankChurners
GROUP BY Attrition_Flag;

-- 14. Summary profile by attrition
SELECT
    Attrition_Flag,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Customer_Age), 2) AS Average_Age,
    ROUND(AVG(Credit_Limit), 2) AS Average_Credit_Limit,
    ROUND(AVG(Total_Trans_Amt), 2) AS Average_Transaction_Amount,
    ROUND(AVG(Total_Trans_Ct), 2) AS Average_Transaction_Count
FROM BankChurners
GROUP BY Attrition_Flag;
