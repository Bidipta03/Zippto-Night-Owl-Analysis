-- ZIPPTO NIGHT OWL ANALYSIS
-- SQL BUSINESS QUESTIONS
-- Analysis period: Since 28 September 2026


-- BUSINESS QUESTION 1
SELECT
    COUNT(*) AS total_delivered_orders,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM financial_orders
WHERE status = 'DELIVERED'
  AND is_test = 0;;

-- BUSINESS QUESTION 2
SELECT
    city,
    COUNT(*) AS total_orders,
    ROUND(SUM(gmv), 2) AS original_gmv,
    ROUND(SUM(refund_gmv), 2) AS total_refunds,
    ROUND(SUM(gmv + refund_gmv), 2) AS net_gmv
FROM financial_orders
GROUP BY city
ORDER BY net_gmv DESC;;

-- BUSINESS QUESTION 3
SELECT
    COUNT(*) AS total_orders,

    SUM(CASE
        WHEN is_night = 1 THEN 1
        ELSE 0
    END) AS night_orders,

    SUM(CASE
        WHEN is_night = 0 THEN 1
        ELSE 0
    END) AS day_orders,

    ROUND(
        100.0 * SUM(CASE
            WHEN is_night = 1 THEN 1
            ELSE 0
        END) / COUNT(*),
        2
    ) AS night_order_percentage

FROM financial_orders;;

-- BUSINESS QUESTION 4
SELECT
    CASE
        WHEN is_night = 1 THEN 'Night'
        ELSE 'Day'
    END AS order_period,

    COUNT(*) AS total_orders,

    ROUND(SUM(gmv), 2) AS original_gmv,

    ROUND(SUM(refund_gmv), 2) AS total_refunds,

    ROUND(SUM(gmv + refund_gmv), 2) AS net_gmv,

    ROUND(
        SUM(gmv + refund_gmv) / COUNT(*),
        2
    ) AS average_order_value

FROM financial_orders
GROUP BY is_night
ORDER BY is_night DESC;;

-- BUSINESS QUESTION 5
SELECT
    CASE
        WHEN is_night = 1 THEN 'Night'
        ELSE 'Day'
    END AS order_period,

    COUNT(*) AS total_orders,

    COUNT(delivered_minutes) AS orders_with_delivery_time,

    SUM(CASE
        WHEN delivered_minutes <= promised_minutes THEN 1
        ELSE 0
    END) AS on_time_orders,

    SUM(CASE
        WHEN delivered_minutes > promised_minutes THEN 1
        ELSE 0
    END) AS late_orders,

    ROUND(
        100.0 * SUM(CASE
            WHEN delivered_minutes <= promised_minutes THEN 1
            ELSE 0
        END) / COUNT(delivered_minutes),
        2
    ) AS on_time_delivery_percentage

FROM financial_orders
GROUP BY is_night
ORDER BY is_night DESC;;

-- BUSINESS QUESTION 6
SELECT
    CASE
        WHEN is_night = 1 THEN 'Night'
        ELSE 'Day'
    END AS order_period,

    COUNT(*) AS total_orders,

    ROUND(AVG(net_revenue), 2) AS avg_net_revenue,

    ROUND(AVG(rider_cost_per_order), 2) AS avg_rider_cost,

    ROUND(AVG(night_store_cost_per_order), 2) AS avg_night_store_cost,

    ROUND(AVG(total_operating_cost), 2) AS avg_operating_cost,

    ROUND(AVG(contribution_margin), 2) AS contribution_margin_per_order,

    ROUND(SUM(contribution_margin), 2) AS total_contribution_margin

FROM financial_orders
GROUP BY is_night
ORDER BY is_night DESC;;

-- BUSINESS QUESTION 7
SELECT
    city,

    COUNT(*) AS night_orders,

    ROUND(AVG(net_revenue), 2) AS avg_net_revenue,

    ROUND(AVG(night_store_cost_per_order), 2) AS avg_night_store_cost,

    ROUND(AVG(contribution_margin), 2)
        AS contribution_margin_per_order,

    ROUND(SUM(contribution_margin), 2)
        AS total_contribution_margin

