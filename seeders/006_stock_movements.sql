-- ==========================================
-- SEEDER 006: STOCK MOVEMENTS
-- Table: stock_movements
-- Dependencies: products, warehouses
-- ==========================================

INSERT INTO stock_movements (product_id, warehouse_id, movement_type, quantity, notes, created_at)
SELECT
    p.id AS product_id,
    w.id AS warehouse_id,
    v.movement_type,
    v.quantity,
    v.notes,
    v.created_at
FROM (
    VALUES
        ('ELEC-1001', 'Main Distribution Center', 'stock_in',   60.000::NUMERIC(12,3), 'Received initial batch via [GRN-2026-001]',               '2026-11-07 10:35:00'::TIMESTAMP),
        ('ELEC-1001', 'Main Distribution Center', 'stock_out',  15.000::NUMERIC(12,3), 'Issued to corporate IT onboarding kit',                   '2026-11-10 14:20:00'::TIMESTAMP),
        ('ELEC-1002', 'Main Distribution Center', 'stock_in',   20.000::NUMERIC(12,3), 'Received initial batch via [GRN-2026-001]',               '2026-11-07 10:40:00'::TIMESTAMP),
        ('ELEC-1002', 'Main Distribution Center', 'stock_out',  12.000::NUMERIC(12,3), 'Transferred to regional sales office',                    '2026-11-14 09:15:00'::TIMESTAMP),
        ('NETW-2002', 'Main Distribution Center', 'stock_in',    8.000::NUMERIC(12,3), 'Initial Cat6 bulk cable rolls stocked',                   '2026-11-02 11:00:00'::TIMESTAMP),
        ('NETW-2002', 'Main Distribution Center', 'stock_out',   1.500::NUMERIC(12,3), 'Consumed 1.5 rolls for warehouse network expansion',      '2026-11-18 16:00:00'::TIMESTAMP),
        ('OFFC-3001', 'Main Distribution Center', 'stock_in',   35.000::NUMERIC(12,3), 'Received paper cases via [GRN-2026-002]',                 '2026-11-11 14:25:00'::TIMESTAMP),
        ('OFFC-3001', 'Main Distribution Center', 'adjustment',  5.000::NUMERIC(12,3), 'Cycle count adjustment for 5 water-damaged cases',        '2026-11-19 17:10:00'::TIMESTAMP),
        ('FURN-4002', 'West Coast Hub',           'stock_in',    3.000::NUMERIC(12,3), 'Partial chair shipment received via [GRN-2026-003]',      '2026-11-24 09:50:00'::TIMESTAMP),
        ('PACK-5001', 'East Coast Depot',         'stock_in',   40.000::NUMERIC(12,3), 'Opening corrugated box stock allocation',                 '2026-11-03 08:45:00'::TIMESTAMP)
) AS v(sku, warehouse_name, movement_type, quantity, notes, created_at)
JOIN products   p ON p.sku  = v.sku
JOIN warehouses w ON w.name = v.warehouse_name
WHERE NOT EXISTS (
    SELECT 1
    FROM stock_movements sm
    WHERE sm.product_id = p.id
      AND sm.warehouse_id = w.id
      AND sm.movement_type = v.movement_type
      AND sm.quantity = v.quantity
      AND sm.notes IS NOT DISTINCT FROM v.notes
);
