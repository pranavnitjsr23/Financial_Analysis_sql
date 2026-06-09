USE banking;

CREATE TABLE financial_table (
    company_id INT,
    company_name VARCHAR(150),
    industry VARCHAR(60),
    region VARCHAR(60),
    country VARCHAR(60),

    year SMALLINT,
    quarter TINYINT,
    month TINYINT,

    revenue DECIMAL(18,2),
    cost DECIMAL(18,2),
    operating_expenses DECIMAL(18,2),

    esg_score DECIMAL(5,2),
    environmental_score DECIMAL(5,2),
    social_score DECIMAL(5,2),
    governance_score DECIMAL(5,2),

    debt_to_equity DECIMAL(6,2),
    roe DECIMAL(6,2),
    roa DECIMAL(6,2)
);

CREATE VIEW financial_analysis AS
SELECT
    *,

    revenue - cost AS gross_profit,

    revenue - cost - operating_expenses AS net_profit,

    ROUND(
        ((revenue - cost) / revenue) * 100,
        2
    ) AS gross_margin_pct,

    ROUND(
        ((revenue - cost - operating_expenses) / revenue) * 100,
        2
    ) AS net_margin_pct,

    ROUND(cost / revenue,4) AS cost_revenue_ratio,

    ROUND(
        operating_expenses / revenue,
        4
    ) AS opex_revenue_ratio,

    CASE
        WHEN esg_score >= 75 THEN 'High ESG'
        WHEN esg_score >= 50 THEN 'Medium ESG'
        ELSE 'Low ESG'
    END AS esg_tier,

    CASE
        WHEN debt_to_equity > 2.5 THEN 'High Leverage'
        WHEN debt_to_equity > 1.5 THEN 'Medium Leverage'
        ELSE 'Low Leverage'
    END AS leverage_flag,

    CASE
        WHEN roa >= 8 THEN 'Strong'
        WHEN roa >= 3 THEN 'Normal'
        ELSE 'Weak'
    END AS performance_flag

FROM financial_table;

-- Top 10 companies by net margin
SELECT
    company_name,
    AVG(
        ((revenue-cost-operating_expenses)/revenue)*100
    ) AS avg_net_margin
FROM financial_table
GROUP BY company_name
ORDER BY avg_net_margin DESC
LIMIT 10;
-- Industry-wise revenue
SELECT
    industry,
    SUM(revenue) AS total_revenue
FROM financial_table
GROUP BY industry;

-- Highest ESG companies
SELECT
    company_name,
    esg_score
FROM financial_table
ORDER BY esg_score DESC
LIMIT 20;

-- Revenue by region
SELECT
    region,
    SUM(revenue)
FROM financial_table
GROUP BY region;

-- Roe vs ESG Analysis
SELECT
    industry,
    AVG(roe) AS avg_roe,
    AVG(esg_score) AS avg_esg
FROM financial_table
GROUP BY industry;

-- ESG vs profitability
SELECT
    esg_tier,
    AVG(net_margin_pct)
FROM financial_analysis
GROUP BY esg_tier;

-- Best industry
SELECT
    industry,
    AVG(net_margin_pct)
FROM financial_analysis
GROUP BY industry
ORDER BY AVG(net_margin_pct) DESC;