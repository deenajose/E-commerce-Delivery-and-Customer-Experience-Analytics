from pathlib import Path
import joblib
import pandas as pd
import streamlit as st

model_path=Path(__file__).parent / "models" / "model.joblib"
saved = joblib.load("models/model.joblib")
model, options = saved["model"], saved["options"]

st.title("Order Review Risk Checker")
st.caption("Demo trained on historical Olist data. Values are on the day of carrier handover.")

row = {
    "approval_days": st.number_input("Days from purchase to approval", 0.0, 30.0, 0.5),
    "handover_days": st.number_input("Days from purchase to carrier", 0.0, 60.0, 3.0),
    "days_left": st.number_input("Days left until estimated delivery", -30.0, 90.0, 20.0),
    "item_count": st.number_input("Items", 1, 30, 1),
    "seller_count": st.number_input("Sellers", 1, 10, 1),
    "total_price": st.number_input("Total price (BRL)", 0.0, 15000.0, 100.0),
    "total_freight": st.number_input("Freight (BRL)", 0.0, 2000.0, 20.0),
    "payment_value": st.number_input("Payment value (BRL)", 0.0, 17000.0, 120.0),
    "max_installments": st.number_input("Installments", 0, 24, 1),
}
for name in ["customer_state", "seller_state", "category"]:
    row[name] = st.selectbox(name.replace("_", " ").title(), options[name])

if st.button("Check risk"):
    risk = model.predict_proba(pd.DataFrame([row]))[0, 1]
    st.metric("Chance of a bad review", f"{risk:.0%}")
