-- SaaS Customer Analytics & Churn Prediction
-- Compatible with SQLite, PostgreSQL, and MySQL

-- 1. Core SaaS KPIs (Active Customers, MRR, ARR, Churn Rate, Avg LTV)
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Account_Status = 'Active' THEN 1 ELSE 0 END) AS active_customers,
    ROUND(100.0 * SUM(CASE WHEN Account_Status = 'Churned' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate_pct,
    SUM(CASE WHEN Account_Status = 'Active' THEN Monthly_Price_USD ELSE 0 END) AS active_mrr_usd,
    SUM(CASE WHEN Account_Status = 'Active' THEN Monthly_Price_USD ELSE 0 END) * 12 AS active_arr_usd,
    ROUND(AVG(Total_Revenue_LTV), 2) AS avg_ltv_usd
FROM customers;

-- 2. Churn Rate & Active MRR by Plan Tier
SELECT
    Plan_Tier,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Account_Status = 'Churned' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Account_Status = 'Churned' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate_pct,
    SUM(CASE WHEN Account_Status = 'Active' THEN Monthly_Price_USD ELSE 0 END) AS active_mrr_usd
FROM customers
GROUP BY Plan_Tier
ORDER BY active_mrr_usd DESC;

-- 3. Top Churn Reasons
SELECT
    Churn_Reason,
    COUNT(*) AS churned_accounts,
    SUM(Monthly_Price_USD) AS lost_mrr_usd
FROM customers
WHERE Account_Status = 'Churned'
GROUP BY Churn_Reason
ORDER BY churned_accounts DESC;

-- 4. High-Risk Active Customers (Prioritized for Customer Success Outreach)
SELECT
    c.Customer_ID,
    c.Company_Name,
    c.Plan_Tier,
    c.Monthly_Price_USD,
    u.Feature_Adoption_Pct,
    u.Last_Login_Days_Ago,
    u.NPS_Score,
    u.Churn_Risk_Segment
FROM customers c
JOIN support_usage u ON c.Customer_ID = u.Customer_ID
WHERE c.Account_Status = 'Active'
  AND u.Churn_Risk_Segment = 'High Risk'
ORDER BY c.Monthly_Price_USD DESC;
