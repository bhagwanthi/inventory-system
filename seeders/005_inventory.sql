-- ==========================================
-- SEEDER 005: INVENTORY
-- Table: inventory
-- Dependencies: products, warehouses
-- ==========================================

INSERT INTO inventory (product_id, warehouse_id, quantity, reorder_level)
SELECT
    p.id AS product_id,
    w.id AS warehouse_id,
    v.quantity,
    v.reorder_level
FROM (
    VALUES
        ('ELEC-1001', 'Main Distribution Center', 45.000::NUMERIC(12,3), 15.000::NUMERIC(12,3)),
        ('ELEC-1002', 'Main Distribution Center',  8.000::NUMERIC(12,3), 10.000::NUMERIC(12,3)),
        ('ELEC-1003', 'Main Distribution Center', 12.000::NUMERIC(12,3),  5.000::NUMERIC(12,3)),
        ('NETW-2001', 'Main Distribution Center',  4.000::NUMERIC(12,3),  5.000::NUMERIC(12,3)),
        ('NETW-2002', 'Main Distribution Center',  6.500::NUMERIC(12,3),  3.000::NUMERIC(12,3)),
        ('OFFC-3001', 'Main Distribution Center', 30.000::NUMERIC(12,3), 20.000::NUMERIC(12,3)),
        ('FURN-4001', 'Main Distribution Center',  5.000::NUMERIC(12,3),  5.000::NUMERIC(12,3)),
        ('PACK-5001', 'Main Distribution Center', 60.000::NUMERIC(12,3), 25.000::NUMERIC(12,3)),
        ('ELEC-1001', 'West Coast Hub',           25.000::NUMERIC(12,3), 10.000::NUMERIC(12,3)),
        ('FURN-4002', 'West Coast Hub',            3.000::NUMERIC(12,3),  6.000::NUMERIC(12,3)),
        ('OFFC-3002', 'East Coast Depot',          0.000::NUMERIC(12,3), 10.000::NUMERIC(12,3)),
        ('PACK-5001', 'East Coast Depot',         40.000::NUMERIC(12,3), 15.000::NUMERIC(12,3))
) AS v(sku, warehouse_name, quantity, reorder_level)
JOIN products   p ON p.sku  = v.sku
JOIN warehouses w ON w.name = v.warehouse_name
ON CONFLICT (product_id, warehouse_id) DO NOTHING;
