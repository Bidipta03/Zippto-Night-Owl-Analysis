# 🌙 Zippto Night Owl Analysis
### End-to-End Data Analytics | Python • SQL • Power BI

## 📌 Project Overview

Zippto is a quick-commerce grocery delivery platform operating across four Indian cities: Bengaluru, Mumbai, Gurugram and Hyderabad.

This project analyzes the financial performance, operational efficiency and customer behaviour of Zippto's night delivery service (12 AM–4 AM).

It also evaluates a randomized free-delivery experiment to understand whether free delivery improves customer activity and business profitability.

## 🎯 Business Objectives

- Evaluate night-time delivery profitability.
- Compare daytime and nighttime unit economics.
- Identify city-level profitability challenges.
- Analyze customer ordering and refund behaviour.
- Measure the impact of free delivery using statistical testing.
- Develop actionable business recommendations.

## 🛠️ Tools & Technologies

| Tool | Application |
|---|---|
| Python | Data cleaning and financial analysis |
| Pandas | Data manipulation and preprocessing |
| SQL | Business analysis and querying |
| SQLite | Database management |
| Power BI | Interactive dashboard |
| DAX | KPI calculations and measures |
| Jupyter Notebook | Exploratory analysis and experimentation |

## 📊 Key Project Findings

| Business Metric | Finding |
|---|---:|
| Eligible Delivered Orders | 173,726 |
| Unique Customers with Orders | 37,580 |
| Total Net GMV | ₹9.51 Crore |
| Overall Contribution Margin | ₹1.30 Crore |
| Night Orders | 29,343 |
| Night Order Share | 16.89% |
| Day Contribution Margin | ₹1.37 Crore |
| Night Contribution Margin | −₹7.15 Lakh |

### City-wise Night Profitability

- Hyderabad recorded the lowest average night contribution per order: −₹54.67.
- Gurugram recorded the largest total night contribution loss.
- Bengaluru had the strongest night contribution performance among the four cities.

### Free Delivery Experiment

- Orders per assigned customer increased by 3.17%.
- Conversion improvement was not statistically significant.
- Contribution per assigned customer decreased by 4.57%.
- The reduction in contribution was statistically significant.

## 🔍 Analytical Workflow

1. **Data Cleaning:** Duplicate handling, validation, timestamp standardization and city normalization.
2. **Financial Analysis:** Net revenue, operating costs and contribution margin calculations.
3. **SQL Analysis:** Business performance, city profitability, customer behaviour and refunds.
4. **Experiment Analysis:** Customer-level comparison, hypothesis testing and statistical interpretation.
5. **Power BI Dashboard:** KPI cards, profitability charts, experiment comparisons and interactive slicers.
6. **Business Recommendations:** Cost optimization and targeted promotional strategies.

## 📁 Project Structure

```text
Zippto_Night_Owl_Analysis/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│   └── zippto_analysis.ipynb
│
├── src/
│   ├── data_cleaning.py
│   ├── analysis.py
│   └── experiment.py
│
├── sql/
│   └── business_analysis.sql
│
├── dashboard/
│
├── reports/
│   ├── final_report.md
│   ├── final_report.pdf
│   ├── cfo_memo.md
│   └── cfo_memo.pdf
│
├── outputs/
│   ├── charts/
│   └── tables/
│
├── .gitignore
├── requirements.txt
└── README.md
```

## 💡 Business Recommendations

- Optimize night-time rider utilization and store operating costs.
- Investigate Hyderabad and Gurugram night-time losses.
- Reduce night-time refund rates.
- Avoid unconditional free-delivery expansion.
- Evaluate targeted promotions based on incremental contribution.

## 📄 Project Documentation

Detailed project documentation and the executive financial memo are available in the `reports/` directory.

## 👩‍💻 Skills Demonstrated

Python | Pandas | SQL | SQLite | Data Cleaning | Exploratory Data Analysis | Unit Economics | Statistical Hypothesis Testing | Power BI | DAX | Business Intelligence | Data Storytelling

---

**Project:** Zippto Night Owl Business Analysis  
**Category:** Data Analytics Portfolio Project