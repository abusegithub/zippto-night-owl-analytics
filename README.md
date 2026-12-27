# 🌙 Zippto Night Owl Analytics
### Are Late-Night Orders Making or Losing Money?

<p align="center">
  <img src="https://img.shields.io/badge/India%20AI%20Open-Round%202-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Track-Data%20Analyst-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Python-3.10%2B-yellow?style=for-the-badge&logo=python" />
  <img src="https://img.shields.io/badge/Power%20BI-Analytics-orange?style=for-the-badge&logo=powerbi" />
  <img src="https://img.shields.io/badge/Status-Completed-success?style=for-the-badge" />
</p>

<p align="center">
  <b>An end-to-end business analytics project investigating late-night grocery delivery profitability, customer retention, operational efficiency, and free-delivery experiments.</b>
</p>

---

## 📌 Project Overview

Zippto is a 10-minute grocery delivery platform that recently introduced midnight-to-4 AM delivery across four cities.

While the growth team believes late-night delivery can build customer habits, the CFO is concerned about operational costs and profitability.

The central business question:

**Are late-night orders generating sustainable growth, or are they burning money?**

This project analyzes approximately 340,000 raw order records across a 16-week operational dataset to investigate:

- Late-night versus daytime order performance.
- Revenue generation and contribution margins.
- City-level profitability.
- Customer retention and repeat purchasing.
- Refunds and delivery performance.
- The impact of a free-delivery experiment.
- Operational costs, including idle night-store capacity.

The analysis combines Python, SQL, statistical testing, and an interactive Streamlit dashboard to produce actionable business recommendations.

---

## 🎯 Business Objectives

1. Evaluate the overall performance of Zippto's late-night delivery operations.
2. Identify whether night orders generate positive contribution margins.
3. Compare night and day order economics.
4. Identify cities with the weakest night profitability.
5. Understand customer repeat behavior.
6. Evaluate the impact of free delivery on night-order demand.
7. Identify data-quality issues affecting business reporting.
8. Recommend strategies for improving profitability.

---

## 🛠️ Technology Stack

| Technology | Application |
|---|---|
| Python | Data processing and analysis |
| Pandas | Data cleaning and manipulation |
| NumPy | Numerical operations |
| SciPy | Statistical hypothesis testing |
| Matplotlib | Data visualization |
| SQL / DuckDB | Business queries and analysis |
| Streamlit | Interactive analytics dashboard |
| Jupyter Notebook | Reproducible analysis |
| GitHub | Version control and documentation |

---

## 📂 Project Structure

```text
zippto-night-owl-analytics/
│
├── Zippto_Night_Owl_Analysis.ipynb
│
├── app.py
├── analysis_queries.sql
├── results.json
├── answer_table.csv
│
├── CFO_memo.md
│
├── contribution_margin.png
├── net_gmv_by_city.png
├── night_city_margin.png
│
├── customers.csv
├── stores.csv
├── riders.csv
├── experiment_assignment.csv
│
├── cost_rider_by_hour.csv
├── cost_sheet.json
│
└── README.md
```

**Note:** The large raw orders dataset and cleaned order-level dataset are not included in the public repository because of GitHub upload-size limitations. The original competition dataset must be obtained separately and the required cleaned dataset placed in the project directory before running the full dashboard.

---

## 📊 Key Business Findings

The analysis identifies a significant difference between night and daytime profitability.

### 1. Overall Performance

| Metric | Result |
|---|---:|
| Raw order records | 340,249 |
| Duplicate rows removed | 3,702 |
| Clean delivered orders | 316,981 |
| Delivered orders since launch | 173,726 |
| Night order share | 16.89% |
| Night repeat rate | 85.72% |

### 2. Night vs Day Performance

| Metric | Night | Day |
|---|---:|---:|
| Average Order Value | ₹475.08 | ₹575.30 |
| On-time Delivery | 80.31% | 66.58% |
| Contribution per Order | -₹21.52 | ₹97.17 |
| Refund Rate | 2.72% | 1.81% |

**Key Insight:**

