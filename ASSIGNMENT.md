# Sprint Project 01 · Instructions
> E-Commerce Data Pipeline

---

<div align="center">

*"Without data, you're just another person with an opinion."*  — W. Edwards Deming

─────────────────────────────────────────────

</div>

---

## (´• ω •`) System Requirements

| Python | OS |
|---|---|
| 3.9 / 3.10 / 3.11 / 3.12 | Windows / Linux / macOS |

---

## ヽ(・∀・)ﾉ  Order of Work

For building the ELT pipeline you will complete Python (`.py`) and SQL (`.sql`) files across different folders. Everything comes together in the provided Jupyter notebook. Follow the steps below **in order**.

---

## Step 1 · Extract  _(ˊ▽ˋ)_

Fill in all functions marked with `TODO` inside `src/extract.py`.

This module is responsible for:
- Reading all CSV files from `dataset/` into Pandas DataFrames
- Fetching Brazil's public holidays from the Nager API
- Returning everything as a single dictionary of DataFrames

Run the tests for this step with:

```bash
pytest tests/test_extract.py
```

---

## Step 2 · Load  (〃＾▽＾〃)

Now that the data is extracted, it needs to live somewhere. We use **SQLite** as our data warehouse to keep things simple — in larger companies, tools like Snowflake would take this role.

Fill in all functions marked with `TODO` inside `src/load.py`.

This module writes every DataFrame as a table into the local `olist.db` database.

---

## Step 3 · Transform  (ง •̀_•́)ง

With data inside the warehouse, it's time to query and transform it. Two things to complete here:

### 3a · SQL Queries

Write the SQL scripts marked with `TODO` inside the `queries/` folder.

```
queries/
├── delivery_date_difference.sql
├── global_amount_order_status.sql
├── real_vs_estimated_delivered_time.sql
├── revenue_by_month_year.sql
├── revenue_per_state.sql
├── top_10_least_revenue_categories.sql
└── top_10_revenue_categories.sql
```

> Tip: Tools like [DBeaver](https://dbeaver.io/) let you write and test queries interactively against the generated `olist.db` file. Highly recommended (＾▽＾).

To validate your queries, compare your output against the expected results in `tests/query_results/` — each `.json` file there shares its name with the corresponding `.sql` file.

### 3b · Pandas Transformations

Fill in all functions marked with `TODO` inside `src/transform.py`. These use Pandas instead of SQL for transformations that are easier to express in Python.

Run the tests for this step with:

```bash
pytest tests/test_transform.py
```

---

## Step 4 · Visualize  (＊˘◡˘＊)

With all query results ready, it's time to turn numbers into charts.

Fill in the `TODO` parts inside `src/plots.py`, then open the notebook and make sure all cells run end-to-end without errors:

```bash
jupyter notebook AnyoneAI_Sprint_Project_01.ipynb
```

The notebook ties the entire pipeline together and produces the final report.

---

## Step 5 · [OPTIONAL] Airflow Orchestration  ( •_•)>⌐■-■

Re-use the existing pipeline code to build an **Apache Airflow DAG** that automates the whole process end-to-end.

A few ground rules:
- Do not modify or restructure existing files — that would break the unit tests.
- Create a separate folder (e.g. `dags/`) for all Airflow-related code.
- This is an open-ended task. There is more than one valid solution. If you have the time, push the limits.

---

## ( ._.)  Project Structure — Full Reference

```
sprint-project-01/
│
├── dataset/
│   ├── olist_customers_dataset.csv          <- Customer location info
│   ├── olist_geolocation_dataset.csv        <- Geolocation data
│   ├── olist_order_items_dataset.csv        <- Shipping info per item
│   ├── olist_order_payments_dataset.csv     <- Payment info per order
│   ├── olist_order_reviews_dataset.csv      <- Customer reviews
│   ├── olist_orders_dataset.csv             <- Order dates and status
│   ├── olist_products_dataset.csv           <- Product details
│   ├── olist_sellers_dataset.csv            <- Seller location info
│   └── product_category_name_translation.csv <- Portuguese → English categories
│
├── images/
│   ├── data_schema.png
│   ├── freight_value_weight_relationship.png
│   └── orders_per_day_and_holidays.png
│
├── queries/
│   ├── delivery_date_difference.sql
│   │     Returns: State | Delivery_Difference (avg days between estimated and actual delivery)
│   │
│   ├── global_amount_order_status.sql
│   │     Returns: order_status | Amount
│   │
│   ├── real_vs_estimated_delivered_time.sql
│   │     Returns: month_no | month | Year{Y}_real_time | Year{Y}_estimated_time  (2016–2018)
│   │
│   ├── revenue_by_month_year.sql
│   │     Returns: month_no | month | Year2016 | Year2017 | Year2018  (0.00 if no data)
│   │
│   ├── revenue_per_state.sql
│   │     Returns: customer_state | Revenue  (top 10 states only)
│   │
│   ├── top_10_least_revenue_categories.sql
│   │     Returns: Category | Num_order | Revenue  (bottom 10 by revenue, in English)
│   │
│   └── top_10_revenue_categories.sql
│         Returns: Category | Num_order | Revenue  (top 10 by revenue, in English)
│
├── src/
│   ├── __init__.py
│   ├── config.py           <- Root paths and CSV-to-table mapping
│   ├── extract.py          <- Reads CSVs and calls the public holidays API
│   ├── load.py             <- Writes DataFrames to SQLite
│   ├── transform.py        <- Executes SQL queries and Pandas transforms
│   └── plots.py            <- All chart/visualization functions
│
├── tests/
│   ├── __init__.py
│   ├── query_results/      <- Expected .json outputs (one per SQL query)
│   ├── test_extract.py     <- Tests for src/extract.py
│   └── test_transform.py   <- Tests for src/transform.py
│
├── ASSIGNMENT.md           <- You are here (￣▽￣)ノ
├── AnyoneAI_Sprint_Project_01.ipynb
├── README.md
└── requirements.txt
```

---

## (ﾉ◕ヮ◕)ﾉ*:･ﾟ✧  Quick Test Reference

```bash
# Run everything
pytest tests/

# Run only extract tests
pytest tests/test_extract.py

# Run only transform tests
pytest tests/test_transform.py
```

---

<div align="center">

─────────────────────────────────────────────

*Take it one step at a time. You got this.*

**AnyoneAI · Sprint Project 01**

_(੭ˊ꒳​ˋ)੭✧_

─────────────────────────────────────────────

</div>
