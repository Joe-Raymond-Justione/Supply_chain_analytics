### 🚚 🔗 🌍 Supply Chain Analytics:

The goal of this project is to analyze supply chain data by building a Postgres database for the data and creating interactive Tableau visualizations to uncover insights to stakeholders. The SQL queries to create the database and analytics is avalibale in 'CREATE_TABLE_QUERY.sql' file in the repo. 

The final dashboard is available here - https://public.tableau.com/app/profile/joe.justione/viz/SupplyChainAnalysis-Test/Story1

### 📊 Dataset

Source: Kaggle – Supply Chain Dataset

### 📊 Grouped Dataset Schema

> Product & Sales

Product Type

SKU

Price

Availability

Number of Products Sold

Revenue Generated

> Customer

Customer Demographics

> Inventory & Orders

Stock Levels

Order Quantities

Lead Times (overall product delivery lead time)

> Shipping & Logistics

Shipping Times

Shipping Carriers

Shipping Costs

Transportation Modes

Routes

Transportation Costs (from your earlier queries, might be included under Costs)

> Suppliers & Manufacturing

Supplier Name

Location

Production Volumes

Manufacturing Lead Time

Manufacturing Costs

Inspection Results

Defect Rates

> Costs & Financials

Total Costs (Shipping + Manufacturing + Transportation)

### 🔎 Overview and solution architecture:

![alt text](supply_chain_analytics_architecture.drawio.png)


- First the supply chain dataset is extrcated from Kaggle.

- Then we designe a relational database schema in Postgres for the data with the respective data types.

- Created tables for all relevant columns and load the dataset.

![alt text](supply_chain_postgreDB.png)

- Connected Tableau to Postgres DB for querying and analysis.

![alt text](tableau_connection_postgresDB.png)

- Built dashboards to visualize KPIs such as inventory, lead times, and supplier performance.



### 📊 Visualizations

The Postgres database was connected to Tableau to create insights such as:

🚚 Shipment Lead Time Analysis – Average time taken from supplier to customer.

💰 Cost & Revenue Trends – Profitability analysis by category/supplier.

🔗 Supplier Performance Dashboard – On-time delivery and quality metrics.

🌍 Geographic Insights – Warehouse and shipping performance by region.



### 🔮 Future Improvements

Automate ETL pipeline from Kaggle → Postgres → Tableau.

Explore predictive analytics for demand forecasting.
