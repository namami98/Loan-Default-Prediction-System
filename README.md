# AI Loan Default Prediction System

A Machine Learning based Loan Default Prediction System that predicts whether a borrower is likely to default on a loan using a Balanced Logistic Regression model.
The project combines Machine Learning, SQL, Power BI, and Streamlit to provide an end-to-end analytics solution for credit risk assessment.

## Project Overview

Financial institutions receive thousands of loan applications every day. Approving loans for high-risk borrowers can result in significant financial losses.
This project predicts the probability of loan default using borrower information such as:

- Loan Amount
- Loan Term
- Loan Grade
- Interest Rate
- Annual Income
- Debt-to-Income Ratio

The trained machine learning model is deployed using Streamlit, while Power BI dashboards and SQL analysis provide business insights into borrower behavior and loan risk.

## Business Problem

Banks and financial institutions need an efficient way to identify borrowers who are likely to default before approving a loan.

The objective of this project is to:
- Predict loan default risk.
- Identify important risk factors.
- Analyze borrower characteristics.
- Support data-driven lending decisions.
- Reduce financial risk.

---

# Dataset Information

The project uses a loan dataset containing borrower information and loan characteristics. The dataset was preprocessed and cleaned before being used for Machine Learning, SQL analysis, and Power BI visualization.

### Key Features
- Loan Amount
- Loan Term
- Interest Rate
- Annual Income
- Debt-to-Income Ratio (DTI)
- Loan Grade
- Loan Sub-grade
- Employment Length
- Home Ownership
- Loan Purpose
- Loan Status (Target Variable)

**Target Variable**

- **0** → Fully Paid (Safe Borrower)
- **1** → Charged Off (High Risk Borrower)


# Technologies Used
| Technology | Purpose |
| Python | Data Cleaning & Machine Learning |
| Pandas | Data Manipulation |
| NumPy | Numerical Computations |
| Scikit-learn | Model Training & Evaluation |
| SQL (MySQL) | Business Queries & Risk Analysis |
| Power BI | Interactive Dashboard & Business Insights |
| Streamlit | Web Application Deployment |
| SQLite | Prediction History Storage |
| Joblib | Saving & Loading ML Models |
| Matplotlib | Model Evaluation Visualizations |


# Data Cleaning & Preprocessing

The dataset underwent several preprocessing steps before model training.

### Data Cleaning

- Removed unnecessary columns.
- Handled missing values.
- Converted categorical variables into numerical format.
- Verified data types.
- Removed duplicate records where necessary.

### Feature Engineering

- Encoded categorical variables using One-Hot Encoding.
- Standardized numerical features using StandardScaler.
- Created feature matrix and target variable.
- Split the dataset into training and testing sets.


# Exploratory Data Analysis (EDA)
Exploratory Data Analysis was performed to understand borrower behavior and identify factors influencing loan default.

Key analyses included:

- Default Rate by Loan Grade
- Default Rate by Loan Purpose
- Income Group Analysis
- Interest Rate Analysis
- Home Ownership Analysis
- Debt-to-Income Ratio Analysis
- Employment Length Analysis

These analyses provided valuable business insights and guided feature selection for the Machine Learning model.


#  Machine Learning Model

A **Balanced Logistic Regression** model was developed to predict whether a borrower is likely to default on a loan.

## Why Logistic Regression?

Logistic Regression was selected because it is:

- Simple and interpretable.
- Well-suited for binary classification problems.
- Efficient for large datasets.
- Capable of providing probability scores for each prediction.


## Handling Class Imbalance

The original dataset was imbalanced, with significantly more **Fully Paid** loans than **Charged Off** loans.

Training the model on the original dataset resulted in:

- High Accuracy
- Very Low Recall for defaulted loans

To improve the model's ability to identify risky borrowers, a **Balanced Logistic Regression** approach was used by assigning balanced class weights during model training.

This improved the model's capability to detect high-risk borrowers while maintaining acceptable overall performance.


#  Model Performance

| Metric | Value |
|--------|-------|
| Accuracy | **63%** |
| Precision | **32%** |
| Recall | **68%** |
| ROC-AUC Score | **0.70** |

