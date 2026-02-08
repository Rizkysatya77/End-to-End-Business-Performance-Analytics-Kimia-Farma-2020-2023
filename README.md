# Performance Analytics Dashboard – Kimia Farma (2020–2023)
Project Overview

This project focuses on analyzing Kimia Farma’s business performance from 2020 to 2023 using transactional data provided by Rakamin Academy.The analysis aims to deliver actionable business insights related to revenue, profit, transaction volume, branch performance, and customer satisfaction across Indonesian provinces.

The project covers the full analytics pipeline, starting from structured data preparation in Google BigQuery to interactive dashboard visualization using Tableau.

# Business Objectives
- Analyze revenue and profit trends year-over-year (YoY)
- Identify top-performing and underperforming provinces
- Evaluate branch performance based on transaction volume and ratings
- Provide geographical insights on profit distribution across Indonesia
- Support data-driven decision-making through visual analytics

# Dataset Description
The dataset consists of transactional sales data from Kimia Farma branches, including:
- Transaction details (date, transaction ID, customer)
- Product information (product name, price, discount)
- Branch information (branch, city, province, branch rating)
- Transaction ratings

Note: The dataset provided has already gone through ETL, cleaning, and standardization by the data provider. Therefore, this project focuses on analytical transformation and business insight generation, not raw data cleaning.

# Tools & Technologies
- Google BigQuery
  - Analytical table creation
  - SQL-based transformation & metric calculation
- SQL (BigQuery Standard SQL)
- Tableau
  - Interactive dashboard & visual analytics
- GitHub
  - Project documentation & version control

# Analytical Workflow
Raw Transaction Data
        ↓
Google BigQuery
        ↓
Analytical Table (kf_analisa_transaksi)
        ↓
Exported Dataset (CSV)
        ↓
Tableau Dashboard

# Analytical Table Design (BigQuery)
An analytical table was created to centralize all metrics required for dashboarding, including:
- Nett Sales
- Nett Profit
- Gross Profit Percentage (tier-based)
- Transaction & Branch Ratings
- Geographical attributes (province, city)
This table serves as a single source of truth for performance analysis.

# Key Metrics Calculated
- Total Revenue (Nett Sales)
- Total Profit
- Total Transactions
- Average Branch Rating
- Average Transaction Rating
- Year-over-Year (YoY) Revenue Growth

Design Note:
YoY Growth is presented as a trend analysis instead of a KPI snapshot to avoid misinterpretation under dynamic filters.

# Dashboard Features
The dashboard includes:
- Executive Summary (KPI Snapshot)
	- Total Revenue
	- Total Profit
	- Total Transactions
	- Avg Branch Rating
	- Avg Transaction Rating
- Revenue Trend & YoY Growth Analysis
	- Year-over-year revenue comparison (2020–2023)
- Top 10 Provinces by Nett Sales
- Top 10 Provinces by Total Transactions
- Top 5 Provinces
	- Highest Branch Rating
	- Lowest Transaction Rating
	  (indicating potential service-quality gaps)
- Indonesia Geo Map
	- Total profit distribution per province
- Interactive Filters
	- Year
	- Province
	- City

# Key Insights (Example)
Revenue peaked in 2022, followed by a decline in 2023
- Java Barat dominates both transaction volume and nett sales
- Several provinces show high branch ratings but low transaction ratings, indicating possible service inconsistency
- Profit distribution is highly concentrated in western Indonesia

# Design Considerations
- KPIs are kept stable and filter-safe
- Comparative metrics (YoY Growth) are visualized as trends
- Dashboard layout prioritizes executive readability
- Color and chart types chosen to emphasize business interpretation over technical complexity

# Outcome
This project demonstrates the ability to:
- Translate business problems into analytical metrics
- Design scalable analytical tables in BigQuery
- Build insight-driven dashboards for stakeholders
- Apply sound analytical judgment in metric presentation

# Disclaimer
This project was created for **educational and portfolio purposes** as part of the Rakamin Project-Based Internship program.
All datasets used in this project were provided by Rakamin for learning purposes.  
This repository does not claim ownership of Kimia Farma’s proprietary data, and the analysis results should not be used for commercial decision-making.

# Link Dashboard and Video
Link Interactive Dashboard : https://public.tableau.com/views/BusinessPerformanceAnalyticsKimiaFarma20202023_17705486460390/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link

Link Presentation Video : https://drive.google.com/drive/folders/1v-C_Xntw6olnCmlLOU33AaJhVvbqzkzn?usp=sharing

# Contact
If you would like to discuss this project or explore collaboration opportunities, feel free to reach out.
