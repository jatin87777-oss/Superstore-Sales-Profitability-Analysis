# Superstore Sales & Profitability Analysis

## Project Overview
An end-to-end retail data analytics project analyzing **$2.30M in sales** and **$286.40K in profit** across 4 US regions (2014–2017) to identify profit leaks, discount impact, and loss-making sub-categories.

## Dashboard Preview
![Superstore Sales & Profitability Dashboard](Power_Bi/dashboard_preview.png)

## Tech Stack
* **Python (Pandas, NumPy):** Data cleaning, handling missing values, and feature engineering (`Python/01_data_cleaning.py`).
* **SQL (MySQL):** Business querying, aggregations, and profitability analysis (`Sql/02_business_analysis.sql`).
* **Power BI:** Interactive single-page executive dashboard with DAX measures and conditional formatting (`Power_Bi/Superstore_Dashboard.pbix`).

## Key Business Insights
* **Overall Performance:** Total Sales reached **$2.30M** with **$286.40K** profit (**12.47%** Profit Margin) across **5,009** orders.
* **Discount Impact:** Orders with **High Discounts (>20%)** resulted in a net loss of **-$140K**, whereas No Discount and Low Discount (1–20%) orders remained strongly profitable.
* **Loss-Making Sub-Categories:** **Tables (-$17.7K)**, **Bookcases (-$3.5K)**, and **Supplies (-$1.2K)** are the top profit-draining categories.
* **Regional Performance:** **West** and **East** regions lead in both sales and profitability, while **Central** lags in profit margin.

## Recommendations
* Cap maximum discounts at **15–20%** to prevent margin erosion.
* Review pricing, shipping costs, and supplier terms for **Tables** and **Bookcases**.
