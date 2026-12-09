DROP SCHEMA public CASCADE;
CREATE SCHEMA public;

-- VERIFYING DATABASE
SELECT
	current_database() AS database_name,
	current_user AS username,
	version() AS postgresql_version;

-- ==================================
-- CREATING TABLES
-- ==================================


-- 1. CUSTOMER
CREATE TABLE customers (
	customer_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	date_of_birth DATE,
	gender VARCHAR(20),
	province VARCHAR(50),
	registration_date DATE NOT NULL
);

-- 2. POLICIES
CREATE TABLE policies (
	policy_id SERIAL PRIMARY KEY,
	customer_id INT NOT NULL REFERENCES customers(customer_id),
	policy_type VARCHAR(50),
	start_date DATE,
	monthly_premium NUMERIC(12, 2),
	policy_status VARCHAR(30)
);

-- 3. CLAIMS
CREATE TABLE claims (
	claim_id SERIAL PRIMARY KEY,
	policy_id INT REFERENCES policies(policy_id),
	claim_date DATE,
	claim_amount NUMERIC(12, 2),
	claim_status VARCHAR(30)
);


-- 4. PAYMENTS
CREATE TABLE payments (
	payment_id SERIAL PRIMARY KEY,
	policy_id INT REFERENCES policies(policy_id),
	payment_date DATE,
	amount NUMERIC(12, 2),
	payment_status VARCHAR(30)
);

-- VIEW ALL TABLES
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_type = 'BASE TABLE'
ORDER BY table_name;


-- ===============================
-- INSERT DATA
-- ===============================

-- 1. POPULATE CUSTOMERS
INSERT INTO customers (
	first_name, last_name, gender,
	date_of_birth, province, registration_date
 )
 VALUES
 ('John', 'Smith', 'Male', '1985-04-12', 'Gauteng', '2024-10-01'),
 ('Sarah', 'Mokoena', 'Female', '1992-03-21', 'Western Cape', '2024-03-5'),
 ('Sipho', 'Nkosi', 'Male', '1978-11-03', 'KwaZulu-Natal', '2024-03-05'),
('Thandi', 'Dlamini', 'Female', '1988-06-17', 'Gauteng', '2024-03-20'),
('David', 'Williams', 'Male', '1995-02-09', 'Western Cape', '2024-04-12'),
('Nomsa', 'Khumalo', 'Female', '1975-09-25', 'Limpopo', '2024-05-01'),
('James', 'Brown', 'Male', '1990-12-14', 'Eastern Cape', '2024-05-18'),
('Lerato', 'Naidoo', 'Female', '1982-07-30', 'Gauteng', '2024-06-10'),
('Michael', 'Johnson', 'Male', '2000-03-11', 'Mpumalanga', '2024-07-02'),
('Amanda', 'Mthembu', 'Female', '1997-10-19', 'Free State', '2024-08-15');


-- 2. POPULATE POLICIES
INSERT INTO policies (
	customer_id, policy_type, start_date,
	monthly_premium, policy_status
 )
VALUES
(1, 'Car Insurance', '2024-01-15', 1200, 'Active'),
(1, 'Life Insurance', '2024-03-01', 850, 'Active'),
(2, 'Home Insurance', '2024-02-20', 1800, 'Active'),
(3, 'Car Insurance', '2024-03-10', 950, 'Active'),
(4, 'Health Insurance', '2024-04-01', 2200, 'Active'),
(5, 'Travel Insurance', '2024-04-15', 450, 'Cancelled'),
(6, 'Life Insurance', '2024-05-05', 1100, 'Active'),
(7, 'Car Insurance', '2024-05-20', 1500, 'Inactive'),
(8, 'Home Insurance', '2024-06-12', 2500, 'Active'),
(9, 'Health Insurance', '2024-07-01', 1900, 'Active'),
(2, 'Car Insurance', '2024-08-01', 1300, 'Active'),
(3, 'Life Insurance', '2024-08-15', 750, 'Active'),
(4, 'Travel Insurance', '2024-09-01', 600, 'Cancelled'),
(5, 'Car Insurance', '2024-09-10', 1400, 'Active'),
(10, 'Home Insurance', '2024-10-01', 2100, 'Active');


