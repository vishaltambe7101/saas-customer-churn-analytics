import pandas as pd

cust = pd.read_csv("data/customers.csv", parse_dates=["Signup_Date", "Churn_Date"])
mrr = pd.read_csv("data/monthly_metrics.csv")
use = pd.read_csv("data/support_usage.csv")

df = cust.merge(use, on="Customer_ID", how="left")

print("=== SAAS CUSTOMER & CHURN SUMMARY ===")
print(f"Total Customers : {len(df)}")
print(f"Active MRR      : ${df.loc[df['Account_Status']=='Active', 'Monthly_Price_USD'].sum():,.2f}")
print(f"Churn Rate      : {(df['Account_Status']=='Churned').mean()*100:.2f}%")
print(f"Average LTV     : ${df['Total_Revenue_LTV'].mean():,.2f}")

print("\n--- Churn Rate by Contract Type ---")
print(df.groupby("Contract_Type")["Account_Status"].apply(lambda s: (s == "Churned").mean() * 100).round(2))

print("\n--- Active Accounts by Churn Risk Segment ---")
print(df[df["Account_Status"] == "Active"]["Churn_Risk_Segment"].value_counts())
