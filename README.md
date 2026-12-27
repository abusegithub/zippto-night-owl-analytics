<div align="center">

# 🌙 ZIPPTO
### NIGHT OWL ANALYTICS

**ARE LATE-NIGHT ORDERS MAKING OR LOSING MONEY?**

An end-to-end business analytics investigation into late-night delivery economics, customer behaviour, operational efficiency and profitability.

<br>

[![Live Dashboard](https://img.shields.io/badge/LIVE-DASHBOARD-00C853?style=for-the-badge&logo=streamlit&logoColor=white)](https://zippto-night-owl-analytics-anuasn7avmemghrxn2z5lf.streamlit.app/)
[![Business Report](https://img.shields.io/badge/BUSINESS-REPORT-4285F4?style=for-the-badge&logo=googledrive&logoColor=white)](https://drive.google.com/file/d/1VqIi7r7B4hDIyGi63UxWe_1iulN_ooCI/view?usp=sharing)
[![GitHub](https://img.shields.io/badge/SOURCE-CODE-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/abusegithub/zippto-night-owl-analytics)

<br>

**INDIA AI OPEN · ROUND 2 · DATA ANALYST (GEN AI)**

**Project Author: Akanksha Bhosale**

</div>

---

## ◈ THE BUSINESS PROBLEM

<div align="center">

### More orders. More customers. But are we actually making money?

</div>

Zippto, a 10-minute grocery delivery platform, introduced late-night operations between midnight and 4 AM across four cities.

The service attracted customers, but higher order volumes did not necessarily translate into higher profitability.

The business needed answers to five important questions:

- Are late-night orders financially sustainable?
- Which cities are losing money during night operations?
- Are night customers more likely to return?
- Does free delivery actually increase demand?
- What operational changes could improve contribution margins?

**Our objective:** Move beyond descriptive reporting and uncover the actual economics of late-night delivery.

---

## ◈ THE PROJECT AT A GLANCE

| | |
|:---|:---|
| **Industry** | Quick Commerce / Grocery Delivery |
| **Business Area** | Unit Economics & Operations |
| **Dataset** | Approximately 340K raw order records |
| **Cities** | Bengaluru, Mumbai, Gurugram, Hyderabad |
| **Analysis Window** | Through 22 November 2026 |
| **Night Window** | 12:00 AM – 3:59 AM IST |
| **Analysis Tools** | Python, Pandas, SQL, SciPy |
| **Visualization** | Matplotlib, Streamlit |
| **Deliverable** | Interactive Analytics Dashboard + Business Report |

---

## ◈ THE NUMBERS THAT MATTER

<div align="center">

| 📦 RAW ORDER RECORDS | 🌙 NIGHT ORDER SHARE | 🔁 NIGHT REPEAT RATE | 📉 NIGHT CONTRIBUTION |
|:---:|:---:|:---:|:---:|
| **340,249** | **16.89%** | **85.72%** | **-₹21.52** |

| 🧹 DUPLICATES REMOVED | 🛵 CLEAN DELIVERED ORDERS | 💰 DAY CONTRIBUTION / ORDER |
|:---:|:---:|:---:|
| **3,702** | **316,981** | **+₹97.17** |

</div>

---

## ◈ NIGHT VS DAY: THE PROFITABILITY GAP

The most important finding is the difference between customer demand and unit economics.

| Performance Metric | 🌙 Night | ☀️ Day |
|:---|---:|---:|
| Average Order Value | ₹475.08 | ₹575.30 |
| On-time Delivery | 80.31% | 66.58% |
| Contribution / Order | **-₹21.52** | **+₹97.17** |
| Refund Rate | 2.72% | 1.81% |

### The takeaway

Night operations have better on-time delivery performance and a high observed repeat rate.

However, every delivered night order contributes negatively under the project's cost assumptions.

**The opportunity is not simply to increase night orders. It is to make each night order economically viable.**

---

## ◈ CITY-LEVEL PROFITABILITY

Not every city has the same operating economics.

| City | Net GMV | Night Contribution / Order |
|:---|---:|---:|
| Bengaluru | ₹3.21 Cr | -₹1.77 |
| Mumbai | ₹2.92 Cr | -₹9.41 |
| Gurugram | ₹1.70 Cr | -₹50.65 |
| Hyderabad | ₹1.68 Cr | -₹52.14 |

### What stands out?

- **Bengaluru:** Closest to positive night contribution.
- **Mumbai:** Negative contribution, but comparatively less severe.
- **Gurugram:** Significant opportunity for cost optimization.
- **Hyderabad:** Requires operational investigation.

The data suggests that a single night-operations strategy may not work equally well across all four cities.

---

## ◈ EXPERIMENT ANALYSIS: DOES FREE DELIVERY WORK?

A free-delivery experiment was evaluated to measure its impact on night-order frequency.

| Metric | Control | Free Delivery |
|:---|---:|---:|
| Assigned Users | 20,902 | 21,098 |
| Night Orders | 13,589 | 15,754 |
| Night Orders / User | 0.6501 | 0.7467 |

<div align="center">

### +14.85%

**Relative lift in night orders per assigned user**

</div>

Additional statistical results:

- Absolute difference: 0.0966 orders per assigned user.
- Approximate 95% confidence interval: 0.0670–0.1262.
- Welch's t-test p-value: 1.66 × 10⁻¹⁰.

**Interpretation:** Free delivery produced a statistically significant increase in observed night-order frequency.

However, increased demand does not automatically mean increased profit. The cost of the promotion must be included in the final business decision.

---

## ◈ CONTRIBUTION MARGIN: THE FINANCIAL MODEL

The project uses a contribution-based approach to evaluate night operations.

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
    - Allocated Night Store Fixed Cost
```

### Cost assumptions

| Cost Component | Assumption |
|:---|---:|
| Revenue Share | 22% |
| Packaging Cost | ₹7 / order |
| Night Store Fixed Cost | ₹2,300 / enabled store-night |
| Rider Cost | Hour-dependent |

Enabled store-nights with zero orders are also included in the fixed-cost allocation.

This helps avoid overlooking the cost of keeping night operations available.

---

## ◈ DATA ENGINEERING & ANALYSIS

The analysis follows a structured data workflow.

```mermaid
flowchart TD
    A["Raw Competition Datasets"] --> B["Data Inspection"]
    B --> C["Data Cleaning"]
    C --> D["Duplicate & Test Order Handling"]
    D --> E["Timestamp Standardization"]
    E --> F["Business KPI Calculation"]
    F --> G["Unit Economics Analysis"]
    F --> H["Statistical Experiment Analysis"]
    G --> I["Interactive Dashboard"]
    H --> I
    I --> J["Business Recommendations"]
```

### Data preparation included

- Duplicate record identification.
- Test-order exclusion.
- City-name standardization.
- UTC-to-IST timestamp conversion.
- Refund reconciliation.
- Delivered-order filtering.
- Business metric preparation.

**Data-quality note:** 3,702 duplicate rows were removed. The analysis also identified 2,569 duplicate-ID groups with conflicting field values. The first observed record was retained as a deterministic resolution rule. This requires validation against source event sequencing.

---

## ◈ EXPLORE THE INTERACTIVE DASHBOARD

<div align="center">

### ZIP P T O · NIGHT OWL ANALYTICS

**Explore the numbers. Compare the cities. Understand the economics.**

<br>

[![Open Live Dashboard](https://img.shields.io/badge/🚀_OPEN_LIVE_INTERACTIVE_DASHBOARD-00C853?style=for-the-badge)](https://zippto-night-owl-analytics-anuasn7avmemghrxn2z5lf.streamlit.app/)

</div>

### Dashboard modules

| Module | What it explores |
|:---|:---|
| Business Overview | Core KPIs and overall performance |
| Night vs Day | Demand, AOV and contribution comparison |
| City Analysis | City-wise GMV and profitability |
| Customer Behaviour | Repeat ordering and retention |
| Experiment Analysis | Free-delivery experiment results |
| Data Exploration | Interactive filtering and data inspection |

---

## ◈ VISUAL INSIGHTS

### 01. Contribution Margin

![Contribution Margin](contribution_margin.png)

### 02. Net GMV by City

![Net GMV by City](net_gmv_by_city.png)

### 03. Night Contribution by City

![Night City Margin](night_city_margin.png)

---

## ◈ RECOMMENDATIONS TO MANAGEMENT

Based on the analysis, five actions deserve attention.

**01 · Stop treating all cities equally**

Prioritize city-level profitability rather than expanding night operations uniformly.

**02 · Investigate high-cost locations**

Review rider utilization, store capacity, order density and operating costs in Hyderabad and Gurugram.

**03 · Improve store-night utilization**

Evaluate staffing and operating-hour adjustments while accounting for fixed costs.

**04 · Protect repeat customers**

The observed night repeat rate of 85.72% indicates meaningful repeat behaviour worth investigating and retaining.

**05 · Make promotions contribution-aware**

Free delivery increases observed night-order frequency, but promotional expansion should depend on incremental profitability.

---

## ◈ REPOSITORY STRUCTURE

```text
zippto-night-owl-analytics/
│
├── README.md
│
├── app.py
├── Zippto_Night_Owl_Analysis.ipynb
├── analysis_queries.sql
│
├── results.json
├── answer_table.csv
├── CFO_memo.md
│
├── contribution_margin.png
├── net_gmv_by_city.png
├── night_city_margin.png
│
├── customers.csv
├── stores.csv
├── riders.csv
├── orders.csv
│
├── experiment_assignment.csv
├── cost_rider_by_hour.csv
├── cost_sheet.json
│
├── cleaned_delivered_orders_part1.csv
└── cleaned_delivered_orders_part2.csv
```

*File availability may vary depending on the version of the repository uploaded.*

---

## ◈ RUN THE PROJECT LOCALLY

**1. Clone the repository**

```bash
git clone https://github.com/abusegithub/zippto-night-owl-analytics.git
```

**2. Enter the project directory**

```bash
cd zippto-night-owl-analytics
```

**3. Install dependencies**

```bash
pip install pandas numpy scipy matplotlib streamlit duckdb
```

**4. Launch the dashboard**

```bash
streamlit run app.py
```

Ensure that the required datasets are available in the expected project directory before running the application.

---

## ◈ LIMITATIONS & ASSUMPTIONS

A few points matter when interpreting the results:

- Night operations are defined as 00:00–03:59 IST.
- The analysis ends on 22 November 2026.
- Contribution margin depends on the supplied cost assumptions.
- Conflicting duplicate records were resolved using the first observed record.
- Experiment demand lift does not independently establish profit lift.
- The analysis should not be interpreted as proof that all night operations are unviable.

These limitations are important for making responsible business recommendations.

---

<div align="center">

# BUILT TO FIND THE STORY BEHIND THE NUMBERS.

**ZIP P T O · NIGHT OWL ANALYTICS**

An analytics project by **Akanksha Bhosale**

<br>

[![Dashboard](https://img.shields.io/badge/EXPLORE-DASHBOARD-00C853?style=flat-square&logo=streamlit)](https://zippto-night-owl-analytics-anuasn7avmemghrxn2z5lf.streamlit.app/)
[![Report](https://img.shields.io/badge/READ-REPORT-4285F4?style=flat-square&logo=googledrive)](https://drive.google.com/file/d/1VqIi7r7B4hDIyGi63UxWe_1iulN_ooCI/view?usp=sharing)
[![Repository](https://img.shields.io/badge/VIEW-REPOSITORY-181717?style=flat-square&logo=github)](https://github.com/abusegithub/zippto-night-owl-analytics)

<br>

*More orders do not always mean more profit.*

</div>
