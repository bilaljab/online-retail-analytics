# Online Retail Analytics: Customer Behavior & Revenue Insights

![Python](https://img.shields.io/badge/Python-3.11-blue)
![MySQL](https://img.shields.io/badge/MySQL-8.0-orange)
![PowerBI](https://img.shields.io/badge/PowerBI-Dashboard-yellow)

## 📊 Dashboard Preview

### Executive Summary
![Executive Summary](images/dashboard_executive_summary.png)

### Customer Analysis
![Customer Analysis](images/dashboard_customer_analysis.png)

### Product Analysis
![Product Analysis](images/dashboard_product_analysis.png)

---

## Business Problem
A UK-based online retailer needed to understand how well it keeps its
customers, 34% of whom ordered only once, and identify high-value customers
at risk of churning.

## Key Findings
- 💰 **£8.9M** total revenue across 500K+ transactions
- 👑 The **VIP segment** (30% of customers) generates **73%** of revenue
- ⚠️ **2,150 customers** at risk (1,066) or already lapsed (1,084)
- 📈 **November** is the peak month (£1.16M); the biggest jump is **September, +48% MoM**
- 🇬🇧 **UK represents 82%** of revenue — high market dependency risk

## Recommendations
1. Launch loyalty program targeting VIP segment
2. Re-engagement campaign for the 2,150 at-risk and lapsed customers
3. Prepare inventory & marketing budget for Q4 seasonal peak
4. Explore EU markets to reduce UK revenue dependency

---

## Project Structure
```
online-retail-analysis/
├── 01_data_cleaning.ipynb
├── 02_EDA.ipynb
├── 03_cohort_analysis.ipynb
├── 04_rfm_analysis.ipynb
├── 05_etl_to_mysql.ipynb
├── sql/
│   └── business_queries.sql
├── dashboard/
│   └── dashboard.pbix
├── images/
│   ├── dashboard_executive_summary.png
│   ├── dashboard_customer_analysis.png
│   ├── dashboard_product_analysis.png
│   ├── cohort_heatmap.png
│   └── rfm_segments.png
├── data/
│   ├── online_retail_cleaned.csv
│   ├── online_retail_returns_clean.csv
│   ├── rfm_segments.csv
│   └── cohort_retention.csv
├── .gitignore
└── README.md
```

---

## Dataset
- **Source:** [UCI Online Retail Dataset via Kaggle](https://www.kaggle.com/datasets/ulrikthygepedersen/online-retail-dataset)
- **Size:** 541,909 transactions
- **Period:** December 2010 — December 2011
- **Fields:** InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country

---

## Tools & Technologies
| Tool | Version | Usage |
|------|---------|-------|
| Python | 3.11 | Data cleaning, EDA, Cohort & RFM Analysis |
| Pandas | 2.x | Data manipulation |
| Matplotlib / Seaborn | Latest | Data visualization |
| MySQL | 8.0 | Data storage & business queries |
| SQLAlchemy | 2.x | ETL pipeline (Python → MySQL) |
| Power BI | Desktop | Interactive dashboard |

---

## Python Analysis

### 01 — Data Cleaning
**File:** `01_data_cleaning.ipynb`

Key tasks:
- Loaded and explored 541,909 raw transactions
- Separated returns (Quantity < 0) into a dedicated DataFrame instead of deleting them — preserving data for return rate analysis
- Handled missing values, negative prices, and invalid entries
- Documented data quality findings with business context (e.g., 100% return rate entries flagged as cancelled bulk orders)
- Feature engineering: `Revenue`, `Month`, `Year`, `DayOfWeek`

```
Before cleaning: 541,909 rows
After cleaning:  397,884 rows
Returns saved:    10,624 rows
```

---

### 02 — Exploratory Data Analysis
**File:** `02_EDA.ipynb`

Key analyses:
- Business KPIs: Total Revenue, Orders, Customers, Products
- Monthly revenue trend & seasonality detection
- Revenue breakdown by country and product
- Return rate analysis per product — identifying quality issues
- Day of week revenue patterns

---

### 03 — Cohort Analysis
**File:** `03_cohort_analysis.ipynb`

Grouped customers by their first purchase month and tracked how many returned over the following months. Built a retention heatmap showing month-by-month retention rates across 13 cohorts.

Key techniques: `groupby`, `transform`, `Period` arithmetic, `pivot_table`, `Seaborn heatmap`

**Finding:** 34% of customers (1,493 of 4,338) placed only one order. In most cohorts, about one in five customers bought again in the month after their first purchase.

![Cohort Heatmap](images/cohort_heatmap.png)

---

### 04 — RFM Analysis
**File:** `04_rfm_analysis.ipynb`

Scored each customer on Recency, Frequency, and Monetary value using quantile-based scoring (`pd.qcut`), then applied rule-based segmentation to classify all 4,338 customers.

Key techniques: `groupby + agg`, `pd.qcut`, `lambda`, `apply`

**Results:**
| Segment | Customers | Revenue | Revenue % |
|---------|-----------|---------|-----------|
| VIP | 1,319 | £6,506,541 | 73% |
| At Risk | 1,066 | £1,100,861 | 12% |
| Lost | 1,084 | £707,218 | 8% |
| Loyal | 610 | £504,670 | 6% |
| New Customer | 259 | £92,115 | 1% |

![RFM Segments](images/rfm_segments.png)

---

### 05 — ETL Pipeline
**File:** `05_etl_to_mysql.ipynb`

Built an automated pipeline to transfer all cleaned DataFrames into a MySQL database using SQLAlchemy. Credentials managed securely via `.env` file.

Key techniques: `SQLAlchemy create_engine`, `DataFrame.to_sql`, `python-dotenv`

**Tables loaded:**
| Table | Rows |
|-------|------|
| retail_sales | 397,884 |
| retail_returns | 8,893 |
| rfm_segments | 4,338 |
| cohort_retention | 13 |

---

## SQL Analysis
**File:** `sql/business_queries.sql`

Six business queries covering:
- Basic KPIs (Revenue, Orders, Customers, Products, Avg Order Value)
- Monthly revenue trend with **MoM% growth using LAG() window function**
- Revenue by country with percentage share using **subquery**
- Top products by revenue and order frequency
- High-value at-risk customers using **JOIN** between rfm_segments and retail_sales
- RFM segment summary with revenue contribution per segment

**SQL Skills Demonstrated:**
`GROUP BY` · `ORDER BY` · `LIMIT` · `Window Functions (LAG, OVER)` · `Subqueries` · `JOINs` · `Aggregate Functions` · `HAVING`

---

## Power BI Dashboard
**File:** `dashboard/dashboard.pbix`

Three-page interactive dashboard with cross-page navigation buttons and dynamic slicers.

**Page 1 — Executive Summary**
Overview of business performance with KPIs, revenue trends, country breakdown, segment distribution, and key recommendations.

**Page 2 — Customer Analysis**
Deep dive into customer segments using RFM results — includes scatter chart mapping all 4,338 customers by Recency vs Monetary, and a table of the highest-spending at-risk or lost customers, before returns.

**Page 3 — Product Analysis**
Side-by-side comparison of top revenue products vs most returned products, with return rate KPI and country treemap.

**DAX Skills Demonstrated:**
`CALCULATE` · `DIVIDE` · `COUNTROWS` · `DISTINCTCOUNT` · `ALLSELECTED` · Custom measures for VIP%, At Risk Count, Avg Order Value, Return Rate%

---

## Author
**Bilal Jabasini**

Data Analyst | Informatics Engineering Graduate

📫 Connect with me:

[GitHub Profile](https://github.com/bilaljab) | [Email](mailto:bilal.jabasini@gmail.com) | [LinkedIn](https://linkedin.com/in/bilal-jabasini)

This project is part of my **Data Analytics Portfolio.**


