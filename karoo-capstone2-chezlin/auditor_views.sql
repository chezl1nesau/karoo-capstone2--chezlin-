-- =====================================================
-- Supplier Health Monitoring View
-- =====================================================

CREATE OR REPLACE VIEW v_supplier_health AS
SELECT
    s.supplier_id,
    s.supplier_name,
    s.cert_expiry_date,
    s.status AS current_status,

    CASE
        WHEN s.cert_expiry_date IS NULL THEN 'Unknown'
        WHEN s.cert_expiry_date < CURRENT_DATE THEN 'Expired'
        WHEN s.cert_expiry_date <= CURRENT_DATE + INTERVAL '30 days' THEN 'Expiring Soon'
        ELSE 'Valid'
    END AS cert_status,

    COUNT(o.order_id) FILTER (
        WHERE o.order_date >= CURRENT_DATE - INTERVAL '90 days'
    ) AS orders_90d,

    h.yield_kg AS latest_yield,

    AVG(h.yield_kg) OVER (
        PARTITION BY h.supplier_id
        ORDER BY h.harvest_date
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS rolling_avg_yield

FROM suppliers s
LEFT JOIN orders o
    ON s.supplier_id = o.supplier_id
LEFT JOIN (
    SELECT DISTINCT ON (supplier_id)
        supplier_id,
        harvest_date,
        yield_kg
    FROM harve
