CREATE TABLE branches (
    branch_id   VARCHAR(2)  PRIMARY KEY,
    country     VARCHAR(50) NOT NULL,
    region      VARCHAR(20) NOT NULL
);

CREATE TABLE services (
    service_id           INT             PRIMARY KEY,
    service_type_id      INT             NOT NULL,
    client_name          VARCHAR(50)     NOT NULL,
    hours                INT             NOT NULL,
    service_date         DATE            NOT NULL,
    service_time         TIME            NOT NULL,
    hourly_rate          NUMERIC(10,2)   NOT NULL,
    total_revenue        NUMERIC(12,2)   NOT NULL,
    branch_id            VARCHAR(2)      NOT NULL REFERENCES branches(branch_id),
    department           VARCHAR(20)     NOT NULL,
    service_description  VARCHAR(50)     NOT NULL
);

ALTER DATABASE "Data" SET datestyle = 'DMY, ISO';


-- Revenue by region
SELECT
    b.region,
    s.service_date AS Service_Date,
    SUM(s.total_revenue) AS total_revenue
FROM public.services s
JOIN public.branches b ON s.branch_id = b.branch_id
GROUP BY b.region
ORDER BY total_revenue DESC;


-- Revenue by department
SELECT
    department,
    SUM(total_revenue) AS total_revenue
FROM public.services
GROUP BY department
ORDER BY total_revenue DESC;

-- Revenue by client
SELECT
    client_name,
    SUM(total_revenue) AS total_revenue
FROM public.services
GROUP BY client_name
ORDER BY total_revenue DESC;

-- Total Revenue
SELECT
    SUM(total_revenue) AS total_revenue
FROM public.services;

-- Total working hours
SELECT
    SUM(hours) AS total_hours
FROM public.services;

--Revenue per dept over overall revenue
SELECT 
    department,
    SUM(total_revenue) AS dept_revenue,
    CONCAT(ROUND(SUM(total_revenue) * 100.0 / (SELECT SUM(total_revenue) FROM public.services), 2),'%') AS revenue_percent
FROM public.services
GROUP BY department
ORDER BY revenue_percent DESC;

--Month on Month revenue increase
WITH monthly_revenue AS (
    SELECT
        TO_CHAR(service_date, 'YYYY-MM') AS month,
        SUM(total_revenue) AS revenue
    FROM public.services
    GROUP BY TO_CHAR(service_date, 'YYYY-MM')
),
revenue_comparison AS (
    SELECT
        month,
        revenue,
        LAG(revenue) OVER (ORDER BY month) AS prev_month_revenue
    FROM monthly_revenue
)
SELECT
    month,
    revenue,
    prev_month_revenue,
    ROUND(
        ((revenue - prev_month_revenue) / prev_month_revenue) * 100,
        2
    ) AS revenue_percent_increase
FROM revenue_comparison
WHERE prev_month_revenue IS NOT NULL;