# 📘 BID3000 Data Warehouse & Business Intelligence Project

This repository contains my full Data Warehouse (DW) and Business Intelligence (BI) project from the course **BID3000**.  
The goal of the project was to design and build a small data warehouse, implement an ETL pipeline, and perform analytical queries for business insights.

The project includes:

- ⭐ Complete SQL DW schema (dimensions + fact tables)
- 🔄 Full ETL pipeline (12-step load process)
- 📊 Analytical SQL queries & business metrics
- 📐 ER diagram and schema documentation
- 📈 Power BI dashboard
- 🧪 Jupyter Notebook analysis

This repository showcases data engineering, ETL design, SQL modeling, and BI reporting.

---

## 📂 Project Structure

BID3000_GIT_Project
├── ANALYTICS/ → Jupyter notebook + SQL + exported results
├── DIAGRAMS/ → ERD and schema diagrams
├── DOCS/ → Business questions + ETL explanation
├── DASHBOARD/ → Power BI dashboard (.pbix)
└── SQL/ → DW schema + views + ETL pipeline

## 🧱 Data Warehouse Schema

The SQL folder contains:

- `schema_creation.sql` – Creates all DW dimension and fact tables  
- `create_bi_views.sql` – Creates BI-ready aggregated views  
- `analysis_views.sql` – Helper analytical views  
- `queries.sql` – Analytical SQL queries used for insights  

### ⭐ Dimensional Model

The warehouse follows a **star schema**, including:

- `dim_customer`  
- `dim_seller`  
- `dim_product`  
- `dim_order`  
- `dim_payment`  
- `fact_order`  
- `fact_review`

See `/DIAGRAMS/ERD.pdf` for the full dimensional model.

---

## 🔄 ETL Pipeline

The folder `/SQL/ETL/` contains the **12-step ETL process**, including:

1. Load dimension tables  
2. Stage raw dataset tables  
3. Clean data  
4. Transform and standardize values  
5. Load fact tables  
6. Update facts with additional data  
7. Handle relationships and dates  

This demonstrates:

- Data cleaning  
- Type mapping  
- Key generation  
- Fact/dim linkage  
- Incremental load logic  

---

## 📊 Analytics

The `ANALYTICS` folder includes:

- **analysis.ipynb** – Jupyter Notebook used for BI analysis  
- **bi_vw_avg_review_by_category.sql** – SQL analytical logic  
- **exports/** – CSV files generated during the analysis  

Examples of insights:

- Monthly revenue trends  
- Late delivery rate  
- Review score distribution  
- Product/category segmentation  
- Customer behavior analysis  

---

## 📈 Dashboard (Power BI)

Located in `/DASHBOARD/BID3000_Report.pbix`.

Includes visualizations such as:

- Revenue KPIs  
- Order volume  
- Review metrics  
- Product and customer insights  
- Time-series charts  
- Category-level distributions  

---

## 🧠 What I Learned

Through this project I worked with:

- Data Warehouse modeling (star schema)
- SQL development for BI
- ETL pipeline design (12-step process)
- Data cleansing and transformation
- Analytical SQL queries
- Jupyter Notebook exploration
- Power BI reporting and visualization
- Business question formulation and insight generation

This repository demonstrates full-stack BI capability:  
**from raw data → staging → DW → analytics → dashboard.**

---

## 🚀 How to Run

1. Create a database (PostgreSQL or MySQL).
2. Run scripts in the `SQL` folder in this order:
   - `schema_creation.sql`
   - BI view creation files
   - ETL files (01–12)
3. Run queries inside `queries.sql` to generate insights.
4. Open the Power BI file (`.pbix`) to explore the dashboard.
5. Use the Jupyter Notebook for additional analysis.

---

## 📌 Notes

- Raw dataset files are **not included** for size and licensing reasons.  
- Exported CSV insight files are included for transparency.  
- This project is intended as a portfolio demonstration of BI & data engineering skills.

---

## 🏷️ License

This project is for educational and portfolio purposes.
