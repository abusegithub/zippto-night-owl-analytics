# Zippto Night Owl Analytics

**Author:** Akanksha Bhosale  
**Competition:** India AI Open, Round 2  
**Track:** Data Analyst (Gen AI) | Build

## Project question
Are Zippto's late-night grocery orders creating profitable growth, or burning cash? This project audits the raw operational data, calculates the 12 required business answers, models contribution margin including idle night-store capacity, evaluates the free-delivery experiment, and provides a CFO recommendation.

## Deliverables
- `Zippto_Night_Owl_Analysis.ipynb`: reproducible Python analysis notebook.
- `analysis_queries.sql`: DuckDB SQL companion for core questions.
- `answer_table.csv`: all 12 business questions, answers and definitions.
- `CFO_memo.md`: one-page-style decision memo with evidence and caveats.
- `app.py`: interactive Streamlit dashboard.
- `results.json`: calculated KPI payload used by the dashboard.
- `cleaned_delivered_orders.csv`: cleaned delivered-order data.
- PNG charts: city net GMV, contribution margin and city night profitability.
- Original input data files.

## Run locally
```bash
pip install pandas numpy scipy matplotlib streamlit nbformat tabulate
streamlit run app.py
```
Open `Zippto_Night_Owl_Analysis.ipynb` in Jupyter and run all cells. SQL is written for DuckDB; install with `pip install duckdb` and run from this folder.

## Cleaning rules
1. Deduplicate on `order_id`, retaining the first occurrence.
2. Exclude test orders and retain delivered transactions for operating KPIs.
3. Convert timestamps ending in `Z` from UTC to IST (+05:30); treat naive timestamps as IST.
4. Normalize city aliases: Bombay→Mumbai, Bangalore/BLR→Bengaluru, Gurgaon→Gurugram, Hyd→Hyderabad.
5. Link refund rows (`-R`) to original orders and use them for net GMV/refund metrics.
6. Night = 00:00–03:59 IST. Since launch = 28 Sep 2026 00:00 IST.

## Unit economics
Net revenue = 22% × (GMV − discount) + delivery fee. Contribution subtracts rider cost, packaging, and night store fixed cost. Night fixed costs are applied to every night-enabled store-night from launch through the last date in the data, including zero-order store-nights. This avoids understating idle-capacity costs.

## Key decision
Night orders have negative contribution per order while day orders are positive. The recommendation is to avoid blanket night expansion and focus on store-night utilization, city-level cost controls and profitable, targeted experiments. See `CFO_memo.md` for the full interpretation.

## Important limitation
A substantial number of duplicated order IDs have conflicting field values. The analysis keeps the first observed row, as a transparent deterministic rule. If event timestamps or source-system precedence become available, deduplication should be revalidated.
