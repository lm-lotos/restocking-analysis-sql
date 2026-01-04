-- Restocking analysis (оптимізований запит)
-- Тема: DB (Оптимізація запитів, EXISTS)

-- 1. Агрегуємо продажі по кожному продукту
WITH sales_data AS (
    SELECT
        oi.product_id,
        SUM(oi.quantity) AS total_sold,
        SUM(oi.price * oi.quantity) AS revenue
    FROM order_items oi
    GROUP BY oi.product_id
)

-- 2. Основний запит для аналізу поповнення запасів
SELECT
    p.product_name,
    p.category,
    w.location AS warehouse_location,
    p.stock_quantity AS current_stock,

    -- середні щоденні продажі (умовно: за 8 днів)
    ROUND(COALESCE(sd.total_sold / 8.0, 0), 2) AS avg_daily_sales,

    -- скільки днів вистачить запасу
    CASE
        WHEN COALESCE(sd.total_sold, 0) = 0 THEN 999
        ELSE ROUND(p.stock_quantity / (sd.total_sold / 8.0), 1)
    END AS days_remaining,

    -- потенційна втрата доходу
    ROUND(COALESCE(sd.revenue, 0), 2) AS potential_revenue_loss,

    -- рейтинг поповнення запасів
    RANK() OVER (
        ORDER BY p.stock_quantity ASC, sd.total_sold DESC
    ) AS restock_rank

FROM products p
JOIN warehouses w
    ON w.warehouse_id = p.warehouse_id
LEFT JOIN sales_data sd
    ON sd.product_id = p.product_id

-- оптимізація: беремо тільки товари з історією продажів
WHERE EXISTS (
    SELECT 1
    FROM order_items oi2
    WHERE oi2.product_id = p.product_id
)

ORDER BY restock_rank
LIMIT 5;