# 💹 Financial Performance Analysis — SQL Project

An advanced SQL project analyzing multi-company financial data across industries and regions. Goes beyond basic querying — uses feature engineering to build calculated KPIs, risk profiles, ESG classifications, and outlier detection directly in the database.

**Tool:** MySQL Workbench | **Dataset:** Synthetic multi-company financial dataset

---

## 📌 Problem Statement

How do you assess a company's financial health at a glance? This project builds a structured analytical layer on raw financial data — segmenting companies by profitability, leverage, ESG standing, and performance to support investment and risk decisions.

---

## 🔍 What This Project Covers

| Phase | Details |
|---|---|
| **Schema Design** | Designed a normalized financial table with 18 base columns |
| **Feature Engineering** | Built 11 calculated columns — margins, ratios, flags, and tiers |
| **ESG Classification** | Tiered companies into High / Medium / Low / Very Low ESG |
| **Risk Profiling** | Combined profitability and ESG into a composite risk-profit label |
| **Outlier Detection** | Flagged revenue outliers using IQR method via window functions |

---

## 📊 Calculated KPIs & Flags

| Column | Logic |
|---|---|
| `gross_profit` / `net_profit` | Revenue minus cost and operating expenses |
| `gross_margin_pct` / `net_margin_pct` | Margin as % of revenue |
| `cost_revenue_ratio` / `opex_revenue_ratio` | Efficiency ratios |
| `esg_tier` | Scored 0–100, bucketed into 4 tiers |
| `profit_risk_profile` | Cross of net margin and ESG score (e.g. High Profit / High Risk) |
| `leverage_flag` | Debt-to-equity bucketed into Low / Medium / High |
| `performance_flag` | ROA-based: Distressed / Underperforming / Normal / Strong |
| `revenue_outlier_flag` | IQR-based outlier detection using PERCENT_RANK() |

---

## 📁 Files

| File | Description |
|---|---|
| `financial_analysis.sql` | Full SQL script — schema, feature engineering, verification queries |

---

## 🚀 How to Run

1. Open **MySQL Workbench** and create a new schema
2. Import dataset into `financial_table`
3. Run `financial_analysis.sql` sequentially to build all calculated columns