### Model Evaluation

The balanced model successfully improved the detection of high-risk borrowers.
Although the overall accuracy decreased compared to the baseline model, the significant improvement in **Recall** makes the model more suitable for real-world credit risk assessment, where identifying risky borrowers is more important than maximizing overall accuracy.

# Model Evaluation Visualizations

The model was evaluated using:

- Confusion Matrix
- ROC Curve
- Classification Report
- Feature Importance Analysis

These evaluation techniques helped assess the predictive performance of the model and understand the key factors contributing to loan default.

# Top Default Risk Drivers

Feature importance analysis identified the following factors as the strongest contributors to loan default:

- Loan Grade
- Loan Sub-grade
- Interest Rate
- Debt-to-Income Ratio
- Loan Amount
- Annual Income

These insights help financial institutions better understand borrower risk profiles and support informed lending decisions.

---

# 🗄️ SQL Analysis

SQL was used to perform business-oriented analysis on the loan dataset and identify borrower risk patterns.

### Key SQL Analyses

- Grade-wise Default Rate
- Sub-grade-wise Default Rate
- Loan Purpose Analysis
- Home Ownership Analysis
- Employment Length Analysis
- Annual Income Analysis
- Interest Rate Analysis
- Debt-to-Income Ratio Analysis
- Average Loan Amount by Grade
- Identification of High-Risk Borrower Segments

These analyses helped understand borrower characteristics and supported data-driven business decisions.


# Power BI Dashboard

An interactive Power BI dashboard was developed to visualize borrower behavior, loan performance, and machine learning insights.

### Dashboard Pages

### 📍 Page 1 – Loan Default Prediction & Risk Segmentation

- Loan portfolio overview
- Default rate analysis
- Grade-wise borrower distribution
- Risk segmentation
- Key Performance Indicators (KPIs)

### 📍 Page 2 – Borrower Risk Analysis

- Income Group vs Default Rate
- Loan Purpose Analysis
- Credit Grade Risk Matrix
- Borrower segmentation
- Interactive filters and slicers

### 📍 Page 3 – AI Loan Default Prediction

- Machine Learning KPIs
- ROC Curve
- Confusion Matrix
- Top Default Risk Drivers
- Model Insights

The dashboard enables business users to analyze borrower risk and understand the factors influencing loan defaults.

# Streamlit Web Application
A Streamlit web application was developed to provide real-time loan default predictions.

### Features

- User-friendly interface
- Loan default prediction
- Probability score generation
- SQLite database integration
- Prediction history tracking
- Machine Learning model deployment

The application allows users to enter borrower information and instantly receive the predicted loan default risk.


#  Project Structure

```text
Loan-Default-Prediction-System
│
├── Data
├── Database
├── Images
├── Model
├── Notebook
├── PowerBI
├── SQL
│
├── app.py
├── README.md
├── requirements.txt
└── .gitignore
```


# Installation & Usage

## Clone the Repository

```bash
git clone https://github.com/your-username/Loan-Default-Prediction-System.git
```

## Install Required Libraries

```bash
pip install -r requirements.txt
```

## Run the Streamlit Application

```bash
streamlit run app.py
```

# Results
- Successfully developed a Balanced Logistic Regression model for loan default prediction.
- Achieved **63% Accuracy**, **68% Recall**, and **ROC-AUC Score of 0.70**.
- Built an interactive Power BI dashboard for business analysis.
- Developed a Streamlit web application for real-time predictions.
- Stored prediction history using SQLite.
- Generated actionable insights using SQL analysis and Machine Learning.

# Future Improvements
- Implement advanced Machine Learning models such as XGBoost and Random Forest.
- Deploy the application on Streamlit Community Cloud.
- Integrate live loan application data.
- Improve model performance through hyperparameter tuning.
- Develop REST APIs for enterprise integration.


# Author
**Namami Verma**
Aspiring Data Analyst | Machine Learning Enthusiast | Power BI | SQL | Python

If you found this project useful, feel free to ⭐ the repository
