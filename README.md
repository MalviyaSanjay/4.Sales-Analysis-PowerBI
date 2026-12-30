# 📊 Superstore Sales Analysis – Power BI & SQL

An end-to-end Sales Analysis project using **Microsoft Power BI and MySQL** to analyze business performance, customer behavior, product sales, profitability, and regional operations through interactive dashboards and SQL queries.

## 📌 Project Overview

This project analyzes the Sample Superstore dataset to transform raw sales data into meaningful business insights.

The project combines SQL-based data analysis with an interactive Power BI dashboard to understand sales trends, identify profitable and loss-making products, evaluate customer contributions, and monitor regional performance.

The Power BI report contains three interactive dashboard pages, supported by SQL queries for deeper business analysis.

## 🎯 Business Objectives

- Analyze overall sales and profit performance.
- Identify top-performing product categories and sub-categories.
- Understand customer segment contributions.
- Track monthly and yearly sales trends.
- Analyze regional and state-wise sales performance.
- Evaluate returned orders and return rates.
- Monitor shipping duration and operational performance.
- Identify top customers and best-selling products.
- Analyze discount impact on profitability.
- Understand repeat and one-time customer behavior.

## 📂 Dataset Information

**Dataset:** Sample Superstore

The project uses three datasets:

| Dataset | Description |
|---|---|
| Orders | Sales transactions, customers, products, and shipping details |
| Returns | Returned order information |
| People | Regional manager information |

**Dataset Period:** 2014–2017

**Orders Dataset:** 10,194 rows  
**Returns Dataset:** 296 rows  
**People Dataset:** 4 rows

Key data attributes include:

- Order Date and Ship Date
- Order ID and Customer ID
- Product Category and Sub-Category
- Sales, Profit, Discount, and Quantity
- Region, State, and City
- Customer Segment and Ship Mode
- Returns and Regional Manager information

## 🛠️ Tools & Technologies

- Microsoft Power BI
- MySQL
- MySQL Workbench
- SQL
- Power Query
- DAX (Data Analysis Expressions)
- Microsoft Excel
- Data Cleaning and Transformation
- Data Modeling
- Data Visualization
- Git and GitHub

## 🔄 Project Workflow

1. **Data Collection:** Imported the Sample Superstore datasets.
2. **Data Import:** Loaded Orders, Returns, and People tables into MySQL.
3. **Data Cleaning:** Validated records and corrected date formatting.
4. **SQL Analysis:** Performed business analysis using aggregate functions, joins, subqueries, and date functions.
5. **Power Query:** Cleaned and transformed data in Power BI.
6. **Data Modeling:** Established relationships between the three tables.
7. **DAX Calculations:** Created measures for important business KPIs.
8. **Data Visualization:** Developed interactive charts, maps, tables, and KPI cards.
9. **Dashboard Design:** Organized the report into three analytical pages.

## 🗄️ SQL Analysis

Performed business analysis using MySQL to extract meaningful insights from Superstore sales data.

### SQL Skills Demonstrated

- Database and Table Management
- CSV Data Import and Validation
- Data Cleaning and Date Conversion
- Aggregate Functions (SUM, AVG, COUNT)
- GROUP BY, HAVING, and ORDER BY
- INNER JOIN and LEFT JOIN
- Subqueries
- CASE Statements
- Date Functions
- DATEDIFF and DATE_FORMAT
- STR_TO_DATE
- DISTINCT and LIMIT

### SQL Business Analysis

The following business analyses were performed:

1. Overall Sales, Profit, and Orders Analysis
2. Category-wise Sales and Profit Analysis
3. Region-wise Sales and Profit Analysis
4. Customer Segment Analysis
5. Monthly Sales and Profit Trends
6. Year-wise Sales Performance
7. Top 10 Customers by Sales
8. Top 10 Best-Selling Products
9. Category-wise Profit Margin
10. Sub-Category Performance
11. Overall Return Rate Analysis
12. Region-wise Return Rate Analysis
13. Average Shipping Time Analysis
14. Discount Impact on Profit
15. State-wise Sales Performance
16. Customer-wise Profitability
17. Regional Manager Performance using JOIN
18. High-Value Orders Analysis
19. Average Order Value (AOV)
20. Repeat vs One-Time Customer Analysis
21. Loss-Making Products Analysis

**SQL Query File:** `SQL/Sales_Analysis_Queries.sql`

## 📈 Power BI Dashboard Preview

