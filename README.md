# ⚡ EV Charging Station Analytics

> End-to-end data analytics project that turns raw EV charging data into business insights using Python, MySQL and Power BI.

## 📌 Overview
The project covers the full analytics workflow: cleaning four raw datasets with Pandas, storing them in MySQL, querying them with SQL, and visualizing results with Matplotlib and Power BI. It was built as part of a Summer Internship in Data Analytics.

## ❓ Problem Statement
EV charging operators collect data on stations, customers, sessions and payments, but raw data with duplicates, missing values and inconsistent formatting is hard to use. This project cleans that data and answers:
- Which cities, stations and operators earn the most?
- Which vehicle types and payment modes are most common?
- How reliable are payments and charging sessions?

## 🗂️ Dataset

| Dataset | Raw rows | Cleaned rows | Columns |
|---|---|---|---|
| Charging stations | 64 | 57 | 9 |
| Customers | 177 | 163 | 7 |
| Charging sessions | 1065 | 1037 | 12 |
| Payments | 1063 | 1037 | 6 |

Raw files are in `Datasets/dirty/`, cleaned files in `Datasets/cleaned/`. Sessions cover 1–4 January 2026.

## 🛠️ Tools and Technologies
Python (Pandas, NumPy, Matplotlib), Jupyter Notebook, MySQL, Power BI

## 🔍 Methods
1. **Exploration:** checked shape, data types, missing values and duplicates.
2. **Cleaning:** removed duplicates, trimmed spaces, standardized casing and names, filled missing numeric values with the median and missing transaction IDs with generated placeholders.
3. **Database:** created four related tables in MySQL and imported the cleaned CSVs.
4. **Analysis:** used joins, aggregations and date functions in SQL.
5. **Visualization:** built Matplotlib charts and an interactive Power BI dashboard.

## 💡 Key Insights
- Total revenue is **₹4,47,094.81** from **1,037 sessions**, delivering **30,901.83 kWh**.
- Average charging duration is **106.75 minutes**.
- **Kochi** (₹56,152) and **Indore** (₹48,379) are the top cities by revenue.
- **Zeon** is the top operator (₹1,34,540), and **Zeon Railway Station** is the busiest station (34 sessions).
- **Cars** account for 52.4% of sessions, followed by scooters (24.7%) and bikes (23.0%).
- **Debit Card** is the most used payment mode (227 payments), closely followed by UPI (220).
- **94.0%** of payments succeeded and **91.5%** of sessions were completed.

## 📊 Dashboard / Output
![Power BI Dashboard](Dashboards/dashboard.png)

| Revenue by City | Top 5 Stations |
|---|---|
| ![Revenue by city](Dashboards/graph1_revenue_by_city.png) | ![Top stations](Dashboards/graph2_top5_stations.png) |

| Vehicle Types | Payment Modes |
|---|---|
| ![Vehicle types](Dashboards/graph3_vehicle_distribution.png) | ![Payment modes](Dashboards/graph4_payment_mode_distribution.png) |

| Payment Status | Top 5 Customers |
|---|---|
| ![Payment status](Dashboards/graph5_payment_status.png) | ![Top customers](Dashboards/graph6_top5_customers.png) |

## ▶️ How to Run this Project
**Prerequisites:** Python 3, MySQL Server with Workbench, Power BI Desktop.

1. Clone or download the project.
2. Install libraries:
   ```bash
   pip install pandas numpy matplotlib mysql-connector-python jupyter
   ```
3. Run notebooks `01` to `04` in `Source Code/` to clean the data. On Linux/macOS, make the folder name in the notebook paths match `Datasets` (capital D).
4. Run `Source Code/tables.sql` in MySQL, then import the cleaned CSVs in this order: stations, customers, sessions, payments.
5. Run `Source Code/query.sql` for the analysis.
6. In `05_SQL_Visualization.ipynb`, set your own MySQL username and password, then run it.
7. Open `Source Code/EV_Charging_Station_Analytics.pbix` in Power BI Desktop.

## ✅ Results & Conclusion
The project produced clean, consistent datasets, a MySQL database, SQL analysis and a dashboard. The results show which cities and stations drive revenue, which can guide expansion, while failed and pending payments point to areas for improvement.

## 🚀 Future Work
- Real-time charging station monitoring
- IoT device integration
- Demand prediction using Machine Learning
- Analysis over a longer time period

## 👤 Author & Contact
**Daksh Panchal**, BE Information Technology (GTU)
- Email: dakshpanchal0804@gmail.com
- GitHub: https://github.com/dakshpanchal0804
- LinkedIn: https://www.linkedin.com/in/daksh-panchal-83b532277/
