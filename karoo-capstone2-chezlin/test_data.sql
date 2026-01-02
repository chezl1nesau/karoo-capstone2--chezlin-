-- ============================
-- Suppliers
-- ============================

INSERT INTO suppliers (supplier_id, supplier_name, cert_expiry_date, status)
VALUES
(1, 'Green Valley Farms', CURRENT_DATE + INTERVAL '10 days', 'Active'),
(2, 'Sunrise Organics', CURRENT_DATE - INTERVAL '5 days', 'Active'),
(3, 'Karoo Fresh', CURRENT_DATE + INTERVAL '180 days', 'Active'),
(4, 'Drylands Co-op', CURRENT_DATE + INTERVAL '365 days', 'Active');

-- ============================
-- Orders
-- ============================

INSERT INTO orders (order_id, supplier_id, order_date)
VALUES
(101, 1, CURRENT_DATE - INTERVAL '20 days'),
(102, 1, CURRENT_DATE - INTERVAL '40 days'),
(103, 3, CURRENT_DATE - INTERVAL '10 days');

-- ============================
-- Harvests
-- ============================

INSERT INTO harvests (harvest_id, supplier_id, harvest_date, yield_kg)
VALUES
(201, 1, CURRENT_DATE - INTERVAL '60 days', 1000),
(202, 1, CURRENT_DATE - INTERVAL '30 days', 950),
(203, 1, CURRENT_DATE - INTERVAL '5 days', 600),  -- yield decline

(204, 3, CURRENT_DATE - INTERVAL '20 days', 1200),
(205, 3, CURRENT_DATE - INTERVAL '5 days', 1180);
