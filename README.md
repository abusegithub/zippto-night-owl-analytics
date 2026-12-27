<div align="center">

<img src="assets/zippto-banner.png" width="100%" alt="Zippto Night Owl Analytics">

<br>

# Z I P P T O
### NIGHT OWL ANALYTICS

**THE ECONOMICS OF THE CITY AFTER DARK.**

*When the city sleeps, delivery economics wake up.*

<br>

<a href="https://zippto-night-owl-analytics-anuasn7avmemghrxn2z5lf.streamlit.app/">
<img src="https://img.shields.io/badge/EXPLORE_LIVE_DASHBOARD-00E5A8?style=for-the-badge&logo=streamlit&logoColor=07110F" />
</a>
<a href="https://drive.google.com/file/d/1VqIi7r7B4hDIyGi63UxWe_1iulN_ooCI/view?usp=sharing">
<img src="https://img.shields.io/badge/READ_BUSINESS_REPORT-FFFFFF?style=for-the-badge&logo=googledrive&logoColor=111111" />
</a>
<a href="https://github.com/abusegithub/zippto-night-owl-analytics">
<img src="https://img.shields.io/badge/VIEW_SOURCE_CODE-171717?style=for-the-badge&logo=github&logoColor=white" />
</a>

<br><br>

`INDIA AI OPEN` &nbsp; · &nbsp; `ROUND 2` &nbsp; · &nbsp; `DATA ANALYST (GEN AI)`

**AKANKSHA BHOSALE**

</div>

---

<div align="center">

### 00:00 — 04:00 IST

# THE NIGHT SHIFT IS OPEN.
# IS IT PROFITABLE?

</div>

Zippto expanded its quick-commerce operations into the early hours of the morning.

Customers were ordering. Riders were delivering. Stores were operating.

But beneath the order volume was a more important question:

**Was Zippto building a profitable night business, or simply paying to keep the lights on?**

This investigation examines the economics of late-night delivery across four Indian cities, combining customer behaviour, operational performance, financial modelling and experiment analysis.

---

# 01 / THE EXECUTIVE SNAPSHOT

<div align="center">

| 340,249 | 16.89% | 85.72% | -₹21.52 |
|:---:|:---:|:---:|:---:|
| RAW ORDERS | NIGHT SHARE | NIGHT REPEAT RATE | NIGHT CONTRIBUTION / ORDER |

<br>

| 316,981 | ₹475.08 | 80.31% | +₹97.17 |
|:---:|:---:|:---:|:---:|
| CLEAN DELIVERED ORDERS | NIGHT AOV | NIGHT ON-TIME | DAY CONTRIBUTION / ORDER |

</div>

### The headline finding

Night customers demonstrate strong repeat behaviour, and night deliveries have a higher on-time rate than daytime deliveries.

Yet the average night order generates a negative contribution of ₹21.52 under the supplied cost assumptions.

**Demand exists. Profitability is the problem to solve.**

---

# 02 / INSIDE THE CONTROL ROOM

<div align="center">

## THE ZIP P T O ANALYTICS INTERFACE

*Four views. One operating picture.*

</div>

### 01. Command Center

The overall health of Zippto's late-night business.

![Business Overview](assets/dashboard-overview.png)

### 02. City Intelligence

Which markets are closest to sustainable night operations?

![City Performance](assets/city-performance.png)

### 03. Experiment Lab

What happens when delivery fees are removed?

![Experiment Analysis](assets/experiment-analysis.png)

### 04. Order Explorer

Move from aggregated KPIs to transaction-level investigation.

![Data Explorer](assets/data-explorer.png)

<div align="center">

<a href="https://zippto-night-owl-analytics-anuasn7avmemghrxn2z5lf.streamlit.app/">

<img src="https://img.shields.io/badge/LAUNCH_ZIPPTO_ANALYTICS-00E5A8?style=for-the-badge&logo=streamlit&logoColor=07110F" />

</a>

</div>

---

# 03 / THE NIGHT VS DAY DIVIDE

## Two operating periods. Two very different economics.

| Performance Indicator | NIGHT 🌙 | DAY ☀️ |
|:---|---:|---:|
| Average Order Value | ₹475.08 | ₹575.30 |
| On-time Delivery | **80.31%** | 66.58% |
| Contribution / Order | **-₹21.52** | **+₹97.17** |
| Refund Rate | 2.72% | 1.81% |

