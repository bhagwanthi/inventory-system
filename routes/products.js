const express = require('express');
const router = express.Router();

router.get('/', (req, res) => {
    res.render('products/index', { title: 'Products', page: 'products' });
});

module.exports = router;