FROM financial_orders

WHERE is_night = 1

GROUP BY city

ORDER BY contribution_margin_per_order ASC;;

-- BUSINESS QUESTION 8
WITH customer_night_orders AS (
    SELECT
        customer_id,
        COUNT(*) AS night_order_count
    FROM financial_orders
    WHERE is_night = 1
    GROUP BY customer_id
)

SELECT
    COUNT(*) AS total_night_customers,

    SUM(CASE
        WHEN night_order_count >= 2 THEN 1
        ELSE 0
    END) AS repeat_night_customers,

    SUM(CASE
        WHEN night_order_count = 1 THEN 1
        ELSE 0
    END) AS one_time_night_customers,

    ROUND(
        100.0 * SUM(CASE
            WHEN night_order_count >= 2 THEN 1
            ELSE 0
        END) / COUNT(*),
        2
    ) AS night_customer_repeat_rate

FROM customer_night_orders;;

-- BUSINESS QUESTION 9
SELECT
    CASE
        WHEN is_night = 1 THEN 'Night'
        ELSE 'Day'
    END AS order_period,

    COUNT(*) AS total_orders,

    SUM(CASE
        WHEN refund_gmv < 0 THEN 1
        ELSE 0
    END) AS refunded_orders,

    ROUND(
        100.0 * SUM(CASE
            WHEN refund_gmv < 0 THEN 1
            ELSE 0
        END) / COUNT(*),
        2
    ) AS refund_rate_percentage,

    ROUND(SUM(refund_gmv), 2) AS total_refund_amount

FROM financial_orders
GROUP BY is_night
ORDER BY is_night DESC;;

-- BUSINESS QUESTION 10
SELECT
    COUNT(*) AS total_cleaned_orders,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(*) - COUNT(DISTINCT order_id) AS remaining_duplicate_order_ids
FROM financial_orders;;

-- BUSINESS QUESTION 12
WITH customer_performance AS (
    SELECT
        e.customer_id,
        e.experiment_group,

        COUNT(f.order_id) AS total_orders,

        COALESCE(SUM(f.net_revenue), 0) AS total_net_revenue,

        COALESCE(SUM(f.contribution_margin), 0)
            AS total_contribution_margin,

        COALESCE(SUM(f.delivery_fee), 0) AS total_delivery_fees

    FROM experiment_assignment e

    LEFT JOIN financial_orders f
        ON e.customer_id = f.customer_id

    GROUP BY
        e.customer_id,
        e.experiment_group
)

SELECT
    experiment_group,

    COUNT(*) AS assigned_customers,

    SUM(CASE
        WHEN total_orders > 0 THEN 1
        ELSE 0
    END) AS customers_who_ordered,

    SUM(total_orders) AS total_orders,

    ROUND(
        1.0 * SUM(total_orders) / COUNT(*),
        3
    ) AS orders_per_assigned_customer,

    ROUND(
        SUM(total_net_revenue) / COUNT(*),
        2
    ) AS net_revenue_per_assigned_customer,

    ROUND(
        SUM(total_contribution_margin) / COUNT(*),
        2
    ) AS contribution_per_assigned_customer,

    ROUND(
        SUM(total_contribution_margin) /
        NULLIF(SUM(total_orders), 0),
        2
    ) AS contribution_per_order,

    ROUND(
        SUM(total_delivery_fees) /
        NULLIF(SUM(total_orders), 0),
        2
    ) AS average_delivery_fee_per_order

FROM customer_performance

GROUP BY experiment_group
ORDER BY experiment_group;;

-- BUSINESS QUESTION 11:
-- UTC timestamp count was verified using Python on the raw orders.csv file.
-- Result: 102224 UTC timestamp rows out of 340249.