### What deserves attention?

Night delivery is operationally faster by the on-time metric, but its financial contribution is substantially weaker.

The gap suggests that improving delivery speed alone will not solve the economics.

The next investigation should focus on order density, rider cost, discounts, delivery fees and store-night utilization.

---

# 04 / FOUR CITIES. FOUR DIFFERENT STORIES.

<div align="center">

### WHERE DOES THE NIGHT BUSINESS STAND?

</div>

| City | Net GMV | Night Contribution / Order |
|:---|---:|---:|
| Bengaluru | ₹3.21 Cr | -₹1.77 |
| Mumbai | ₹2.92 Cr | -₹9.41 |
| Gurugram | ₹1.70 Cr | -₹50.65 |
| Hyderabad | ₹1.68 Cr | -₹52.14 |

### Market interpretation

**BENGALURU**

Closest to positive night contribution. A useful market for investigating what a more sustainable operating model could look like.

**MUMBAI**

Negative contribution remains, but the gap is comparatively smaller.

**GURUGRAM**

A significant cost-optimization opportunity.

**HYDERABAD**

Requires a closer look at night order economics and operating structure.

**Strategic implication:** One national night strategy may not be the right answer. The operating model should reflect local economics.

---

# 05 / THE EXPERIMENT LAB

## Does free delivery create demand?

The experiment compared users assigned to a control group with users assigned to a free-delivery group.

| Metric | Control | Free Delivery |
|:---|---:|---:|
| Assigned Users | 20,902 | 21,098 |
| Night Orders | 13,589 | 15,754 |
| Orders per Assigned User | 0.6501 | 0.7467 |

<div align="center">

# +14.85%

### OBSERVED RELATIVE LIFT

*Night orders per assigned user*

</div>

### Statistical evidence

| Statistical Measure | Result |
|:---|---:|
| Absolute Difference | 0.0966 |
| Approx. 95% Confidence Interval | 0.0670–0.1262 |
| Welch's t-test p-value | 1.66 × 10⁻¹⁰ |

### The business interpretation

Free delivery is associated with a statistically significant increase in observed night-order frequency.

But more orders do not automatically mean more profit.

The next step is to compare incremental revenue against the promotional cost and the additional operating cost of fulfilling those orders.

---

# 06 / THE FINANCIAL ENGINE

## What does one night order actually contribute?

The project uses a contribution-margin model based on the supplied business cost assumptions.

**NET REVENUE**

```text
22% × (GMV - Discount) + Delivery Fee
```

**CONTRIBUTION**

```text
Net Revenue
- Rider Cost
- Packaging Cost
- Allocated Night Store Fixed Cost
```

### Cost architecture

| Component | Assumption |
|:---|---:|
| Revenue Share | 22% |
| Packaging | ₹7 / order |
| Night Store Fixed Cost | ₹2,300 / enabled store-night |
| Rider Cost | Hour-dependent |

Enabled store-nights with zero orders are included in fixed-cost allocation.

This matters because a store that remains available overnight still carries an operating cost even when no customer places an order.

---

# 07 / FROM RAW DATA TO BUSINESS DECISIONS

<div align="center">

### THE ANALYTICS PIPELINE

</div>

```mermaid
flowchart TD
    A["RAW DATASETS"] --> B["DATA PROFILING"]
    B --> C["CLEANING & VALIDATION"]
    C --> D["DUPLICATE / TEST ORDER HANDLING"]
    D --> E["TIMESTAMP STANDARDIZATION"]
    E --> F["BUSINESS KPI ENGINE"]
    F --> G["CITY & PERIOD ECONOMICS"]
    F --> H["EXPERIMENT STATISTICS"]
    G --> I["STREAMLIT DASHBOARD"]
    H --> I
    I --> J["BUSINESS RECOMMENDATIONS"]
```

### Data preparation

- Duplicate identification and removal.
- Test-order exclusion.
- City-name standardization.
- UTC-to-IST timestamp conversion.
- Refund reconciliation with original orders.
- Delivered-order filtering.
- Business KPI calculation.

