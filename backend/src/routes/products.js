const express = require('express');
const { pool } = require('../db');

const router = express.Router();

router.get('/', async (req, res) => {
  const categoryId = req.query.categoryId;
  try {
    let sql =
      'SELECT p.id, p.category_id, p.name, p.description, p.price, p.unit, p.image_url, p.stock, c.name AS category_name ' +
      'FROM products p JOIN categories c ON c.id = p.category_id ';
    const params = [];
    if (categoryId) {
      sql += 'WHERE p.category_id = ? ';
      params.push(Number(categoryId));
    }
    sql += 'ORDER BY p.name ASC';
    const [rows] = await pool.query(sql, params);
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to load products' });
  }
});

router.get('/:id', async (req, res) => {
  const id = Number(req.params.id);
  if (!Number.isFinite(id)) {
    return res.status(400).json({ error: 'Invalid product id' });
  }
  try {
    const [rows] = await pool.query(
      'SELECT p.id, p.category_id, p.name, p.description, p.price, p.unit, p.image_url, p.stock, c.name AS category_name ' +
        'FROM products p JOIN categories c ON c.id = p.category_id WHERE p.id = ? LIMIT 1',
      [id]
    );
    if (!rows.length) {
      return res.status(404).json({ error: 'Product not found' });
    }
    res.json(rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to load product' });
  }
});

module.exports = router;
