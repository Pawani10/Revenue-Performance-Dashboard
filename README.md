# Revenue Performance Dashboard
An end-to-end analytics project on a professional services firm's revenue data (Audit, Tax, Advisory, Management, Legal), analyzed in PostgreSQL and visualized in an interactive Power BI dashboard.

# 📊 Project Overview
The dataset covers ~48,000 individual service transactions across four global branches (Americas, EMEA, APAC, Europe), tracking revenue, billable hours, department, client, and service type over FY2023. The project answers the core questions a services firm's leadership would ask:

- What is our total revenue and total billable hours?
- Which regions, departments, and clients drive the most revenue?
- How is revenue trending month-over-month?
- What share of total revenue does each region/department contribute?

# 🛠️ How the Two Tools Were Used

**PostgreSQL** was used as the analysis layer: querying the raw relational data directly to answer each business question first, using joins, CTEs, window functions (LAG), and scalar subqueries. This let me validate every number (region/department/client revenue, MoM growth, revenue share) at the source before it ever reached a chart.
**Query Access** <a href="https://github.com/Pawani10/Revenue-Performance-Dashboard/blob/main/Queries.sql"> Queries </a>

**Power BI** was used as the reporting layer: building a relational data model (services, branches, and a dedicated Date Table) and writing DAX measures to reproduce the same calculations interactively, with regional/monthly/quarterly slicers for drill-down. Where SQL answers "what happened," the dashboard makes it explorable for a non-technical stakeholder.

Key measures were computed independently in both tools and cross-checked to make sure SQL and DAX agreed on the same numbers; a way of validating the DAX logic against ground truth rather than trusting the visual alone.

<img width="1310" height="742" alt="Revenue Dashboard" src="https://github.com/user-attachments/assets/442a1bd2-dce5-4eb1-9aa9-02e287e5c9b2" />

# 🧠 Key Insights

- **Total FY2023 revenue:** **₹195.32M** across **217K billable hours**.
- **Europe leads at ₹73.69M (37.7% of revenue)**, followed by Americas (₹48.77M, 25.0%) and APAC (₹48.76M, 25.0%) running almost neck-and-neck, with EMEA trailing at ₹24.1M (12.3%).
- **Audit and Management are the top two revenue-generating departments**, together contributing the largest share of total revenue ahead of Advisory, Tax, and Legal.
-** Month-on-month revenue growth is highly volatile** (swinging between roughly -20% and +50%) rather than trending steadily upward; a signal worth digging into further (e.g. large one-off client engagements, seasonality by department).