The Power BI report contains three interactive analytical pages.

### 1. Executive Overview

Provides a high-level view of business performance through key metrics, sales trends, and overall profitability.

![Executive Overview](PowerBI/Screenshots/Executive_Overview.png)

### 2. Product & Customer Analysis

Highlights product performance, category and sub-category profitability, top customers, and best-selling products.

![Product and Customer Analysis](PowerBI/Screenshots/Product_Customer_Analysis.png)

### 3. Regional & Operations Analysis

Displays geographical sales distribution, regional manager performance, state-wise results, and shipping efficiency.

![Regional and Operations Analysis](PowerBI/Screenshots/Regional_Operations_Analysis.png)

## 📊 Key Performance Indicators (KPIs)

| KPI | Description |
|---|---|
| Total Sales | Overall revenue generated |
| Total Profit | Overall profit generated |
| Total Orders | Unique orders placed |
| Profit Margin | Profit as a percentage of sales |
| Return Rate | Returned orders as a percentage of total orders |
| Average Shipping Days | Average duration between order and ship dates |
| Average Order Value | Average sales value per order |

## 📉 Key Dashboard Visualizations

- Sales by Category
- Sales by Sub-Category
- Profit by Category
- Profit by Sub-Category
- Sales by Region
- Monthly Sales Trend
- Yearly Sales Performance
- Sales by Customer Segment
- Sales by Ship Mode
- Top 10 Customers by Sales
- Top 10 Products by Sales
- Sales Distribution by State
- Sales by Regional Manager
- State-wise Sales Performance

## 🧮 DAX Measures

Some of the important DAX measures created in this project:

**Total Sales**
```dax
Total Sales = SUM(Orders[Sales])
```

**Total Profit**
```dax
Total Profit = SUM(Orders[Profit])
```

**Total Orders**
```dax
Total Orders = DISTINCTCOUNT(Orders[Order ID])
```

**Average Order Value**
```dax
Average Order Value =
DIVIDE([Total Sales], [Total Orders], 0)
```

**Profit Margin**
```dax
Profit Margin =
DIVIDE([Total Profit], [Total Sales], 0)
```

**Return Rate**
```dax
Return Rate =
DIVIDE([Returned Orders], [Total Orders], 0)
```

## 🎛️ Dashboard Interactivity

- Year-wise Filtering
- Region-wise Filtering
- Category-wise Filtering
- Customer Segment Filtering
- Ship Mode Filtering
- Interactive Visual Cross-Filtering
- Reset Filters Functionality

## 📁 Project Structure

```text
4.Sales-Analysis-PowerBI/
│
├── Dataset/
│   ├── Orders.csv
│   ├── Returns.csv
│   ├── People.csv
│   └── sample - superstore.xlsx
│
├── Excel/
│
├── SQL/
│   └── Sales_Analysis_Queries.sql
│
├── PowerBI/
│   ├── Sales_Analysis_Dashboard.pbix
│   └── Screenshots/
│       ├── Executive_Overview.png
│       ├── Product_Customer_Analysis.png
│       └── Regional_Operations_Analysis.png
│
├── Dashboard/
│
├── README.md
├── LICENSE
└── .gitignore
```

## 🚀 How to Use This Project

1. Clone this repository:

```bash
git clone https://github.com/MalviyaSanjay/4.Sales-Analysis-PowerBI.git
```

2. Open the project folder.
3. Navigate to the `PowerBI` folder.
4. Open `Sales_Analysis_Dashboard.pbix` using Microsoft Power BI Desktop.
5. Explore the three dashboard pages and interact with the filters.
6. To explore SQL analysis, open `SQL/Sales_Analysis_Queries.sql` using MySQL Workbench.

## 💡 Skills Demonstrated

- SQL Query Writing and Business Analysis
- Data Import and Data Validation
- Data Cleaning and Transformation
- MySQL Database Management
- Power Query
- DAX Measures and Calculations
- Data Modeling and Relationships
- KPI Development
- Business Intelligence
- Interactive Dashboard Design
- Data Analysis and Visualization
- Business Problem Solving

## 👨‍💻 Author

**Sanjay Malviya**

- GitHub: [Sanjay Malviya](https://github.com/MalviyaSanjay)
- LinkedIn: [Sanjay Malviya](https://www.linkedin.com/in/malviyasanjay)

---

⭐ If you find this project useful, feel free to explore the repository.