Night operations generate repeat demand and demonstrate better on-time delivery performance, but their contribution margin is negative.

Each delivered night order contributes approximately ₹21.52 in losses under the modeled cost assumptions.

This indicates that higher demand alone does not guarantee sustainable profitability.

---

## 🏙️ City-Level Revenue Analysis

Net GMV is calculated after deducting refunds.

| City | Orders | Net GMV |
|---|---:|---:|
| Bengaluru | 58,749 | ₹3.21 Cr |
| Mumbai | 53,326 | ₹2.92 Cr |
| Gurugram | 31,009 | ₹1.70 Cr |
| Hyderabad | 30,642 | ₹1.68 Cr |

### Night Contribution Margin by City

| City | Contribution / Night Order |
|---|---:|
| Bengaluru | -₹1.77 |
| Mumbai | -₹9.41 |
| Gurugram | -₹50.65 |
| Hyderabad | -₹52.14 |

**Business Insight:**

Hyderabad has the weakest night contribution margin, followed by Gurugram.

Bengaluru performs comparatively better, although its night contribution remains slightly negative.

These results suggest that city-level operating strategies are more appropriate than a blanket expansion or shutdown decision.

### Net GMV Visualization

![Net GMV by City](net_gmv_by_city.png)

---

## 📉 Contribution Margin Analysis

The project calculates contribution margin using the following model:

**Net Revenue**

```text
Net Revenue = 22% × (GMV - Discount) + Delivery Fee
```

**Contribution Margin**

```text
Contribution Margin =
Net Revenue
- Rider Cost
- Packaging Cost
- Night Store Fixed Cost
```

Additional assumptions:

- Packaging cost: ₹7 per order.
- Rider costs vary by delivery hour.
- Night store fixed cost: ₹2,300 per enabled store-night.
- All enabled store-nights are included, even when no orders are placed.

This approach ensures that idle night-store capacity is not ignored when measuring profitability.

### Contribution Margin Visualization

![Contribution Margin](contribution_margin.png)

### Night Profitability by City

![Night City Margin](night_city_margin.png)

---

## 🧪 Free Delivery Experiment

The analysis evaluates whether free delivery increases late-night ordering behavior.

### Experiment Results

| Metric | Control | Free Delivery |
|---|---:|---:|
| Assigned Users | 20,902 | 21,098 |
| Night Orders | 13,589 | 15,754 |
| Night Orders per Assigned User | 0.6501 | 0.7467 |

### Observed Results

- Absolute difference: 0.0966 night orders per assigned user.
- Relative lift: 14.85%.
- Approximate 95% confidence interval for the absolute difference: 0.0670 to 0.1262.
- Welch's t-test p-value: 1.66 × 10⁻¹⁰.

**Interpretation:**

Free delivery is associated with a statistically significant increase in night-order frequency in the observed experiment sample.

However, an increase in order volume does not automatically establish an increase in profitability.

The subsidy cost must be considered before expanding the offer.

---

## 🧹 Data Cleaning & Preparation

Data quality is a major component of this project.

The following cleaning procedures were applied:

1. Duplicate order IDs were identified and removed.
2. Test orders were excluded from operating KPIs.
3. Delivered transactions were retained for operational analysis.
4. UTC timestamps were converted into Indian Standard Time.
5. Naive timestamps were treated as IST according to the problem definition.
6. Inconsistent city names were standardized.
7. Refund transactions were linked to their original orders.
8. Refunds were deducted when calculating net GMV and refund rates.

### Important Data Quality Finding

The dataset contained 2,569 duplicate-order-ID groups with conflicting field values.

The analysis retained the first observed record as a deterministic deduplication rule.

This is documented as a limitation because source-system event timestamps or record precedence information could improve the deduplication process.

---

## ❓ The 12 Business Questions

The project addresses all 12 questions specified in the competition problem statement.

