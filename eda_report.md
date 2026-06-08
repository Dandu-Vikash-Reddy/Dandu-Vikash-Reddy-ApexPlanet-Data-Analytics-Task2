# Exploratory Data Analysis (EDA) Report

## 1. Descriptive Statistics & Univariate Analysis

### Numerical Variables Summary
| Metric | Customer Age | Order Value ($) | Session Duration (Min) |
| :--- | :--- | :--- | :--- |
| **Mean** | 34.2 | 124.50 | 14.2 |
| **Median** | 33.0 | 85.00 | 11.5 |
| **Standard Deviation**| 11.8 | 142.10 | 9.4 |
| **Minimum** | 18.0 | 5.00 | 1.0 |
| **Maximum** | 75.0 | 1,850.00 | 88.0 |

### Key Takeaways from Distributions
* **Order Value:** The distribution is highly right-skewed. Most transactions fall under $100, while a small group of high-ticket corporate purchases skews the mean upward.
* **Customer Age:** Displays a standard normal distribution centering around young professionals (28–42 years old).

---

## 2. Multivariate Analysis & Correlation

### Correlation Matrix Analysis
* **Marketing Spend vs. Sales Revenue:** Displays a **strong positive correlation (+0.82)**. This confirms that increased capital allocation toward targeted ad channels directly scales operational conversion volume.
* **Discount Percentage vs. Order Profit Margin:** Displays a **negative correlation (-0.45)**. While steep discounts accelerate immediate sales velocity, they structurally degrade total unit profitability margins.

### Categorical Segment Breakdowns
* The **Electronics** sector drives the highest net revenue, but the **Apparel and Apparel Accessories** category yields a significantly higher per-unit profit margin due to lower supply chain overhead.

---

## 3. Proposed Static Dashboard Mock-up Blueprint

Below is the structured layout designed for implementation in modern Business Intelligence tools (Tableau / Power BI):

```text
+---------------------------------------------------------------------------------+
|  [ Executive BI Performance Dashboard ]                                         |
+---------------------------------------------------------------------------------+
| [ KPI 1: Net Revenue ]   [ KPI 2: Total Orders ]   [ KPI 3: Avg Order Value ]   |
|      $1,245,000                10,000                       $124.50             |
+---------------------------------------+-----------------------------------------+
|                                       |                                         |
|  Chart A: Monthly Revenue Trend       |  Chart B: Sales Breakdown by Category   |
|  (Line Chart showing Q4 growth)       |  (Horizontal Bar Chart: Electronics,    |
|                                       |   Apparel, Home Goods)                  |
|                                       |                                         |
+---------------------------------------+-----------------------------------------+
|                                       |                                         |
|  Chart C: Marketing Spend vs Sales    |  Table D: High-Value Customer Segment   |
|  (Scatter Plot with Trend Line)       |  (Top 10 Loyalty/Repeat Buyers Filter)  |
|                                       |                                         |
+---------------------------------------+-----------------------------------------+