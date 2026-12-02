// Render the site's page variants served on 127.0.0.1:18541 (each reading a local PostgREST) in Chromium and
// save screenshots to /out. Requests to any host but 127.0.0.1 and the stylesheet CDN are aborted and listed;
// any request to a nicenumbers.net host is a failure. Run in the Playwright container with --network host.
const { chromium } = require('playwright');
const OUT = '/out/';
const VARIANTS = ['head-mo', 'main-mo', 'head-plain', 'main-plain', 'head-premig'];
(async () => {
  const b = await chromium.launch();
  const report = {};
  for (const v of VARIANTS) {
    const p = await b.newPage({ viewport: { width: 1400, height: 1000 }, deviceScaleFactor: 1 });
    const log = { console: [], pageerror: [], aborted: [], production: [], data: [] };
    p.on('pageerror', e => log.pageerror.push(e.message));
    p.on('console', m => { if (m.type() === 'error' || m.type() === 'warning') log.console.push(m.type() + ': ' + m.text()); });
    await p.route('**/*', route => {
      const u = new URL(route.request().url());
      if (u.hostname.endsWith('nicenumbers.net')) { log.production.push(u.href); return route.abort(); }
      if (u.hostname === '127.0.0.1' || u.hostname === 'cdn.jsdelivr.net' || u.protocol === 'data:') {
        if (u.port !== '18541' && u.hostname === '127.0.0.1') log.data.push(u.pathname);
        return route.continue();
      }
      log.aborted.push(u.href); return route.abort();
    });
    await p.goto(`http://127.0.0.1:18541/${v}/index.html`, { waitUntil: 'networkidle' });
    // every chart slot holds its chart (an svg or figure) rather than its placeholder
    await p.waitForFunction(() => ['#numbers', '#niceness', '#completion', '#rate-detailed', '#rate-niceonly',
      '#leaderboard-detailed', '#leaderboard-niceonly'].every(s => document.querySelector(s + ' svg, ' + s + ' figure')),
      null, { timeout: 30000 }).catch(e => log.pageerror.push('charts not all drawn: ' + e.message));
    await p.waitForTimeout(500);
    log.caption = await p.$eval('#completion', el => el.innerText.trim()).catch(() => '');
    log.legend = await p.$$eval('#completion svg [aria-label], #completion figure', els => els.length).catch(() => 0);
    await p.screenshot({ path: OUT + `${v}-page.png`, fullPage: true });
    for (const id of ['completion', 'rate-niceonly', 'leaderboard-niceonly', 'rate-detailed', 'leaderboard-detailed']) {
      const el = await p.$('#' + id);
      if (el) await el.screenshot({ path: OUT + `${v}-${id}.png` });
    }
    report[v] = log;
    await p.close();
  }
  await b.close();
  console.log(JSON.stringify(report, null, 1));
})();