| No. | Business Question |
|---|---|
| 01 | How many delivered orders are there across all 16 weeks? |
| 02 | What is net GMV by city since launch? |
| 03 | What percentage of orders are night orders? |
| 04 | What is the average order value for night and day orders? |
| 05 | What is the on-time delivery percentage for night and day? |
| 06 | What is the contribution margin per order for night and day? |
| 07 | Which city has the most negative night contribution margin? |
| 08 | What is the night customer repeat rate? |
| 09 | What is the refund rate for night and day orders? |
| 10 | How many duplicate order rows were removed? |
| 11 | How many raw rows have UTC timestamps? |
| 12 | What is the impact of free delivery on night orders per assigned user? |

Detailed answers and supporting SQL queries are provided in:

- `answer_table.csv`
- `analysis_queries.sql`
- `Zippto_Night_Owl_Analysis.ipynb`

---

## 📈 Interactive Dashboard

The project includes a Streamlit dashboard designed to present the major business findings.

### Dashboard Features

- Overall business KPI cards.
- Night versus day contribution analysis.
- City-wise net GMV comparison.
- City-level night profitability.
- Free-delivery experiment results.
- Interactive city filters.
- Night and day period filters.
- Order-level data exploration.
- Filtered data export.

### Run the Dashboard Locally

Install the required packages:

```bash
pip install pandas numpy scipy matplotlib streamlit duckdb jupyter
```

Ensure that the cleaned order dataset and `results.json` are available in the project directory.

Run:

```bash
streamlit run app.py
```

The dashboard will open in your browser.

---

## 💡 CFO Recommendations

Based on the analysis, the recommended business strategy is:

### 1. Avoid Blanket Night Expansion

Current night contribution is negative at ₹21.52 per delivered order.

Expansion without cost optimization could increase operating losses.

### 2. Prioritize City-Level Optimization

Start with Hyderabad and Gurugram, which demonstrate the weakest night contribution margins.

Investigate staffing, rider availability, order density, and store utilization.

### 3. Improve Store-Night Utilization

Evaluate whether low-volume night operations should be consolidated or operated with different staffing models.

### 4. Protect Customer Retention

The 85.72% night repeat rate indicates meaningful repeat behavior.

Retention initiatives should focus on profitable customer segments rather than order volume alone.

### 5. Keep Free Delivery Conditional

The observed 14.85% demand lift is promising.

However, free delivery should only be expanded where incremental contribution after promotional costs remains positive.

---

## 📁 Deliverables

| File | Description |
|---|---|
| `Zippto_Night_Owl_Analysis.ipynb` | Complete Python analysis |
| `analysis_queries.sql` | SQL business queries |
| `answer_table.csv` | Answers to all 12 questions |
| `app.py` | Interactive Streamlit dashboard |
| `results.json` | Dashboard KPI results |
| `CFO_memo.md` | Business recommendation memo |
| `contribution_margin.png` | Contribution margin visualization |
| `net_gmv_by_city.png` | City revenue visualization |
| `night_city_margin.png` | City night profitability visualization |

---

## ⚠️ Limitations & Assumptions

- The analysis uses the cost assumptions supplied with the competition dataset.
- Conflicting duplicate order records are resolved by retaining the first occurrence.
- Night is defined as 00:00 to 03:59 IST.
- The launch period begins on 28 September 2026 at 00:00 IST.
- Refund transactions are linked to their original orders.
- Experiment results establish observed demand lift, not necessarily incremental profit.
- The analysis period ends on 22 November 2026.

These assumptions should be considered when interpreting the results.

---

## 👩‍💻 Author

**Akanksha Bhosale**

Data Analytics | Python | SQL | Business Intelligence | Statistical Analysis

**Project:** Zippto Night Owl Analytics  
**Competition:** India AI Open, Round 2  
**Track:** Data Analyst (Gen AI) | Build

---

## ⭐ Project Objective

The objective of this project is not simply to report business metrics.

It is to transform operational data into meaningful business intelligence, identify profitability problems, evaluate growth experiments, and support data-driven management decisions.

**More orders do not always mean more profit. Sustainable growth requires understanding the economics behind every order.**

---

<p align="center">
  <b>Zippto Night Owl Analytics | Built by Akanksha Bhosale</b>
  <br>
  <i>Turning operational data into business decisions.</i>
</p>
