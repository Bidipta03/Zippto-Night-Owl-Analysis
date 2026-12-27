# ZIPTTO NIGHT OWL ANALYSIS
## Business Performance, Profitability & Free Delivery Experiment

**Project Type:** End-to-End Data Analytics  
**Domain:** Quick Commerce / 10-Minute Grocery Delivery  
**Tools:** Python, Pandas, SQL, SQLite, Power BI, DAX, Excel  
**Analysis Period:** Since Night Delivery Launch — 28 September 2026

---

## 1. Executive Summary

Zippto is a quick-commerce grocery delivery platform operating across four Indian cities: Bengaluru, Mumbai, Gurugram and Hyderabad.

This project evaluates the business performance of Zippto's night delivery service, operating between 12:00 AM and 4:00 AM. It investigates operational efficiency, financial profitability, customer behaviour and the impact of a randomized free-delivery experiment.

The analysis uses cleaned order-level, customer-level, store-level, rider and experiment-assignment data. Python was used for data cleaning and financial calculations, SQL for business analysis, and Power BI for interactive reporting.

### Key Findings

- **Total delivered orders:** 173,726.
- **Total net GMV:** ₹9.51 crore.
- **Overall contribution margin:** ₹1.30 crore.
- **Night-time contribution margin:** −₹7.15 lakh.
- **Night order share:** 16.89%.
- **Night-time on-time delivery rate:** 80.31%, compared with 66.58% during the day.
- **Free delivery experiment:** Increased orders per assigned customer by 3.17%, but reduced contribution per assigned customer by 4.57%.

The findings indicate that night delivery performs well on on-time delivery but faces profitability challenges. The free-delivery experiment also shows that higher order frequency does not necessarily translate into higher contribution.

### Project Objective

The primary objective is to identify whether Zippto's night delivery operations are financially sustainable and whether free delivery can improve customer behaviour without harming profitability.


---

## 2. Dataset Description

The project uses multiple datasets representing orders, customers, experiment assignments, riders, stores and operating costs.

| Dataset | Description |
|---|---|
| orders.csv | Order transactions and delivery information |
| customers.csv | Customer-level information |
| experiment_assignment.csv | Randomized free-delivery experiment groups |
| riders.csv | Rider information |
| stores.csv | Store information and night availability |
| cost_rider_by_hour.csv | Hourly rider operating costs |
| cost_sheet.json | Business cost assumptions |
| questions.md | Business questions to investigate |

### Dataset Overview

- Raw order records: 340,249.
- Unique customers in customer dataset: 42,000.
- Riders: 240.
- Stores: 28 across four cities.
- Experiment-assigned customers: 42,000.
- Final eligible delivered orders: 173,726.

## 3. Data Cleaning and Preparation

Python and Pandas were used to clean and prepare the raw datasets before financial and business analysis.

### 3.1 Duplicate Handling

- Identified 1,133 exact duplicate rows.
- Identified 3,702 repeated order ID records.
- Investigated repeated records from different source systems.
- Retained the preferred app-source records over legacy POS records.
- No conflicting records remained after classification.

### 3.2 Missing Values and Validation

- Checked missing values in important datasets.
- Verified customer, store and rider identifiers.
- Confirmed 28 unique store IDs.
- Validated 240 riders across four cities.
- Checked experiment assignment for missing or duplicate customer IDs.
- Validated the 24-hour rider cost schedule.

### 3.3 City Standardization

Standardized city names into four consistent categories:

- Bengaluru
- Mumbai
- Gurugram
- Hyderabad

### 3.4 Timestamp Standardization

- Converted UTC timestamps into Indian Standard Time (IST).
- Treated timezone-naive timestamps as IST.
- Identified 102,224 UTC timestamps among 340,249 raw order records.
- No invalid timestamps remained after processing.

### 3.5 Financial Cohort Selection

The final analysis cohort contains 173,726 delivered, non-test orders placed since the night delivery launch on 28 September 2026.

