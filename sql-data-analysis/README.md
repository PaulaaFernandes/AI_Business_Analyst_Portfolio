# Online Retail Commercial Performance Analysis

## 1. Project Overview

Coming from a background in bioinformatics and molecular biology, where I have worked with biological data, I decided to undertake this project to expand my analytical knowledge into a new field: business data analytics. I wanted to understand how my existing skills could be applied in a commercial environment and how companies use data to evaluate performance and support business decisions.

With previous experience in Python and R, I chose to learn SQL and Power BI to broaden my technical skill set and become familiar with tools widely used in the business analytics industry. Through this project, I aim to build on my existing knowledge of data manipulation, statistical analysis and visualization while gaining practical experience with relational databases and interactive dashboards.

Beyond developing technical skills, my objective is to demonstrate my ability to adapt to a new analytical domain, understand business problems and translate them into measurable objectives. I want to apply the scientific rigour and critical thinking developed throughout my previous experience to commercial data, from assessing data quality and defining relevant KPIs to interpreting results and providing evidence-based business recommendations.

## 2. Business Context

The business analysed in this project is a UK-based online retailer specialising in the sale of gifts for different occasions. The company operates exclusively through non-store retail channels, serving both domestic and international customers, with a significant proportion of its customers being wholesalers.

Understanding commercial performance is important for retail businesses, particularly when making decisions related to sales planning, inventory management and resource allocation.

This project explores the company's transactional data to understand its revenue performance, identify sales trends and evaluate purchasing activity. The aim is to identify patterns and potential opportunities that could support business decision-making.

## 3. Business Objectives and Analytical Questions

The main objective of this project is to evaluate the commercial performance of an online retailer through the analysis of historical transactional data.

### 3.1 Business Objectives

- Evaluate the overall revenue performance of the business.
- Understand how commercial performance evolves over time.
- Identify periods of strong and weak sales performance.
- Analyse purchasing activity and average order value.
- Explore potential seasonal patterns in sales.
- Identify opportunities for commercial improvement.
- Communicate analytical findings through an interactive Power BI dashboard.

### 3.2 Business Questions and Key Performance Indicators (KPIs)

To address these objectives, I selected five key performance indicators:

| Business Question | KPI |
|---|---|
| How much revenue does the business generate? | Net Merchandise Revenue |
| How does revenue evolve over time? | Month-over-Month Revenue Growth |
| How many orders does the business receive? | Total Orders |
| How much do customers spend per order, on average? | Average Order Value (AOV) |
| What volume of products does the business sell? | Units Sold |

These KPIs were selected to provide a complementary understanding of the retailer's commercial performance, covering revenue generation, growth, purchasing activity and sales volume.

The analysis focuses on historical commercial performance rather than profitability or performance against business targets, as the dataset does not contain operational costs, budgets or sales targets.

## 4. Dataset Description

### 4.1 Data Source and Overview

The dataset used in this project is the Online Retail dataset, publicly available through the UCI Machine Learning Repository.

The original dataset contains 541,909 transaction records and eight variables, covering the period from 1 December 2010 to 9 December 2011. The original file was provided in Excel format, with transaction prices expressed in British pounds (GBP).

**Data source:** [UCI Online Retail Dataset](https://archive.ics.uci.edu/dataset/352/online+retail)

### 4.2 Dataset Structure

| Variable | Description |
|---|---|
| InvoiceNo | Transaction or invoice identifier |
| StockCode | Product or transaction item identifier |
| Description | Product or transaction description |
| Quantity | Number of units associated with the transaction line |
| InvoiceDate | Date and time of the transaction |
| UnitPrice | Unit price in GBP |
| CustomerID | Customer identifier |
| Country | Country of the customer |

### 4.3 Data Granularity

Before starting the analysis, I investigated the structure and granularity of the dataset to understand what each record represents.

Each row corresponds to a transaction line item rather than an individual customer order. A single invoice can therefore appear multiple times in the dataset, as it may contain several products.

Understanding this distinction is essential for accurately calculating commercial KPIs, particularly total orders, revenue, units sold and average order value.

### 4.4 Initial Dataset Limitations

Although the dataset provides detailed transactional information, it does not include operational costs, profit margins, sales targets, marketing activities or explicit customer segmentation.

Additionally, December 2011 contains only nine days of transactional data. This needs to be considered when comparing monthly commercial performance.

## 5. Tools and Technologies

The tools used in this project were selected to develop an analytical workflow covering data preparation, database management, data analysis and business intelligence.

| Tool | Purpose |
|---|---|
| Visual Studio Code | Development environment |
| Python | Data preparation, import and export |
| Pandas | Data manipulation and file conversion |
| SQLite | Relational database management |
| SQL | Data exploration, cleaning, transformation and KPI calculations |
| Power BI Service | Data visualization and dashboard development |
| Markdown | Project documentation |
| ChatGPT | AI-assisted learning, technical guidance and troubleshooting |

SQL was selected as the primary analytical language for this project, while Python was used to support data preparation and the transfer of data between different tools.

Power BI was selected to communicate analytical findings through visualizations and an interactive dashboard. As the project was developed on macOS, I used the browser-based version of Power BI rather than Power BI Desktop.

## 5. Tools and Technologies

The tools used in this project were selected to develop an analytical workflow covering data preparation, database management, data analysis and business intelligence.

| Tool | Purpose |
|---|---|
| Visual Studio Code | Development environment |
| Python | Data preparation, import and export |
| Pandas | Data manipulation and file conversion |
| SQLite | Relational database management |
| SQL | Data exploration, cleaning, transformation and KPI calculations |
| Power BI Service | Data visualization and dashboard development |
| Markdown | Project documentation |
| ChatGPT | AI-assisted learning, technical guidance and troubleshooting |

SQL was selected as the primary analytical language for this project, while Python was used to support data preparation and the transfer of data between different tools.

Power BI was selected to communicate analytical findings through visualizations and an interactive dashboard. As the project was developed on macOS, I used the browser-based version of Power BI rather than Power BI Desktop.
