# IKEA-Dummy-Data-Project
End-to-End IKEA Sales &amp; Customer Analytics using Excel, Python, MySQL, and Power BI.


# IKEA Retail Customer Analytics | End-to-End Data Analytics Project

An end-to-end retail data analytics project using **Microsoft Excel, SQL Server, Python (Pandas), and Power BI** to explore retail transactions, analyze customer purchasing behaviour, perform RFM segmentation, identify inactive customers, and present actionable business insights through interactive dashboards.

---

## 1. Project Overview

The objective of this project is to analyze historical retail transaction data to understand business performance, customer purchasing behaviour, customer segmentation, customer inactivity, and geographical performance.

The project follows the complete data analytics lifecycle, starting from business understanding and data exploration to data cleaning, RFM analysis, customer segmentation, dashboard development, and business recommendations.

### Business Problem

The business faces challenges in:

- Identifying its most valuable customers.
- Understanding customer purchasing behaviour.
- Recognizing customers who have stopped purchasing.
- Improving customer retention strategies.
- Understanding customer value across geographical regions.
- Developing effective customer-targeted marketing strategies.

### Project Objectives

1. Explore and understand retail transaction data.
2. Clean and prepare the dataset for analysis.
3. Create and manage a database using SQL Server.
4. Calculate customer-level Recency, Frequency, and Monetary metrics.
5. Perform customer segmentation using RFM scores.
6. Identify inactive customers using a 90-day inactivity rule.
7. Analyze revenue, customer, churn, and geographical metrics.
8. Develop interactive Power BI dashboards.
9. Generate meaningful business insights and recommendations.

---

## 2. Dataset Information

| Attribute | Details |
|---|---|
| Dataset | Online Retail II |
| Business Domain | E-Commerce / Retail |
| Data Period | December 2009 – December 2011 |
| Total Records | 1,067,371 |
| Total Columns | 8 |
| Data Source | UCI Machine Learning Repository |
| Data Type | Transaction-Level Data |

### Dataset Columns

- Invoice
- StockCode
- Description
- Quantity
- InvoiceDate
- Price
- Customer ID
- Country

---

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Initial dataset exploration and understanding |
| SQL Server | Database creation, data importing, cleaning, and querying |
| SQL | Data manipulation, filtering, grouping, and aggregation |
| Python | Data transformation and customer-level analysis |
| Pandas | Data cleaning, manipulation, RFM calculations, and segmentation |
| Power BI | Interactive dashboards and business intelligence reporting |
| DAX | KPI calculations and analytical measures |
| GitHub | Project documentation and version control |

---

## 4. Project Workflow

The project was completed through the following stages:

**Business Understanding → Excel Data Exploration → SQL Server Database Creation & Cleaning → Python RFM Analysis → Customer Segmentation → Power BI Dashboard Development → Business Insights**

### Step 1: Business Requirements Document (BRD)

- Defined the business problem and project objectives.
- Identified business requirements.
- Prepared analytical questions.
- Defined project scope and expected deliverables.
- Identified important business KPIs.

### Step 2: Dataset Exploration Using Excel

- Explored the dataset structure.
- Identified all eight columns.
- Understood column-level business meanings.
- Checked missing values and duplicate records.
- Identified potential data quality issues.
- Prepared the dataset for further analysis.

### Step 3: Database Creation and Data Cleaning Using SQL Server

- Created the `Retailcustomersanalysis` database.
- Imported both retail datasets using SSMS Import Wizard.
- Combined the datasets into a single transaction table.
- Converted date and price columns.
- Identified missing Customer IDs and descriptions.
- Identified invalid quantities and duplicate records.
- Used `ROW_NUMBER()` to handle duplicate records.
- Created the final cleaned transaction table.
- Exported the cleaned dataset for Python analysis.

### Step 4: RFM Analysis and Customer Segmentation Using Python

- Imported and processed the cleaned dataset using Pandas.
- Calculated customer-level Recency, Frequency, and Monetary values.
- Assigned RFM scores from 1 to 5.
- Classified customers into six segments.
- Identified inactive customers using a 90-day threshold.
- Calculated transaction-level revenue.
- Merged RFM results with transaction data.
- Exported the final analytical dataset to Excel.

### RFM Metrics

| Metric | Meaning |
|---|---|
| Recency | How recently a customer purchased |
| Frequency | How frequently a customer purchased |
| Monetary | How much a customer spent |

### Customer Segments

| Segment | Business Strategy |
|---|---|
| Champions | Reward and retain high-value customers |
| Loyal | Encourage repeat purchases |
| At Risk | Target with re-engagement campaigns |
| New | Encourage second purchases |
| Needs Attention | Improve customer engagement |
| Lost | Explore customer reactivation opportunities |

**Churn Definition:** Customers with no recorded purchase activity in the trailing 90 days, based on the defined snapshot date.

### Step 5: Power BI Dashboard Development

Developed two interactive analytical dashboards using Power BI.

Dashboard features include:

- KPI cards.
- Revenue and customer analysis.
- Customer segmentation.
- Churn analysis.
- Country-wise performance.
- Monthly, quarterly, and yearly trends.
- Interactive slicers.
- Bookmarks and navigation buttons.
- Conditional formatting.
- Customer-level analysis.

---

## 5. Power BI Dashboards

### Dashboard 1: Business Overview

The Business Overview dashboard provides a high-level view of business performance.

**Key Performance Indicators:**

| KPI | Displayed Value |
|---|---:|
| Total Customers | 5,881 |
| Total Revenue | $17M |
| Customer Churn | 50.86% |
| Average Customer Value | $2,954 |

**Analysis Performed:**