Night orders were defined as orders placed between 12:00 AM and 4:00 AM IST, corresponding to hours 0–3.

The original raw datasets were preserved, while cleaned datasets were stored separately for further analysis.


---

## 4. Financial Methodology and Unit Economics

The financial analysis evaluates revenue, operating costs and contribution margin at the order level.

### 4.1 Business Cost Assumptions

| Cost Component | Business Assumption |
|---|---:|
| Gross margin on goods | 22% |
| Packaging cost per order | ₹7 |
| Night store cost per store per night | ₹2,300 |
| Rider cost (12 AM–3 AM) | ₹58 |
| Rider cost (4 AM–5 AM) | ₹42 |
| Rider cost (6 AM–9 PM) | ₹34 |
| Rider cost (10 PM–11 PM) | ₹42 |

### 4.2 Financial Calculations

The following calculations were used:

**Net Goods Value**

Net Goods Value = GMV + Refund GMV − Discount

**Net Revenue**

Net Revenue = (22% × Net Goods Value) + Delivery Fee

**Contribution Margin**

Contribution Margin = Net Revenue − Rider Cost − Packaging Cost − Allocated Night Store Cost

Refunds were treated as adjustments to the original order's goods value. Refund records were not counted as separate delivery orders or additional packaging and rider expenses.

### 4.3 Night Store Cost Allocation

Night store expenses were allocated across unique store-night combinations.

- Unique store-night combinations: 896.
- Cost per store per night: ₹2,300.
- Total allocated night store cost: ₹20,60,800.
- Average allocated store cost per night order: ₹70.23.

### 4.4 Day vs Night Financial Performance

| Metric | Day | Night |
|---|---:|---:|
| Orders | 144,383 | 29,343 |
| Average Net Revenue/Order | ₹136.69 | ₹110.87 |
| Average Rider Cost/Order | ₹34.81 | ₹58.00 |
| Average Store Cost/Order | ₹0.00 | ₹70.23 |
| Average Operating Cost/Order | ₹41.81 | ₹135.23 |
| Contribution/Order | ₹94.88 | −₹24.36 |
| Total Contribution Margin | ₹1,36,99,481.55 | −₹7,14,893.05 |

### 4.5 Key Financial Observations

- Daytime operations generate positive contribution.
- Night operations generate negative contribution despite their smaller order volume.
- Higher rider expenses and allocated night store costs put pressure on night-time profitability.
- Night delivery requires operational and cost optimization before further expansion.

The overall contribution margin across the eligible order cohort is approximately ₹1.30 crore.


---

## 5. SQL Business Analysis

SQL and SQLite were used to investigate business performance using the cleaned financial dataset containing 173,726 eligible orders.

The analysis addressed key business questions related to sales, customer behaviour, delivery performance, refunds and profitability.

### 5.1 Overall Business Performance

| Metric | Result |
|---|---:|
| Total Delivered Orders | 173,726 |
| Unique Customers with Orders | 37,580 |
| Total Net GMV | ₹9,51,21,024.41 |
| Overall Average Order Value | ₹547.53 |
| Night Order Share | 16.89% |

### 5.2 City-wise Net GMV

| City | Net GMV |
|---|---:|
| Bengaluru | ₹3,21,23,771.74 |
| Mumbai | ₹2,91,64,027.49 |
| Gurugram | ₹1,70,17,372.66 |
| Hyderabad | ₹1,68,15,852.52 |

Bengaluru generated the highest net GMV among the four cities.

### 5.3 Delivery Performance

| Metric | Day | Night |
|---|---:|---:|
| On-Time Delivery Rate | 66.58% | 80.31% |
| Orders | 144,383 | 29,343 |

Night orders achieved an on-time delivery rate 13.73 percentage points higher than daytime orders.

This suggests that the night operation provides faster or more reliable delivery against promised delivery times, although it is less profitable.

### 5.4 Customer Behaviour

- Night repeat-customer rate: 85.72%.
- Night orders with refunds: 4.62%.
- Day orders with refunds: 2.99%.
- Night average order value: ₹462.16.
- Day average order value: ₹564.89.

