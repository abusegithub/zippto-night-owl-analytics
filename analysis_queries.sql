-- Zippto Night Owl | DuckDB SQL companion
-- Load CSVs as views before running this file.
CREATE OR REPLACE VIEW orders_raw AS SELECT * FROM read_csv_auto('orders.csv', all_varchar=false);
CREATE OR REPLACE VIEW customers AS SELECT * FROM read_csv_auto('customers.csv');
CREATE OR REPLACE VIEW stores AS SELECT * FROM read_csv_auto('stores.csv');
CREATE OR REPLACE VIEW stores_norm AS SELECT *, CASE lower(trim(city)) WHEN 'bombay' THEN 'Mumbai' WHEN 'mumbai' THEN 'Mumbai' WHEN 'bangalore' THEN 'Bengaluru' WHEN 'blr' THEN 'Bengaluru' WHEN 'bengaluru' THEN 'Bengaluru' WHEN 'gurgaon' THEN 'Gurugram' WHEN 'gurugram' THEN 'Gurugram' WHEN 'hyd' THEN 'Hyderabad' WHEN 'hyderabad' THEN 'Hyderabad' END AS city_clean FROM stores;
CREATE OR REPLACE VIEW experiment_assignment AS SELECT * FROM read_csv_auto('experiment_assignment.csv');
CREATE OR REPLACE VIEW cost_rider_by_hour AS SELECT * FROM read_csv_auto('cost_rider_by_hour.csv');

-- Normalize timestamps: Z = UTC, naive timestamps = IST.
CREATE OR REPLACE VIEW orders_dedup AS
WITH ranked AS (SELECT *, row_number() OVER (PARTITION BY order_id ORDER BY created_at) AS rn FROM orders_raw)
SELECT * EXCLUDE (rn),
       CASE WHEN ends_with(CAST(created_at AS VARCHAR), 'Z') THEN (try_cast(replace(CAST(created_at AS VARCHAR),'Z','') AS TIMESTAMP) + INTERVAL '5 hours 30 minutes')
            ELSE try_cast(CAST(created_at AS VARCHAR) AS TIMESTAMP) END AS created_ist,
       CASE lower(trim(city)) WHEN 'bombay' THEN 'Mumbai' WHEN 'mumbai' THEN 'Mumbai'
            WHEN 'bangalore' THEN 'Bengaluru' WHEN 'blr' THEN 'Bengaluru' WHEN 'bengaluru' THEN 'Bengaluru'
            WHEN 'gurgaon' THEN 'Gurugram' WHEN 'gurugram' THEN 'Gurugram' WHEN 'hyd' THEN 'Hyderabad' WHEN 'hyderabad' THEN 'Hyderabad' END AS city_clean
FROM ranked WHERE rn=1;

CREATE OR REPLACE VIEW delivered AS
SELECT *, hour(created_ist) AS order_hour, hour(created_ist) BETWEEN 0 AND 3 AS is_night
FROM orders_dedup WHERE status='DELIVERED' AND NOT is_test;

CREATE OR REPLACE VIEW refund_by_order AS
SELECT regexp_replace(order_id, '-R$', '') AS base_order_id, sum(abs(gmv)) AS refund_gmv
FROM orders_dedup WHERE status='REFUNDED' AND NOT is_test GROUP BY 1;

CREATE OR REPLACE VIEW launch_orders AS
SELECT d.*, coalesce(r.refund_gmv,0) AS refund_gmv, d.gmv-coalesce(r.refund_gmv,0) AS net_gmv,
       0.22*(d.gmv-d.discount)+d.delivery_fee AS net_revenue,
       CASE WHEN hour(d.created_ist) BETWEEN 0 AND 3 THEN 58.0
            WHEN hour(d.created_ist) IN (4,5,22,23) THEN 42.0 ELSE 34.0 END AS rider_cost
FROM delivered d LEFT JOIN refund_by_order r ON d.order_id=r.base_order_id
WHERE d.created_ist >= TIMESTAMP '2026-09-28 00:00:00';

