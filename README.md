# Tata Motors EV Production Quality Analysis

## Overview

This is a learning portfolio project by Arijit Majumder, MBA Data Analytics graduate and fresher Data Analyst.
Industry: Manufacturing. Primary tool: MySQL SQL. Dashboard font: Arial style grotesque sans.

Business question: Which model and shift combination needs quality attention first?

## Data honesty note

The dataset is clearly labelled realistic synthetic data generated for learning.
It is not internal company data and it does not claim any real company performance.
Every insight below was computed from the included cleaned CSV with 3,480 records.

## Dashboard

![Dashboard](dashboard.png)

The dashboard uses a company inspired colour theme, KPI cards, a category bar chart,
a monthly trend, an outcome rate chart and a scatter view. It is not a plain white template.

## Key insights

| Metric | Value | Business meaning |
|---|---|---|
| Records analysed | 3,480 | Enough rows to compare categories and months with stable averages |
| Total units produced | 7.73 lakh units | Overall scale of the analysed activity |
| Average units produced | 222.1 units | Typical value before skew is considered |
| Median units produced | 215.1 units | Midpoint record, useful beside the mean |
| Average defects per batch | 9.0 | Operating level of the secondary driver |
| Passed First Inspection rate | 90.8% | Share of records reaching the tracked outcome |
| Top category | Curvv EV | Largest contributor at 29.0% of total value |
| Top segment | Afternoon | Largest segment at 33.7% of total value |
| Peak month | January 2025 | Highest monthly total at 70,373 units |
| Correlation, value with secondary metric | 0.33 | Direction and strength of association, not causation |
| Average rating | 4.10 out of 5 | Experience quality signal in the synthetic records |

## Category summary

| Model | Records | Total value | Outcome rate |
|---|---|---|---|
| Curvv EV | 787 | 2.24 lakh units | 96.3% |
| Nexon EV | 1,152 | 1.97 lakh units | 88.7% |
| Tiago EV | 761 | 1.88 lakh units | 89.6% |
| Punch EV | 780 | 1.64 lakh units | 89.5% |

## Segment summary

| Plant Shift | Records | Total value | Outcome rate |
|---|---|---|---|
| Afternoon | 1,177 | 2.61 lakh units | 91.7% |
| Night | 1,162 | 2.59 lakh units | 90.0% |
| Morning | 1,141 | 2.53 lakh units | 90.7% |

## Process, step by step

1. Framed the business question before touching the data, so every chart answers a decision.
2. Generated clearly labelled synthetic records with a fixed random seed for reproducibility.
3. Checked missing values, duplicates, date range and numeric ranges after generation.
4. Standardised category and segment labels so grouping does not split the same label twice.
5. Created the cleaned CSV with one row per record and typed columns for units_produced, defects_per_batch and passed_first_inspection.
6. Aggregated by model to compare volume, total value, average value and outcome rate together.
7. Aggregated by plant_shift to see whether segment mix explains category differences.
8. Built a monthly trend to separate steady movement from one month spikes.
9. Compared mean with median to spot skew from large records.
10. Measured correlation between units_produced and defects_per_batch and treated it as association, not proof of cause.
11. Ranked categories and segments so recommendations start where impact is largest.
12. Designed the dashboard with KPI cards first, then category, trend, outcome and scatter views.
13. Used Arial style grotesque sans on the dashboard so this project has its own visual identity.
14. Wrote findings only from numbers computed in the included data file.
15. Added limitations and a short interview explanation so the work can be defended honestly.

## Findings and recommendations

### Finding 1: Curvv EV leads on total value

It contributes 2.24 lakh units, which is 29.0% of the total across 3,480 records.

Recommendation: Protect the drivers behind this category first, because small percentage gains here move the overall number most.

### Finding 2: Curvv EV has the strongest outcome rate

Its passed first inspection rate is 96.3%, against 88.7% for Nexon EV.

