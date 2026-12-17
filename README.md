# E-commerce Delivery and Review Analytics

**Which orders are likely to get a bad review, and what can the business do before it happens?**

<<<<<<< HEAD
## Data

=======

## Data
>>>>>>> fde7079a21fb62aca3229f94c7c7d2e6c05b968e
Public Brazilian E-Commerce dataset by Olist (Kaggle). About 96,000 delivered orders.
A bad review means 1 or 2 stars. Late means delivered after the estimated date.

## Approach
<<<<<<< HEAD

=======
>>>>>>> fde7079a21fb62aca3229f94c7c7d2e6c05b968e
1. **SQL (PostgreSQL):** loaded 8 tables and built one row per delivered order.
2. **Python:** explored the data and ran a chi-square test.
3. **Model:** used only information known at carrier handover, split by time.
4. **Power BI:** 3-page dashboard (overview, problem areas, priority list).

## Key findings
<<<<<<< HEAD

- Bad review rate: **% for late orders vs **% for on-time orders.
- Highest-risk states and categories (500+ orders): \_\_
- Best model: ** (PR-AUC **, ROC-AUC \_\_).
- The riskiest 10% of test orders contained \_\_% of bad reviews.

## Dashboard

![Overview](images/overview.png)
![Problem areas](images/problem_areas.png)
![Priority list](images/priority_list.png)

## Recommendation

Send proactive delivery updates for high-risk orders, and test it first.

- **A/B test:** half of high-risk orders get the message, half do not.
- **Main metric:** bad review rate.
- **Sample size:** \_\_ orders per group, to detect a 3-point drop (80% power, 5% significance).

## Limitations

=======
- Bad review rate: __% for late orders vs __% for on-time orders.
- Highest-risk states and categories (500+ orders): __
- Best model: __ (PR-AUC __, ROC-AUC __).
- The riskiest 10% of test orders contained __% of bad reviews.

## Dashboard
![Overview](images/overview.png)
![Problem areas](images/problem areas.png)
![Priority list](images/priority list.png)

## Recommendation
Send proactive delivery updates for high-risk orders, and test it first.
- **A/B test:** half of high-risk orders get the message, half do not.
- **Main metric:** bad review rate.
- **Sample size:** __ orders per group, to detect a 3-point drop (80% power, 5% significance).

## Limitations
>>>>>>> fde7079a21fb62aca3229f94c7c7d2e6c05b968e
- Historical data, so current behaviour may differ.
- Late delivery is linked to bad reviews; this does not prove it is the only cause.
- The message has not been tested, so its effect is unknown.

## How to run
<<<<<<< HEAD

=======
>>>>>>> fde7079a21fb62aca3229f94c7c7d2e6c05b968e
1. Create a PostgreSQL database named `olist`.
2. Run `sql/01_create_tables.sql`, import the CSVs, then run `sql/02_build_order_table.sql`.
3. Run the notebooks in order.
4. `pip install -r requirements.txt`, then `streamlit run app.py`.
