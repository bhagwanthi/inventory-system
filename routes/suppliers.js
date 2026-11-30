const express = require('express');
const router = express.Router();
const pool = require('../config/db');

function getInitials(name) {
    const parts = (name || '').trim().split(/\s+/).filter(Boolean);
    if (parts.length >= 2) {
        return (parts[0][0] + parts[1][0]).toUpperCase();
    }
    return (parts[0] || '?').slice(0, 2).toUpperCase();
}

router.get('/', async (req, res) => {
    const search = (req.query.search || '').trim();

    try {
        const params = [];
        let whereClause = '';

        if (search) {
            params.push(`%${search}%`);
            whereClause = 'WHERE (s.name ILIKE $1 OR s.email ILIKE $1)';
        }

        const suppliersQuery = `
            SELECT
                s.id,
                s.name,
                s.email,
                s.phone,
                s.address,
                COUNT(po.id) FILTER (WHERE po.status NOT IN ('received', 'cancelled')) AS active_orders
            FROM suppliers s
            LEFT JOIN purchase_orders po ON po.supplier_id = s.id
            ${whereClause}
            GROUP BY s.id
            ORDER BY s.name ASC
        `;

        const suppliersRes = await pool.query(suppliersQuery, params);

        const suppliers = suppliersRes.rows.map((row) => {
            const activeOrders = Number(row.active_orders);
            let orderBadge = 'badge-gray';
            if (activeOrders > 1) {
                orderBadge = 'badge-primary';
            } else if (activeOrders === 1) {
                orderBadge = 'badge-warning';
            }

            return {
                id: row.id,
                initials: getInitials(row.name),
                name: row.name,
                email: row.email || '—',
                phone: row.phone || '—',
                address: row.address || '—',
                activeOrders,
                ordersLabel: `${activeOrders} ${activeOrders === 1 ? 'order' : 'orders'}`,
                orderBadge,
            };
        });

        res.render('suppliers/index', {
            title: 'Suppliers',
            page: 'suppliers',
            suppliers,
            filters: {
                search,
            },
        });
    } catch (error) {
        console.error(error);
        res.status(500).send('Error loading suppliers');
    }
});

module.exports = router;
