# 🛒 E-Commerce Sales & Customer Performance Analysis (Python, SQL & Power BI)

![E-Commerce Power BI Dashboard](dashboard_preview.png)

## 📌 Project Overview
An end-to-end data analytics project analyzing **50,500+ e-commerce transactions** to uncover customer retention patterns, seasonal revenue trends, high-value VIP orders, and category performance using **Python (Pandas)**, **MySQL**, and **Power BI**.

---

## 🛠️ Tech Stack & Tools
* **Data Cleaning & Outlier Detection:** Python (`Pandas`, `NumPy`)
* **Database & Business Querying:** MySQL (`CTEs`, `Aggregations`, `GROUP BY`)
* **Data Visualization & Reporting:** Power BI Desktop (`DAX`, `Interactive Slicers`)

---

## 🧹 Step 1: Data Cleaning & Preprocessing (Python)
* **Duplicate Removal:** Identified and removed **500 duplicate entries**, resulting in **50,000 clean order records**.
* **Missing Value Imputation:** Handled **5,000+ missing values** across 5 columns (`Age`, `City`, `Product`, `Payment_Method`, `Profit`) using median, mode, and `'Unknown'` tagging.
* **Date Standardization:** Converted raw text `Order_Date` into standard `datetime` format.
* **IQR Outlier Detection:** Isolated **754 high-value orders (`>200K`)** using the Interquartile Range (`IQR`) method—retained as genuine bulk VIP buyers.

---

## 📊 Step 2: Key Business Insights (Verified via MySQL & Power BI)
* **Total Revenue & Profitability:** Generated **3.19B** in total sales and **553.30M** in net profit across **50,000 orders** with **0 loss-making transactions**.
* **High Customer Retention:** Analyzed **8,967 unique customers**, discovering **8,777 repeat buyers (`97.88%` retention rate)** averaging **5.58 orders per customer**.
* **Peak Seasonal Demand:** **October (`276.97M`)** and **August (`272.90M`)** recorded the highest monthly sales.
* **Top Categories & Regions:** **Electronics (`20.47%`)** and **Clothing (`20.16%`)** led category revenue, while **Madhya Pradesh** and **Maharashtra** drove the highest regional sales.

---

## 💡 Actionable Recommendations
1. **VIP Loyalty Program:** Target the **754 bulk/high-value buyers** with exclusive retention rewards.
2. **Pre-Festive Inventory Scaling:** Increase stock levels ahead of **August** and **October** peak demand months.
3. **Regional Focus:** Expand targeted marketing campaigns in top-performing states like **Madhya Pradesh** and **Maharashtra**.

---

## 📂 Repository Files
* `E-Commerce Data Dirty 50k.ipynb` — Python script for data cleaning, EDA, and IQR outlier detection.
* `ecommerce_queries.sql` — MySQL queries using CTEs and aggregations.
* `E-Commerce Data 50k.pbix` — Interactive Power BI dashboard file.
* `Ecommerce_Cleaned_50k.csv` — Final cleaned dataset (50,000 rows).
* `dashboard_preview.png` — Final executive dashboard snapshot.
