SELECT * FROM customers;
SELECT * FROM TARIFFS;
SELECT * FROM MONTHLY_STATS;

--1.1
-- This query joins the CUSTOMERS table with the TARIFFS table using the tariff ID.
-- By filtering on the tariff name 'Kobiye Destek', we ensure only relevant customers are returned.
-- The result shows all customer details who are subscribed to this specific tariff.
SELECT c.*
FROM CUSTOMERS c
JOIN TARIFFS t ON c.TARIFF_ID = t.TARIFF_ID
WHERE t.NAME = 'Kobiye Destek';

--1.2
-- We order the customers subscribed to 'Kobiye Destek' by their signup date in descending order.
-- Using ROWNUM = 1 ensures that only the most recent customer is selected.
-- This approach guarantees we capture the latest signup regardless of customer ID values.
SELECT *
FROM (
    SELECT c.*
    FROM CUSTOMERS c
    JOIN TARIFFS t ON c.TARIFF_ID = t.TARIFF_ID
    WHERE t.NAME = 'Kobiye Destek'
    ORDER BY c.SIGNUP_DATE DESC
)
WHERE ROWNUM = 1;

--2.1
-- This query groups customers by their tariff name to calculate distribution.
-- COUNT(*) is used to determine how many customers belong to each tariff.
-- The result provides an overview of customer allocation across different tariffs.
SELECT t.NAME, COUNT(*) AS CUSTOMER_COUNT
FROM CUSTOMERS c
JOIN TARIFFS t ON c.TARIFF_ID = t.TARIFF_ID
GROUP BY t.NAME;

--3.1
-- We find the minimum signup date from the CUSTOMERS table.
-- Customers whose signup date matches this minimum are selected.
-- This ensures we correctly identify the earliest signups, not just the lowest IDs.
SELECT *
FROM CUSTOMERS
WHERE SIGNUP_DATE = (SELECT MIN(SIGNUP_DATE) FROM CUSTOMERS);

--3.2
-- After identifying the earliest signup date, we filter customers with that date.
-- We then group these customers by city to count how many belong to each.
-- This shows how the earliest signups are distributed geographically.
SELECT CITY, COUNT(*) AS CUSTOMER_COUNT
FROM CUSTOMERS
WHERE SIGNUP_DATE = (SELECT MIN(SIGNUP_DATE) FROM CUSTOMERS)
GROUP BY CITY;

--4.1
-- We perform a LEFT JOIN between CUSTOMERS and MONTHLY_STATS on customer ID.
-- Customers with NULL values in MONTHLY_STATS are those missing records.
-- This approach highlights IDs where monthly usage data was not inserted.
SELECT c.CUSTOMER_ID, m.CUSTOMER_ID 
FROM CUSTOMERS c
LEFT JOIN MONTHLY_STATS m ON c.CUSTOMER_ID = m.CUSTOMER_ID
WHERE m.CUSTOMER_ID IS NULL;

--4.2
-- Similar to the previous query, we filter customers with missing monthly records.
-- Grouping by city allows us to see where these missing customers are located.
-- The result provides counts per city for better analysis of the error.
SELECT c.CITY, COUNT(*) AS CUSTOMER_COUNT
FROM CUSTOMERS c
LEFT JOIN MONTHLY_STATS m ON c.CUSTOMER_ID = m.CUSTOMER_ID
WHERE m.CUSTOMER_ID IS NULL
GROUP BY c.CITY;

--5.1
-- We join CUSTOMERS, MONTHLY_STATS, and TARIFFS to access usage and limits.
-- The condition checks if data usage is greater than or equal to 75% of the limit.
-- This identifies customers who are close to exhausting their data packages.
SELECT c.CUSTOMER_ID, c.NAME
FROM CUSTOMERS c
JOIN MONTHLY_STATS m ON c.CUSTOMER_ID = m.CUSTOMER_ID
JOIN TARIFFS t ON c.TARIFF_ID = t.TARIFF_ID
WHERE m.DATA_USAGE >= t.DATA_LIMIT * 0.75;

--5.2
-- We compare data, minutes, and SMS usage against their respective limits.
-- Only customers meeting all three conditions are selected.
-- This ensures we capture those who fully consumed their entire package.
SELECT c.CUSTOMER_ID, c.NAME
FROM CUSTOMERS c
JOIN MONTHLY_STATS m ON c.CUSTOMER_ID = m.CUSTOMER_ID
JOIN TARIFFS t ON c.TARIFF_ID = t.TARIFF_ID
WHERE CASE 
        WHEN m.DATA_USAGE >= t.DATA_LIMIT
         AND m.MINUTE_USAGE >= t.MINUTE_LIMIT
         AND m.SMS_USAGE >= t.SMS_LIMIT
        THEN 1
     END = 1;

--6.1
-- We join CUSTOMERS with MONTHLY_STATS to check payment status.
-- Filtering on 'UNPAID' returns customers who have outstanding fees.
-- This query helps identify customers with pending payments.
SELECT c.CUSTOMER_ID, c.NAME
FROM CUSTOMERS c
JOIN MONTHLY_STATS m ON c.CUSTOMER_ID = m.CUSTOMER_ID
WHERE m.PAYMENT_STATUS = 'UNPAID';

--6.2
-- We join CUSTOMERS, TARIFFS, and MONTHLY_STATS to combine tariff and payment data.
-- Grouping by tariff name and payment status provides a breakdown of counts.
-- This shows how payment statuses vary across different tariffs.
SELECT t.NAME AS TARIFF_NAME, m.PAYMENT_STATUS, COUNT(*) AS COUNT
FROM CUSTOMERS c
JOIN TARIFFS t ON c.TARIFF_ID = t.TARIFF_ID
JOIN MONTHLY_STATS m ON c.CUSTOMER_ID = m.CUSTOMER_ID
GROUP BY t.NAME, m.PAYMENT_STATUS;