Recommendation: Study what differs in process, mix and timing before copying the playbook to weaker categories.

### Finding 3: Afternoon is the largest segment

It accounts for 33.7% of total value.

Recommendation: Segment level targets should reflect this weight instead of treating every segment as equal.

### Finding 4: Peak month was January 2025

Monthly value reached 70,373 units in that month.

Recommendation: Check whether seasonality, campaigns or supply explain the peak before forecasting it forward.

### Finding 5: Average value sits above the median

Mean is 222.1 units and median is 215.1 units, so larger records pull the average up.

Recommendation: Report median beside mean in reviews so a few large records do not hide the typical experience.

### Finding 6: Secondary metric moves with value, correlation 0.33

Average defects per batch is 9.0 across the dataset.

Recommendation: Treat this as association only. Test changes on a small cohort before claiming cause and effect.

### Finding 7: Overall outcome rate is 90.8%

Average rating is 4.10 out of 5 in the synthetic records.

Recommendation: Set the next improvement target from the best category rate, then track weekly with the same definition.

## Files

| File | Purpose |
|---|---|
| README.md | Project file described in the run section |
| dashboard.png | Project file described in the run section |
| data/tata_motors_ev_quality_sql_cleaned.csv | Project file described in the run section |
| linkedin_draft.md | Project file described in the run section |
| sql_queries.sql | Project file described in the run section |
| analysis.db | Project file described in the run section |
| results/ | Project file described in the run section |

## How to run or recreate

1. Open the cleaned CSV in the data folder and confirm the column names.
2. Recreate the KPI cards from the key insights table definitions.
3. Build the category bar chart, monthly trend, outcome rate chart and scatter view in that order.
4. Apply the colour theme and the Arial style grotesque sans font family used on dashboard.png.
5. For SQL files, load the CSV into a table named records and run queries in order.
6. For Excel files, start on the Summary sheet, then inspect Data and Formulas Used.
7. For the Docker project, run docker compose up from the project folder, then open localhost port 8501.
8. Containers were not claimed as run during creation. The compose file is provided for local verification.

## Skills demonstrated

1. Business question framing for manufacturing analytics.
2. Data cleaning and typed CSV preparation.
3. Aggregation by category, segment and month.
4. KPI definition with mean, median, share and outcome rate.
5. Correlation reading with honest causation limits.
6. Dashboard storytelling with colour, hierarchy and a distinct font.
7. Tool specific work in MySQL SQL.
8. Recommendation writing tied to computed evidence.

## What I learned

1. Averages need medians beside them when large records skew the mean.
2. Category rank changes when volume, value and outcome rate are read together.
3. Monthly peaks need a seasonality check before they become forecasts.
4. A dashboard reads faster when KPI cards answer scale before charts explain mix.
5. Honest synthetic data labelling keeps a learning portfolio credible in interviews.

## Limitations

1. Synthetic data cannot prove real customer or company behaviour.
2. No cost, margin or competitor data is included, so profit conclusions are out of scope.
3. Correlation in this file does not establish cause and effect.
4. Category effects were built into generation, so real data may rank categories differently.
5. The next version should use a public dataset with a cited source and refresh the findings.

## Sixty second interview explanation

I built this manufacturing project to answer one question: Which model and shift combination needs quality attention first?
I prepared 3,480 clearly labelled synthetic records, cleaned them into one typed table,
then compared category, segment and monthly views. The headline result is that
Curvv EV contributes 29.0% of total value, while
Curvv EV reaches a 96.3% outcome rate.
I used MySQL SQL for the analysis layer and designed the dashboard in Arial style grotesque sans
so the story is readable in under a minute. My recommendation is to protect the
leading category, learn from the best outcome rate, and test changes on a small
cohort before scaling, because correlation here is not proof of causation.

## Author

Arijit Majumder, fresher Data Analyst. Strongest tools: Power BI, Advanced Excel and SQL.
