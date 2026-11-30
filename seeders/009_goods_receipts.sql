-- ==========================================
-- SEEDER 009: GOODS RECEIPTS
-- Table: goods_receipts
-- Dependencies: purchase_orders, warehouses
-- ==========================================

INSERT INTO goods_receipts (purchase_order_id, warehouse_id, received_date, notes)
SELECT
    po.id AS purchase_order_id,
    w.id  AS warehouse_id,
    v.received_date,
    v.notes
FROM (
    VALUES
        ('[PO-2026-001] Q4 peripherals restock for Main Distribution Center', 'Main Distribution Center', '2026-11-07 10:30:00'::TIMESTAMP, '[GRN-2026-001] Full delivery received in good condition'),
        ('[PO-2026-002] Monthly copy paper replenishment',                    'Main Distribution Center', '2026-11-11 14:15:00'::TIMESTAMP, '[GRN-2026-002] All 35 paper cases checked and stored'),
        ('[PO-2026-003] West Coast Hub ergonomic furniture order',            'West Coast Hub',           '2026-11-24 09:45:00'::TIMESTAMP, '[GRN-2026-003] Partial shipment: 3 of 8 chairs received; desks backordered')
) AS v(po_notes, warehouse_name, received_date, notes)
JOIN purchase_orders po ON po.notes = v.po_notes
JOIN warehouses      w  ON w.name   = v.warehouse_name
WHERE NOT EXISTS (
    SELECT 1
    FROM goods_receipts gr
    WHERE gr.purchase_order_id = po.id
      AND gr.warehouse_id = w.id
      AND gr.notes IS NOT DISTINCT FROM v.notes
);
