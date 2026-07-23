import streamlit as st
import pandas as pd
import joblib
import sqlite3
# ==========================
# Load Model Files
# ==========================



model = joblib.load('Model/loan_default_model.pkl')
scaler = joblib.load('Model/scaler.pkl')
model_columns = joblib.load('Model/model_columns.pkl')
# Database Connection
conn = sqlite3.connect('Database/loan_risk.db')
cursor = conn.cursor()

cursor.execute('''
CREATE TABLE IF NOT EXISTS borrower_predictions(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    loan_amount REAL,
    term INTEGER,
    grade TEXT,
    interest_rate REAL,
    annual_income REAL,
    debt_to_income REAL,
    probability REAL,
    prediction TEXT
)
''')

conn.commit()
# ==========================
# App Title
# ==========================

st.title("AI Loan Default Prediction System")
st.write("Predict whether a borrower is likely to default using a Balanced Logistic Regression model.")

# ==========================
# User Inputs
# ==========================

loan_amount = st.number_input(
    "Loan Amount",
    min_value=1000,
    max_value=1000000,
    value=10000,
    step=1000
)

term = st.selectbox(
    "Loan Term (Months)",
    [36, 60]
)

grade = st.selectbox(
    "Loan Grade",
    ['A', 'B', 'C', 'D', 'E', 'F', 'G']
)

interest_rate = st.number_input(
    "Interest Rate (%)",
    min_value=1.0,
    max_value=40.0,
    value=12.50,
    step=0.10,
    format="%.2f"
)

annual_income = st.number_input(
    "Annual Income",
    min_value=10000,
    max_value=10000000,
    value=50000,
    step=5000
)

debt_to_income = st.number_input(
    "Debt-to-Income Ratio",
    min_value=0.0,
    max_value=100.0,
    value=20.0,
    step=0.5,
    format="%.2f"
)

# ==========================
# Prediction
# ==========================

if st.button("Predict Risk"):

    # Create blank dataframe
    sample_data = pd.DataFrame(columns=model_columns)

    # Fill all columns with 0
    sample_data.loc[0] = 0

    # Numerical values
    sample_data['loan_amount'] = loan_amount
    sample_data['term'] = term
    sample_data['interest_rate'] = interest_rate
    sample_data['annual_income'] = annual_income
    sample_data['debt_to_income'] = debt_to_income

    # Grade Encoding
    grade_column = f'grade_{grade}'

    if grade_column in sample_data.columns:
        sample_data[grade_column] = 1

    # Scale Data
    sample_scaled = scaler.transform(sample_data)

    # Prediction
    prediction = model.predict(sample_scaled)

    # Probability
    probability = model.predict_proba(sample_scaled)[0][1]

    # Show Results
    st.write("Prediction Value:", prediction[0])

    st.metric(
        "Default Probability",
        f"{probability*100:.2f}%"
    )

    # Risk Classification
    if prediction[0] == 1:

        prediction_text = "High Risk"

        st.error("⚠️ High Risk Borrower")

    else:

        prediction_text = "Safe"

        st.success("✅ Safe Borrower")

    # Save to SQL Database
    cursor.execute(
        '''
        INSERT INTO borrower_predictions(
            loan_amount,
            term,
            grade,
            interest_rate,
            annual_income,
            debt_to_income,
            probability,
            prediction
        )
        VALUES (?, ?, ?, ?, ?, ?, ?, ?)
        ''',
        (
            loan_amount,
            term,
            grade,
            interest_rate,
            annual_income,
            debt_to_income,
            float(probability),
            prediction_text
        )
    )

    conn.commit()

    st.success("Prediction saved to database successfully!")

st.subheader("Prediction History")

data = pd.read_sql_query(
    "SELECT * FROM borrower_predictions",
    conn
)

st.dataframe(data)
