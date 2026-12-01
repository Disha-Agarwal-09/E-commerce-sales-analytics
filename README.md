# E-Commerce Sales Analytics Dashboard

## Project Overview

This project focuses on analyzing e-commerce sales data using **MySQL and Tableau** to identify business trends, evaluate profitability, and generate actionable insights.

The analysis explores sales performance across product categories, regions, customer segments, and time periods. SQL is used for data analysis, while Tableau is used to create an interactive dashboard for visualizing key business metrics.

## Objectives

- Analyze overall sales and profit performance.
- Identify top-performing product categories and sub-categories.
- Compare sales and profitability across different regions.
- Examine monthly sales trends.
- Identify high-value customers.
- Understand the relationship between discount levels and profitability.

## Tools & Technologies

- **MySQL:** Data storage, querying, and analysis.
- **MySQL Workbench:** SQL development and database management.
- **Tableau Public:** Data visualization and dashboard creation.
- **Microsoft Excel / CSV:** Dataset handling.

## Dataset

**Dataset:** Sample Superstore Dataset

The dataset contains e-commerce sales records, including:

- Order and shipping details
- Customer information
- Product categories and sub-categories
- Sales and profit
- Quantity and discount
- Geographic information

## Project Workflow

1. **Data Preparation**
   - Imported the Sample Superstore CSV dataset.
   - Created a MySQL database and table.
   - Checked the dataset for missing values and inconsistencies.

2. **SQL Analysis**
   - Calculated key performance indicators (KPIs).
   - Analyzed category-wise and regional sales.
   - Identified top customers.
   - Evaluated monthly sales trends.
   - Examined discount levels and their impact on profitability.
   - Used aggregate functions, CASE statements, subqueries, and window functions.

3. **Dashboard Development**
   - Connected the dataset to Tableau.
   - Created visualizations for sales, profit, orders, and profit margin.
   - Developed charts for monthly trends, category performance, regional analysis, and top customers.
   - Added interactive filters for exploring the data.

## Key Analysis Areas

| Analysis | Business Purpose |
|---|---|
| KPI Analysis | Evaluate overall business performance |
| Category Analysis | Identify profitable product categories |
| Regional Analysis | Compare performance across regions |
| Monthly Trends | Understand changes in sales over time |
| Customer Analysis | Identify high-value customers |
| Discount Analysis | Examine profitability across discount levels |

## Dashboard Preview

```text
Tableau/
└── Dashboard-Screenshot.png
```

![Dashboard Preview](Tableau/Dashoard_screenshot.png)

## Live Dashboard

Explore the interactive Tableau dashboard here:

🔗 [View Interactive Dashboard on Tableau Public](https://public.tableau.com/app/profile/disha.agarwal8790/viz/E-commerce-sales-analytics_17961376523430/ExecutiveSalesDashboard)


## Project Structure

```text
E-Commerce-Sales-Analytics/
│
├── Dataset/
│   └── Sample-Superstore.csv
│
├── SQL/
│   └── analysis_queries.sql
│
├── Tableau/
│   ├── Dashboard_Screenshot.png
│   └── Dashboard.twbx
│
├── Insights/
│   └── Business_Insights.md
│
└── README.md
```

## Skills Demonstrated

- SQL querying and data analysis
- Data cleaning and validation
- Aggregate functions and joins
- Subqueries and window functions
- KPI development
- Data visualization
- Interactive dashboard development
- Business insights and analytical thinking

## How to Use

1. Clone this repository.
2. Import the CSV dataset into MySQL.
3. Execute the SQL queries available in the `SQL` folder.
4. Open the Tableau workbook to explore the dashboard.
5. Refer to the `Insights` folder for the business findings.

## Conclusion

This project demonstrates how SQL and Tableau can be used together to transform raw sales data into meaningful business insights. It provides practical experience in data analysis, KPI tracking, and interactive data visualization.

---

**Author:** Disha Agarwal  
**Domain:** Data Analytics  
**Tools:** MySQL | Tableau | Excel
