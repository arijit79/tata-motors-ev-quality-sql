-- Tata Motors EV Production Quality Analysis
-- Dialect: SQLite syntax shown, portable to MySQL with date functions adjusted.

-- 01_total_by_model
SELECT model, COUNT(*) AS records, ROUND(SUM(units_produced),2) AS total_value, ROUND(AVG(units_produced),2) AS avg_value FROM records GROUP BY model ORDER BY total_value DESC;

-- 02_flag_rate_by_model
SELECT model, ROUND(AVG(passed_first_inspection)*100,2) AS flag_rate_pct FROM records GROUP BY model ORDER BY flag_rate_pct DESC;

-- 03_total_by_plant_shift
SELECT plant_shift, COUNT(*) AS records, ROUND(SUM(units_produced),2) AS total_value FROM records GROUP BY plant_shift ORDER BY total_value DESC;

-- 04_monthly_trend
SELECT substr(date,1,7) AS month, COUNT(*) AS records, ROUND(SUM(units_produced),2) AS total_value, ROUND(AVG(passed_first_inspection)*100,2) AS flag_rate_pct FROM records GROUP BY month ORDER BY month;

-- 05_rank_model
SELECT model, ROUND(SUM(units_produced),2) AS total_value, RANK() OVER (ORDER BY SUM(units_produced) DESC) AS value_rank FROM records GROUP BY model;

-- 06_secondary_bands
SELECT CASE WHEN defects_per_batch < 7.1 THEN 'Low' WHEN defects_per_batch < 10.8 THEN 'Mid' ELSE 'High' END AS band, COUNT(*) AS records, ROUND(AVG(passed_first_inspection)*100,2) AS flag_rate_pct, ROUND(AVG(units_produced),2) AS avg_value FROM records GROUP BY band;