-- 3. POPULATE CLAIMS
INSERT INTO claims (
	policy_id, claim_date,
	claim_amount, claim_status
 )
 VALUES
 (1, '2024-02-10', 15000, 'Approved'),
(1, '2024-05-15', 8000, 'Pending'),
(3, '2024-03-20', 25000, 'Approved'),
(4, '2024-04-12', 12000, 'Rejected'),
(5, '2024-06-01', 18000, 'Approved'),
(7, '2024-06-15', 30000, 'Pending'),
(9, '2024-07-20', 45000, 'Approved'),
(10, '2024-08-05', 9000, 'Rejected'),
(11, '2024-09-10', 11000, 'Approved'),
(14, '2024-10-15', 7000, 'Pending');


-- 4.POPULATE PAYMENTS
INSERT INTO payments (
    policy_id, payment_date, amount, payment_status
)
VALUES
(1, '2024-02-01', 1200, 'Paid'),
(1, '2024-03-01', 1200, 'Paid'),
(1, '2024-04-01', 1200, 'Failed'),
(2, '2024-04-01', 850, 'Paid'),
(2, '2024-05-01', 850, 'Paid'),
(3, '2024-03-01', 1800, 'Paid'),
(3, '2024-04-01', 1800, 'Pending'),
(4, '2024-04-01', 950, 'Paid'),
(5, '2024-05-01', 2200, 'Paid'),
(5, '2024-06-01', 2200, 'Failed'),
(6, '2024-05-01', 450, 'Paid'),
(7, '2024-06-01', 1100, 'Paid'),
(7, '2024-07-01', 1100, 'Pending'),
(8, '2024-06-01', 1500, 'Failed'),
(9, '2024-07-01', 2500, 'Paid'),
(9, '2024-08-01', 2500, 'Paid'),
(10, '2024-08-01', 1900, 'Paid'),
(11, '2024-09-01', 1300, 'Paid'),
(12, '2024-09-01', 750, 'Failed'),
(14, '2024-10-01', 1400, 'Pending');


-- VERIFY THE DATASET
SELECT 'Customers' AS table_name, COUNT(*) AS records FROM customers
UNION ALL
SELECT 'Policies', COUNT(*) FROM policies
UNION ALL
SELECT 'Payments', COUNT(*) FROM payments;


-- =============================
-- BASIC SELECT QUERIES
-- =============================

-- 1. RETRIEVE ALL CUSTOMER
SELECT * 
FROM customers;

-- 2.RETRIEVE SELECTED CUSTOMER COLUMNS
SELECT first_name, last_name, province
FROM customers;

-- 3. RETRIEVE ALL INSURANCE POLICIES
SELECT *
FROM policies;

-- 4. RETRIEVE UNIQUE PROVINCES
SELECT DISTINCT province
FROM customers;

-- 5. RETRIEVE THE FIRST FIVE CUSTOMERS
SELECT * 
FROM customers LIMIT 5;

-- 6. RETRIEVE THE FIVE MONTHS RECENTLY REGISTERED CUSTOMERS
SELECT *
FROM customers
ORDER BY registration_date DESC
LIMIT 5;

-- =============================
-- FILTER DATE
-- =============================

-- 7. FIND CUSTOMERS FROM GAUTENG
SELECT *
FROM customers
WHERE province = 'Gauteng';

-- 8. FIND FEMALE CUSTOMERS
SELECT *
FROM customers
WHERE gender = 'Female';

-- 9. FIND ACTIVE POLICIES
SELECT *
FROM policies
WHERE policy_status = 'Active';

-- 10. FIND POLICIES WITH PREMIUM ABOVE R1,000
SELECT *
FROM policies
WHERE monthly_premium > 1000;

-- 11. FIND POLICIES BETWEEN R500 AND R2, 000
SELECT *
FROM policies
WHERE monthly_premium BETWEEN 500 AND 2000;

-- 12. FIND SPECIFIC POLICY TYPES
SELECT *
FROM policies
WHERE policy_type IN ('Car Insurance', 'Life Insurance');

