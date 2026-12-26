# Ecommerce-Sales-Analysis
# E-Commerce Sales Data Analysis

## Project Overview

This project focuses on analyzing e-commerce sales data to identify business trends, evaluate sales performance, understand customer purchasing behavior, and generate actionable business insights.

The project uses **SQL, Python, Excel, and Power BI** to perform data analysis and create interactive dashboards that help understand business performance.

## Business Objectives

- Analyze overall sales and revenue performance.
- Identify the most profitable product categories.
- Understand order status distribution.
- Track monthly revenue and profit trends.
- Evaluate business profitability.
- Present insights through interactive dashboards.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Data storage and SQL analysis |
| Python | Data cleaning, manipulation, and analysis |
| Pandas & NumPy | Data processing |
| Matplotlib & Seaborn | Data visualization |
| Microsoft Excel | Pivot tables, charts, and dashboard |
| Power BI | Interactive business intelligence dashboard |
| Jupyter Notebook | Python analysis environment |

## Dataset Description

The project uses four datasets:

- **Customers:** Customer information and identifiers.
- **Products:** Product details, categories, prices, and costs.
- **Orders:** Order dates, customer references, and order statuses.
- **Order Items:** Product-level details, quantities, prices, and costs.

## Analysis Workflow

### 1. SQL Analysis – PostgreSQL

- Explored tables and dataset structure.
- Performed data aggregation and filtering.
- Analyzed revenue, profit, and order performance.
- Identified top-performing product categories.
- Used joins to combine related datasets.

### 2. Python Analysis

- Loaded datasets using Pandas.
- Performed data cleaning and preprocessing.
- Combined datasets for analysis.
- Calculated key business metrics.
- Created visualizations to identify patterns and trends.

### 3. Excel Dashboard

- Created Pivot Tables for business analysis.
- Analyzed monthly sales performance.
- Built charts to visualize sales trends.
- Presented key performance indicators (KPIs).

### 4. Power BI Dashboard

- Imported and transformed datasets using Power Query.
- Established relationships between tables.
- Created DAX measures for business KPIs.
- Built interactive visualizations.
- Added slicers for filtering and exploring business data.

## Key Business Metrics

The following metrics were obtained during the analysis:

| Metric | Value |
|---|---:|
| Total Orders | 8,000 |
| Total Order Items | 14,778 |
| Delivered Orders | 12,142 |
| Revenue | 352,915,505.31 |
| Total Cost | 185,847,744.17 |
| Total Profit | 167,067,761.14 |
| Profit Margin | 47.34% |
| Top Revenue Category | Fashion |
| Fashion Revenue | 85,088,967.41 |

*Note: Confirm that these figures use the same order-status filters and calculation definitions before publishing. Add the dataset's currency and units once verified.*

## Dashboard Previews

### Excel Dashboard

Add your Excel dashboard screenshot here:

![Excel Dashboard](Screenshots/excel_dashboard.png)

### Power BI Dashboard

Add your Power BI dashboard screenshot here:

![Power BI Dashboard](Screenshots/powerbi_dashboard.png)

## Key Insights

- Fashion was the highest revenue-generating product category in the analysis.
- The analysis calculated an overall profit margin of approximately 47.34%.
- Monthly analysis helps identify changes in revenue performance over time.
- Order status analysis provides visibility into order fulfillment patterns.
- Combining SQL, Python, Excel, and Power BI provides different perspectives on the same business data.

## How to Run the Project

1. Clone this repository:

   ```bash
   git clone <YOUR_GITHUB_REPOSITORY_URL>
   ```

2. Install the required Python libraries:

   ```bash
   pip install -r requirements.txt
   ```

3. Open the Jupyter Notebook in the `Python` folder.

4. Import the datasets into PostgreSQL to execute the SQL scripts.

5. Open the Excel workbook to explore the Excel dashboard.

6. Open the `.pbix` file using Power BI Desktop to explore the interactive dashboard.

## Learning Outcomes

Through this project, I gained practical experience in:

- SQL querying and relational database analysis.
- Data cleaning and manipulation using Python.
- Exploratory Data Analysis (EDA).
- Excel Pivot Tables and dashboard creation.
- Power BI data modeling and DAX measures.
- Converting raw business data into meaningful insights.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, starting from raw e-commerce datasets and progressing through data cleaning, analysis, visualization, and business reporting.

It helped me develop practical skills in data analytics and understand how data-driven insights can support business decision-making.

---

**Author:** Muskan

**Domain:** Data Analytics

**Technologies:** PostgreSQL | Python | Excel | Power BI
