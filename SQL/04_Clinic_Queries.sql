SELECT
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2026
GROUP BY sales_channel
ORDER BY total_revenue DESC;


SELECT
    c.uid,
    c.name,
    c.mobile,
    SUM(cs.amount) AS total_spend
FROM clinic_sales cs
JOIN customer c ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = 2026
GROUP BY c.uid, c.name, c.mobile
ORDER BY total_spend DESC
LIMIT 10;


WITH monthly_revenue AS (
    SELECT
        MONTH(datetime) AS month_num,
        SUM(amount)     AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2026
    GROUP BY MONTH(datetime)
),
monthly_expense AS (
    SELECT
        MONTH(datetime) AS month_num,
        SUM(amount)     AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2026
    GROUP BY MONTH(datetime)
)
SELECT
    r.month_num,
    COALESCE(r.revenue, 0)                           AS revenue,
    COALESCE(e.expense, 0)                           AS expense,
    COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) AS profit,
    CASE
        WHEN COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) > 0 THEN 'profitable'
        ELSE 'not-profitable'
    END                                              AS status
FROM monthly_revenue r
LEFT JOIN monthly_expense e ON r.month_num = e.month_num
UNION
SELECT
    e.month_num,
    COALESCE(r.revenue, 0),
    COALESCE(e.expense, 0),
    COALESCE(r.revenue, 0) - COALESCE(e.expense, 0),
    CASE
        WHEN COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) > 0 THEN 'profitable'
        ELSE 'not-profitable'
    END
FROM monthly_expense e
LEFT JOIN monthly_revenue r ON e.month_num = r.month_num
ORDER BY month_num;


WITH clinic_profit AS (
    SELECT
        cl.cid,
        cl.clinic_name,
        cl.city,
        COALESCE(SUM(cs.amount), 0) - COALESCE(ex.expense_sum, 0) AS profit
    FROM clinics cl
    LEFT JOIN clinic_sales cs
           ON cl.cid = cs.cid
          AND YEAR(cs.datetime)  = 2026
          AND MONTH(cs.datetime) = 3
    LEFT JOIN (
        SELECT cid, SUM(amount) AS expense_sum
        FROM expenses
        WHERE YEAR(datetime) = 2026 AND MONTH(datetime) = 3
        GROUP BY cid
    ) ex ON cl.cid = ex.cid
    GROUP BY cl.cid, cl.clinic_name, cl.city, ex.expense_sum
),
ranked AS (
    SELECT
        city, cid, clinic_name, profit,
        RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM clinic_profit
)
SELECT city, cid, clinic_name, profit AS highest_profit
FROM ranked
WHERE rnk = 1
ORDER BY city;


WITH clinic_profit AS (
    SELECT
        cl.cid,
        cl.clinic_name,
        cl.state,
        COALESCE(SUM(cs.amount), 0) - COALESCE(ex.expense_sum, 0) AS profit
    FROM clinics cl
    LEFT JOIN clinic_sales cs
           ON cl.cid = cs.cid
          AND YEAR(cs.datetime)  = 2026
          AND MONTH(cs.datetime) = 4
    LEFT JOIN (
        SELECT cid, SUM(amount) AS expense_sum
        FROM expenses
        WHERE YEAR(datetime) = 2026 AND MONTH(datetime) = 4
        GROUP BY cid
    ) ex ON cl.cid = ex.cid
    GROUP BY cl.cid, cl.clinic_name, cl.state, ex.expense_sum
),
ranked AS (
    SELECT
        state, cid, clinic_name, profit,
        DENSE_RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM clinic_profit
)
SELECT state, cid, clinic_name, profit AS second_least_profit
FROM ranked
WHERE rnk = 2
ORDER BY state;
