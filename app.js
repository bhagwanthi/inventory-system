require('dotenv').config();
const express = require('express');
const pool = require('./config/db');

const app = express();

app.get('/', async (req, res) => {
    try {
        const result = await pool.query('SELECT NOW()');
        res.send(`Database connected! Server time: ${result.rows[0].now}`);
    } catch (error) {
        console.error(error);
        res.status(500).send('Database connection failed');
    }
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
