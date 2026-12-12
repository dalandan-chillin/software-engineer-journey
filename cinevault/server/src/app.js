import express from 'express';
import cors from 'cors';
import pool from './config/db.js';

const app = express();

app.use(
  cors({
    origin: process.env.CLIENT_URL || 'http://localhost:5173',
    credentials: true,
  })
);

// Lets Express read JSON sent in request bodies (req.body)
app.use(express.json());

app.get('/api/health', (req, res) => {
  res.status(200).json({ status: 'ok', service: 'cinevault-api' });
});

app.get('/api/health/db', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT DATABASE() AS db');
    res.status(200).json({ status: 'ok', database: rows[0].db });
  } catch (error) {
    console.error('Database health check failed:', error.message);
    res.status(503).json({ status: 'error', message: 'Database unavailable' });
  }
});

export default app;