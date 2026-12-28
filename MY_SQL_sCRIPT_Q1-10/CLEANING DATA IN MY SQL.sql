SELECT * FROM loan_with_region;
SET SQL_SAFE_UPDATES = 0;
ALTER TABLE loan ADD COLUMN term_months INT;
UPDATE loan SET term_months = CAST(TRIM(REPLACE(term, 'months', '')) AS UNSIGNED);
SELECT term, term_months, COUNT(*)
 FROM loan
 GROUP BY term, term_months;
 COMMIT;
 
 # Changing types in loan table
 START TRANSACTION;
 SET SQL_SAFE_UPDATES = 0;
ALTER TABLE loan ADD COLUMN loan_type VARCHAR(20);
UPDATE loan SET loan_type = CASE 
 WHEN UPPER(type) = 'INDIVIDUAL' THEN 'Individual'
 WHEN UPPER(type) IN ('JOINT APP' , 'JOINT') THEN 'Joint'
 WHEN UPPER(type) = 'DIRECT_PAY' THEN 'Direct Pay'
 ELSE 'Unknown' END;
COMMIT;

# changed data type of issue_year to int
 ALTER TABLE loan MODIFY COLUMN  issue_year INT;
DESCRIBE loan;
SELECT issue_year, COUNT(*) FROM loan GROUP BY issue_year ORDER BY issue_year;

# changed issue_d format
 ALTER TABLE loan ADD COLUMN issue_dt DATE;
 START TRANSACTION;
 SET SQL_SAFE_UPDATES = 0;
 UPDATE loan SET issue_dt = STR_TO_DATE(CONCAT('01-', issue_d), '%d-%b-%y');
COMMIT;