---

# 08 / THE RECOMMENDATION BOARD

| Priority | Recommendation | Business Objective |
|:---:|:---|:---|
| 01 | City-specific night strategy | Avoid uniform expansion |
| 02 | Investigate high-cost locations | Improve contribution |
| 03 | Optimize store-night utilization | Reduce fixed-cost burden |
| 04 | Retain repeat customers | Protect existing demand |
| 05 | Measure promotional profitability | Avoid buying unprofitable growth |

### The operating direction

Rather than immediately expanding night availability, Zippto should investigate the economics of each city and store-night.

The free-delivery experiment offers evidence of increased demand, but expansion should depend on whether that demand produces positive incremental contribution.

---

# 09 / PROJECT ARCHITECTURE

```text
zippto-night-owl-analytics/
│
├── README.md
├── app.py
│
├── Zippto_Night_Owl_Analysis.ipynb
├── analysis_queries.sql
│
├── answer_table.csv
├── results.json
├── CFO_memo.md
│
├── assets/
│   ├── zippto-banner.png
│   ├── dashboard-overview.png
│   ├── city-performance.png
│   ├── experiment-analysis.png
│   └── data-explorer.png
│
├── cleaned_delivered_orders_part1.csv
├── cleaned_delivered_orders_part2.csv
│
├── customers.csv
├── stores.csv
├── riders.csv
├── orders.csv
│
├── experiment_assignment.csv
├── cost_rider_by_hour.csv
└── cost_sheet.json
```

---

# 10 / TECHNOLOGY STACK

<div align="center">

![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=flat-square&logo=pandas&logoColor=white)
![SciPy](https://img.shields.io/badge/SciPy-8CAAE6?style=flat-square&logo=scipy&logoColor=white)
![DuckDB](https://img.shields.io/badge/DuckDB-FFF000?style=flat-square&logo=duckdb&logoColor=black)
![Streamlit](https://img.shields.io/badge/Streamlit-FF4B4B?style=flat-square&logo=streamlit&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)

</div>

| Technology | Application |
|:---|:---|
| Python | Data processing and analysis |
| Pandas | Data cleaning and transformation |
| DuckDB SQL | Analytical queries |
| SciPy | Statistical testing |
| Matplotlib | Data visualization |
| Streamlit | Interactive dashboard |
| GitHub | Version control and project hosting |

---

# 11 / RUN LOCALLY

```bash
git clone https://github.com/abusegithub/zippto-night-owl-analytics.git

cd zippto-night-owl-analytics

pip install pandas numpy scipy matplotlib streamlit duckdb

streamlit run app.py
```

Ensure that all datasets referenced by the application are available in the project directory.

---

# 12 / DATA NOTES & LIMITATIONS

A few details are important when interpreting the results:

- Night operations are defined as 00:00–03:59 IST.
- The analysis period ends on 22 November 2026.
- Contribution margin depends on the supplied cost assumptions.
- 3,702 duplicate rows were removed.
- Conflicting duplicate-ID groups were resolved by retaining the first observed record. This should be revalidated if source event sequencing becomes available.
- Experiment demand lift does not independently establish profit lift. Randomization, exposure and incremental costs must be validated.
- The competition brief references a 16-week period, while the post-launch analysis shown here ends on 22 November 2026. This difference should be considered when interpreting coverage.

---

<div align="center">

# THE CITY NEVER REALLY SLEEPS.

## BUT EVERY ORDER SHOULD MAKE BUSINESS SENSE.

<br>

**ZIPPTO / NIGHT OWL ANALYTICS**

An analytics investigation by

# AKANKSHA BHOSALE

<br>

<a href="https://zippto-night-owl-analytics-anuasn7avmemghrxn2z5lf.streamlit.app/">LIVE DASHBOARD</a>
&nbsp; · &nbsp;
<a href="https://drive.google.com/file/d/1VqIi7r7B4hDIyGi63UxWe_1iulN_ooCI/view?usp=sharing">BUSINESS REPORT</a>
&nbsp; · &nbsp;
<a href="https://github.com/abusegithub/zippto-night-owl-analytics">SOURCE CODE</a>

<br><br>

*Built around one question: are we growing revenue, or growing a profitable business?*

</div>
