# Customer Churn Analysis – Telecom Dataset

## Project Overview

Customer churn is one of the biggest challenges for telecom companies. Losing customers directly impacts revenue and growth.

This project analyzes telecom customer data to identify:

* Why customers churn
* Which customer segments are at high risk
* How churn affects company revenue
* Which retention strategies can reduce churn

The analysis was performed using **SQL for data exploration** and **Power BI for interactive dashboards**.

---

# Tools & Technologies

* SQL / MySQL
* Power BI
* Excel / CSV dataset
* Data Visualization
* Business Analytics

---

# Dataset

Dataset used: **Telco Customer Churn Dataset**

The dataset contains information about telecom customers including:

* Customer ID
* Contract Type
* Internet Service
* Payment Method
* Monthly Charges
* Total Charges
* Tenure
* Gender
* Senior Citizen
* Churn Status

Total Customers: **7043**

---

# Project Workflow

## 1. Data Preparation

The dataset was cleaned and prepared for analysis.

Steps performed:

* Removed missing values
* Checked column data types
* Converted numeric columns
* Verified churn categories

---

## 2. SQL Data Analysis

SQL queries were used to explore the dataset and extract insights.

Key analyses performed:

* Total customers
* Total churned customers
* Churn rate calculation
* Churn by contract type
* Churn by payment method
* Churn by internet service
* Revenue lost due to churn

Example SQL analysis questions:

* Which contract type has the highest churn?
* Which payment method leads to more churn?
* Which customers generate the most revenue?
* How much revenue is lost due to churn?

---

# Power BI Dashboards

The data was visualized using interactive dashboards in Power BI.

The project contains **4 dashboards**.

---

# Dashboard 1 – Executive Overview

This dashboard provides a quick overview of customer churn.

Key Metrics:

* Total Customers
* Total Revenue
* Churned Customers
* Churn Rate

Visualizations:

* Customer churn distribution
* Revenue by contract type
* Customers by contract and churn
* Churn by gender

Purpose:
Provide a high-level overview of customer churn and revenue impact.

---

# Dashboard 2 – Churn Risk Analysis

This dashboard identifies **why customers churn**.

Visualizations:

* Churn by Internet Service
* Churn by Payment Method
* Churn by Tenure
* Churn by Senior Citizens

Interactive filters:

* Contract
* Internet Service
* Payment Method
* Gender

Key Insight:
Month-to-month customers and fiber optic users show higher churn rates.

---

# Dashboard 3 – Revenue Impact Analysis

This dashboard analyzes how churn affects company revenue.

Key Metrics:

* Total Revenue
* Revenue Lost Due to Churn
* Average Monthly Charges

Visualizations:

* Revenue by Contract Type
* Revenue by Internet Service
* Revenue by Payment Method
* Customer Churn by Monthly Charges and Tenure (Scatter Plot)

Key Insight:
Customers with higher monthly charges are more likely to churn, causing significant revenue loss.

---

# Dashboard 4 – Customer Segmentation & Retention Strategy

This dashboard focuses on identifying high-risk customer segments.

Visualizations:

* Customer churn by tenure group
* Customer value segmentation
* Key Influencers analysis

Key Insight:
Most churn occurs within the first 12 months of customer tenure.

---

# Key Business Insights

• Month-to-month contracts have the highest churn rate.

• Fiber optic internet service generates high revenue but also experiences higher churn.

• Electronic check payment method has the highest churn rate among payment options.

• Customers with higher monthly charges are more likely to churn.

• Most customers leave within the first year of service.

---

# Business Recommendations

Based on the analysis, telecom companies should:

* Offer discounts or loyalty rewards for long-term contracts.
* Improve service quality for fiber optic customers.
* Encourage customers to switch from electronic check payments.
* Provide retention offers for customers within the first year.


Machine Learning Model
Logistic Regression model trained to predict telecom customer churn.
Model accuracy: ~80%
Saved model: models/churn_prediction_model.pkl
---

# Project Folder Structure

Customer-Churn-Analysis
│
├── dataset
│     telco_customer_churn.csv
│
├── sql_analysis
│     churn_analysis_queries.sql
│
├── powerbi_dashboard
│     churn_dashboard.pbix
│
├── images
│     dashboard_overview.png
│     churn_risk_dashboard.png
│     revenue_impact_dashboard.png
│     customer_segmentation_dashboard.png
│__models
│     churn_prediction_model
│ 
│___README.md

---

# Conclusion

This project demonstrates how data analysis can help businesses understand customer behavior and reduce churn.

Using SQL and Power BI, the analysis identifies key churn drivers and provides actionable insights for improving customer retention.

---

# Author

Shiva Reddy
Aspiring Data Analyst
