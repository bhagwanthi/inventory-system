const express = require('express');
const router = express.Router();

router.get('/', (req, res) => {
    res.render('orders/index', { title: 'Orders', page: 'orders' });
});

module.exports = router;
