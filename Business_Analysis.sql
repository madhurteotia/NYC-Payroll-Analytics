USE nyc_payroll;

-- Find the total number of payroll records.

SELECT COUNT(*) AS total_records
FROM payroll;

-- Find the total number of agencies.

SELECT COUNT(DISTINCT `Agency Name`) AS total_agencies
FROM payroll;

-- Display all agency names.

SELECT DISTINCT `Agency Name`
FROM payroll;

-- Find the total payroll expenditure.

SELECT ROUND(SUM(`Total Compensation`), 2) AS total_payroll
FROM payroll;

-- Find the average compensation.

SELECT ROUND(AVG(`Total Compensation`), 2) AS avg_compensation
FROM payroll;

-- Find the highest compensation.

SELECT MAX(`Total Compensation`) AS highest_compensation
FROM payroll;

-- Find the lowest compensation.

SELECT MIN(`Total Compensation`) AS lowest_compensation
FROM payroll;

-- Find the total overtime expenditure.

SELECT ROUND(SUM(`Total OT Paid`), 2) AS total_overtime
FROM payroll;

-- Find the total overtime hours.

SELECT SUM(`OT Hours`) AS total_ot_hours
FROM payroll;

--  Find the total overtime cost percentage.

SELECT ROUND(SUM(`Total OT Paid`) * 100 /
SUM(`Total Compensation`), 2) AS overtime_percentage
FROM payroll;

-- Find the number of payroll records in each agency.

SELECT `Agency Name`, COUNT(*) AS total_records
FROM payroll
GROUP BY `Agency Name`;

-- Find the total payroll expenditure by agency.

SELECT `Agency Name`,
ROUND(SUM(`Total Compensation`), 2) AS total_payroll
FROM payroll
GROUP BY `Agency Name`
ORDER BY total_payroll DESC;

-- Find the average compensation by agency.

SELECT `Agency Name`,
ROUND(AVG(`Total Compensation`), 2) AS avg_compensation
FROM payroll
GROUP BY `Agency Name`
ORDER BY avg_compensation DESC;

-- Find the year-wise payroll expenditure.

SELECT `Fiscal Year`,
ROUND(SUM(`Total Compensation`), 2) AS total_payroll
FROM payroll
GROUP BY `Fiscal Year`
ORDER BY `Fiscal Year`;

-- Find the number of payroll records by fiscal year.

SELECT `Fiscal Year`, COUNT(*) AS total_records
FROM payroll
GROUP BY `Fiscal Year`
ORDER BY `Fiscal Year`;

-- Find the total overtime expenditure by agency.

SELECT `Agency Name`,
ROUND(SUM(`Total OT Paid`), 2) AS total_overtime
FROM payroll
GROUP BY `Agency Name`
ORDER BY total_overtime DESC;

-- Find the total overtime hours by agency.

SELECT `Agency Name`,
SUM(`OT Hours`) AS total_ot_hours
FROM payroll
GROUP BY `Agency Name`
ORDER BY total_ot_hours DESC;

-- Find the top 5 work locations by payroll expenditure.

SELECT `Work Location Borough`,
ROUND(SUM(`Total Compensation`), 2) AS total_payroll
FROM payroll
GROUP BY `Work Location Borough`
ORDER BY total_payroll DESC
LIMIT 5;

-- Find the top 10 job titles by payroll expenditure.

SELECT `Title Description`,
ROUND(SUM(`Total Compensation`), 2) AS total_payroll
FROM payroll
GROUP BY `Title Description`
ORDER BY total_payroll DESC
LIMIT 10;

-- Find payroll records with compensation above $100,000.

SELECT COUNT(*) AS high_compensation_records
FROM payroll
WHERE `Total Compensation` > 100000;

-- Find the overtime cost percentage by agency.

SELECT `Agency Name`,
ROUND(SUM(`Total OT Paid`) * 100 /
NULLIF(SUM(`Total Compensation`), 0), 2) AS overtime_percentage
FROM payroll
GROUP BY `Agency Name`
ORDER BY overtime_percentage DESC;

-- Find the total payroll by leave status.

SELECT `Leave Status as of June 30`,
ROUND(SUM(`Total Compensation`), 2) AS total_payroll
FROM payroll GROUP BY `Leave Status as of June 30`;

-- Q23. Categorize payroll records based on compensation.

SELECT `Total Compensation`,
CASE
    WHEN `Total Compensation` < 50000 THEN 'Low'
    WHEN `Total Compensation` <= 100000 THEN 'Medium'
    ELSE 'High'
END AS compensation_category FROM payroll;

-- Find agencies with total payroll above $1 billion.

SELECT `Agency Name`,
SUM(`Total Compensation`) AS total_payroll
FROM payroll GROUP BY `Agency Name`
HAVING total_payroll > 1000000000;

-- Find payroll records with above-average compensation.

SELECT COUNT(*) AS above_average_records
FROM payroll
WHERE `Total Compensation` >
(SELECT AVG(`Total Compensation`) FROM payroll);