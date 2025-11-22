-- Create database
CREATE DATABASE o7;

-- Use the database
USE o7;

-- Create table loans
CREATE TABLE loans (
    Loan_ID VARCHAR(20) PRIMARY KEY,
    Gender VARCHAR(10),
    Married VARCHAR(10),
    Dependents INT,
    Education VARCHAR(50),
    Self_Employed VARCHAR(10),
    ApplicantIncome INT,
    CoapplicantIncome INT,
    LoanAmount INT,
    Loan_Amount_Term INT,
    Credit_History INT,
    Property_Area VARCHAR(50),
    Loan_Status CHAR(1)
);

-- 1. Display all records where the applicant’s income is greater than 50,000.
SELECT *
FROM loans
WHERE ApplicantIncome > 50000;

-- 2. List all unique values from the Property_Area column.
SELECT DISTINCT Property_Area
FROM loans;

-- 3. Count how many loans were approved (Loan_Status = 'Y').
SELECT COUNT(*) AS Approved_Loans
FROM loans
WHERE Loan_Status = 'Y';

-- 4. Find the average LoanAmount for applicants who are self-employed.
SELECT AVG(LoanAmount) AS Avg_LoanAmount_SelfEmployed
FROM loans
WHERE Self_Employed = 'Yes';

-- 5. Show the number of applicants by gender (GROUP BY Gender).
SELECT Gender, COUNT(*) AS Total_Applicants
FROM loans
GROUP BY Gender;

-- 6. Display applicants who are married and have more than 2 dependents.
SELECT *
FROM loans
WHERE Married = 'Yes' AND Dependents > 2;

-- 7. Find the highest and lowest ApplicantIncome in the dataset.
SELECT MAX(ApplicantIncome) AS HighestIncome,
       MIN(ApplicantIncome) AS LowestIncome
FROM loans;

-- 8. Show Loan_ID, ApplicantIncome, and LoanAmount where Credit_History is not null and Loan_Status = 'N'.
SELECT Loan_ID, ApplicantIncome, LoanAmount
FROM loans
WHERE Credit_History IS NOT NULL AND Loan_Status = 'N';
