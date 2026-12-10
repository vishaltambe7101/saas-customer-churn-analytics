# SaaS Customer Analytics & Churn Prediction

## Project Overview
Subscription and retention analytics project covering **300 B2B SaaS customers**, **18 months of MRR movement**, and product usage/NPS engagement signals to identify churn drivers and high-risk accounts. Built with **Excel, SQL, Python (Pandas), and Power BI**.

## Key Metrics Snapshot
- **Active MRR:** $76,314.00 (**ARR:** $915,768.00)
- **Overall Logo Churn Rate:** 21.3%
- **Average Customer LTV:** $4,537.96

## Repository Structure
```text
03-saas-customer-churn/
├── data/
│   ├── customers.csv                   # 300 customer profiles, plans, status & LTV
│   ├── monthly_metrics.csv             # 18 months of MRR expansion, churn & growth
│   ├── support_usage.csv               # Logins, adoption %, tickets, NPS & risk segment
│   └── SaaS_Customer_Churn_Data.xlsx   # Styled Excel workbook with KPI summary & chart
├── sql/
│   └── saas_churn_analysis.sql         # MRR/ARR, plan churn & high-risk account queries
├── scripts/
│   └── eda_saas_churn.py               # Python exploratory data analysis script
├── dashboard/                          # Add your Power BI (.pbix) & screenshots here
└── README.md
```

## Power BI Data Model
- **Relationship:** `customers[Customer_ID]` (1) → `support_usage[Customer_ID]` (1)
- **Recommended Visuals:** MRR/ARR Growth Line Chart, Churn Rate by Plan Tier & Contract Type, Churn Reason Bar Chart, High-Risk Active Accounts Table.
