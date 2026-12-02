# End-to-End E-Commerce Data Analytics & Profit Prediction

An end-to-end portfolio project combining relational database analysis, Python data preparation, exploratory data analysis (EDA), statistical hypothesis testing, machine learning and business intelligence reporting.

## Project objectives

- Analyse sales, profitability, customer behaviour and order performance.
- Identify trends across time, product categories, regions and payment methods.
- Compare average order value (AOV) for discounted and non-discounted delivered orders.
- Build a regression model to estimate order-line profit.
- Present business KPIs through an interactive Power BI dashboard.

## Technologies

MySQL · SQL · Python · Pandas · NumPy · Matplotlib · Seaborn · SciPy · Scikit-learn · Jupyter Notebook · Power BI

## Dataset

The project uses five related tables: Customer, Products, Orders, OrderDetails and Returns. The original notebook reports 5,000 orders, 12,558 order lines, 82 products and 257 return records. Order lines are not unique orders.

| Table | Purpose |
|---|---|
| Customer | Customer demographics and location |
| Products | Product categories, costs and selling prices |
| Orders | Order dates, status and payment methods |
| OrderDetails | Quantities, prices, discounts, sales and profit |
| Returns | Returned orders and reasons |

## Project workflow

```mermaid
flowchart TD
    A[Relational data] --> B[MySQL and SQL analysis]
    B --> C[Python data cleaning and feature engineering]
    C --> D[Clean analytical dataset]
    D --> E[Exploratory data analysis]
    D --> F[Welch t-test]
    D --> G[Random Forest regression]
    D --> H[Power BI dashboard]
```

### 1. SQL and data preparation

- Relational tables, joins, aggregations, subqueries, CTEs and window functions.
- Checks for missing values, duplicates, primary keys and invalid numerical values.
- Data merging, date features and profit-margin calculations using Pandas and NumPy.

### 2. Exploratory data analysis

- Monthly revenue and profit trends.
- Category and regional performance, payment methods and top products.
- Sales and profit distributions, discount relationships, correlation and outliers.
- Product return reasons.

### 3. Statistical hypothesis testing

Welch's independent-samples t-test compares average order values between delivered orders with and without discounts. Analysis is performed at the order level.

| Metric | Result |
|---|---:|
| Discounted orders | 4,230 |
| Non-discounted orders | 156 |
| Discounted AOV | 35,550.65 |
| Non-discounted AOV | 18,799.19 |
| T-statistic | 13.8758 |
| P-value | 1.8665 × 10⁻³⁰ |

At a 5% significance level, the null hypothesis of equal average order values is rejected. Discounted orders have higher observed AOV in this dataset. This association does not establish that discounts cause higher spending.

### 4. Machine learning: profit prediction

A Random Forest Regressor estimates the `Profit` target using Quantity, UnitPrice, DiscountPct, Category_x, Region and PaymentMethod. The notebook uses one-hot encoding, a preprocessing pipeline, 200 trees and an 80:20 random train-test split (`random_state=42`).

| Test metric | Result |
|---|---:|
| R² | 0.9979 |
| Mean absolute error (MAE) | 73.47 |
| Root mean squared error (RMSE) | 213.36 |

These are saved held-out test results, not classification accuracy. Because profit is closely related to price, quantity and discounts, the high R² should be interpreted in that context. Validation on future periods or unseen products would be useful before operational deployment.

### 5. Power BI dashboard

The dashboard presents revenue, profit, order performance and product trends through interactive charts, KPI cards and slicers.

![Power BI dashboard](Screenshots/PowerBI_Dashboard.png)

## Selected project visuals

| Monthly revenue trend | Correlation heatmap |
|---|---|
| | ![Monthly revenue](Screenshots/Monthly%20Revenue%20Trend.png) | ![Correlation](Screenshots/Correlation%20Matrix.png) |

| Model evaluation | Actual versus predicted profit |
|---|---|
| ![Model results](Screenshots/ML_Model_Results.png) | ![Predictions](Screenshots/Actual_vs_Predicted.png) |

## Repository structure

```text
Ecommerce-Analytics-and-Profit-Prediction/
├── Dataset/       # Raw and processed data, where sharing is permitted
├── SQL/           # Database and analytical SQL scripts
├── Notebooks/
│   ├── Ecommerce_Analytics.ipynb
│   ├── EDA on E Commerce.ipynb
│   └── Hypothesis Testing.ipynb
├── PowerBI/       # Power BI report (.pbix)
├── Screenshots/   # Saved charts and dashboard images
├── README.md
├── requirements.txt
└── .gitignore
```

## How to run

1. Install Python (original notebooks used Python 3.13.5), MySQL Server, MySQL Workbench and Power BI Desktop.
2. Install the Python dependencies:

   ```bash
   python -m pip install -r requirements.txt
   ```

3. Create the MySQL database and import the five source tables. Run the SQL script as appropriate for the local database.
4. Configure the database connection locally without committing credentials.
5. Open `Notebooks/Ecommerce_Analytics.ipynb` to prepare the analytical data and generate `ecommerce_clean_data.csv`.
6. Open the EDA notebook, followed by the hypothesis testing and machine learning notebook. Make sure their local CSV and returns-file paths point to the relevant files. The notebooks use relative paths in some cells and may need local path configuration after folder organization.
7. Open the `.pbix` file in Power BI Desktop. Update local data-source paths if required before refreshing the report.

## Reproducibility and data privacy

This is a learning and portfolio project. Results are from the original saved notebook outputs. Dependency versions are not pinned; the environment has not been independently recreated for this README. Only publish datasets, notebook outputs and dashboard files if authorised to share their contents. Do not commit personal data or database credentials.

## Author

Vansh Gupta
