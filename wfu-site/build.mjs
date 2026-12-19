import { build } from 'esbuild';
const OUT = process.env.OUT || 'dist';
import fs from 'node:fs';

fs.mkdirSync(OUT + '/js', { recursive: true });
await build({
  entryPoints: { public: 'src/public.js', console: 'src/console.js' },
  bundle: true,
  splitting: true,
  format: 'esm',
  outdir: OUT + '/js',
  chunkNames: 'chunk-[hash]',
  minify: true,
  target: 'es2020',
  legalComments: 'none',
  define: { 'process.env.NODE_ENV': '"production"' },
});
fs.cpSync('public', OUT, { recursive: true });
for (const f of fs.readdirSync('pages')) fs.copyFileSync('pages/' + f, OUT + '/' + f);
const list = (d) => fs.readdirSync(d, { recursive: true })
  .filter((f) => fs.statSync(d + '/' + f).isFile())
  .map((f) => `${f} ${(fs.statSync(d + '/' + f).size / 1024).toFixed(0)}KB`);
console.log(list(OUT).join('\n'));