-- 13. FIND CUSTOMERS NOT FROM GAUTENG
SELECT *
FROM customers
WHERE province <> 'Gauteng';

-- 14. FIND CUSTOMERS WHOSE NAMES START WITH S
SELECT *
FROM customers
WHERE first_name LIKE 'S%';

-- 15. FIND POLICIES THAT ARE ACTIVE AND COST MORE THAN R1, 000
SELECT *
FROM policies
WHERE policy_status = 'Active'
AND monthly_premium > 0;

-- 16. FIND POLICIES THAT ARE CANCELLED OR INACTIVE
SELECT * 	
FROM policies
WHERE policy_status = 'Cancelled'
OR policy_status = 'Inactive';

-- =============================
-- SORTING AND ORDERING
-- =============================

-- 17. SORT CUSTOMERS ALPHABETICALLY
SELECT *
FROM customers
ORDER BY first_name ASC;

-- 18. SORT POLICIES FROM HIGHEST TO LWEST PREMIUM
SELECT *
FROM policies
ORDER BY monthly_premium DESC;

-- 19. FIND THE THRE MOST EXPENSIVE POLICIES
SELECT *
FROM policies
ORDER BY monthly_premium DESC
LIMIT 3;

-- 20. SORT CLAIMS BY HIGHEST CLAIM AMOUNT
SELECT *
FROM claims
ORDER BY claim_amount DESC;

-- =============================
-- AGGREGATE FUNCTIONS
-- =============================

-- 21. COUNT ALL CUSTOMERS
SELECT COUNT(*) AS total_customers
FROM customers;

-- 22. COUNT ALL POLICIES
SELECT COUNT(*) AS total_policies
FROM policies;

-- 23. CALCULATE AVERAGE MONTHLY PREMIUM
SELECT ROUND(AVG(monthly_premium), 2) AS average_premium
FROM policies;

-- 24. CALCULATE TOTAL MONTHLY PREMIUMS
SELECT SUM(monthly_premium) AS total_premium
FROM policies;

-- 25. FIND THE HIGHEST PREMIUM
SELECT MAX(monthly_premium) AS highest_premium
FROM policies;

-- 26. FIND THE LOWEST PREMIUM
SELECT MIN(monthly_premium) AS lowest_premium
FROM policies;

-- 27. CALCULATE TOTAL CLAIMS
SELECT SUM(claim_amount) AS total_claim_amount
FROM claims;

-- 28. CALCULATE AVERAGE CLAIM AMOUNT
SELECT ROUND(AVG(claim_amount), 2) AS average_claim
FROM claims;

-- =============================
-- GROUP BY
-- =============================

-- 29. COUNT CUSTOMERS BY PROVINCE
SELECT 
	province,
	COUNT(*) AS total_customers
FROM customers
GROUP BY province;

-- 30. COUNT CUSTOMERS BY GENDER
SELECT
	gender,
	COUNT(*) AS total_customers
FROM customers
GROUP BY gender;

-- 31. COUNT POLICIES BY INSURANCE TYPE
SELECT
	policy_type,
	COUNT(*) AS total_policies
FROM policies
GROUP BY policy_type;

-- 32. CALCULATE AVERAGE PREMIUM BY INSURANCE TYPE
SELECT
	policy_type,
	ROUND(AVG(monthly_premium), 2) AS average_premium
FROM policies
GROUP BY policy_type;

-- 33. CALCULATE TOTAL PREMIUM BY POLICY STATUS
SELECT
	policy_status,
	SUM(monthly_premium) AS total_premium
FROM policies
GROUP BY policy_status;

-- 34. COUNT CLAIMS BY CLAIM STATUS
SELECT
	claim_status,
	COUNT(*) AS total_claims
FROM claims
GROUP BY claim_status;

-- 35. CALCULATE TOTAL CLAIM BY STATUS
SELECT
	claim_status,
	SUM(claim_amount) AS total_claim_amount
FROM claims
GROUP BY claim_status;

