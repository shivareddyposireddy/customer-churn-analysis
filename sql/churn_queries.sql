SELECT COUNT(*) AS total_customers
FROM telco_cusomer_churn;
SELECT 
COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS churn_rate
FROM telco_cusomer_churn;
SELECT 
Contract,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM telco_cusomer_churn
GROUP BY Contract;
SELECT 
PaymentMethod,
COUNT(*) AS churned_customers
FROM telco_cusomer_churn
WHERE Churn = 'Yes'
GROUP BY PaymentMethod
ORDER BY churned_customers DESC;
SELECT 
InternetService,
COUNT(*) AS churned_customers
FROM telco_cusomer_churn
WHERE Churn='Yes'
GROUP BY InternetService;
SELECT 
AVG(MonthlyCharges) AS avg_monthly_charge_churned
FROM telco_cusomer_churn
WHERE Churn='Yes';
SELECT 
SUM(MonthlyCharges) AS revenue_lost
FROM telco_cusomer_churn
WHERE Churn='Yes';
SELECT 
CASE
WHEN tenure < 12 THEN '0-1 Year'
WHEN tenure BETWEEN 12 AND 24 THEN '1-2 Years'
WHEN tenure BETWEEN 24 AND 48 THEN '2-4 Years'
ELSE '4+ Years'
END AS tenure_group,
COUNT(*) AS churned_customers
FROM telco_cusomer_churn
WHERE Churn='Yes'
GROUP BY tenure_group;
SELECT 
Contract,
InternetService,
PaymentMethod,
COUNT(*) AS high_risk_customers
FROM telco_cusomer_churn
WHERE Churn='Yes'
GROUP BY Contract, InternetService, PaymentMethod
ORDER BY high_risk_customers DESC
LIMIT 10;
SELECT 
SeniorCitizen,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM telco_cusomer_churn
GROUP BY SeniorCitizen;
SELECT 
Contract,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
ROUND(
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2
) AS churn_rate
FROM telco_cusomer_churn
GROUP BY Contract;

SELECT 
customerID,
MonthlyCharges
FROM telco_cusomer_churn
ORDER BY MonthlyCharges DESC
LIMIT 10;

SELECT
CASE
WHEN MonthlyCharges < 30 THEN 'Low Value'
WHEN MonthlyCharges BETWEEN 30 AND 70 THEN 'Medium Value'
ELSE 'High Value'
END AS customer_segment,
COUNT(*) AS total_customers
FROM telco_cusomer_churn
GROUP BY customer_segment;

SELECT
CASE
WHEN tenure < 12 THEN 'New Customers'
WHEN tenure BETWEEN 12 AND 36 THEN 'Mid-term Customers'
ELSE 'Long-term Customers'
END AS tenure_group,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM telco_cusomer_churn
GROUP BY tenure_group;

SELECT 
gender,
COUNT(*) AS total_customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM telco_cusomer_churn
GROUP BY gender;

SELECT 
SUM(MonthlyCharges) AS total_revenue
FROM telco_cusomer_churn;
