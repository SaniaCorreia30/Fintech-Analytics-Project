CREATE DATABASE fintech_analytics;
USE fintech_analytics;
SHOW DATABASES;
SHOW TABLES;
SELECT * 
FROM upi_transactions
LIMIT 5;
-- Overall Business Performance
SELECT
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_inr),2) AS total_transaction_value,
    ROUND(AVG(amount_inr),2) AS avg_transaction_value
FROM upi_transactions;

-- Fraud Overview
SELECT
    fraud_status,
    COUNT(*) AS transaction_count,
    ROUND(100 * COUNT(*) / (SELECT COUNT(*) FROM upi_transactions),2) AS percentage
FROM upi_transactions
GROUP BY fraud_status;

-- Transaction Success Rate
SELECT
    transaction_status,
    COUNT(*) AS total_transactions,
    ROUND(100 * COUNT(*) / (SELECT COUNT(*) FROM upi_transactions),2) AS percentage
FROM upi_transactions
GROUP BY transaction_status;

-- Top 10 States by Transaction Value
SELECT
    sender_state,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_inr),2) AS transaction_value
FROM upi_transactions
GROUP BY sender_state
ORDER BY transaction_value DESC
LIMIT 10;

-- Which Merchant Categories Generate the Highest Revenue?
SELECT
    merchant_category,
    COUNT(*) AS transactions,
    ROUND(SUM(amount_inr),2) AS revenue
FROM upi_transactions
GROUP BY merchant_category
ORDER BY revenue DESC;

-- Which age group contributes the highest transaction value?
SELECT
    sender_age_group,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_inr),2) AS total_value,
    ROUND(AVG(amount_inr),2) AS avg_transaction_value
FROM upi_transactions
GROUP BY sender_age_group
ORDER BY total_value DESC;

-- When do users transact the most?
SELECT
    time_of_day,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_inr),2) AS total_value
FROM upi_transactions
GROUP BY time_of_day
ORDER BY total_transactions DESC;

-- Q8. Weekday vs Weekend Transaction Behavior
SELECT
    CASE
        WHEN is_weekend = 1 THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_inr),2) AS total_value,
    ROUND(AVG(amount_inr),2) AS avg_transaction_value
FROM upi_transactions
GROUP BY day_type;

-- Q9. Which transaction type is most popular?
SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_inr),2) AS total_value
FROM upi_transactions
GROUP BY transaction_type
ORDER BY total_transactions DESC;

-- Q10. Which age group performs the highest average transaction amount?
SELECT
    sender_age_group,
    ROUND(AVG(amount_inr),2) AS avg_transaction_amount
FROM upi_transactions
GROUP BY sender_age_group
ORDER BY avg_transaction_amount DESC;

-- Q11. Which merchant categories have the highest fraud rate?
SELECT
    merchant_category,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(
        100 * SUM(fraud_flag) / COUNT(*),
        2
    ) AS fraud_rate
FROM upi_transactions
GROUP BY merchant_category
ORDER BY fraud_rate DESC;

-- Q12. Which states report the most fraud?
SELECT
    sender_state,
    COUNT(*) AS fraud_transactions
FROM upi_transactions
WHERE fraud_flag = 1
GROUP BY sender_state
ORDER BY fraud_transactions DESC;

-- Q13. Which device type is associated with the most fraud?
SELECT
    device_type,
    COUNT(*) AS fraud_transactions
FROM upi_transactions
WHERE fraud_flag = 1
GROUP BY device_type
ORDER BY fraud_transactions DESC;

-- Q14. Is fraud more common during certain times of day?
SELECT
    time_of_day,
    COUNT(*) AS fraud_transactions
FROM upi_transactions
WHERE fraud_flag = 1
GROUP BY time_of_day
ORDER BY fraud_transactions DESC;

-- Q15. Are high-value transactions more likely to be fraudulent?
SELECT
    high_value_transaction,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(
        100 * SUM(fraud_flag) / COUNT(*),
        2
    ) AS fraud_rate
FROM upi_transactions
GROUP BY high_value_transaction;

-- Q16. Which banks process the highest number of transactions?
SELECT
    sender_bank,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_inr),2) AS total_transaction_value
FROM upi_transactions
GROUP BY sender_bank
ORDER BY total_transactions DESC;

-- Q17. Which banks generate the highest transaction value?
SELECT
    sender_bank,
    ROUND(SUM(amount_inr),2) AS transaction_value
FROM upi_transactions
GROUP BY sender_bank
ORDER BY transaction_value DESC;

-- Q18. Which sender-receiver bank combinations are most common?
SELECT
    sender_bank,
    receiver_bank,
    COUNT(*) AS total_transactions
FROM upi_transactions
GROUP BY sender_bank, receiver_bank
ORDER BY total_transactions DESC
LIMIT 10;

-- Q19. Which banks have the highest fraud rate?
SELECT
    sender_bank,
    COUNT(*) AS total_transactions,
    SUM(fraud_flag) AS fraud_transactions,
    ROUND(
        100 * SUM(fraud_flag)/COUNT(*),
        2
    ) AS fraud_rate
FROM upi_transactions
GROUP BY sender_bank
ORDER BY fraud_rate DESC;

-- Q20. Which banks process the most high-risk transactions?
SELECT
    sender_bank,
    COUNT(*) AS high_risk_transactions
FROM upi_transactions
WHERE risk_level = 'High Risk'
GROUP BY sender_bank
ORDER BY high_risk_transactions DESC;

-- Q21. How does transaction volume vary by month?
SELECT
    transaction_month,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_inr),2) AS total_value
FROM upi_transactions
GROUP BY transaction_month
ORDER BY total_value DESC;

-- Q22. Which quarter generated the highest revenue?
SELECT
    transaction_quarter,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_inr),2) AS total_revenue
FROM upi_transactions
GROUP BY transaction_quarter
ORDER BY total_revenue DESC;

-- Q23. How does fraud vary across quarters?
SELECT
    transaction_quarter,
    SUM(fraud_flag) AS fraud_transactions
FROM upi_transactions
GROUP BY transaction_quarter
ORDER BY fraud_transactions DESC;

-- Q24. Which months experience the highest fraud activity?
SELECT
    transaction_month,
    SUM(fraud_flag) AS fraud_transactions
FROM upi_transactions
GROUP BY transaction_month
ORDER BY fraud_transactions DESC;

-- Q25. Which states generate the highest number of high-risk transactions?
SELECT
    sender_state,
    COUNT(*) AS high_risk_transactions
FROM upi_transactions
WHERE risk_level = 'High Risk'
GROUP BY sender_state
ORDER BY high_risk_transactions DESC;

-- Q26. Which merchant categories contribute the most high-risk transactions?
SELECT
    merchant_category,
    COUNT(*) AS high_risk_transactions
FROM upi_transactions
WHERE risk_level = 'High Risk'
GROUP BY merchant_category
ORDER BY high_risk_transactions DESC;

-- Q27. What percentage of total transaction value comes from high-value transactions?
SELECT
    ROUND(
        100 * SUM(
            CASE
                WHEN high_value_transaction = 'Yes'
                THEN amount_inr
                ELSE 0
            END
        ) / SUM(amount_inr),
        2
    ) AS contribution_percentage
FROM upi_transactions;