Night customers demonstrate strong repeat behaviour, but night orders have a higher refund rate and lower average order value.

### 5.5 City-wise Night Profitability

| City | Average Contribution per Night Order | Total Night Contribution |
|---|---:|---:|
| Hyderabad | −₹54.67 | −₹2,76,700.42 |
| Gurugram | −₹53.49 | −₹2,80,221.90 |
| Mumbai | −₹12.34 | −₹1,10,717.87 |
| Bengaluru | −₹4.69 | −₹47,252.86 |

Key observations:

- Hyderabad has the lowest average contribution per night order.
- Gurugram generates the largest total night-time contribution loss.
- Bengaluru has the strongest night-time contribution performance among the four cities.
- All four cities have negative average night contribution.

### 5.6 Refund and Data Quality Findings

- 5,677 orders had refunds.
- Night refund rate was 4.62%, compared with 2.99% during the day.
- 1,133 exact duplicate rows were identified.
- 3,702 repeated order ID records were classified and resolved during cleaning.
- 102,224 raw order timestamps were identified as UTC.

These checks helped improve the reliability of the financial and operational analysis.


---

## 6. Free Delivery Experiment Analysis

A randomized experiment was conducted to evaluate whether offering free delivery improves customer behaviour and business performance.

The 42,000 assigned customers were divided into two groups:

- **Control Group:** Customers who did not receive free delivery.
- **Free Delivery Group:** Customers assigned the free-delivery offer.

Customer-level analysis was performed using all assigned customers, including those who did not place an order.

### 6.1 Experiment Group Overview

| Metric | Control | Free Delivery |
|---|---:|---:|
| Assigned Customers | 20,902 | 21,098 |
| Customers Who Ordered | 18,698 | 18,882 |
| Total Orders | 85,101 | 88,625 |
| Orders per Assigned Customer | 4.071 | 4.201 |
| Conversion Rate | 89.46% | 89.50% |
| Contribution per Assigned Customer | ₹316.41 | ₹301.97 |

### 6.2 Order Frequency Analysis

- Control group: 4.071 orders per assigned customer.
- Free delivery group: 4.201 orders per assigned customer.
- Relative increase: 3.17%.
- Welch's t-test p-value: 0.000115.

The increase in order frequency was statistically significant.

### 6.3 Conversion Rate Analysis

- Control conversion rate: 89.46%.
- Free delivery conversion rate: 89.50%.
- Relative lift: approximately 0.05%.
- Chi-square test p-value: 0.890890.

The conversion-rate difference was not statistically significant.

Therefore, the experiment did not provide sufficient evidence that free delivery improved customer conversion.

### 6.4 Profitability Analysis

| Metric | Control | Free Delivery |
|---|---:|---:|
| Net Revenue per Assigned Customer | ₹547.43 | ₹547.32 |
| Contribution per Assigned Customer | ₹316.41 | ₹301.97 |
| Contribution per Order | ₹77.72 | ₹71.89 |

Free delivery reduced contribution per assigned customer by approximately ₹14.45, representing a 4.57% decline.

The Welch's t-test produced a p-value of approximately 0.000004.

The 95% confidence interval for the free-delivery minus control contribution difference was approximately −₹20.58 to −₹8.31.

This indicates a statistically significant reduction in contribution per assigned customer.

### 6.5 Experiment Conclusion

The experiment produced three important findings:

1. Free delivery significantly increased order frequency.
2. Free delivery did not significantly improve customer conversion.
3. Free delivery significantly reduced contribution per assigned customer.

**Business Interpretation:** Higher order frequency alone does not guarantee higher profitability. The additional order activity did not compensate for the lower contribution associated with the free-delivery offer.

Based on these findings, unconditional free delivery should not be expanded without further profitability evaluation.


---

## 7. Business Recommendations

Based on the financial, operational and experimental findings, the following recommendations are proposed.

### 7.1 Optimize Night-Time Operations

