CREATE DATABASE IF NOT EXISTS nyc_payroll;

USE nyc_payroll;

SELECT DATABASE();

SELECT COUNT(*) AS total_records
FROM payroll;

DESCRIBE payroll;

ALTER TABLE nyc_payroll.payroll
MODIFY COLUMN `Regular Hours` DECIMAL(12,2),
MODIFY COLUMN `OT Hours` DECIMAL(12,2);


SELECT *
FROM nyc_payroll.payroll
LIMIT 5;


ALTER TABLE nyc_payroll.payroll
RENAME COLUMN `ï»¿Fiscal Year` TO `Fiscal Year`;


LOAD DATA LOCAL INFILE
'C:/Users/madhur/Downloads/NYC_Payroll_Analytics/NYC_Payroll_Cleaned.csv'
INTO TABLE nyc_payroll.payroll
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    `Fiscal Year`,
    `Payroll Number`,
    `Agency Name`,
    `Last Name`,
    `First Name`,
    `Mid Init`,
    `Agency Start Date`,
    `Work Location Borough`,
    `Title Description`,
    `Leave Status as of June 30`,
    `Base Salary`,
    `Pay Basis`,
    `Regular Hours`,
    `Regular Gross Paid`,
    `OT Hours`,
    `Total OT Paid`,
    `Total Other Pay`,
    `Total Compensation`,
    @otp,
    `Years of Service`
)
SET `Overtime Cost Percentage` = NULLIF(@otp, '');

-- Find total number of payroll records.

SELECT COUNT(*) AS total_records
FROM nyc_payroll.payroll;

-- Verify total payroll expenditure.

SELECT ROUND(SUM(`Total Compensation`), 2) AS total_payroll
FROM payroll;

-- Find missing values in Overtime Cost Percentage.

SELECT COUNT(*) AS missing_values
FROM payroll
WHERE `Overtime Cost Percentage` IS NULL;

-- Verify total overtime expenditure.

SELECT ROUND(SUM(`Total OT Paid`), 2) AS total_overtime
FROM payroll;

--  Verify total overtime hours.

SELECT SUM(`OT Hours`) AS total_ot_hours
FROM payroll;

-- Find the distinct fiscal years.

SELECT DISTINCT `Fiscal Year`
FROM payroll
ORDER BY `Fiscal Year`;

-- Find the total number of agencies.

SELECT COUNT(DISTINCT `Agency Name`) AS total_agencies
FROM payroll;


-- Check missing values in important columns.

SELECT COUNT(*) AS missing_records
FROM payroll
WHERE `Fiscal Year` IS NULL
OR `Agency Name` IS NULL
OR `Total Compensation` IS NULL;


-- Check for duplicate records.

SELECT COUNT(*) -
       (SELECT COUNT(*) FROM
           (SELECT DISTINCT * FROM payroll) AS unique_data)
       AS duplicate_records
FROM payroll;


-- Check negative compensation records.

SELECT COUNT(*) AS negative_records
FROM payroll
WHERE `Total Compensation` < 0;


-- Check the agency start date format.

SELECT `Agency Start Date`
FROM payroll
LIMIT 10;

-- Check date format conversion.

SELECT `Agency Start Date`,
STR_TO_DATE(`Agency Start Date`, '%d-%m-%Y') AS corrected_date
FROM payroll LIMIT 10;

-- Check for invalid agency start dates.

SELECT COUNT(*) AS invalid_dates
FROM payroll
WHERE NULLIF(TRIM(`Agency Start Date`), '') IS NOT NULL
AND STR_TO_DATE(`Agency Start Date`, '%d-%m-%Y') IS NULL;

-- Disable safe update mode temporarily.

SET SQL_SAFE_UPDATES = 0;

-- Convert agency start dates to standard format.

UPDATE payroll
SET `Agency Start Date` =
STR_TO_DATE(NULLIF(TRIM(`Agency Start Date`), ''), '%d-%m-%Y');

-- Change the agency start date data type.

ALTER TABLE payroll
MODIFY COLUMN `Agency Start Date` DATE;

-- Enable safe update mode.

SET SQL_SAFE_UPDATES = 1;

-- Check the corrected dates.

SELECT `Agency Start Date`
FROM payroll
LIMIT 10;


DESCRIBE payroll;


SELECT COUNT(*) AS total_records
FROM payroll;


SELECT ROUND(SUM(`Total Compensation`), 2) AS total_payroll
FROM payroll;