- Revenue by customer segment.
- Customer distribution by segment.
- Monthly revenue trends.
- Quarterly revenue trends.
- Year-wise revenue performance.
- Customer and revenue filtering.

### Dashboard 2: RFM Analysis

The RFM Analysis dashboard provides deeper insights into customer purchasing behaviour and customer value.

**Key Analytical Areas:**

- Customer segment distribution.
- Average Recency, Frequency, and Monetary scores.
- Revenue contribution by customer segment.
- Monthly, quarterly, and yearly churn analysis.
- Country-wise customer performance.
- Top five countries by average customer value.
- Customer-level drill-down analysis.

**Customer Segments:**

Champions | Loyal | At Risk | New | Needs Attention | Lost

---

## 6. Key Business Insights

### Revenue Analysis

- Total revenue displayed in the dashboard is approximately $17 million.
- Champions contribute approximately $11.8 million in revenue.
- Champions account for approximately 68.13% of total revenue.
- Loyal customers contribute approximately $2.7 million.
- Q4 generates the highest quarterly revenue at approximately $6.2 million.
- November records the highest monthly revenue at approximately $2.32 million.

### Customer Analysis

- The dashboard displays 5,881 customers.
- Champions represent the most valuable customer segment.
- Customer segmentation helps identify different purchasing behaviours.
- High-value customer groups deserve focused retention strategies.

### Churn Analysis

- The overall displayed churn percentage is 50.86%.
- Quarterly churn decreases from approximately 48.02% in Q1 to 34.14% in Q4.
- Year-wise churn is displayed as 56.30% for 2010 and 31.52% for 2011.

### Geographical Analysis

- The United Kingdom has the highest displayed average customer value at approximately $2.7K.
- The United Arab Emirates follows at approximately $2.3K.
- Country-level analysis helps identify geographical differences in customer value.

*Note: Values are taken from the completed dashboard documentation and are approximate where displayed in rounded form.*

---

## 7. Business Recommendations

1. **Retain Champions:** Introduce loyalty rewards and exclusive benefits to retain high-value customers.

2. **Engage Loyal Customers:** Encourage repeat purchases through personalized offers and loyalty programs.

3. **Target At-Risk Customers:** Develop re-engagement campaigns for customers showing signs of inactivity.

4. **Reactivate Lost Customers:** Explore win-back campaigns and targeted promotions.

5. **Improve Customer Retention:** Monitor the 90-day inactivity indicator and prioritize retention activities.

6. **Focus on High-Value Markets:** Study customer behaviour in countries with higher average customer value.

7. **Monitor Revenue Trends:** Use monthly and quarterly revenue trends to support business planning and marketing decisions.

---

## 8. Key Learnings

### Microsoft Excel
- Dataset exploration.
- Data quality checks.
- Understanding transaction data.
- Preparing data for analysis.

### SQL Server
- Database and table creation.
- Data importing and querying.
- Combining multiple datasets.
- Handling missing and duplicate records.
- Data type conversion.
- Filtering, grouping, sorting, and aggregation.

### Python and Pandas
- Data manipulation and transformation.
- Missing-value and invalid-record handling.
- Datetime conversion.
- Customer-level aggregation.
- RFM calculations and scoring.
- Customer segmentation.
- Merging and exporting datasets.

### Power BI
- Data importing and modelling.
- DAX measures and KPI development.
- Data visualization.
- Interactive slicers and filtering.
- Conditional formatting.
- Bookmarks and navigation.
- Dashboard design and reporting.

### Business and Analytical Skills
- Translating business requirements into analytical questions.
- Understanding customer purchasing behaviour.
- Identifying valuable and inactive customers.
- Analyzing revenue and customer trends.
- Interpreting churn and retention metrics.
- Converting analytical findings into business recommendations.

---

## 9. Project Deliverables

- Business Requirements Document.
- Dataset exploration documentation.
- SQL database creation and cleaning scripts.
- Python data transformation and RFM analysis notebooks.
- Customer segmentation results.
- Final analytical dataset.
- Power BI Business Overview dashboard.
- Power BI RFM Analysis dashboard.
- Business insights and recommendations.

---

## 10. Project Files and Downloads

Some large files may exceed GitHub's regular browser upload limit.

Use the following links to access the large project files:

- **Power BI Dashboard and codes :** [(https://github.com/vishalkhashimpure/IKEA-Dummy-Data-Project/tree/main)]
- **Original and Final Cleaned Dataset:** [https://drive.google.com/drive/folders/1YTNlQzT-pLmPvHw2nJrYtCp4RGqtJUMs?dmr=1&ec=wgc-drive-hero-goto]

**GitHub Repository:** [Add Your Repository Link Here]

---

## 11. Conclusion

The IKEA Retail Customer Analytics project demonstrates how raw retail transaction data can be transformed into meaningful business insights through a complete data analytics workflow.

By combining Excel, SQL Server, Python, and Power BI, the project covers data exploration, data cleaning, customer-level RFM analysis, customer segmentation, churn classification, and interactive dashboard development.

The two Power BI dashboards provide complementary views of the business. The Business Overview dashboard focuses on revenue and overall customer performance, while the RFM Analysis dashboard provides deeper insights into customer purchasing behaviour, customer segments, country performance, and churn classification.

Overall, this project strengthened my technical, analytical, and business problem-solving skills while providing practical experience across the complete data analytics lifecycle.

---

### Technologies Used

`Excel` `SQL Server` `SQL` `Python` `Pandas` `Power BI` `DAX` `GitHub`

### Project Focus

`Data Cleaning` `Revenue Analysis` `RFM Analysis` `Customer Segmentation` `Churn Analysis` `Customer Analytics` `Business Intelligence`
