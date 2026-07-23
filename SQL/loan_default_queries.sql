CREATE DATABASE loan_risk_project;
USE loan_risk_project; 
SELECT *
FROM loan_risk_analysis
LIMIT 5;
-- Which loan grades have the highest default rate?
SELECT
    grade,
    COUNT(*) AS total_loans,
    SUM(target) AS defaults,
    ROUND(AVG(target)*100,2) AS default_rate
FROM loan_risk_analysis
GROUP BY grade
ORDER BY default_rate DESC;

-- Sub-Grade Default Rate
SELECT
    sub_grade,
    COUNT(*) AS total_loans,
    SUM(target) AS defaults,
    ROUND(AVG(target)*100,2) AS default_rate
FROM loan_risk_analysis
GROUP BY sub_grade
ORDER BY default_rate DESC;

-- Purpose-wise Default Rate
SELECT
    purpose,
    COUNT(*) AS total_loans,
    SUM(target) AS defaults,
    ROUND(AVG(target)*100,2) AS default_rate
FROM loan_risk_analysis
GROUP BY purpose
ORDER BY default_rate DESC;

-- Home Ownership vs Default.
SELECT
    home_ownership,
    COUNT(*) AS total_loans,
    SUM(target) AS defaults,
    ROUND(AVG(target)*100,2) AS default_rate
FROM loan_risk_analysis
GROUP BY home_ownership
ORDER BY default_rate DESC;

-- Employment Length vs Default
SELECT
    employment_length,
    COUNT(*) AS total_loans,
    SUM(target) AS defaults,
    ROUND(AVG(target)*100,2) AS default_rate
FROM loan_risk_analysis
GROUP BY employment_length
ORDER BY default_rate DESC;
   
-- Do low-income borrowers default more than high-income borrowers?
SELECT
CASE
    WHEN annual_income < 50000 THEN 'Low Income'
    WHEN annual_income BETWEEN 50000 AND 100000 THEN 'Medium Income'
    ELSE 'High Income'
END AS income_group,
COUNT(*) AS total_loans,
SUM(target) AS defaults,
ROUND(AVG(target)*100,2) AS default_rate
FROM loan_risk_analysis
GROUP BY income_group
ORDER BY default_rate DESC;

-- Interest Rate vs Default
SELECT
CASE
    WHEN interest_rate < 10 THEN 'Low Rate'
    WHEN interest_rate BETWEEN 10 AND 20 THEN 'Medium Rate'
    ELSE 'High Rate'
END AS interest_group,
COUNT(*) AS total_loans,
SUM(target) AS defaults,
ROUND(AVG(target)*100,2) AS default_rate
FROM loan_risk_analysis
GROUP BY interest_group
ORDER BY default_rate DESC;

-- Debt-to-Income Ratio vs Default
SELECT
CASE
    WHEN debt_to_income < 10 THEN 'Low DTI'
    WHEN debt_to_income BETWEEN 10 AND 20 THEN 'Medium DTI'
    ELSE 'High DTI'
END AS dti_group,
COUNT(*) AS total_loans,
SUM(target) AS defaults,
ROUND(AVG(target)*100,2) AS default_rate
FROM loan_risk_analysis
GROUP BY dti_group
ORDER BY default_rate DESC;

-- Average Loan Amount by Grade
SELECT
    grade,
    ROUND(AVG(loan_amount),2) AS avg_loan_amount
FROM loan_risk_analysis
GROUP BY grade
ORDER BY avg_loan_amount DESC;

-- Which borrower segments are the riskiest?
SELECT
    grade,
    purpose,
    home_ownership,
    COUNT(*) AS total_loans,
    SUM(target) AS defaults,
    ROUND(AVG(target)*100,2) AS default_rate
FROM loan_risk_analysis
GROUP BY
    grade,
    purpose,
    home_ownership
HAVING COUNT(*) > 20
ORDER BY default_rate DESC
LIMIT 10;