-- 36. COUNT POLICIES BY TYPE AND STATUS
SELECT
	policy_type,
	policy_status,
	COUNT(*) AS total_policies
FROM policies
GROUP BY policy_type, policy_status
ORDER BY policy_type;


-- ===================================
-- HAVING
-- ===================================

-- 37. FIND PROVINCES WITH MORE THAN ONE CUSTOMER
SELECT
	province,
	COUNT(*) AS total_customers
FROM customers
GROUP BY province
HAVING COUNT(*) > 1;

-- 38. FIND POLICY TYPES WITH AN AVERAGE PREMIUM ABOVE R1, 000
SELECT
	policy_type,
	ROUND(AVG(monthly_premium), 2) AS avergae_premium
FROM policies
GROUP BY policy_type
HAVING ROUND(AVG(monthly_premium), 2) > 1000;

-- 39. FIND CUSTOMERS WITH MULTIPLE POLICIES
SELECT
	customer_id,
	COUNT(*) AS total_policies
FROM policies
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- ===================================
-- SQL JOINs
-- ===================================

-- 40. INNER JOINS
-- DISPLAY CUSTOMERS AND THEIR POLICIES
SELECT
	c.customer_id,
	c.first_name,
	c.last_name,
	p.policy_type,
	p.monthly_premium
FROM customers c
INNER JOIN policies p
	ON c.customer_id = p.customer_id;

-- LEFT JOIN
-- 41. FIND ALL CUSTOMERS, INCLUDING THOSE WITHOUT POLICIES
SELECT
	c.customer_id,
	c.first_name,
	c.last_name,
	p.policy_type
FROM customers c
LEFT JOIN policies p
ON c.customer_id = p.customer_id;

-- 42. FIND CUSTOMER WITHOUT POLICIES
SELECT
	c.customer_id,
	c.first_name,
	c.last_name
FROM customers c
LEFT JOIN policies p
	ON c.customer_id = p.customer_id
WHERE p.policy_id IS NULL;

-- 43. DISPLAY CUSTOMER DETAILS AND THEIR CLAIMS
SELECT
	c.customer_id,
	c.first_name,
	c.last_name,
	p.policy_type,
	cl.claim_amount,
	cl.claim_status
FROM customers c
LEFT JOIN policies p
	ON  c.customer_id = p.customer_id
LEFT JOIN claims cl
	ON p.policy_id = cl.policy_id;

-- 44. DISPLAY POLICY DETAILS AND PAYMENT INFORMATION
SELECT
	p.policy_id,
	p.policy_type,
	pay.payment_date,
	pay.amount,
	pay.payment_status
FROM policies p
INNER JOIN payments pay
	ON p.policy_id = pay.policy_id;

-- 45. RETURN ALL POLICIES AND MATCHING CUSTOMER INFORMATION
SELECT 
	c.first_name,
	c.last_name,
	p.policy_id,
	p.policy_type
FROM customers c
RIGHT JOIN policies p
	ON c.customer_id = p.policy_id;

-- =======================
-- CASE WHEN
-- =======================

-- 46. CATEGORIES INSURANCE PREMIUMS
SELECT
	policy_id,
	monthly_premium,
	CASE
		WHEN monthly_premium < 1000 THEN 'Low'
		WHEN monthly_premium <= 2000 THEN 'Medium'
		ELSE 'High'
	END AS premium_category
FROM policies;

-- 47. CATEGORIES CLAIMS
SELECT
	claim_id,
	claim_amount,
	CASE
		WHEN claim_amount < 10000 THEN 'Small'
		WHEN claim_amount <= 25000 THEN 'Medium'
		ELSE 'Large'
	END AS claim_category
FROM claims;

-- ========================
-- NULL Values
-- ========================

-- 49. FIND RECORDS WITH MISSING FIRST NAMES
SELECT *
FROM customers
WHERE first_name IS NULL;

-- 50. FIND RECORDS WITH MISSING POLCY TYPES
SELECT *
FROM policies
WHERE policy_type IS NULL;

-- 51. REPLACE MISSING VALUES IN QUERY RESULTS
SELECT 
	customer_id,
	COALESCE(first_name, 'Uknown') AS first_name
