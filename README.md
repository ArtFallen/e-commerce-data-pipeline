```
 ██████╗ ██╗     ██╗███████╗████████╗    ██████╗ ██╗██████╗ ███████╗██╗     ██╗███╗   ██╗███████╗
██╔═══██╗██║     ██║██╔════╝╚══██╔══╝    ██╔══██╗██║██╔══██╗██╔════╝██║     ██║████╗  ██║██╔════╝
██║   ██║██║     ██║███████╗   ██║       ██████╔╝██║██████╔╝█████╗  ██║     ██║██╔██╗ ██║█████╗
██║   ██║██║     ██║╚════██║   ██║       ██╔═══╝ ██║██╔═══╝ ██╔══╝  ██║     ██║██║╚██╗██║██╔══╝
╚██████╔╝███████╗██║███████║   ██║       ██║     ██║██║     ███████╗███████╗██║██║ ╚████║███████╗
 ╚═════╝ ╚══════╝╚═╝╚══════╝   ╚═╝       ╚═╝     ╚═╝╚═╝     ╚══════╝╚══════╝╚═╝╚═╝  ╚═══╝╚══════╝
```

<div align="center">

**Sprint Project 01 · AnyoneAI**

*E-Commerce Data Pipeline — Brazil, 2016–2018*

─────────────────────────────────────────────

`Extract` → `Load` → `Transform` → `Visualize`

─────────────────────────────────────────────

</div>

---

## (ﾉ´ヮ`)ﾉ*:･ﾟ✧  What is this?

You are working for one of the largest e-commerce platforms in Latin America.  
The Data Science team needs to analyze **100,000 real orders** placed between 2016 and 2018 across multiple Brazilian marketplaces.

This project builds a full **ELT pipeline** from scratch to answer two big business questions:

```
  Revenue                               Delivery
  ─────────────────────────────         ──────────────────────────────────
  How much did we make per year?        Are we delivering on time?
  Which categories sell the most?       How far off are our estimates?
  Where is the money by state?          Does it vary by month or state?
```

Data comes from two sources — a set of CSV files (Olist dataset) and a public holidays API — and flows through a SQLite data warehouse before being presented as charts and visualizations in a Jupyter notebook.

---

## (´･_･`)  Project Structure

```
sprint-project-01/
│
├── dataset/                              <- CSV files (download manually, not in repo)
│   ├── olist_customers_dataset.csv
│   ├── olist_geolocation_dataset.csv
│   ├── olist_order_items_dataset.csv
│   ├── olist_order_payments_dataset.csv
│   ├── olist_order_reviews_dataset.csv
│   ├── olist_orders_dataset.csv
│   ├── olist_products_dataset.csv
│   ├── olist_sellers_dataset.csv
│   └── product_category_name_translation.csv
│
├── images/
│   ├── data_schema.png                   <- Database schema reference
│   ├── freight_value_weight_relationship.png
│   └── orders_per_day_and_holidays.png
│
├── queries/                              <- SQL scripts
│   ├── delivery_date_difference.sql
│   ├── global_amount_order_status.sql
│   ├── real_vs_estimated_delivered_time.sql
│   ├── revenue_by_month_year.sql
│   ├── revenue_per_state.sql
│   ├── top_10_least_revenue_categories.sql
│   └── top_10_revenue_categories.sql
│
├── src/                                  <- Source modules
│   ├── __init__.py
│   ├── config.py                         <- Paths and settings
│   ├── extract.py                        <- Data extraction (CSV + API)
│   ├── load.py                           <- Load into SQLite
│   ├── transform.py                      <- SQL + Pandas transformations
│   └── plots.py                          <- All visualization functions
│
├── tests/
│   ├── __init__.py
│   ├── query_results/                    <- Expected JSON outputs for validation
│   ├── test_extract.py
│   └── test_transform.py
│
├── AnyoneAI_Sprint_Project_01.ipynb      <- Main notebook, run this
├── requirements.txt
├── .gitignore
├── ASSIGNMENT.md
└── README.md                             <- You are here (〃￣ω￣〃)ゞ
```

---

## ヽ(°〇°)ﾉ  About the Data

### Olist Dataset (CSV)

Real, anonymized commercial data from the Olist store — one of Brazil's largest e-commerce platforms.
The dataset covers orders across multiple dimensions: status, delivery dates, products, payments, reviews, customer and seller locations.

