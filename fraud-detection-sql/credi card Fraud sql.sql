CREATE TABLE transactions (
    Time INT,
    V1 DOUBLE,
    V2 DOUBLE,
    V3 DOUBLE,
    V4 DOUBLE,
    V5 DOUBLE,
    V6 DOUBLE,
    V7 DOUBLE,
    V8 DOUBLE,
    V9 DOUBLE,
    V10 DOUBLE,
    V11 DOUBLE,
    V12 DOUBLE,
    V13 DOUBLE,
    V14 DOUBLE,
    V15 DOUBLE,
    V16 DOUBLE,
    V17 DOUBLE,
    V18 DOUBLE,
    V19 DOUBLE,
    V20 DOUBLE,
    V21 DOUBLE,
    V22 DOUBLE,
    V23 DOUBLE,
    V24 DOUBLE,
    V25 DOUBLE,
    V26 DOUBLE,
    V27 DOUBLE,
    V28 DOUBLE,
    Amount DOUBLE,
    Class INT
);
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/creditcard.csv'
INTO TABLE transactions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM transactions;
SELECT Class, COUNT(*) AS total
FROM transactions
GROUP BY Class;
SELECT *
FROM transactions
WHERE Amount > 200 AND Class = 1;
SELECT
CASE
    WHEN Amount < 100 THEN 'Low'
    WHEN Amount BETWEEN 100 AND 500 THEN 'Medium'
    ELSE 'High'
END AS amount_range,
COUNT(*) total_txn,
SUM(Class) fraud_txn
FROM transactions
GROUP BY amount_range;
SELECT *
FROM transactions
WHERE V14 < -10 AND Class = 1;
SELECT
CASE
    WHEN Amount < 50 THEN 'Low'
    WHEN Amount BETWEEN 50 AND 200 THEN 'Medium'
    ELSE 'High'
END AS amount_range,
COUNT(*) total_txn,
SUM(Class) fraud_txn
FROM transactions
GROUP BY amount_range;