FROM customers;

-- 52. COUNT NON-NULL CLAIM AMOUNT
SELECT COUNT(claim_amount)
FROM claims;

-- =======================
-- SUBQUERIES
-- =======================

-- 53. FIND POLICIES ABOVE THE AVERAGE PREMIUM
SELECT *
FROM policies
WHERE monthly_premium > (
	SELECT AVG(monthly_premium)
	FROM policies
);

-- 54. FIND CUSTOMERS WHO HAVE INSURANCE POLICIES
SELECT *
FROM customers
WHERE customer_id IN(
	SELECT customer_id 
	FROM policies
);

-- 55. FIND POLICIES WITH CLAIMS ABOVE THE AVERAGE CLAIM AMOUNT
SELECT *
FROM claims
	WHERE claim_amount > (
	SELECT AVG(claim_amount)
	FROM claims
);

-- 56. FIND CUSTOMERS WHO HAVE NO POLICIES
SELECT 
FROM customers
	WHERE customer_id NOT IN(
	SELECT customer_id
	FROM policies
	WHERE customer_id IS NOT NULL
);

-- ==============================
-- Common table expressions (CTEs)

-- 57. CALCULATE TOTAL PREMIUM PER CUSTOMER
WITH customer_premium AS (
	SELECT 
		c.customer_id,
		c.first_name,
		c.last_name,
		SUM(p.monthly_premium) AS total_premium
	FROM customers c
	INNER JOIN policies p
		ON c.customer_id = p.customer_id
	GROUP BY 
		c.customer_id,
		c.first_name,
		c.last_name
)
SELECT *
FROM customer_premium
WHERE total_premium > 2000
ORDER BY total_premium DESC;

-- 58. CALCULATE CLAIMS STATISTICS BY POLICY TYPE
WITH claims_summary AS (
	SELECT
		p.policy_type,
		COUNT(cl.claim_id) AS total_claims,
		SUM(cl.claim_amount) AS total_claim_amount
	FROM policies p
	LEFT JOIN claims cl
		ON p.policy_id = cl.policy_id
	GROUP BY p.policy_type
)
SELECT *
FROM claims_summary
ORDER BY total_claim_amount DESC NULLS LAST;

-- 59. EXTRACT THE YEAR FROM REGISTRATION DATES
SELECT
	first_name,
	registration_date,
	EXTRACT(YEAR FROM registration_date) AS registration_year
FROM customers;

-- 60. FIND CUSTOMERS REGISTERED DURING 2024
SELECT *
FROM customers
WHERE registration_date >= '2024-01-02'
AND registration_date < '2025-01-01';

-- 61. COUNT CLAIMS BY YEAR
SELECT
	EXTRACT(YEAR FROM claim_date) AS claim_year,
	COUNT(*) AS total_claims
FROM claims
GROUP BY claim_year
ORDER BY claim_year;

-- 62. EXTRACT THE MONTH FROM PAYMENT DATES
SELECT
	payment_id,
	payment_date,
	EXTRACT(MONTH FROM payment_date) AS payment_month
FROM payments;

-- 63. CALCULATE CUSTOMER AGE
SELECT 
	first_name,
	last_name,
	date_of_birth,
	DATE_PART('year', AGE(CURRENT_DATE, date_of_birth)) AS age
FROM customers;

-- 64. COMBINE FIRST AND LAST NAMES
SELECT
	CONCAT(first_name, ' ', last_name) AS full_name
FROM customers;

-- 65. COVERT NAMES TO UPPERCASE
SELECT  UPPER(first_name)
FROM customers;

-- 66. CONVERT NAMES TO LOWERCASE
SELECT LOWER(first_name)
FROM customers;

-- 67. COUNT CHARACTERS IN FIRST NAMES
SELECT	
	first_name,
	LENGTH(first_name) AS name_length
FROM customers;

-- 68. EXTRACT THE FIRST THREE CHARACTERS
SELECT
	 first_name,
	 SUBSTRING(first_name FROM 1 FOR 3) AS short_name
FROM customers;