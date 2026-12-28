# Retail Demand Forecasting and Anomaly Alerts

**Author:** NITU KUMARI | [LinkedIn](https://www.linkedin.com/in/nitu-kumari-303046395)

## Problem
Store managers need to know the expected demand and be alerted when sales move unusually.

## Data
Kaggle: [Store Sales - Time Series Forecasting](https://www.kaggle.com/competitions/store-sales-time-series-forecasting) (Favorita, Ecuador), 1 Jan 2013 to 15 Aug 2017.

The data is not included in this repository. Download it from Kaggle into a `data/` folder.

## Tools
PostgreSQL (pgAdmin), Python (pandas, matplotlib, SQLAlchemy), Excel, Power BI

## Approach
1. Data quality checks and cleaning in SQL (3,000,888 rows to 2,444,680)
2. Trend, weekly seasonality and promotion analysis
3. One-week-ahead forecast for 5 top stores and 3 categories
4. Alerts when actual sales differ from the forecast by more than 30%
5. Holiday, transaction and promotion checks for each alert
6. Power BI dashboard

## Key Insights
- Average sales per store-day rose about 80% from 2013 to 2016.
- Sunday is the strongest weekday, about 60% above Thursday.
- GROCERY I sales were about 147% higher on promoted days (2016 onwards).

## Results (last 28 days)
| Method | WAPE | Bias |
|---|---|---|
| Last week (baseline) | 12.4% | +3.4% |
| 4-week weekday average | 10.6% | +5.2% |

- 9 alerts: 6 drops and 3 spikes
- Drops (12-13 Aug) coincided with fewer customers and fewer promoted items
- Spikes (1 Aug) had more customers despite fewer promoted items; payday timing is an untested hypothesis

## Recommendations
- Review the promotion calendar for weekends such as 12-13 Aug.
- Test a payday flag in the forecast.

## Limitations
- Simple averaging method; holidays and promotions are not forecast inputs.
- The method was chosen and evaluated on the same 28 days.
- The 30% alert threshold is an assumption.
- Alert reasons are associations, not proven causes.

## Project Structure
```
sql/        table creation, data checks, cleaning view
notebooks/  01_eda.ipynb (analysis, forecast, alerts)
excel/      anomaly_alerts.xlsx
powerbi/    retail_demand_dashboard.pbix, dashboard.png
```

## Dashboard
![Dashboard](powerbi/dashboard.png)
