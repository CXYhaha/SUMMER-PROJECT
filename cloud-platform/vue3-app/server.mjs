import http from 'node:http'
import fs from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'

const root = path.dirname(fileURLToPath(import.meta.url))
const types = { '.html': 'text/html; charset=utf-8', '.js': 'text/javascript; charset=utf-8', '.css': 'text/css; charset=utf-8' }

function proxy(req, res) {
  const upstream = http.request({ hostname: '127.0.0.1', port: 9000, path: req.url, method: req.method, headers: req.headers }, reply => {
    res.writeHead(reply.statusCode ?? 502, reply.headers)
    reply.pipe(res)
  })
  upstream.on('error', error => { res.writeHead(502, { 'Content-Type': 'application/json' }); res.end(JSON.stringify({ error: error.message })) })
  req.pipe(upstream)
}

http.createServer((req, res) => {
  if (req.url.startsWith('/api/') || req.url.startsWith('/legacy/')) return proxy(req, res)
  const requestPath = req.url === '/' ? '/index.html' : req.url.split('?')[0]
  const file = path.resolve(root, `.${requestPath}`)
  if (!file.startsWith(root) || !fs.existsSync(file) || fs.statSync(file).isDirectory()) { res.writeHead(404); return res.end('Not found') }
  res.writeHead(200, { 'Content-Type': types[path.extname(file)] ?? 'application/octet-stream' })
  fs.createReadStream(file).pipe(res)
}).listen(5173, '0.0.0.0', () => console.log('Vue 3 / Node.js demo: http://127.0.0.1:5173'))
