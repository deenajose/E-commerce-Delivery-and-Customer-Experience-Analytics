# E-commerce Delivery and Review Analytics

**Which orders are likely to get a bad review, and what can the business do before it happens?**

## Data

Public Brazilian E-Commerce dataset by Olist (Kaggle). About 96,000 delivered orders.
A bad review means 1 or 2 stars. Late means delivered after the estimated date.

## Approach

1. **SQL (PostgreSQL):** loaded 8 tables and built one row per delivered order.
2. **Python:** explored the data and ran a chi-square test.
3. **Model:** used only information known at carrier handover, split by time.
4. **Power BI:** 3-page dashboard (overview, problem areas, priority list).

## Key findings

- Bad review rate: **46.88%** for late orders vs. **8.36%** for on-time orders.
- Highest-risk states and categories (50+ orders): **Alagoas** (20.1% predicted risk) and **'office_furniture '** (26.8% predicted risk).
- Best model: **XGBoost** (Test PR-AUC: **0.238**, ROC-AUC: **0.648**).
- The riskiest 10% of test orders had a **26.8% bad review rate** (vs. 9.7% overall) and captured **27.7% of all bad reviews**.


## Dashboard

![Overview](images/overview.png)
![Problem areas](images/problem_areas.png)
![Priority list](images/priority_list.png)

## Recommendation

Send proactive delivery updates for high-risk orders, and test it first.

- **A/B test:** half of high-risk orders get the message, half do not.
- **Main metric:** bad review rate.
- **Sample size:** 3294 orders per group, to detect a 3-point drop (80% power, 5% significance).

## Limitations

- Historical data, so current behaviour may differ.
- Late delivery is linked to bad reviews; this does not prove it is the only cause.
- The message has not been tested, so its effect is unknown.

## How to run

1. Create a PostgreSQL database named `olist`.
2. Run `sql/01_create_tables.sql`, import the CSVs, then run `sql/02_build_order_table.sql`.
3. Run the notebooks in order.
4. `pip install -r requirements.txt`, then `streamlit run app.py`.
