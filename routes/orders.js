const express = require('express');
const router = express.Router();
const pool = require('../config/db');

const STATUS_META = {
    pending:            { label: 'Pending',            badge: 'badge-warning' },
    approved:           { label: 'Approved',           badge: 'badge-primary' },
    ordered:            { label: 'Ordered',            badge: 'badge-primary' },
    partially_received: { label: 'Partially Received', badge: 'badge-warning' },
    received:           { label: 'Received',           badge: 'badge-success' },
    cancelled:          { label: 'Cancelled',          badge: 'badge-danger' },
};

router.get('/', async (req, res) => {
    const requestedStatus = (req.query.status || '').trim().toLowerCase();
    const activeStatus = Object.prototype.hasOwnProperty.call(STATUS_META, requestedStatus)
        ? requestedStatus
        : 'all';

    try {
        const params = [];
        let whereClause = '';

        if (activeStatus !== 'all') {
            params.push(activeStatus);
            whereClause = 'WHERE po.status = $1';
        }

        const ordersQuery = `
            SELECT
                po.id,
                s.name AS supplier_name,
                TO_CHAR(po.order_date, 'YYYY-MM-DD') AS order_date,
                COALESCE(TO_CHAR(po.expected_delivery_date, 'YYYY-MM-DD'), '—') AS expected_delivery_date,
                po.status,
                COUNT(poi.id) AS item_count
            FROM purchase_orders po
            JOIN suppliers s ON s.id = po.supplier_id
            LEFT JOIN purchase_order_items poi ON poi.purchase_order_id = po.id
            ${whereClause}
            GROUP BY po.id, s.name
            ORDER BY po.order_date DESC, po.id DESC
        `;

        const ordersRes = await pool.query(ordersQuery, params);

        const orders = ordersRes.rows.map((row) => {
            const meta = STATUS_META[row.status] || { label: row.status, badge: 'badge-gray' };
            const itemCount = Number(row.item_count);
            return {
                id: row.id,
                orderNumber: `#PO-${String(row.id).padStart(4, '0')}`,
                supplierName: row.supplier_name,
                orderDate: row.order_date,
                expectedDeliveryDate: row.expected_delivery_date,
                itemCount,
                itemLabel: `${itemCount} ${itemCount === 1 ? 'item' : 'items'}`,
                statusLabel: meta.label,
                statusBadge: meta.badge,
            };
        });

        const statusTabs = [
            { key: 'all', label: 'All' },
            ...Object.entries(STATUS_META).map(([key, meta]) => ({ key, label: meta.label })),
        ];

        res.render('orders/index', {
            title: 'Orders',
            page: 'orders',
            orders,
            statusTabs,
            activeStatus,
        });
    } catch (error) {
        console.error(error);
        res.status(500).send('Error loading purchase orders');
    }
});

module.exports = router;
