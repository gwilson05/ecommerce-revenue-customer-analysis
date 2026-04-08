# **E-Commerce Revenue & Customer Behavior Analysis**

## **Project Overview**

This project analyzes e-commerce transaction data to evaluate revenue performance, customer behavior, and sales trends. Using SQL, I joined and transformed multiple relational tables to create a clean analytical dataset and calculate key metrics such as total revenue, customer lifetime value (LTV), and product performance.

The objective of this analysis was to identify key revenue drivers, understand customer purchasing patterns, and generate insights to support data-driven business decisions.

---

## **Business Questions**

* What is the total revenue generated?  
* Who are the highest-value customers?  
* Which products and categories drive the most revenue?  
* What is the total order volume and cancellation rate?  
* How does revenue change over time (monthly & seasonal trends)?  
* What customer segments can be identified based on purchasing behavior?

---

## **Dataset**

This project uses the Brazilian E-Commerce Public Dataset provided by Olist (available on Kaggle).

The dataset includes:

* customers  
* orders  
* order\_items  
* products  
* payments

To accurately track repeat customers, analysis was conducted using `customer_unique_id` rather than order-level IDs.

---

## **Methodology**

* Joined multiple tables (orders, customers, products, payments) to create a unified dataset  
* Aggregated payment data at the order level to prevent revenue duplication  
* Built customer-level metrics, including:  
  * Customer Lifetime Value (LTV)  
  * Order frequency  
  * Average Order Value (AOV)  
      
* Average Order Value (AOV) was calculated using delivered orders only to reflect completed transactions and avoid distortion from canceled orders.  
* Performed product and category-level revenue analysis  
* Conducted time-based analysis to identify monthly and seasonal trends  
* Developed customer segments using defined business rules  
* All revenue calculations were filtered to delivered orders to ensure accuracy and reflect completed transactions.

## ---

**Python Analysis**

Python was used to validate SQL results and perform additional exploratory analysis. Using pandas, customer-level metrics such as total revenue, order frequency, and average order value were reconstructed to ensure consistency across tools.

Further analysis was conducted to evaluate customer distribution and revenue contribution by segment, providing deeper insight into how different customer groups impact overall business performance.

Matplotlib was used to visualize trends and validate patterns identified in Tableau.

---

**Dashboard**

The analysis was visualized using Tableau to highlight key business metrics, revenue trends, and customer segmentation.

\#\#\# Dashboard Overview  
\!\[Dashboard Overview\](dashboard-screenshots/dashboard-overview.png)

\#\#\# Revenue Trend  
\!\[Revenue Trend\](dashboard-screenshots/revenue-trend.png)

\#\#\# Revenue Contribution by Customer Segment  
\!\[Revenue Contribution by Customer Segment\](dashboard-screenshots/customer-segmentation.png)

---

## **Key Findings**

### **Revenue Performance**

* Total revenue generated: **$16,008,872.12**  
* Revenue shows a consistent upward trend over time, indicating strong platform growth and increasing customer demand.  
* While 88.93% of customers fall into the low-value segment, they contribute only 59.74% of total revenue. In contrast, mid- and high-value customers, though representing just 11.07% of the customer base, generate over 40% of total revenue.  
* Mid-value customers (9.84%) contribute 28.46% of revenue  
* High-value customers (1.23%) contribute 11.80% of revenue

This highlights a significant revenue concentration among higher-value customers and suggests strong opportunities for targeted retention and upselling strategies.

---

### **Customer Insights**

* Revenue is highly concentrated among a small group of customers  
* The top customer spent **$13,664 in a single order**, significantly exceeding the average  
* This highlights the significant impact that high-value outliers can have on overall revenue performance.

---

### **Customer Behavior**

Two primary customer patterns emerged:

* **High-value, low-frequency buyers** (large one-time purchases)  
* **Frequent, low-spend buyers** (repeat customers with smaller orders)

These patterns suggest the need for different strategies tailored to each group.

---

### **Product & Category Performance**

* Top product generated **$63,885** in revenue  
* Highest-performing category: **beauty & health**  
* Other strong categories include **electronics accessories**

These categories are key revenue drivers and should be prioritized.

---

### **Order Metrics**

* Total orders: **99,441 (all orders)**   
* Cancellation rate: **0.63%**

The low cancellation rate suggests efficient fulfillment and operational stability.

---

### **Seasonal Trends**

* Lowest revenue: Winter 2016  
* Highest revenue: Spring 2018  
* Clear upward trend with seasonal fluctuations

This indicates both business growth and predictable demand patterns.

---

### **Customer Segmentation**

Customers were grouped into:

* **High Value –** high total revenue  
* **Mid Value –** moderate total revenue  
* **Low Value –** lower total revenue

These segments were defined using customer lifetime value and order frequency to reflect both spending behavior and engagement.

---

## **Business Recommendations**

* Increase average order value by targeting frequent buyers with bundling and spend-based incentives  
* Retain high-value customers through loyalty programs and personalized marketing  
* Focus marketing and inventory on top-performing categories such as beauty & health  
* Upsell high-value one-time buyers and increase repeat customer spend through complementary product recommendations  
* Use seasonal trends to optimize inventory planning and promotional timing

---

## **Project Workflow**

1. Data Setup – Loaded and explored raw datasets  
2. SQL Analysis – Built queries to join tables and calculate business metrics  
3. Data Validation – Ensured accuracy of joins and aggregations  
4. Analysis – Interpreted results to identify trends and insights  
5. Python Analysis – Validated and extended insights using pandas  
6. Documentation – Communicated findings and recommendations

---

## **Conclusion**

This project demonstrates how structured SQL analysis combined with business-focused thinking can uncover key revenue drivers and customer behavior patterns.

These insights can support strategic decisions aimed at improving customer retention, increasing revenue per customer, and optimizing overall business performance.

---

# **Tools Used**

# \- SQL 

# \- Tableau 

# \- Python (pandas, matplotlib)

