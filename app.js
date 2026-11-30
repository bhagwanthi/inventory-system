require('dotenv').config();
const express = require('express');
const path = require('path');
const pool = require('./config/db');

const productsRouter  = require('./routes/products');
const ordersRouter    = require('./routes/orders');
const suppliersRouter = require('./routes/suppliers');

const app = express();

app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));
app.use(express.static(path.join(__dirname, 'public')));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.use('/products',  productsRouter);
app.use('/orders',    ordersRouter);
app.use('/suppliers', suppliersRouter);

app.get('/', async (req, res) => {
    try {
        const [productsRes, lowStockRes, pendingPORes, suppliersRes] = await Promise.all([
            pool.query('SELECT COUNT(*) FROM products'),
            pool.query('SELECT COUNT(*) FROM inventory WHERE quantity <= reorder_level'),
            pool.query("SELECT COUNT(*) FROM purchase_orders WHERE status = 'pending'"),
            pool.query('SELECT COUNT(*) FROM suppliers'),
        ]);

        res.render('dashboard', {
            title: 'Dashboard',
            page: 'dashboard',
            stats: {
                totalProducts: productsRes.rows[0].count,
                lowStock: lowStockRes.rows[0].count,
                pendingOrders: pendingPORes.rows[0].count,
                totalSuppliers: suppliersRes.rows[0].count,
            }
        });
    } catch (error) {
        console.error(error);
        res.status(500).send('Error loading dashboard');
    }
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
