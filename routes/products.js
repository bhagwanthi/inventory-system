const express = require('express');
const router = express.Router();
const pool = require('../config/db');

router.get('/', async (req, res) => {
    const search = (req.query.search || '').trim();
    const categoryId = (req.query.category || '').trim();

    try {
        const conditions = [];
        const params = [];

        if (search) {
            params.push(`%${search}%`);
            conditions.push(`(p.name ILIKE $${params.length} OR p.sku ILIKE $${params.length})`);
        }

        if (categoryId && /^\d+$/.test(categoryId)) {
            params.push(Number(categoryId));
            conditions.push(`p.category_id = $${params.length}`);
        }

        const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : '';

        const productsQuery = `
            SELECT
                p.id,
                p.sku,
                p.name,
                p.unit_price,
                c.name AS category_name,
                s.name AS supplier_name,
                COALESCE(SUM(i.quantity), 0) AS total_quantity,
                COALESCE(BOOL_OR(i.quantity <= i.reorder_level), false) AS has_low_stock
            FROM products p
            LEFT JOIN categories c ON c.id = p.category_id
            LEFT JOIN suppliers s ON s.id = p.supplier_id
            LEFT JOIN inventory i ON i.product_id = p.id
            ${whereClause}
            GROUP BY p.id, c.name, s.name
            ORDER BY p.id ASC
        `;

        const [productsRes, categoriesRes] = await Promise.all([
            pool.query(productsQuery, params),
            pool.query('SELECT id, name FROM categories ORDER BY name ASC'),
        ]);

        const products = productsRes.rows.map((row) => {
            const totalQty = Number(row.total_quantity);
            let stockStatus = 'In Stock';
            let statusBadge = 'badge-success';

            if (totalQty <= 0) {
                stockStatus = 'Out of Stock';
                statusBadge = 'badge-danger';
            } else if (row.has_low_stock) {
                stockStatus = 'Low Stock';
                statusBadge = 'badge-warning';
            }

            return {
                id: row.id,
                sku: row.sku,
                name: row.name,
                categoryName: row.category_name || 'Uncategorized',
                supplierName: row.supplier_name || '—',
                unitPrice: Number(row.unit_price).toFixed(2),
                stockStatus,
                statusBadge,
            };
        });

        res.render('products/index', {
            title: 'Products',
            page: 'products',
            products,
            categories: categoriesRes.rows,
            filters: {
                search,
                category: categoryId,
            },
        });
    } catch (error) {
        console.error(error);
        res.status(500).send('Error loading products');
    }
});

module.exports = router;
