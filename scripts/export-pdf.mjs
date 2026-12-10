import puppeteer from 'puppeteer';
import { existsSync } from 'fs';
import { resolve, dirname } from 'path';
import { fileURLToPath } from 'url';

const __dirname = dirname(fileURLToPath(import.meta.url));
const htmlFile = resolve(__dirname, '../docs/talk2me_presentation.html');
const outFile = resolve(__dirname, '../docs/talk2me_presentation.pdf');

if (!existsSync(htmlFile)) {
  console.error('HTML file not found:', htmlFile);
  process.exit(1);
}

console.log('Launching browser...');
const browser = await puppeteer.launch({
  headless: true,
  args: ['--no-sandbox', '--disable-setuid-sandbox'],
});

const page = await browser.newPage();
await page.setViewport({ width: 1280, height: 720 });

const fileUrl = `file://${htmlFile}`;
console.log('Loading', fileUrl);
await page.goto(fileUrl, { waitUntil: 'networkidle0', timeout: 30000 });

// Wait for Lucide icons to render
await page.waitForFunction(
  () => document.querySelectorAll('svg[data-lucide]').length > 0,
  { timeout: 10000 }
).catch(() => console.warn('Lucide icons may not have fully rendered'));

// Give images and fonts time to settle
await new Promise(r => setTimeout(r, 1500));

// Override presentation JS so all slides are visible in document flow
await page.evaluate(() => {
  const style = document.createElement('style');
  style.textContent = `
    html, body {
      width: 1280px !important;
      height: auto !important;
      overflow: visible !important;
      background: #080D18 !important;
    }
    #deck {
      position: static !important;
      width: 1280px !important;
      height: auto !important;
      display: block !important;
      overflow: visible !important;
    }
    .si {
      display: block !important;
      position: relative !important;
      top: auto !important;
      left: auto !important;
      width: 1280px !important;
      height: 720px !important;
      opacity: 1 !important;
      transform: none !important;
      pointer-events: none !important;
      overflow: hidden !important;
      margin: 0 !important;
      flex-shrink: 0 !important;
    }
    #nav-prev, #nav-next, #counter { display: none !important; }
  `;
  document.head.appendChild(style);
});

const slideCount = await page.evaluate(() => document.querySelectorAll('.si').length);
console.log(`Exporting ${slideCount} slides at 1280×720px...`);

await page.pdf({
  path: outFile,
  width: '1280px',
  height: '720px',
  printBackground: true,
  margin: { top: 0, right: 0, bottom: 0, left: 0 },
});

await browser.close();
console.log('Done:', outFile);
