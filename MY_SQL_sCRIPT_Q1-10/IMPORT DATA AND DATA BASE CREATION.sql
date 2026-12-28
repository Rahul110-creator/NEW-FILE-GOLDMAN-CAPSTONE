
CREATE DATABASE goldman_finance;

USE goldman_finance;
select * from customer;
select * from loan;
select * from loan_count_by_year;
select * from loan_purposes;
select *from loan_with_region;
select * from state_region;
SELECT COUNT(*) AS total_records
FROM loan;
DESCRIBE loan_purposes;