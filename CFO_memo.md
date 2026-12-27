# Zippto Night Owl | Data-led operating decision
**Prepared by:** Akanksha Bhosale  
**Competition:** India AI Open, Round 2 | Data Analyst (Gen AI)  
**Analysis window:** 28 Sep 2026 to 2026-11-22 (IST)

## Executive decision
**Do not scale the midnight-to-4 AM offer in its current economics.** The night segment is generating demand, but the current contribution model loses **₹21.52 per delivered night order**, compared with **₹97.17 positive per day order**. Night orders are only 16.89% of post-launch delivered volume. Prioritize targeted city/store-hour fixes and controlled retention experiments before expanding.

## Scorecard
| Metric | Result |
|---|---:|
| Clean delivered orders, all 16 weeks | 316,981 |
| Post-launch delivered orders | 173,726 |
| Night orders / share | 29,343 / 16.89% |
| Night vs day AOV | ₹475.08 / ₹575.30 |
| Night vs day on-time | 80.31% / 66.58% |
| Night vs day contribution/order | ₹-21.52 / ₹97.17 |
| Night vs day refund rate | 2.72% / 1.81% |
| Night repeat rate | 85.72% |

## City ranking by net GMV since launch
| city_clean   |    orders |           gmv |    refunds |       net_gmv |
|:-------------|----------:|--------------:|-----------:|--------------:|
| Bengaluru    | 58,749.00 | 32,768,928.70 | 645,156.96 | 32,123,771.74 |
| Mumbai       | 53,326.00 | 29,750,190.00 | 586,162.51 | 29,164,027.49 |
| Gurugram     | 31,009.00 | 17,351,666.92 | 334,294.26 | 17,017,372.66 |
| Hyderabad    | 30,642.00 | 17,133,019.82 | 317,167.30 | 16,815,852.52 |

## Night unit economics by city
| city_clean   |   night_orders |   night_cm_per_order |
|:-------------|---------------:|---------------------:|
| Hyderabad    |       5,061.00 |               -52.14 |
| Gurugram     |       5,239.00 |               -50.65 |
| Mumbai       |       8,973.00 |                -9.41 |
| Bengaluru    |      10,070.00 |                -1.77 |

The most negative night contribution per order is **Hyderabad (₹-52.14)**. City/store-level cost concentration should be addressed before broad expansion.

## Experiment readout: free delivery vs control
| Group | Assigned users | Night orders | Night orders / assigned user |
|---|---:|---:|---:|
| Free delivery | 21,098 | 15,754 | 0.7467 |
| Control | 20,902 | 13,589 | 0.6501 |

Observed lift: **14.85%** in night orders per assigned user. Difference: 0.0966 orders/user; approximate 95% CI for the absolute difference [0.0670, 0.1262], Welch t-test p=1.661e-10. The interval and p-value are descriptive checks; interpretation depends on the assignment design, exposure compliance, and whether all users were analyzed as randomized. A positive demand lift does not establish profitability.

## CFO recommendation
1. **Pause blanket night expansion.** Current night contribution is materially negative after fixed store-night costs.
2. **Run a store-hour profitability intervention.** Close or consolidate low-density store-nights, renegotiate night staffing, and test a minimum basket or night delivery fee.
3. **Focus on Gurugram and Hyderabad first** for night cost diagnostics because they have the most negative city-level night contribution/order.
4. **Protect service quality.** Night on-time performance is 80.31% versus 66.58% by day, but the higher night AOV shortfall (₹100.22) and higher refund rate (0.91 percentage-point gap) constrain economics.
5. **Keep the free-delivery experiment gated.** It increased night orders/user by 14.85% in the observed sample, but should only continue in cohorts/stores where incremental contribution after subsidy is positive.

## Data quality audit
- Raw rows: 340,249; duplicate `order_id` rows removed: 3,702.
- Duplicate-ID groups with conflicting field values: 2,569; first occurrence retained for deterministic deduplication. This is a material limitation and should be checked against source-system event timestamps if available.
- Raw timestamp strings explicitly marked UTC (`Z`): 102,224; converted to IST (+05:30). Naive timestamps treated as IST, consistent with the brief.
- City spellings normalized into Bengaluru, Mumbai, Gurugram and Hyderabad.
- Test orders excluded; only delivered orders used for operational KPIs. Refund rows were linked to original order IDs and subtracted from GMV for refund/net GMV metrics.

## Cost assumptions
Net revenue = 22% × (GMV − discount) + delivery fee. Packaging = ₹7.00/order. Rider cost varies by hour. Night store fixed cost = ₹2,300 per enabled store-night. Model includes 896 enabled store-nights (16 enabled stores × 56 dates), including zero-order store-nights, for total fixed cost ₹2,060,800. This treatment intentionally spreads idle capacity cost across the night segment.

## Caveats
- Duplicate IDs are not always byte-for-byte identical; keeping first occurrence may affect a small number of metrics. Validate against event sequencing if a source-of-truth timestamp is available.
- The data ends 2026-11-22, so the analysis window is shorter than a full 16-week launch period for post-launch metrics.
- Experiment lift is an order-frequency metric, not incremental profit or conversion; no causal claim should be made without confirming randomization, exposure, and pre-specified analysis.
- Fixed store cost allocation is an operating-model assumption; confirm whether the brief expects all enabled stores to incur cost every night even when closed.
