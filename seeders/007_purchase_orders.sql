-- ==========================================
-- SEEDER 007: PURCHASE ORDERS
-- Table: purchase_orders
-- Dependencies: suppliers
-- ==========================================

INSERT INTO purchase_orders (supplier_id, order_date, expected_delivery_date, status, notes)
SELECT
    s.id AS supplier_id,
    v.order_date,
    v.expected_delivery_date,
    v.status,
    v.notes
FROM (
    VALUES
        ('orders@apextech.example.com',    '2026-11-01'::DATE, '2026-11-08'::DATE, 'received',           '[PO-2026-001] Q4 peripherals restock for Main Distribution Center'),
        ('sales@metrooffice.example.com',  '2026-11-05'::DATE, '2026-11-12'::DATE, 'received',           '[PO-2026-002] Monthly copy paper replenishment'),
        ('supply@ergospace.example.com',   '2026-11-15'::DATE, '2026-11-25'::DATE, 'partially_received', '[PO-2026-003] West Coast Hub ergonomic furniture order'),
        ('orders@apextech.example.com',    '2026-11-22'::DATE, '2026-12-02'::DATE, 'ordered',            '[PO-2026-004] Networking switches and keyboards replenishment'),
        ('support@swiftpack.example.com',  '2026-11-26'::DATE, '2026-12-04'::DATE, 'approved',           '[PO-2026-005] Holiday corrugated box stockup'),
        ('sales@metrooffice.example.com',  '2026-11-29'::DATE, '2026-12-06'::DATE, 'pending',            '[PO-2026-006] Urgent thermal labels reorder for East Coast Depot'),
        ('supply@ergospace.example.com',   '2026-11-10'::DATE, '2026-11-20'::DATE, 'cancelled',          '[PO-2026-007] Cancelled duplicate standing desk order')
) AS v(supplier_email, order_date, expected_delivery_date, status, notes)
JOIN suppliers s ON s.email = v.supplier_email
WHERE NOT EXISTS (
    SELECT 1
    FROM purchase_orders po
    WHERE po.supplier_id = s.id
      AND po.order_date = v.order_date
      AND po.notes IS NOT DISTINCT FROM v.notes
);
