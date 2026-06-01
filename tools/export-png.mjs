// ============================================================
//  export-png.mjs
//  แปลง visual-*.html ทั้งหมด -> PNG (จับเฉพาะ .card, คมชัด 2x)
//  ใช้ Chrome ที่ติดตั้งแล้วผ่าน puppeteer-core (ไม่โหลด Chromium)
//  รัน:  node tools/export-png.mjs
// ============================================================
import puppeteer from 'puppeteer-core';
import { readdirSync, mkdirSync, existsSync } from 'node:fs';
import { fileURLToPath, pathToFileURL } from 'node:url';
import { dirname, join, resolve } from 'node:path';

const __dirname = dirname(fileURLToPath(import.meta.url));
const root = resolve(__dirname, '..');           // D:\main-repo
const outDir = join(root, 'visual-png');
if (!existsSync(outDir)) mkdirSync(outDir);

// หา Chrome
const candidates = [
  `${process.env['ProgramFiles']}\\Google\\Chrome\\Application\\chrome.exe`,
  `${process.env['ProgramFiles(x86)']}\\Google\\Chrome\\Application\\chrome.exe`,
  `${process.env['LOCALAPPDATA']}\\Google\\Chrome\\Application\\chrome.exe`,
];
const chromePath = candidates.find(p => p && existsSync(p));
if (!chromePath) { console.error('❌ ไม่พบ Chrome'); process.exit(1); }
console.log('Chrome:', chromePath, '\n');

const files = readdirSync(root).filter(f => /^visual-.*\.html$/.test(f)).sort();
if (!files.length) { console.error('❌ ไม่พบ visual-*.html'); process.exit(1); }

const browser = await puppeteer.launch({
  executablePath: chromePath,
  headless: 'new',
  args: ['--no-sandbox', '--force-device-scale-factor=2', '--hide-scrollbars'],
});

const page = await browser.newPage();
await page.setViewport({ width: 1180, height: 1400, deviceScaleFactor: 2 });

for (const f of files) {
  const url = pathToFileURL(join(root, f)).href;
  await page.goto(url, { waitUntil: 'networkidle0' });
  // รอฟอนต์โหลดเสร็จ
  try { await page.evaluate(() => document.fonts.ready); } catch {}
  const card = await page.$('.card');
  const out = join(outDir, f.replace(/\.html$/, '.png'));
  if (card) {
    await card.screenshot({ path: out });          // จับเฉพาะ .card พอดี
  } else {
    await page.screenshot({ path: out, fullPage: true });
  }
  console.log('✓', f, '→', 'visual-png/' + f.replace(/\.html$/, '.png'));
}

await browser.close();
console.log('\n✅ เสร็จ! ภาพอยู่ใน visual-png/');
