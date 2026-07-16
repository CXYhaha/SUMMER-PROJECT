import fs from 'node:fs'
import path from 'node:path'

const required = ['index.html', 'src/app.js', 'src/style.css', 'vendor/vue.global.prod.js', 'server.mjs']
for (const file of required) {
  if (!fs.existsSync(path.resolve(file))) throw new Error(`Missing frontend asset: ${file}`)
}
console.log('Vue 3 frontend validated. This project uses the local Vue runtime and has no npm dependency download.')