Night delivery currently generates negative contribution of approximately ₹7.15 lakh.

Recommended actions:
- Review rider allocation and utilization during low-demand hours.
- Optimize store operations and night staffing costs.
- Evaluate the feasibility of reducing the number of active night stores.
- Monitor contribution margin per order and per store-night.

### 7.2 Prioritize Underperforming Cities

Hyderabad has the lowest average night contribution per order, while Gurugram has the largest total night contribution loss.

Recommended actions:
- Conduct city-level cost investigations.
- Review demand density and rider utilization.
- Evaluate store-level profitability before expanding night operations.
- Test operational improvements in the most loss-making locations.

### 7.3 Improve Refund Performance

Night orders have a higher refund rate than daytime orders.

Recommended actions:
- Investigate common reasons for night-time refunds.
- Monitor order accuracy and product availability.
- Identify stores and product categories associated with frequent refunds.
- Track refund rates as a regular operational KPI.

### 7.4 Avoid Unconditional Free Delivery

The experiment increased order frequency but reduced contribution per assigned customer.

Recommended actions:
- Avoid an unconditional free-delivery rollout.
- Explore targeted offers for selected customer segments.
- Set minimum order-value thresholds where commercially appropriate.
- Run further experiments measuring incremental contribution, not just order volume.

### 7.5 Preserve Night-Time Delivery Strength

Night-time on-time delivery performance is stronger than daytime performance.

Recommended actions:
- Preserve effective night-time delivery processes.
- Investigate the operational practices responsible for better punctuality.
- Balance delivery performance improvements with operating cost control.

## 8. Overall Conclusion

The Zippto Night Owl Analysis project demonstrates how data analytics can support business decisions in the quick-commerce industry.

The analysis shows that night delivery has strong on-time delivery performance and repeat-customer behaviour, but its current cost structure creates negative contribution margins.

The free-delivery experiment also demonstrates that increasing customer order frequency does not automatically improve business profitability.

The most important business priority is to improve night-time unit economics, investigate city-level losses, reduce refunds and use targeted promotions instead of unconditional discounts.

The findings provide a data-driven foundation for evaluating future operational and promotional decisions.


---

## 9. Technical Implementation

The project follows an end-to-end data analytics workflow.

### 9.1 Python and Pandas
Used for:
- Data loading and inspection.
- Duplicate identification and resolution.
- Missing-value and data-quality validation.
- Timestamp standardization.
- Financial calculations and unit economics.
- Experiment analysis and statistical testing.
- Exporting cleaned datasets and analysis results.

### 9.2 SQL and SQLite
Used for:
- Business performance analysis.
- City-wise GMV calculations.
- Day and night comparisons.
- Customer behaviour analysis.
- Refund and delivery performance analysis.
- Free-delivery experiment comparisons.

### 9.3 Power BI and DAX
Used for:
- Interactive KPI cards.
- City-wise financial visualizations.
- Day versus night profitability comparisons.
- Experiment group comparisons.
- Statistical results presentation.
- Interactive City and Day/Night slicers.

## 10. Project Limitations

The findings should be interpreted within the scope of the available dataset and business assumptions.

- The analysis covers the available period since the night delivery launch on 28 September 2026.
- Financial results depend on the supplied gross-margin and operating-cost assumptions.
- The contribution analysis does not establish that every possible indirect or overhead expense has been captured.
- Experiment findings describe the observed assigned customer groups and measured outcomes.
- Further experiments may be required to evaluate targeted free-delivery strategies and their long-term effects.
- The analysis identifies profitability challenges but does not independently establish the operational cause of every city-level loss.

## 11. Final Project Outcome

This project demonstrates practical skills in:

- Data cleaning and preprocessing.
- Exploratory data analysis.
- Financial and unit economics analysis.
- SQL querying and business problem-solving.
- Hypothesis testing and statistical interpretation.
- Data visualization and dashboard development.
- Business recommendations and analytical communication.

The project provides an end-to-end example of converting raw operational data into meaningful business insights and actionable recommendations.
