const cors = require('cors');
const express = require('express');
require('dotenv').config();

const authRouter = require('./routes/auth');
const categoriesRouter = require('./routes/categories');
const productsRouter = require('./routes/products');

const app = express();
const PORT = Number(process.env.PORT) || 3000;

app.use(cors());
app.use(express.json());

app.get('/health', (_req, res) => {
  res.json({ ok: true, service: 'grocery-shopping-api' });
});

app.use('/api/auth', authRouter);
app.use('/api/categories', categoriesRouter);
app.use('/api/products', productsRouter);

app.use((_req, res) => {
  res.status(404).json({ error: 'Not found' });
});

const server = app.listen(PORT, () => {
  console.log(`Grocery API listening on http://localhost:${PORT}`);
});

server.on('error', (err) => {
  if (err && err.code === 'EADDRINUSE') {
    console.error(
      `[grocery-shopping-api] Port ${PORT} is already in use.\n` +
        '  • Stop the other Node process (Ctrl+C in that terminal), or\n' +
        '  • Set PORT to a free port in backend/.env (and match EXPO_PUBLIC_API_URL on the app).\n' +
        '  PowerShell (find PID): Get-NetTCPConnection -LocalPort ' +
        PORT +
        ' -State Listen | Select-Object OwningProcess'
    );
    process.exit(1);
    return;
  }
  console.error(err);
  process.exit(1);
});
