# 📊 Superstore Sales Analysis – Power BI Dashboard

An interactive Power BI dashboard for analyzing Superstore sales, profitability, customer behavior, product performance, and regional operations.

## 📌 Project Overview

This project analyzes Superstore sales data using Microsoft Power BI to transform raw business data into meaningful insights.

The dashboard helps understand sales trends, identify profitable and loss-making product categories, evaluate customer contributions, and monitor regional performance.

It contains **three interactive dashboard pages** designed to support data-driven business decisions.

## 🎯 Business Objectives

- Analyze overall sales and profit performance.
- Identify top-performing product categories and sub-categories.
- Understand customer segment contributions.
- Track monthly and yearly sales trends.
- Analyze regional and state-wise sales performance.
- Evaluate returned orders and return rate.
- Monitor shipping duration and operational performance.
- Identify top 10 customers and products by sales.

## 📂 Dataset Information

**Dataset:** Sample Superstore

The dataset contains sales transaction information, including:

- Order Date and Ship Date
- Order ID and Customer ID
- Product Category and Sub-Category
- Sales, Profit, and Quantity
- Region, State, and City
- Customer Segment and Ship Mode
- Returns information
- Regional Manager information

**Dataset period:** 2014–2017

## 🛠️ Tools & Technologies

- Microsoft Power BI
- Power Query
- DAX (Data Analysis Expressions)
- Data Cleaning & Transformation
- Data Modeling
- Data Visualization

## 🔄 Project Workflow

1. Data Import – Imported Orders, Returns, and People tables.
2. Data Cleaning – Checked data types, duplicates, and missing values.
3. Data Transformation – Created additional date and shipping duration columns.
4. Data Modeling – Established relationships between the three tables.
5. DAX Calculations – Created measures for business KPIs.
6. Data Visualization – Built interactive charts, maps, tables, and KPI cards.
7. Dashboard Design – Organized the report into three analytical pages.

## 📈 Dashboard Preview

### 1. Executive Overview

Provides a high-level view of business performance through key metrics and sales trends.

![Executive Overview](PowerBI/Screenshots/Executive_Overview.png)

### 2. Product & Customer Analysis

Highlights product performance, sub-category profitability, top customers, and top-selling products.

![Product & Customer Analysis](PowerBI/Screenshots/Product_Customer_Analysis.png)

### 3. Regional & Operations Analysis

Displays geographical sales distribution, regional manager performance, state-wise results, and shipping efficiency.

![Regional & Operations Analysis](PowerBI/Screenshots/Regional_Operations_Analysis.png)

## 📊 Key Performance Indicators (KPIs)

| KPI | Description |
|---|---|
| Total Sales | Overall revenue generated |
| Total Profit | Overall profit generated |
| Total Orders | Unique orders placed |
| Profit Margin | Profit as a percentage of sales |
| Return Rate | Returned orders as a percentage of total orders |
| Average Shipping Days | Average duration between order and ship dates |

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

- Year-wise filtering
- Region-wise filtering
- Category-wise filtering
- Customer segment filtering
- Ship mode filtering
- Interactive visual cross-filtering
- Reset Filters functionality

## 📁 Project Structure

```text
4.Sales-Analysis-PowerBI/
│
├── Dataset/
├── Excel/
├── SQL/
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
5. Explore the dashboard pages and interact with the filters.

## 💡 Skills Demonstrated

- Data Cleaning and Transformation
- Power Query
- DAX Measures and Calculations
- Data Modeling and Relationships
- KPI Development
- Business Intelligence
- Interactive Dashboard Design
- Data Analysis and Visualization

## 👨‍💻 Author

**Sanjay Malviya**

- GitHub: [Sanjay Malviya](https://github.com/MalviyaSanjay)
- LinkedIn: [Sanjay Malviya](https://www.linkedin.com/in/malviyasanjay)

---

⭐ If you find this project useful, feel free to explore the repository.
