-- ==========================================
-- SEEDER 010: GOODS RECEIPT ITEMS
-- Table: goods_receipt_items
-- Dependencies: goods_receipts, purchase_order_items
-- ==========================================

INSERT INTO goods_receipt_items (goods_receipt_id, purchase_order_item_id, quantity_received)
SELECT
    gr.id  AS goods_receipt_id,
    poi.id AS purchase_order_item_id,
    v.quantity_received
FROM (
    VALUES
        ('[GRN-2026-001] Full delivery received in good condition',                      'ELEC-1001', 60.000::NUMERIC(12,3)),
        ('[GRN-2026-001] Full delivery received in good condition',                      'ELEC-1002', 20.000::NUMERIC(12,3)),
        ('[GRN-2026-002] All 35 paper cases checked and stored',                         'OFFC-3001', 35.000::NUMERIC(12,3)),
        ('[GRN-2026-003] Partial shipment: 3 of 8 chairs received; desks backordered',   'FURN-4002',  3.000::NUMERIC(12,3))
) AS v(grn_notes, sku, quantity_received)
JOIN goods_receipts       gr  ON gr.notes = v.grn_notes
JOIN products             p   ON p.sku    = v.sku
JOIN purchase_order_items poi ON poi.purchase_order_id = gr.purchase_order_id
                             AND poi.product_id = p.id
WHERE NOT EXISTS (
    SELECT 1
    FROM goods_receipt_items gri
    WHERE gri.goods_receipt_id = gr.id
      AND gri.purchase_order_item_id = poi.id
);