> The dataset is **not included in this repository** due to its size.  
> Download it here: [Google Drive link](https://drive.google.com/file/d/1HIy4LNNQESuXUj-u_mNJTCGCRrCeSbo-/view?usp=share_link)  
> Extract the `dataset/` folder and place it at the root of the project.

The schema looks like this:

```
olist_customers ──┐
                  ├──► olist_orders ──┬──► olist_order_items ──► olist_products
olist_sellers ────┘                   ├──► olist_order_payments
                                      └──► olist_order_reviews
```

See `images/data_schema.png` for the full relational diagram.

### Public Holidays API

Used to fetch Brazil's public holidays for 2017 and correlate them with daily order volume.

```
https://date.nager.at/api/v3/publicholidays/{year}/BR
```

---

## (ง •̀_•́)ง  Getting Started

### Requirements

| Python | OS |
|---|---|
| 3.9 / 3.10 / 3.11 / 3.12 | Windows / Linux / macOS |

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/your-username/sprint-project-01.git
cd sprint-project-01

# 2. Create and activate a virtual environment
python -m venv .venv

source .venv/bin/activate       # Linux / macOS
.venv\Scripts\activate          # Windows

# 3. Install dependencies
pip install -r requirements.txt

# 4. Download the dataset and place it at dataset/ (see above)
```

### Running the pipeline

Open the notebook and run all cells in order:

```bash
jupyter notebook AnyoneAI_Sprint_Project_01.ipynb
```

The pipeline steps flow like this:

```
  [ extract.py ]          [ load.py ]           [ transform.py ]        [ plots.py ]
  ─────────────           ──────────            ────────────────        ───────────
  Read CSVs          →    Write to         →    Run SQL queries    →    Render charts
  Call holidays API       SQLite (olist.db)     Pandas transforms        in notebook
```

---

## (￣︶￣)  Pipeline Steps

### 1 · Extract

Reads all CSV files from `dataset/` into Pandas DataFrames.
Fetches Brazilian public holidays from the Nager API.

```bash
pytest tests/test_extract.py
```

### 2 · Load

Writes every DataFrame as a table into an SQLite database (`olist.db`).

### 3 · Transform

Runs SQL queries stored in `queries/` against the database and applies additional Pandas transformations where SQL falls short.

```bash
pytest tests/test_transform.py
```

You can validate expected query outputs against the JSON files in `tests/query_results/`.

### 4 · Visualize

All charts are rendered inside the notebook using the functions in `src/plots.py`.
The visualizations cover:

- Revenue by month and year
- Real vs estimated delivery time
- Order status breakdown (donut chart)
- Revenue per state (treemap)
- Top 10 and bottom 10 revenue categories
- Freight value vs product weight correlation
- Orders per day with public holiday markers

---

## (o´ω`o)  Stack

| Layer | Technology |
|---|---|
| Language | Python 3.9+ |
| Data processing | Pandas |
| HTTP client | Requests |
| Database | SQLite + SQLAlchemy |
| Static charts | Matplotlib, Seaborn |
| Interactive charts | Plotly |
| Notebook | Jupyter |
| Formatting | Black (`--line-length=88`) |
| Testing | Pytest |

---

## ( •_•)>⌐■-■  Running Tests

```bash
# Full test suite
pytest tests/

# Only extraction tests
pytest tests/test_extract.py

# Only transformation tests
pytest tests/test_transform.py
```

---

## (づ￣ ³￣)づ  Code Style

This project uses [Black](https://black.readthedocs.io/) for automated formatting. Run it before committing:

```bash
black --line-length=88 .
```

Further reading:
- [The Hitchhiker's Guide to Python: Code Style](https://docs.python-guide.org/writing/style/)
- [Google Python Style Guide](https://google.github.io/styleguide/pyguide.html)
- [Effective Python Testing With Pytest](https://realpython.com/pytest-python-testing/)

---

## ( ._.)  Important Notes

- `dataset/` is not tracked by git — download it manually before running the pipeline.
- `olist.db` is generated locally and excluded from the repository.
- The notebook **must be run top to bottom** — cells depend on each other.
- If you add a new SQL query, register it in both `QueryEnum` and `get_all_queries()` inside `transform.py`.

---

<div align="center">

─────────────────────────────────────────────

*Built with way too much coffee and `pd.read_csv()`*

**AnyoneAI · Sprint Project 01**

(ﾉ◕ヮ◕)ﾉ*:･ﾟ✧

─────────────────────────────────────────────

</div>