-- Q1 clean delivered orders, all weeks
SELECT count(*) AS clean_delivered_orders FROM delivered;
-- Q2 net GMV by city since launch
SELECT city_clean, sum(net_gmv) AS net_gmv FROM launch_orders GROUP BY 1 ORDER BY 2 DESC;
-- Q3 night share
SELECT 100.0*count(*) FILTER (WHERE is_night)/count(*) AS night_share_pct FROM launch_orders;
-- Q4 AOV
SELECT is_night, avg(gmv) AS avg_gmv FROM launch_orders GROUP BY 1;
-- Q5 on-time
SELECT is_night, 100.0*avg(CASE WHEN delivered_minutes<=promised_minutes THEN 1 ELSE 0 END) AS on_time_pct FROM launch_orders GROUP BY 1;
-- Q8 repeat rate
WITH c AS (SELECT customer_id,count(*) n FROM launch_orders WHERE is_night GROUP BY 1)
SELECT 100.0*count(*) FILTER (WHERE n>=2)/count(*) AS night_repeat_rate_pct FROM c;
-- Q9 refund rate
SELECT is_night,100.0*sum(refund_gmv)/sum(gmv) AS refund_rate_pct FROM launch_orders GROUP BY 1;
-- Q10 duplicate raw rows
SELECT count(*)-count(DISTINCT order_id) AS duplicate_order_rows_removed FROM orders_raw;
-- Q11 raw UTC rows
SELECT count(*) FILTER (WHERE ends_with(created_at,'Z')) AS raw_utc_rows FROM orders_raw;
-- Q12 experiment. Includes zero-order assigned users.
WITH n AS (SELECT customer_id,count(*) night_orders FROM launch_orders WHERE is_night GROUP BY 1),
u AS (SELECT a.customer_id,a.experiment_group,coalesce(n.night_orders,0) night_orders FROM experiment_assignment a LEFT JOIN n USING(customer_id))
SELECT experiment_group,count(*) assigned_users,sum(night_orders) night_orders,avg(night_orders) night_orders_per_user FROM u GROUP BY 1;

-- Q6 contribution margin per order. Includes all enabled store-nights, even with zero orders.
WITH date_span AS (SELECT COUNT(*) AS n_days FROM generate_series(DATE '2026-09-28', DATE '2026-11-22', INTERVAL 1 DAY)),
night_cost AS (SELECT SUM(net_revenue-rider_cost-7.0) AS variable_contribution, COUNT(*) AS n_orders FROM launch_orders WHERE is_night),
fixed_cost AS (SELECT COUNT(*)*date_span.n_days*2300.0 AS amount FROM stores CROSS JOIN date_span WHERE night_enabled)
SELECT (variable_contribution-amount)/n_orders AS night_cm_per_order FROM night_cost, fixed_cost;
SELECT AVG(net_revenue-rider_cost-7.0) AS day_cm_per_order FROM launch_orders WHERE NOT is_night;

-- Q7 city with the lowest night contribution per order, including idle store-night cost.
WITH date_span AS (SELECT COUNT(*) AS n_days FROM generate_series(DATE '2026-09-28', DATE '2026-11-22', INTERVAL 1 DAY)),
city_variable AS (SELECT city_clean,SUM(net_revenue-rider_cost-7.0) AS variable_contribution,COUNT(*) AS n_orders FROM launch_orders WHERE is_night GROUP BY 1),
city_fixed AS (SELECT city_clean,COUNT(*)*date_span.n_days*2300.0 AS fixed_cost FROM stores_norm CROSS JOIN date_span WHERE night_enabled GROUP BY 1)
SELECT v.city_clean,(v.variable_contribution-COALESCE(f.fixed_cost,0))/v.n_orders AS cm_per_night_order
FROM city_variable v LEFT JOIN city_fixed f USING(city_clean) ORDER BY 2 ASC;
