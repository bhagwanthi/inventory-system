const express = require('express');
const router = express.Router();

router.get('/', (req, res) => {
    res.render('suppliers/index', { title: 'Suppliers', page: 'suppliers' });
});

module.exports = router;
