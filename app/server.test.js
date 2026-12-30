const test = require('node:test');
const assert = require('node:assert');
const app = require('./server');

test('GET /health returns 200 healthy', async () => {
  const server = app.listen(0);
  const port = server.address().port;
  try {
    const res = await fetch(`http://127.0.0.1:${port}/health`);
    const body = await res.json();
    assert.strictEqual(res.status, 200);
    assert.strictEqual(body.status, 'healthy');
  } finally {
    server.close();
  }
});
