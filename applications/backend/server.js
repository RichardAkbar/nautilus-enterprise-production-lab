const express = require('express');
const mysql = require('mysql2/promise');
const prom = require('prom-client');

const app = express();
app.use(express.json());
const register = new prom.Registry();
prom.collectDefaultMetrics({ register });
const httpRequests = new prom.Counter({
  name: 'nautilus_http_requests_total',
  help: 'Total HTTP requests',
  labelNames: ['method', 'route', 'status']
});
register.registerMetric(httpRequests);
app.use((req, res, next) => {
  res.on('finish', () => httpRequests.inc({
    method: req.method, route: req.route?.path || req.path, status: String(res.statusCode)
  }));
  next();
});

const pool = mysql.createPool({
  host: process.env.DB_HOST || '127.0.0.1',
  port: Number(process.env.DB_PORT || 3306),
  user: process.env.DB_USER || 'nautilus_app',
  password: process.env.DB_PASSWORD || 'local_only_change_me',
  database: process.env.DB_NAME || 'nautilus',
  waitForConnections: true, connectionLimit: 10, queueLimit: 0
});

app.get('/health', (_req, res) => res.json({ status: 'ok', service: 'nautilus-api' }));
app.get('/ready', async (_req, res) => {
  try { await pool.query('SELECT 1'); res.json({ status: 'ready', database: 'connected' }); }
  catch (_err) { res.status(503).json({ status: 'not_ready', database: 'unavailable' }); }
});
app.get('/api/products', async (_req, res) => {
  try {
    const [rows] = await pool.query('SELECT id, name, description, price, stock FROM products ORDER BY id');
    res.json({ items: rows });
  } catch (err) { res.status(500).json({ error: 'database_error', message: err.message }); }
});
app.get('/api/orders', async (_req, res) => {
  try {
    const [rows] = await pool.query('SELECT id, customer_name, status, total, created_at FROM orders ORDER BY id DESC');
    res.json({ items: rows });
  } catch (err) { res.status(500).json({ error: 'database_error', message: err.message }); }
});
app.post('/api/orders', async (req, res) => {
  const { customer_name, total } = req.body || {};
  if (!customer_name || !Number.isFinite(Number(total)) || Number(total) <= 0)
    return res.status(400).json({ error: 'invalid_order', message: 'customer_name and positive total are required' });
  try {
    const [result] = await pool.query(
      'INSERT INTO orders (customer_name, status, total) VALUES (?, ?, ?)',
      [String(customer_name).slice(0, 100), 'PENDING', Number(total)]
    );
    res.status(201).json({ id: result.insertId, status: 'PENDING' });
  } catch (err) { res.status(500).json({ error: 'database_error', message: err.message }); }
});
app.get('/metrics', async (_req, res) => {
  res.set('Content-Type', register.contentType);
  res.end(await register.metrics());
});
app.get('/', (_req, res) => res.json({ name: 'Nautilus API', version: '1.0.0', endpoints: ['/health','/ready','/api/products','/api/orders','/metrics'] }));

const port = Number(process.env.PORT || 3000);
app.listen(port, '0.0.0.0', () => console.log(`nautilus-api listening on ${port}`));
