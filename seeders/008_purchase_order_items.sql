-- ==========================================
-- SEEDER 008: PURCHASE ORDER ITEMS
-- Table: purchase_order_items
-- Dependencies: purchase_orders, products
-- ==========================================

INSERT INTO purchase_order_items (purchase_order_id, product_id, quantity_ordered, unit_price)
SELECT
    po.id AS purchase_order_id,
    p.id  AS product_id,
    v.quantity_ordered,
    v.unit_price
FROM (
    VALUES
        ('[PO-2026-001] Q4 peripherals restock for Main Distribution Center', 'ELEC-1001', 60.000::NUMERIC(12,3),  29.99::NUMERIC(12,2)),
        ('[PO-2026-001] Q4 peripherals restock for Main Distribution Center', 'ELEC-1002', 20.000::NUMERIC(12,3),  79.50::NUMERIC(12,2)),
        ('[PO-2026-002] Monthly copy paper replenishment',                    'OFFC-3001', 35.000::NUMERIC(12,3),  42.00::NUMERIC(12,2)),
        ('[PO-2026-003] West Coast Hub ergonomic furniture order',            'FURN-4001',  4.000::NUMERIC(12,3), 420.00::NUMERIC(12,2)),
        ('[PO-2026-003] West Coast Hub ergonomic furniture order',            'FURN-4002',  8.000::NUMERIC(12,3), 265.00::NUMERIC(12,2)),
        ('[PO-2026-004] Networking switches and keyboards replenishment',     'ELEC-1002', 15.000::NUMERIC(12,3),  79.50::NUMERIC(12,2)),
        ('[PO-2026-004] Networking switches and keyboards replenishment',     'NETW-2001', 10.000::NUMERIC(12,3), 189.00::NUMERIC(12,2)),
        ('[PO-2026-005] Holiday corrugated box stockup',                      'PACK-5001', 50.000::NUMERIC(12,3),  34.75::NUMERIC(12,2)),
        ('[PO-2026-006] Urgent thermal labels reorder for East Coast Depot',  'OFFC-3002', 25.000::NUMERIC(12,3),  18.50::NUMERIC(12,2)),
        ('[PO-2026-007] Cancelled duplicate standing desk order',             'FURN-4001',  2.000::NUMERIC(12,3), 420.00::NUMERIC(12,2))
) AS v(po_notes, sku, quantity_ordered, unit_price)
JOIN purchase_orders po ON po.notes = v.po_notes
JOIN products        p  ON p.sku    = v.sku
WHERE NOT EXISTS (
    SELECT 1
    FROM purchase_order_items poi
    WHERE poi.purchase_order_id = po.id
      AND poi.product_id = p.id
);
