<!doctype html>
<html lang="tr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>DexopT · GitHub dossier</title>
<meta name="description" content="A public-data dossier for GitHub user DexopT: contribution signal, language composition, repository index and field map.">
<meta name="color-scheme" content="light">
<style>
/*__FONT_FACES__*/

/*__TOKENS_CSS__*/

*, *::before, *::after { box-sizing: border-box; }
[hidden] { display: none !important; }

html {
  scroll-behavior: smooth;
  -webkit-text-size-adjust: 100%;
}

body {
  margin: 0;
  background-color: var(--paper);
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='180' height='180'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.82' numOctaves='2' stitchTiles='stitch'/%3E%3CfeColorMatrix type='saturate' values='0'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='.05'/%3E%3C/svg%3E");
  color: var(--ink);
  font-family: var(--font-body);
  font-size: var(--fs-body);
  line-height: 1.55;
  -webkit-font-smoothing: antialiased;
  text-rendering: optimizeLegibility;
  overflow-x: hidden;
}

img, svg { max-width: 100%; }
h1, h2, h3, p, figure, dl, dd, ol, ul { margin: 0; }
button, input, select { font: inherit; color: inherit; }
a { color: inherit; }
:focus-visible { outline: 2px dashed var(--focus); outline-offset: 3px; }

.sr-only {
  position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px;
  overflow: hidden; clip: rect(0 0 0 0); white-space: nowrap; border: 0;
}

.skip {
  position: absolute; left: 12px; top: -80px; z-index: 90;
  background: var(--ink); color: var(--paper);
  padding: 10px 14px; font-family: var(--font-mono); font-size: 12px;
  border-radius: var(--radius-control); text-decoration: none;
}
.skip:focus { top: 10px; }

.wrap {
  width: 100%; max-width: var(--page-max); margin-inline: auto;
  padding-inline: var(--gutter);
}

kbd {
  font-family: var(--font-mono); font-size: 10px; letter-spacing: .04em;
  border: 1px solid var(--rule-strong); border-radius: var(--radius-control);
  padding: 2px 5px; color: var(--ink-3); line-height: 1.2; white-space: nowrap;
}

/* Top bar */

.topbar {
  position: sticky; top: 0; z-index: 40;
  background: var(--paper);
  border-bottom: 1px solid var(--rule-strong);
}
.topbar-inner { display: flex; align-items: center; gap: var(--s-5); min-height: var(--topbar-h); }
.brand {
  display: inline-flex; align-items: center; gap: 10px;
  font-family: var(--font-mono); font-size: 11px; letter-spacing: .12em;
  text-transform: uppercase; text-decoration: none; color: var(--ink);
  white-space: nowrap;
}
.brand b { font-weight: 500; }
.brand-mark { width: 10px; height: 10px; background: var(--signal); display: inline-block; flex: none; }
.topnav { display: flex; gap: var(--s-5); margin-inline: auto; }
.topnav a {
  font-family: var(--font-mono); font-size: 11px; letter-spacing: .08em;
  text-transform: uppercase; text-decoration: none; color: var(--ink-2);
  padding: 16px 0; border-bottom: 2px solid transparent;
  transition: color var(--dur-fast) linear, border-color var(--dur-fast) linear;
  white-space: nowrap;
}
.topnav a span:first-child { color: var(--ink-3); margin-right: 5px; }
.topnav a:hover { color: var(--ink); }
.topnav a[aria-current="location"] { color: var(--ink); border-bottom-color: var(--signal); }
.topbar-right { display: flex; align-items: center; gap: var(--s-4); margin-left: auto; }
.clock {
  font-family: var(--font-mono); font-size: 11px; color: var(--ink-3);
  font-variant-numeric: tabular-nums; letter-spacing: .04em; white-space: nowrap;
}
.lang-switch { display: inline-flex; align-items: center; gap: 2px; font-family: var(--font-mono); font-size: 11px; }
.lang-switch button {
  appearance: none; background: none; border: 0; border-bottom: 2px solid transparent;
  color: var(--ink-3); cursor: pointer; padding: 0 5px; min-height: 44px;
  letter-spacing: .08em; font-family: inherit; font-size: inherit;
  transition: color var(--dur-fast) linear, border-color var(--dur-fast) linear;
}
.lang-switch button:hover { color: var(--ink); }
.lang-switch button[aria-pressed="true"] { color: var(--ink); border-bottom-color: var(--signal); font-weight: 500; }
.lang-switch .sep { color: var(--ink-3); }
.cmd-trigger {
  appearance: none; background: transparent; border: 1px solid var(--rule-strong);
  border-radius: var(--radius-control); padding: 0 10px; height: 36px;
  display: inline-flex; align-items: center; gap: 8px; cursor: pointer;
  font-family: var(--font-mono); font-size: 11px; letter-spacing: .04em; color: var(--ink-2);
  transition: border-color var(--dur-fast) linear, color var(--dur-fast) linear, background var(--dur-fast) linear;
  white-space: nowrap;
}
.cmd-trigger:hover { border-color: var(--ink); color: var(--ink); background: var(--paper-2); }
.cmd-trigger svg { flex: none; }

/* Masthead */

.masthead {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 288px;
  column-gap: var(--s-9);
  row-gap: var(--s-4);
  grid-template-areas:
    "name portrait"
    "handle portrait"
    "deck portrait"
    "ledger ledger";
  padding-block: var(--s-9) var(--s-10);
  align-items: start;
}
.mast-name {
  grid-area: name; font-family: var(--font-display); font-weight: 500;
  font-size: var(--fs-display); line-height: .93; letter-spacing: -.015em;
  text-wrap: balance;
}
.mast-name .given { display: block; font-style: italic; font-weight: 400; letter-spacing: -.01em; }
.mast-name .family { display: block; margin-top: -.06em; }
.mast-handle {
  grid-area: handle; display: flex; flex-wrap: wrap; align-items: center;
  gap: 8px 14px; margin-top: var(--s-4);
  font-family: var(--font-mono); font-size: 12px; letter-spacing: .04em;
}
.mast-handle a { color: var(--ink); text-decoration: none; border-bottom: 1px solid var(--rule-strong); padding-bottom: 1px; }
.mast-handle a:hover { border-bottom-color: var(--signal); }
.status {
  display: inline-flex; align-items: center; gap: 6px; color: var(--signal-ink);
  text-transform: uppercase; letter-spacing: .1em; font-size: 11px;
}
.pulse {
  width: 7px; height: 7px; background: var(--signal); border-radius: 50%;
  animation: pulse 2.6s ease-in-out infinite;
}
@keyframes pulse {
  0%, 100% { opacity: 1; transform: scale(1); }
  50% { opacity: .35; transform: scale(.78); }
}
.mast-lastpush { color: var(--ink-3); font-size: 11px; letter-spacing: .02em; }
.mast-deck {
  grid-area: deck; margin-top: var(--s-5); max-width: 54ch;
  font-size: 1.125rem; line-height: 1.5; color: var(--ink-2);
}
.portrait { grid-area: portrait; align-self: start; }
.portrait-frame {
  position: relative; width: 100%; aspect-ratio: 1 / 1; overflow: hidden;
  background: var(--signal); isolation: isolate;
}
.portrait-frame img {
  position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover;
  filter: grayscale(1) contrast(1.12) brightness(1.03);
  mix-blend-mode: multiply; display: block;
}
.portrait-frame::after { content: ""; position: absolute; inset: 0; border: 1px solid var(--ink); pointer-events: none; }
.crop { position: absolute; width: 11px; height: 11px; border: 0 solid var(--ink); pointer-events: none; }
.crop-tl { top: -8px; left: -8px; border-top-width: 1px; border-left-width: 1px; }
.crop-tr { top: -8px; right: -8px; border-top-width: 1px; border-right-width: 1px; }
.crop-bl { bottom: -8px; left: -8px; border-bottom-width: 1px; border-left-width: 1px; }
.crop-br { bottom: -8px; right: -8px; border-bottom-width: 1px; border-right-width: 1px; }
.portrait figcaption {
  margin-top: var(--s-3); font-family: var(--font-mono); font-size: 10.5px;
  letter-spacing: .03em; color: var(--ink-3); line-height: 1.5;
}
.ledger {
  grid-area: ledger; display: grid; grid-template-columns: repeat(5, minmax(0, 1fr));
  margin-top: var(--s-7); border-top: 1px solid var(--rule-strong); border-bottom: 1px solid var(--rule);
}
.ledger > div { padding: var(--s-4) var(--s-4) var(--s-4) 0; border-right: 1px solid var(--rule); min-width: 0; }
.ledger > div:not(:first-child) { padding-left: var(--s-4); }
.ledger > div:last-child { border-right: 0; }
.ledger dt {
  font-family: var(--font-mono); font-size: 10.5px; letter-spacing: .08em;
  text-transform: uppercase; color: var(--ink-3); margin-bottom: 4px;
}
.ledger dd {
  font-family: var(--font-display); font-size: clamp(1.9rem, 3vw, 2.6rem);
  line-height: 1; font-variant-numeric: tabular-nums; letter-spacing: -.01em;
}

.reveal { opacity: 0; transform: translateY(10px); animation: rise var(--dur-slow) var(--ease-out) forwards; animation-delay: calc(var(--i, 0) * 70ms); }
@keyframes rise { to { opacity: 1; transform: none; } }

/* Sections */

.section {
  padding-block: var(--s-10);
  border-top: 1px solid var(--rule-strong);
  scroll-margin-top: var(--topbar-h);
}
.sec-head { display: grid; grid-template-columns: var(--folio-w) minmax(0, 1fr); column-gap: var(--s-4); }
.folio {
  font-family: var(--font-mono); font-size: 12px; letter-spacing: .08em;
  color: var(--signal-ink); padding-top: .55em;
}
.sec-title {
  font-family: var(--font-display); font-weight: 500; font-size: var(--fs-h2);
  line-height: 1.05; letter-spacing: -.012em;
}
.sec-intro { max-width: 64ch; margin-top: var(--s-4); color: var(--ink-2); font-size: var(--fs-body); line-height: 1.55; }
.sec-body { padding-left: calc(var(--folio-w) + var(--s-4)); }

/* Signal */

.signal-grid {
  display: grid; grid-template-columns: minmax(0, 1fr) 288px;
  gap: var(--s-8); margin-top: var(--s-8);
}
.signal-main { min-width: 0; }
.year-tabs { display: flex; gap: var(--s-2); border-bottom: 1px solid var(--rule-strong); margin-bottom: var(--s-5); overflow-x: auto; }
.year-tab {
  appearance: none; background: none; border: 0; border-bottom: 2px solid transparent;
  margin-bottom: -1px; padding: 10px var(--s-4) 12px 0; cursor: pointer; text-align: left;
  color: var(--ink-3); display: flex; flex-direction: column; gap: 3px; white-space: nowrap;
  transition: color var(--dur-fast) linear, border-color var(--dur-fast) linear;
}
.year-tab:last-child { padding-right: 0; }
.year-tab .yt-year {
  font-family: var(--font-display); font-size: 1.45rem; line-height: 1; font-weight: 500;
  letter-spacing: -.01em; font-variant-numeric: tabular-nums;
}
.year-tab .yt-total { font-family: var(--font-mono); font-size: 10.5px; letter-spacing: .04em; }
.year-tab[aria-pressed="true"] { color: var(--ink); border-bottom-color: var(--signal); }
.year-tab:hover { color: var(--ink); }
.readout-row {
  display: flex; flex-wrap: wrap; justify-content: space-between; align-items: baseline;
  gap: 4px 16px; min-height: 22px; margin-bottom: var(--s-2);
}
.readout { font-family: var(--font-mono); font-size: 11.5px; letter-spacing: .02em; color: var(--ink); }
.readout-hint { font-family: var(--font-mono); font-size: 10.5px; letter-spacing: .02em; color: var(--ink-3); }
.chart-wrap { width: 100%; min-height: 214px; }
.chart-svg { display: block; width: 100%; }
.chart-svg .grid-line { stroke: var(--rule); stroke-width: 1; }
.chart-svg .tick { stroke: var(--rule-strong); stroke-width: 1; }
.chart-svg .axis { stroke: var(--rule-strong); stroke-width: 1; }
.chart-svg .axis-label { fill: var(--ink-3); font-family: var(--font-mono); font-size: 10.5px; letter-spacing: .02em; }
.chart-svg .area { fill: color-mix(in oklch, var(--signal) 13%, transparent); }
.chart-svg .line { fill: none; stroke: var(--ink); stroke-width: 1.6; stroke-linejoin: round; stroke-linecap: round; }
.chart-svg .peak-dot { fill: var(--signal); stroke: var(--paper); stroke-width: 1.5; }
.chart-svg .day-dot { fill: var(--signal-ink); }
.chart-svg .peak-label { fill: var(--ink); font-family: var(--font-mono); font-size: 11px; font-weight: 500; }
.chart-svg .cursor { stroke: var(--ink); stroke-width: 1; stroke-dasharray: 3 3; }
.chart-svg .cursor-dot { fill: var(--signal); stroke: var(--paper); stroke-width: 1.5; }
.chart-svg .chart-hit { cursor: crosshair; }
.chart-empty {
  display: flex; align-items: center; gap: var(--s-5);
  padding: var(--s-6) 0; border-top: 1px solid var(--rule); border-bottom: 1px solid var(--rule);
}
.chart-empty svg { flex: none; }
.chart-empty .empty-title { font-family: var(--font-display); font-size: 1.45rem; line-height: 1.15; margin-bottom: 4px; }
.chart-empty .empty-body { color: var(--ink-2); font-size: .96rem; }
.year-stats {
  display: grid; grid-template-columns: repeat(5, minmax(0, 1fr));
  margin-top: var(--s-5); border-top: 1px solid var(--rule);
}
.year-stats > div { padding: var(--s-4) var(--s-3) 0 0; border-right: 1px solid var(--rule); min-width: 0; }
.year-stats > div:not(:first-child) { padding-left: var(--s-3); }
.year-stats > div:last-child { border-right: 0; }
.year-stats dt {
  font-family: var(--font-mono); font-size: 10px; letter-spacing: .07em;
  text-transform: uppercase; color: var(--ink-3); margin-bottom: 4px;
}
.year-stats dd { font-family: var(--font-display); font-size: 1.5rem; line-height: 1.1; font-variant-numeric: tabular-nums; }
.year-stats dd.small { font-family: var(--font-body); font-size: 1.02rem; font-weight: 500; padding-top: 4px; }
.signal-log { min-width: 0; }
.log-title {
  font-family: var(--font-mono); font-size: 10.5px; letter-spacing: .1em; font-weight: 400;
  text-transform: uppercase; color: var(--ink-3); margin-bottom: var(--s-3);
}
.log-list { list-style: none; padding: 0; border-top: 1px solid var(--rule-strong); }
.log-row {
  appearance: none; background: none; border: 0; border-bottom: 1px solid var(--rule);
  display: grid; grid-template-columns: minmax(0, 1fr) 54px 28px; align-items: center;
  gap: 8px; width: 100%; padding: 8px 4px 8px 0; cursor: pointer; text-align: left;
  font-family: var(--font-mono); font-size: 11.5px; color: var(--ink-2); min-height: 36px;
  transition: background var(--dur-fast) linear, color var(--dur-fast) linear;
}
.log-row:hover { background: var(--paper-2); color: var(--ink); }
.log-row[aria-pressed="true"] { background: var(--signal-soft); color: var(--ink); }
.log-date { white-space: nowrap; }
.log-bar-wrap { display: block; height: 6px; background: color-mix(in oklch, var(--ink) 7%, transparent); }
.log-bar { display: block; height: 6px; background: var(--signal); min-width: 1px; }
.log-count { text-align: right; font-variant-numeric: tabular-nums; color: var(--ink); }
.log-empty { padding: var(--s-4) 0; font-size: .95rem; color: var(--ink-2); border-bottom: 1px solid var(--rule); }

/* Stack */

.stack-wrap { margin-top: var(--s-8); }
.stack-bar {
  display: flex; gap: 2px; height: 56px; width: 100%;
  border: 1px solid var(--ink); padding: 2px; background: var(--paper);
}
.seg {
  min-width: 3px; display: flex; align-items: flex-end; padding: 6px 8px;
  overflow: hidden; transition: opacity var(--dur-fast) linear; position: relative;
}
.seg.dim { opacity: .3; }
.seg.hot { outline: 2px solid var(--ink); outline-offset: -2px; z-index: 1; }
.seg-label { font-family: var(--font-mono); font-size: 11px; font-weight: 500; letter-spacing: .02em; white-space: nowrap; }
.seg-pct { font-weight: 400; opacity: .82; margin-left: 4px; }
.table-scroll { overflow-x: auto; margin-top: var(--s-6); }
.lang-table { width: 100%; min-width: 460px; border-collapse: collapse; font-size: .95rem; }
.lang-table th {
  font-family: var(--font-mono); font-size: 10.5px; letter-spacing: .08em; text-transform: uppercase;
  font-weight: 400; color: var(--ink-3); text-align: left; padding: 0 var(--s-3) 10px 0;
  border-bottom: 1px solid var(--rule-strong);
}
.lang-table th.num, .lang-table td.num { text-align: right; }
.lang-table td { padding: 11px var(--s-3) 11px 0; border-bottom: 1px solid var(--rule); vertical-align: middle; transition: opacity var(--dur-fast) linear; }
.lang-table td:last-child, .lang-table th:last-child { padding-right: 0; }
.lang-table tbody tr:hover { background: var(--paper-2); }
.lang-table tbody tr.dim { opacity: .4; }
.lang-table td.num { font-family: var(--font-mono); font-size: 12.5px; color: var(--ink-2); font-variant-numeric: tabular-nums; white-space: nowrap; }
.lang-name { display: inline-flex; align-items: center; gap: 10px; font-weight: 500; }
.swatch { width: 10px; height: 10px; display: inline-block; flex: none; border: 1px solid color-mix(in oklch, var(--ink) 35%, transparent); }
.swatch-none { background: var(--paper-2); border-style: dashed; }
.stack-foot { margin-top: var(--s-4); font-family: var(--font-mono); font-size: 10.5px; letter-spacing: .05em; text-transform: uppercase; color: var(--ink-3); }

/* Work */

.work-toolbar {
  display: grid; grid-template-columns: minmax(0, 1.15fr) minmax(0, 1.5fr) auto;
  gap: var(--s-5); align-items: end; margin-top: var(--s-8);
}
.field { min-width: 0; display: flex; flex-direction: column; gap: 6px; }
.field label, .field-label {
  font-family: var(--font-mono); font-size: 10.5px; letter-spacing: .08em;
  text-transform: uppercase; color: var(--ink-3); display: block;
}
.input-wrap {
  display: flex; align-items: center; gap: 8px;
  border-bottom: 1px solid var(--ink); padding: 6px 0;
}
.input-wrap:focus-within { outline: 2px dashed var(--focus); outline-offset: 3px; }
.input-wrap svg { flex: none; color: var(--ink-3); }
#repo-search {
  flex: 1; min-width: 0; border: 0; background: transparent;
  font-family: var(--font-body); font-size: 1rem; padding: 4px 0; outline: none;
}
#repo-search::placeholder { color: var(--ink-3); opacity: 1; }
.chips { display: flex; flex-wrap: wrap; gap: 6px; }
.chip {
  appearance: none; border: 1px solid var(--rule-strong); background: transparent;
  border-radius: var(--radius-control); padding: 7px 10px; cursor: pointer;
  font-family: var(--font-mono); font-size: 11.5px; color: var(--ink-2);
  display: inline-flex; gap: 6px; align-items: baseline; min-height: 36px;
  transition: border-color var(--dur-fast) linear, color var(--dur-fast) linear, background var(--dur-fast) linear;
}
.chip:hover { border-color: var(--ink); color: var(--ink); }
.chip[aria-pressed="true"] { background: var(--ink); color: var(--paper); border-color: var(--ink); }
.chip .n { font-size: 10px; opacity: .75; }
.select-wrap { position: relative; display: inline-flex; }
#repo-sort {
  appearance: none; -webkit-appearance: none; background: transparent;
  border: 0; border-bottom: 1px solid var(--ink); border-radius: 0;
  font-family: var(--font-body); font-size: 1rem; padding: 6px 26px 8px 0; cursor: pointer;
}
.select-wrap svg { position: absolute; right: 4px; top: 50%; transform: translateY(-50%); pointer-events: none; color: var(--ink-2); }
.work-count { margin-top: var(--s-5); font-family: var(--font-mono); font-size: 11px; letter-spacing: .04em; color: var(--ink-3); }
.repo-list { list-style: none; padding: 0; margin-top: var(--s-3); border-top: 1px solid var(--rule-strong); }
.repo { border-bottom: 1px solid var(--rule); scroll-margin-top: calc(var(--topbar-h) + 16px); }
.repo-head {
  appearance: none; background: transparent; border: 0; width: 100%;
  display: grid; grid-template-columns: 32px minmax(0, 1fr) auto 22px;
  gap: var(--s-4); align-items: start; padding: var(--s-5) 0; text-align: left; cursor: pointer;
  transition: background var(--dur-fast) linear;
}
.repo-head:hover { background: var(--paper-2); }
.repo-head:focus-visible { outline-offset: -3px; }
.repo-idx { font-family: var(--font-mono); font-size: 11px; color: var(--ink-3); padding-top: 8px; font-variant-numeric: tabular-nums; }
.repo-main { min-width: 0; }
.repo-title {
  display: flex; flex-wrap: wrap; align-items: center; gap: 8px 10px;
  font-family: var(--font-display); font-size: 1.5rem; font-weight: 500;
  line-height: 1.15; letter-spacing: -.005em;
}
.pin {
  font-family: var(--font-mono); font-size: 9.5px; letter-spacing: .1em; text-transform: uppercase;
  color: var(--signal-ink); border: 1px solid color-mix(in oklch, var(--signal) 55%, transparent);
  padding: 3px 5px 2px; border-radius: var(--radius-control); line-height: 1;
}
.repo-desc { display: block; margin-top: 6px; font-size: .96rem; line-height: 1.5; color: var(--ink-2); max-width: 68ch; }
.repo-desc.none { color: var(--ink-3); font-style: italic; }
.repo-meta {
  display: flex; flex-direction: column; align-items: flex-end; gap: 5px;
  font-family: var(--font-mono); font-size: 11px; color: var(--ink-2);
  padding-top: 5px; white-space: nowrap;
}
.meta-line { display: inline-flex; align-items: center; gap: 5px; }
.meta-line svg { flex: none; }
.meta-sep { color: var(--ink-3); }
.repo-meta .date { color: var(--ink-3); font-size: 10.5px; }
.lang-dot { width: 8px; height: 8px; border-radius: 50%; display: inline-block; flex: none; margin-right: 6px; border: 1px solid color-mix(in oklch, var(--ink) 30%, transparent); }
.lang.no-lang .lang-dot { background: transparent; border-style: dashed; }
.chev { width: 22px; height: 22px; display: grid; place-items: center; margin-top: 5px; color: var(--ink-2); transition: transform var(--dur-mid) var(--ease-out); }
.repo.is-open .chev { transform: rotate(45deg); }
.repo-body { display: grid; grid-template-rows: 0fr; transition: grid-template-rows var(--dur-mid) var(--ease-out); }
.repo-body-inner { overflow: hidden; min-height: 0; }
.repo.is-open .repo-body { grid-template-rows: 1fr; }
.repo-detail {
  background: var(--paper-2); border-top: 1px solid var(--rule);
  padding: var(--s-5) var(--s-6) var(--s-6) calc(32px + var(--s-4));
}
.facts { display: grid; grid-template-columns: repeat(5, minmax(0, 1fr)); gap: var(--s-4); }
.facts dt { font-family: var(--font-mono); font-size: 10px; letter-spacing: .08em; text-transform: uppercase; color: var(--ink-3); margin-bottom: 4px; }
.facts dd { font-size: .95rem; color: var(--ink); line-height: 1.35; }
.tags-wrap { margin-top: var(--s-5); }
.tags { display: flex; flex-wrap: wrap; gap: 6px; margin-top: 6px; }
.tag {
  font-family: var(--font-mono); font-size: 10.5px; border: 1px solid var(--rule-strong);
  padding: 3px 7px; border-radius: var(--radius-control); color: var(--ink-2);
}
.repo-links { display: flex; flex-wrap: wrap; gap: var(--s-3); margin-top: var(--s-5); }
.link-btn {
  appearance: none; background: transparent; border: 1px solid var(--ink);
  border-radius: var(--radius-control); padding: 9px 12px; cursor: pointer;
  font-family: var(--font-mono); font-size: 11px; letter-spacing: .04em; color: var(--ink);
  text-decoration: none; display: inline-flex; align-items: center; gap: 8px; min-height: 40px;
  transition: background var(--dur-fast) linear, color var(--dur-fast) linear;
}
.link-btn:hover { background: var(--ink); color: var(--paper); }
.link-btn svg { flex: none; }
.repo-url { margin-top: var(--s-3); font-family: var(--font-mono); font-size: 10.5px; letter-spacing: .02em; color: var(--ink-3); word-break: break-all; }
.work-empty {
  padding: var(--s-8) 0; margin-top: var(--s-3);
  border-top: 1px solid var(--rule-strong); border-bottom: 1px solid var(--rule);
}
.work-empty h3 { font-family: var(--font-display); font-weight: 500; font-size: 1.6rem; line-height: 1.15; margin-bottom: 8px; }
.work-empty p { color: var(--ink-2); max-width: 56ch; margin-bottom: var(--s-4); }

/* Map */

.map-fig { margin-top: var(--s-8); }
.map-wrap { width: 100%; min-height: 250px; }
.map-svg { display: block; width: 100%; }
.map-svg .axis { stroke: var(--rule-strong); stroke-width: 1; }
.map-svg .grid { stroke: var(--rule); stroke-width: 1; stroke-dasharray: 2 4; }
.map-svg .tick { stroke: var(--rule-strong); stroke-width: 1; }
.map-svg text.tick { stroke: none; fill: var(--ink-3); font-family: var(--font-mono); font-size: 10.5px; }
.map-svg .axis-title { fill: var(--ink-3); font-family: var(--font-mono); font-size: 10px; letter-spacing: .08em; text-transform: uppercase; }
.map-node { cursor: pointer; }
.map-node circle { stroke: var(--ink); stroke-width: 1.5; transition: stroke-width var(--dur-fast) linear; }
.map-node:hover circle, .map-node:focus-visible circle, .map-node.is-active circle { stroke-width: 3; }
.map-node:focus-visible { outline: none; }
.map-node:focus-visible circle { stroke: var(--signal); stroke-width: 3; }
.map-node .label {
  font-family: var(--font-mono); font-size: 11px; fill: var(--ink);
  paint-order: stroke; stroke: var(--paper); stroke-width: 3px; stroke-linejoin: round;
}
.map-caption {
  display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center;
  gap: 10px 24px; margin-top: var(--s-4); border-top: 1px solid var(--rule); padding-top: var(--s-3);
}
.map-inspector { font-family: var(--font-mono); font-size: 11.5px; color: var(--ink-2); min-height: 18px; }
.map-inspector b { color: var(--ink); font-weight: 500; }
.map-legend { display: flex; flex-wrap: wrap; gap: 6px 14px; list-style: none; padding: 0; font-family: var(--font-mono); font-size: 10.5px; color: var(--ink-2); }
.map-legend li { display: inline-flex; align-items: center; gap: 6px; }

/* Footer */

.footer { border-top: 1px solid var(--rule-strong); padding-block: var(--s-8) var(--s-9); }
.footer-main { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: var(--s-5); }
.footer-source { max-width: 60ch; font-size: .95rem; color: var(--ink-2); }
.footer-actions { display: flex; flex-wrap: wrap; gap: var(--s-3); }
.footer-meta {
  display: flex; flex-wrap: wrap; justify-content: space-between; gap: 8px 24px;
  margin-top: var(--s-6); padding-top: var(--s-4); border-top: 1px solid var(--rule);
  font-family: var(--font-mono); font-size: 10.5px; letter-spacing: .05em;
  text-transform: uppercase; color: var(--ink-3);
}
.footer-status { margin-top: var(--s-2); min-height: 16px; font-family: var(--font-mono); font-size: 11px; color: var(--signal-ink); }

/* Palette */

.palette {
  width: min(620px, calc(100vw - 32px)); max-height: min(70vh, 560px);
  padding: 0; border: 1px solid var(--ink); border-radius: var(--radius-dialog);
  background: var(--paper); color: var(--ink);
  box-shadow: 8px 8px 0 color-mix(in oklch, var(--ink) 85%, transparent);
  margin: 11vh auto auto; overflow: hidden;
}
.palette::backdrop { background: color-mix(in oklch, var(--ink) 52%, transparent); }
.palette[open] { animation: palette-in 180ms var(--ease-out); }
@keyframes palette-in { from { opacity: 0; transform: scale(.98) translateY(-4px); } to { opacity: 1; transform: none; } }
.palette-head { display: flex; align-items: center; gap: 10px; padding: 12px 14px 12px 16px; border-bottom: 1px solid var(--rule-strong); }
.palette-head > svg { color: var(--ink-3); flex: none; }
.palette-head:focus-within { outline: 2px dashed var(--focus); outline-offset: -3px; }
#palette-input { flex: 1; min-width: 0; border: 0; background: transparent; font-family: var(--font-body); font-size: 1.05rem; outline: none; padding: 6px 0; }
#palette-input::placeholder { color: var(--ink-3); opacity: 1; }
.palette-close { appearance: none; background: transparent; border: 0; cursor: pointer; padding: 8px 4px; min-height: 40px; display: inline-flex; align-items: center; }
.palette-list { list-style: none; padding: 8px 0; margin: 0; max-height: calc(70vh - 66px); overflow: auto; }
.palette-group { font-family: var(--font-mono); font-size: 10px; letter-spacing: .1em; text-transform: uppercase; color: var(--ink-3); padding: 10px 16px 4px; }
.palette-opt {
  display: flex; align-items: center; justify-content: space-between; gap: 16px;
  padding: 10px 16px; cursor: pointer; font-size: .98rem; color: var(--ink-2);
  scroll-margin: 8px;
}
.palette-opt .hint { font-family: var(--font-mono); font-size: 10.5px; opacity: .7; }
.palette-opt[aria-selected="true"] { background: var(--ink); color: var(--paper); }
.palette-opt[aria-selected="true"] .hint { opacity: .8; }
.palette-empty { padding: 20px 16px; color: var(--ink-2); font-size: .95rem; }

.noscript { padding: var(--s-5) var(--gutter); background: var(--paper-2); border-bottom: 1px solid var(--rule-strong); font-size: .95rem; }

/* Touch */

@media (pointer: coarse) {
  .cmd-trigger { height: 44px; }
  .chip { min-height: 44px; }
  .link-btn { min-height: 44px; }
  .year-tab { padding-top: 12px; padding-bottom: 14px; }
  .log-row { min-height: 44px; }
}

/* Responsive */

@media (max-width: 1080px) {
  .masthead { grid-template-columns: minmax(0, 1fr) 232px; column-gap: var(--s-7); }
  .signal-grid { grid-template-columns: minmax(0, 1fr) 240px; gap: var(--s-6); }
  .work-toolbar { grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); }
  .work-toolbar .field-sort { grid-column: 2; justify-self: end; }
  .facts { grid-template-columns: repeat(3, minmax(0, 1fr)); row-gap: var(--s-4); }
}

@media (max-width: 900px) {
  .topnav { display: none; }
  .signal-grid { grid-template-columns: minmax(0, 1fr); }
  .signal-log { max-width: none; }
  .log-list { display: grid; grid-template-columns: 1fr 1fr; column-gap: var(--s-5); }
}

@media (max-width: 760px) {
  :root { --folio-w: 26px; --topbar-h: 52px; }
  .clock { display: none; }
  .cmd-word { display: none; }
  .brand { font-size: 10px; }
  .topbar-inner { gap: var(--s-3); }
  .masthead {
    grid-template-columns: minmax(0, 1fr);
    grid-template-areas: "name" "handle" "portrait" "deck" "ledger";
    row-gap: var(--s-4); padding-block: var(--s-7) var(--s-9);
  }
  .portrait { width: 168px; margin-top: var(--s-2); }
  .mast-name { font-size: clamp(2.75rem, 14vw, 4.4rem); }
  .mast-deck { font-size: 1.05rem; margin-top: 0; }
  .ledger { grid-template-columns: repeat(2, minmax(0, 1fr)); margin-top: var(--s-5); }
  .ledger > div { border-right: 0; border-bottom: 1px solid var(--rule); padding: var(--s-4) var(--s-3) var(--s-4) 0; }
  .ledger > div:not(:first-child) { padding-left: 0; }
  .ledger > div:nth-child(2n) { padding-left: var(--s-4); border-left: 1px solid var(--rule); }
  .ledger > div:nth-last-child(-n+1) { border-bottom: 0; }
  .ledger > div:nth-child(4) { border-bottom: 0; }
  .ledger > div:last-child { grid-column: 1 / -1; padding-left: 0; border-left: 0; padding-bottom: 0; }
  .section { padding-block: var(--s-9); }
  .sec-head { grid-template-columns: var(--folio-w) minmax(0, 1fr); column-gap: var(--s-3); }
  .sec-body { padding-left: 0; }
  .year-stats { grid-template-columns: repeat(2, minmax(0, 1fr)); border-top: 1px solid var(--rule); }
  .year-stats > div { border-right: 0; border-bottom: 1px solid var(--rule); padding: 12px 12px 12px 0; }
  .year-stats > div:not(:first-child) { padding-left: 0; }
  .year-stats > div:nth-child(2n) { padding-left: 12px; border-left: 1px solid var(--rule); }
  .year-stats > div:last-child { border-bottom: 0; grid-column: 1 / -1; }
  .seg-label { display: none; }
  .stack-bar { height: 44px; }
  .work-toolbar { grid-template-columns: minmax(0, 1fr); gap: var(--s-5); }
  .work-toolbar .field-sort { grid-column: auto; justify-self: start; }
  .repo-head {
    grid-template-columns: 24px minmax(0, 1fr) 22px;
    grid-template-areas: "idx main chev" ". meta chev";
    gap: 6px var(--s-3);
    padding: var(--s-4) 0;
  }
  .repo-idx { grid-area: idx; padding-top: 6px; }
  .repo-main { grid-area: main; }
  .repo-meta { grid-area: meta; flex-direction: row; flex-wrap: wrap; align-items: center; gap: 4px 14px; padding-top: 2px; }
  .chev { grid-area: chev; margin-top: 2px; }
  .repo-title { font-size: 1.32rem; }
  .repo-detail { padding: var(--s-4) var(--s-4) var(--s-5); }
  .facts { grid-template-columns: repeat(2, minmax(0, 1fr)); }
  .map-node .label { display: none; }
  .log-list { grid-template-columns: 1fr; }
  .footer-meta { flex-direction: column; }
  .palette { margin-top: 6vh; }
}

@media (max-width: 420px) {
  .portrait { width: 148px; }
  .ledger dd { font-size: 1.85rem; }
  .year-tab { padding-right: var(--s-3); }
  .year-tab .yt-year { font-size: 1.3rem; }
}

/* Print */

@media print {
  .topbar, .skip, .work-toolbar, .footer-actions, .year-tabs, .palette, .chev, .log-list, .readout-hint { display: none !important; }
  body { background: #fff; color: #000; font-size: 10.5pt; }
  .wrap { max-width: none; padding: 0; }
  .section { padding-block: 20px; }
  .masthead { padding-block: 0 20px; }
  .repo-body { grid-template-rows: 1fr !important; }
  .repo-detail { background: #fff; }
  .repo, .portrait, .chart-fig, .map-fig { break-inside: avoid; }
  .signal-grid { grid-template-columns: 1fr; }
  .reveal { opacity: 1 !important; transform: none !important; animation: none !important; }
}

@media (prefers-reduced-motion: reduce) {
  html { scroll-behavior: auto; }
  *, *::before, *::after {
    animation-duration: .001ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: .001ms !important;
    scroll-behavior: auto !important;
  }
}
</style>
</head>
<body>

<a class="skip" href="#main" data-i18n="skip">İçeriğe geç</a>

<header class="topbar">
  <div class="wrap topbar-inner">
    <a class="brand" href="#top">
      <span class="brand-mark" aria-hidden="true"></span>
      <span><b data-i18n="brand">Dosya</b> / DexopT</span>
    </a>
    <nav class="topnav" aria-label="Sections" data-i18n-aria="nav.aria">
      <a href="#signal" data-nav="signal"><span aria-hidden="true">01</span><span data-i18n="nav.signal">Sinyal</span></a>
      <a href="#stack" data-nav="stack"><span aria-hidden="true">02</span><span data-i18n="nav.stack">Yığın</span></a>
      <a href="#work" data-nav="work"><span aria-hidden="true">03</span><span data-i18n="nav.work">İşler</span></a>
      <a href="#map" data-nav="map"><span aria-hidden="true">04</span><span data-i18n="nav.map">Harita</span></a>
    </nav>
    <div class="topbar-right">
      <span class="clock" id="clock" aria-hidden="true"></span>
      <div class="lang-switch" role="group" aria-label="Language" data-i18n-aria="lang.aria">
        <button type="button" data-lang="tr" aria-pressed="true">TR</button>
        <span class="sep" aria-hidden="true">/</span>
        <button type="button" data-lang="en" aria-pressed="false">EN</button>
      </div>
      <button type="button" class="cmd-trigger" id="cmd-trigger" aria-haspopup="dialog" aria-controls="palette" aria-label="Open command palette" data-i18n-aria="cmd.aria">
        <svg viewBox="0 0 16 16" width="14" height="14" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" aria-hidden="true"><circle cx="7" cy="7" r="4.3"/><path d="M10.3 10.3L13.5 13.5"/></svg>
        <span class="cmd-word" data-i18n="cmd.open">Komutlar</span>
        <kbd>⌘K</kbd>
      </button>
    </div>
  </div>
</header>

<noscript><p class="noscript">This dossier uses JavaScript for its charts, repository index and field map. / Bu dosya; grafikler, depo dizini ve harita için JavaScript kullanır.</p></noscript>

<main id="main" class="wrap">

  <section class="masthead" id="top" aria-labelledby="profile-name">
    <h1 class="mast-name reveal" id="profile-name" style="--i:0"><span class="given">Yılmaz</span><span class="family">KARAAĞAÇ</span></h1>
    <p class="mast-handle reveal" style="--i:1">
      <a href="https://github.com/DexopT" target="_blank" rel="noopener noreferrer">@DexopT</a>
      <span class="status"><span class="pulse" aria-hidden="true"></span><span data-i18n="hero.status">Etkin</span></span>
      <span class="mast-lastpush" data-i18n-date="hero.lastPush" data-date="__LAST_PUSH__"></span>
    </p>
    <figure class="portrait reveal" style="--i:2">
      <div class="portrait-frame">
        <img src="__AVATAR__" alt="Yılmaz KARAAĞAÇ (@DexopT)" width="360" height="360" decoding="async">
        <span class="crop crop-tl" aria-hidden="true"></span>
        <span class="crop crop-tr" aria-hidden="true"></span>
        <span class="crop crop-bl" aria-hidden="true"></span>
        <span class="crop crop-br" aria-hidden="true"></span>
      </div>
      <figcaption data-i18n-date="fig.caption" data-date="__JOINED__"></figcaption>
    </figure>
    <p class="mast-deck reveal" style="--i:3" data-i18n="hero.deck">Güvenlik araçları, ajan altyapısı ve donanım yazılımı araştırması.</p>
    <dl class="ledger reveal" style="--i:4">
      <div><dt data-i18n="ledger.repos">Herkese açık depo</dt><dd data-stat="repos">12</dd></div>
      <div><dt data-i18n="ledger.stars">Kazanılan yıldız</dt><dd data-stat="stars">29</dd></div>
      <div><dt data-i18n="ledger.forks">Çatal</dt><dd data-stat="forks">9</dd></div>
      <div><dt data-i18n="ledger.followers">Takipçi</dt><dd data-stat="followers">4</dd></div>
      <div><dt data-i18n="ledger.contrib">Katkı</dt><dd data-stat="contributions">73</dd></div>
    </dl>
  </section>

  <section class="section" id="signal" aria-labelledby="signal-title">
    <header class="sec-head">
      <span class="folio" aria-hidden="true">01</span>
      <div class="sec-heading">
        <h2 class="sec-title" id="signal-title" data-i18n="signal.title">Katkı sinyali</h2>
        <p class="sec-intro" data-i18n="signal.intro">Hesabın açıldığı günden bu yana herkese açık katkılar.</p>
      </div>
    </header>
    <div class="sec-body">
      <div class="signal-grid">
        <div class="signal-main">
          <div class="year-tabs" id="year-tabs" role="group" aria-label="Year" data-i18n-aria="signal.yearLabel"></div>
          <div class="readout-row">
            <p class="readout" id="signal-readout" aria-live="polite"></p>
            <p class="readout-hint" data-i18n="signal.hint">Yıl boyunca ilerleyin ya da günlükten bir gün seçin.</p>
          </div>
          <figure class="chart-fig">
            <div class="chart-wrap" id="signal-chart"></div>
          </figure>
          <dl class="year-stats" id="year-stats"></dl>
        </div>
        <aside class="signal-log" aria-labelledby="log-title">
          <h3 class="log-title" id="log-title" data-i18n="signal.log">Etkinlik günlüğü</h3>
          <ol class="log-list" id="signal-log"></ol>
        </aside>
      </div>
    </div>
  </section>

  <section class="section" id="stack" aria-labelledby="stack-title">
    <header class="sec-head">
      <span class="folio" aria-hidden="true">02</span>
      <div class="sec-heading">
        <h2 class="sec-title" id="stack-title" data-i18n="stack.title">Dil bileşimi</h2>
        <p class="sec-intro" data-i18n="stack.intro">Özgün herkese açık depolardaki bayt sayıları.</p>
      </div>
    </header>
    <div class="sec-body stack-wrap">
      <div class="stack-bar" id="stack-bar" role="img"></div>
      <div class="table-scroll">
        <table class="lang-table">
          <thead>
            <tr>
              <th scope="col" data-i18n="stack.language">Dil</th>
              <th scope="col" class="num" data-i18n="stack.share">Pay</th>
              <th scope="col" class="num" data-i18n="stack.code">Kod</th>
              <th scope="col" class="num" data-i18n="stack.repos">Ana depo</th>
            </tr>
          </thead>
          <tbody id="lang-rows"></tbody>
        </table>
      </div>
      <p class="stack-foot"><span id="stack-total"></span></p>
    </div>
  </section>

  <section class="section" id="work" aria-labelledby="work-title">
    <header class="sec-head">
      <span class="folio" aria-hidden="true">03</span>
      <div class="sec-heading">
        <h2 class="sec-title" id="work-title" data-i18n="work.title">Depo dizini</h2>
        <p class="sec-intro" data-i18n="work.intro">Çatallar hariç özgün depolar. Tam kayıt için satırı açın; arama ve filtreler listeyi daraltır.</p>
      </div>
    </header>
    <div class="sec-body">
      <div class="work-toolbar">
        <div class="field">
          <label for="repo-search" data-i18n="work.searchLabel">Depolarda ara</label>
          <div class="input-wrap">
            <svg viewBox="0 0 16 16" width="14" height="14" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" aria-hidden="true"><circle cx="7" cy="7" r="4.3"/><path d="M10.3 10.3L13.5 13.5"/></svg>
            <input id="repo-search" type="search" autocomplete="off" spellcheck="false" placeholder="Ad, açıklama ya da konu" data-i18n-placeholder="work.searchPlaceholder">
            <kbd aria-hidden="true">/</kbd>
          </div>
        </div>
        <div class="field">
          <span class="field-label" id="lang-filter-label" data-i18n="work.filterLabel">Dil</span>
          <div class="chips" role="group" aria-labelledby="lang-filter-label" id="lang-chips"></div>
        </div>
        <div class="field field-sort">
          <label for="repo-sort" data-i18n="work.sortLabel">Sıra</label>
          <div class="select-wrap">
            <select id="repo-sort">
              <option value="featured" data-i18n="work.sortFeatured">Öne çıkan</option>
              <option value="newest" data-i18n="work.sortNewest">En yeni</option>
              <option value="stars" data-i18n="work.sortStars">En çok yıldız</option>
            </select>
            <svg viewBox="0 0 16 16" width="12" height="12" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 6l4 4 4-4"/></svg>
          </div>
        </div>
      </div>
      <p class="work-count" id="work-count" aria-live="polite"></p>
      <ol class="repo-list" id="repo-list"></ol>
      <div class="work-empty" id="work-empty" hidden>
        <h3 data-i18n="work.emptyTitle">Eşleşen depo yok</h3>
        <p data-i18n="work.emptyBody">Başka bir sözcük deneyin ya da on deponun tümünü görmek için filtreleri temizleyin.</p>
        <button type="button" class="link-btn" id="clear-filters" data-i18n="work.clear">Filtreleri temizle</button>
      </div>
    </div>
  </section>

  <section class="section" id="map" aria-labelledby="map-title">
    <header class="sec-head">
      <span class="folio" aria-hidden="true">04</span>
      <div class="sec-heading">
        <h2 class="sec-title" id="map-title" data-i18n="map.title">Çıktı haritası</h2>
        <p class="sec-intro" data-i18n="map.intro">Her nokta bir depo: konum oluşturulma tarihi, yükseklik yıldız sayısı, daire boyutu kod tabanı. Kaydını açmak için bir nokta seçin.</p>
      </div>
    </header>
    <div class="sec-body">
      <figure class="map-fig">
        <div class="map-wrap" id="map-chart"></div>
        <figcaption class="map-caption">
          <p class="map-inspector" id="map-inspector" aria-live="polite"></p>
          <ul class="map-legend" id="map-legend" aria-label="Languages" data-i18n-aria="map.legend"></ul>
        </figcaption>
      </figure>
    </div>
  </section>

</main>

<footer class="footer">
  <div class="wrap">
    <div class="footer-main">
      <p class="footer-source" data-i18n-date="footer.source" data-date="__SNAPSHOT__"></p>
      <div class="footer-actions">
        <a class="link-btn" href="https://github.com/DexopT" target="_blank" rel="noopener noreferrer">
          <svg viewBox="0 0 16 16" width="13" height="13" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 11L11 5M5.5 5H11v5.5"/></svg>
          <span data-i18n="footer.open">GitHub profilini aç</span>
        </a>
        <button type="button" class="link-btn" id="copy-profile">
          <svg viewBox="0 0 16 16" width="13" height="13" fill="none" stroke="currentColor" stroke-width="1.4" stroke-linejoin="round" aria-hidden="true"><rect x="5.5" y="5.5" width="8" height="8"/><path d="M10.5 5.5v-3h-8v8h3"/></svg>
          <span data-i18n="footer.copy">Profil URL’sini kopyala</span>
        </button>
      </div>
    </div>
    <p class="footer-status" id="copy-status" role="status"></p>
    <div class="footer-meta">
      <span data-i18n="footer.role">DexopT · GitHub dosyası</span>
      <span data-i18n="footer.shortcuts">⌘K komutlar · / ara · Esc kapat</span>
    </div>
  </div>
</footer>

<dialog class="palette" id="palette" aria-labelledby="palette-title">
  <div class="palette-head">
    <svg viewBox="0 0 16 16" width="15" height="15" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" aria-hidden="true"><circle cx="7" cy="7" r="4.3"/><path d="M10.3 10.3L13.5 13.5"/></svg>
    <h2 class="sr-only" id="palette-title" data-i18n="palette.title">Komut paleti</h2>
    <input id="palette-input" type="text" role="combobox" aria-expanded="true" aria-controls="palette-list" aria-autocomplete="list" autocomplete="off" spellcheck="false" placeholder="Bir bölüme ya da depoya git" data-i18n-placeholder="palette.placeholder" data-i18n-aria="palette.title">
    <button type="button" class="palette-close" id="palette-close" aria-label="Close" data-i18n-aria="palette.close"><kbd>Esc</kbd></button>
  </div>
  <ul class="palette-list" id="palette-list" role="listbox" aria-labelledby="palette-title"></ul>
</dialog>

<script id="app-data" type="application/json">/*__DATA_JSON__*/</script>
<script>
(function () {
  'use strict';

  var DATA = JSON.parse(document.getElementById('app-data').textContent);
  var PROFILE = DATA.profile;

  var STR = {
    en: {
      'doc.title': 'DexopT · GitHub dossier',
      'skip': 'Skip to content',
      'brand': 'Dossier',
      'nav.aria': 'Sections',
      'nav.signal': 'Signal',
      'nav.stack': 'Stack',
      'nav.work': 'Work',
      'nav.map': 'Map',
      'lang.aria': 'Language',
      'cmd.open': 'Commands',
      'cmd.aria': 'Open command palette',
      'hero.status': 'Active',
      'hero.lastPush': 'Last push {date}',
      'hero.deck': 'Security tooling, agent infrastructure, and firmware research. {createdThisYear} of {reposCount} public repositories were created in {snapshotYear}, and most of the code is {topTwo}.',
      'fig.caption': 'Fig. 1 · @{login} · joined {date}',
      'ledger.repos': 'Public repositories',
      'ledger.stars': 'Stars earned',
      'ledger.forks': 'Forks',
      'ledger.followers': 'Followers',
      'ledger.contrib': 'Contributions',
      'signal.title': 'Contribution signal',
      'signal.intro': 'Every public contribution since the account opened. The work arrives in bursts: {latestTotal} of {allTime} contributions landed in {latestYear}, across {latestDays} active days.',
      'signal.yearLabel': 'Year',
      'signal.contrib': 'Contributions',
      'signal.contribOne': '1 contribution',
      'signal.contribMany': '{n} contributions',
      'signal.readoutDefault': '{year} total · {n}',
      'signal.readoutDay': '{date} · {n}',
      'signal.activeDays': 'Active days',
      'signal.commits': 'Commit contributions',
      'signal.repos': 'Repositories created',
      'signal.peak': 'Peak day',
      'signal.log': 'Activity log',
      'signal.logEmpty': 'No days recorded in {year}.',
      'signal.emptyTitle': '{year} is quiet',
      'signal.emptyBody': 'No public contributions were recorded this year. Choose {latestYear} to see the active record.',
      'signal.chartAria': 'Contribution signal for {year}: {n} across {days} active days',
      'signal.dayAria': '{date}: {n}',
      'signal.hint': 'Move across the year or pick a day from the log.',
      'stack.title': 'Language composition',
      'stack.intro': 'Byte counts across the {originalRepos} original public repositories. {topTwo} hold {topShare} of the code; most of the rest is {nextTwo}.',
      'stack.language': 'Language',
      'stack.share': 'Share',
      'stack.code': 'Code',
      'stack.repos': 'Primary repos',
      'stack.total': 'Total {size} of code across {n} repositories',
      'stack.barAria': 'Language share: {list}',
      'stack.andOthers': 'and others',
      'work.title': 'Repository index',
      'work.intro': 'Original public repositories, forks excluded. Open a row for the full record; search and filters narrow the list.',
      'work.searchLabel': 'Search repositories',
      'work.searchPlaceholder': 'Name, description or topic',
      'work.filterLabel': 'Language',
      'work.sortLabel': 'Order',
      'work.sortFeatured': 'Featured',
      'work.sortNewest': 'Newest',
      'work.sortStars': 'Most starred',
      'work.all': 'All',
      'work.showing': 'Showing {shown} of {total}',
      'work.pinned': 'Pinned',
      'work.noDesc': 'No description provided.',
      'work.emptyTitle': 'No repository matches',
      'work.emptyBody': 'Try a different word or clear the filters to see all ten repositories.',
      'work.clear': 'Clear filters',
      'work.created': 'Created',
      'work.pushed': 'Last push',
      'work.license': 'License',
      'work.code': 'Code size',
      'work.language': 'Primary language',
      'work.topics': 'Topics',
      'work.open': 'Open on GitHub',
      'work.site': 'Rendered site',
      'work.copy': 'Copy link',
      'work.copied': 'Copied',
      'work.copyFail': 'Copy failed',
      'work.noLang': 'No language',
      'work.noCode': 'No code detected',
      'work.none': 'None',
      'meta.stars': 'stars',
      'meta.forks': 'forks',
      'map.title': 'Output, mapped',
      'map.intro': 'Each point is one repository: position is creation date, height is stars, circle size is code base. Select a point to open its record.',
      'map.starsAxis': 'Stars',
      'map.timeAxis': 'Created',
      'map.inspectorDefault': 'Hover or focus a point to inspect it.',
      'map.starsOne': '1 star',
      'map.starsMany': '{n} stars',
      'map.forksOne': '1 fork',
      'map.forksMany': '{n} forks',
      'map.nodeAria': '{name}, {stars}, {lang}, created {date}. Open record.',
      'map.figureAria': 'Repository map: ten repositories by creation date and stars.',
      'map.legend': 'Languages',
      'footer.source': 'Compiled from the public GitHub GraphQL API on {date}. Private repositories and fork contents are excluded.',
      'footer.open': 'Open GitHub profile',
      'footer.copy': 'Copy profile URL',
      'footer.copied': 'Profile URL copied',
      'footer.copyFail': 'Copy failed. The address is github.com/{login}',
      'footer.shortcuts': '⌘K commands · / search · Esc close',
      'footer.role': 'DexopT · GitHub dossier',
      'palette.title': 'Command palette',
      'palette.placeholder': 'Jump to a section or repository',
      'palette.groupSections': 'Sections',
      'palette.groupRepos': 'Repositories',
      'palette.groupActions': 'Actions',
      'palette.openProfile': 'Open GitHub profile',
      'palette.copyUrl': 'Copy profile URL',
      'palette.toOther': 'Türkçeye geç',
      'palette.empty': 'No command matches “{q}”',
      'palette.close': 'Close'
    },
    tr: {
      'doc.title': 'DexopT · GitHub dosyası',
      'skip': 'İçeriğe geç',
      'brand': 'Dosya',
      'nav.aria': 'Bölümler',
      'nav.signal': 'Sinyal',
      'nav.stack': 'Yığın',
      'nav.work': 'İşler',
      'nav.map': 'Harita',
      'lang.aria': 'Dil',
      'cmd.open': 'Komutlar',
      'cmd.aria': 'Komut paletini aç',
      'hero.status': 'Etkin',
      'hero.lastPush': 'Son gönderim {date}',
      'hero.deck': 'Güvenlik araçları, ajan altyapısı ve donanım yazılımı araştırması. Herkese açık {reposCount} deponun {createdThisYear} tanesi {snapshotYear} yılında oluşturuldu; kodun çoğu {topTwo} dilinde.',
      'fig.caption': 'Şek. 1 · @{login} · katılım {date}',
      'ledger.repos': 'Herkese açık depo',
      'ledger.stars': 'Kazanılan yıldız',
      'ledger.forks': 'Çatal',
      'ledger.followers': 'Takipçi',
      'ledger.contrib': 'Katkı',
      'signal.title': 'Katkı sinyali',
      'signal.intro': 'Hesabın açıldığı günden bu yana herkese açık katkılar. Üretim dalga dalga geliyor: {allTime} katkının {latestTotal} tanesi {latestYear} yılında, {latestDays} etkin günde.',
      'signal.yearLabel': 'Yıl',
      'signal.contrib': 'Katkı',
      'signal.contribOne': '{n} katkı',
      'signal.contribMany': '{n} katkı',
      'signal.readoutDefault': '{year} toplamı · {n}',
      'signal.readoutDay': '{date} · {n}',
      'signal.activeDays': 'Etkin gün',
      'signal.commits': 'Commit katkısı',
      'signal.repos': 'Oluşturulan depo',
      'signal.peak': 'Zirve gün',
      'signal.log': 'Etkinlik günlüğü',
      'signal.logEmpty': '{year} için kayıtlı gün yok.',
      'signal.emptyTitle': '{year} sakin',
      'signal.emptyBody': 'Bu yıl herkese açık katkı kaydedilmedi. Etkin kaydı görmek için {latestYear} yılını seçin.',
      'signal.chartAria': '{year} katkı sinyali: {days} etkin günde {n}',
      'signal.dayAria': '{date}: {n}',
      'signal.hint': 'Yıl boyunca ilerleyin ya da günlükten bir gün seçin.',
      'stack.title': 'Dil bileşimi',
      'stack.intro': '{originalRepos} özgün herkese açık depodaki bayt sayıları. Kodun {topShare} kadarı {topTwo} dilinde; geri kalanın çoğu {nextTwo}.',
      'stack.language': 'Dil',
      'stack.share': 'Pay',
      'stack.code': 'Kod',
      'stack.repos': 'Ana depo',
      'stack.total': '{n} depoda toplam {size} kod',
      'stack.barAria': 'Dil dağılımı: {list}',
      'stack.andOthers': 've diğerleri',
      'work.title': 'Depo dizini',
      'work.intro': 'Çatallar hariç özgün depolar. Tam kayıt için satırı açın; arama ve filtreler listeyi daraltır.',
      'work.searchLabel': 'Depolarda ara',
      'work.searchPlaceholder': 'Ad, açıklama ya da konu',
      'work.filterLabel': 'Dil',
      'work.sortLabel': 'Sıra',
      'work.sortFeatured': 'Öne çıkan',
      'work.sortNewest': 'En yeni',
      'work.sortStars': 'En çok yıldız',
      'work.all': 'Tümü',
      'work.showing': '{total} depodan {shown} tanesi',
      'work.pinned': 'Sabit',
      'work.noDesc': 'Açıklama girilmemiş.',
      'work.emptyTitle': 'Eşleşen depo yok',
      'work.emptyBody': 'Başka bir sözcük deneyin ya da on deponun tümünü görmek için filtreleri temizleyin.',
      'work.clear': 'Filtreleri temizle',
      'work.created': 'Oluşturma',
      'work.pushed': 'Son gönderim',
      'work.license': 'Lisans',
      'work.code': 'Kod boyutu',
      'work.language': 'Ana dil',
      'work.topics': 'Konular',
      'work.open': 'GitHub’da aç',
      'work.site': 'Yayımlanan sayfa',
      'work.copy': 'Bağlantıyı kopyala',
      'work.copied': 'Kopyalandı',
      'work.copyFail': 'Kopyalanamadı',
      'work.noLang': 'Dil yok',
      'work.noCode': 'Kod yok',
      'work.none': 'Yok',
      'meta.stars': 'yıldız',
      'meta.forks': 'çatal',
      'map.title': 'Çıktı haritası',
      'map.intro': 'Her nokta bir depo: konum oluşturulma tarihi, yükseklik yıldız sayısı, daire boyutu kod tabanı. Kaydını açmak için bir nokta seçin.',
      'map.starsAxis': 'Yıldız',
      'map.timeAxis': 'Oluşturulma',
      'map.inspectorDefault': 'İncelemek için bir noktanın üzerine gelin ya da odaklanın.',
      'map.starsOne': '1 yıldız',
      'map.starsMany': '{n} yıldız',
      'map.forksOne': '1 çatal',
      'map.forksMany': '{n} çatal',
      'map.nodeAria': '{name}, {stars}, {lang}, oluşturma {date}. Kaydı aç.',
      'map.figureAria': 'Depo haritası: oluşturulma tarihine ve yıldız sayısına göre on depo.',
      'map.legend': 'Diller',
      'footer.source': '{date} tarihinde herkese açık GitHub GraphQL API’sinden derlendi. Özel depolar ve çatal içerikleri dahil değil.',
      'footer.open': 'GitHub profilini aç',
      'footer.copy': 'Profil URL’sini kopyala',
      'footer.copied': 'Profil URL’si kopyalandı',
      'footer.copyFail': 'Kopyalanamadı. Adres: github.com/{login}',
      'footer.shortcuts': '⌘K komutlar · / ara · Esc kapat',
      'footer.role': 'DexopT · GitHub dosyası',
      'palette.title': 'Komut paleti',
      'palette.placeholder': 'Bir bölüme ya da depoya git',
      'palette.groupSections': 'Bölümler',
      'palette.groupRepos': 'Depolar',
      'palette.groupActions': 'Eylemler',
      'palette.openProfile': 'GitHub profilini aç',
      'palette.copyUrl': 'Profil URL’sini kopyala',
      'palette.toOther': 'Switch to English',
      'palette.empty': 'Eşleşme yok: “{q}”',
      'palette.close': 'Kapat'
    }
  };

  var state = {
    lang: (navigator.language || 'en').toLowerCase().indexOf('tr') === 0 ? 'tr' : 'en',
    year: (function () { var ys = DATA.years || []; for (var yi = ys.length - 1; yi >= 0; yi--) { if (ys[yi].total > 0) { return ys[yi].year; } } return ys.length ? ys[ys.length - 1].year : new Date().getFullYear(); })(),
    day: null,
    filterLang: 'all',
    query: '',
    sort: 'featured',
    openRepo: null
  };

  var hoverIso = null;
  var chartRefs = null;
  var lastChartW = 0;
  var lastMapW = 0;

  var ICON = {
    star: '<svg viewBox="0 0 16 16" width="12" height="12" fill="none" stroke="currentColor" stroke-width="1.4" stroke-linejoin="round" aria-hidden="true"><path d="M8 1.9l1.9 3.8 4.2.6-3 3 .7 4.2L8 11.5l-3.8 2 .7-4.2-3-3 4.2-.6z"/></svg>',
    fork: '<svg viewBox="0 0 16 16" width="12" height="12" fill="none" stroke="currentColor" stroke-width="1.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="4" cy="3" r="1.6"/><circle cx="12" cy="3" r="1.6"/><circle cx="8" cy="13" r="1.6"/><path d="M4 4.6v2.2c0 1.2 1 2.2 2.2 2.2h3.6c1.2 0 2.2-1 2.2-2.2V4.6M8 9v2.4"/></svg>',
    plus: '<svg viewBox="0 0 16 16" width="14" height="14" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" aria-hidden="true"><path d="M8 2v12M2 8h12"/></svg>',
    arrow: '<svg viewBox="0 0 16 16" width="13" height="13" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 11L11 5M5.5 5H11v5.5"/></svg>',
    ext: '<svg viewBox="0 0 16 16" width="13" height="13" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M13 9v3.5H3.5V3H7M9.5 2.5H13.5V6.5M13 3L7.5 8.5"/></svg>',
    copy: '<svg viewBox="0 0 16 16" width="13" height="13" fill="none" stroke="currentColor" stroke-width="1.4" stroke-linejoin="round" aria-hidden="true"><rect x="5.5" y="5.5" width="8" height="8"/><path d="M10.5 5.5v-3h-8v8h3"/></svg>'
  };

  function $(sel, root) { return (root || document).querySelector(sel); }
  function $$(sel, root) { return Array.prototype.slice.call((root || document).querySelectorAll(sel)); }
  function esc(s) {
    return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
    });
  }
  function repoSlug(s) { return s.toLowerCase().replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, ''); }
  function prefersReduced() { return window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches; }
  function locale() { return state.lang === 'tr' ? 'tr-TR' : 'en-GB'; }
  function dataVars() {
    var years = DATA.years || [];
    var latest = years[years.length - 1] || { year: new Date().getFullYear(), total: 0, days: [] };
    var latestActive = latest;
    for (var yi = years.length - 1; yi >= 0; yi--) {
      if (years[yi].total > 0) { latestActive = years[yi]; break; }
    }
    var totalBytes = 0;
    (DATA.languages || []).forEach(function (l) { totalBytes += l.bytes; });
    if (!totalBytes) { totalBytes = 1; }
    var langs = DATA.languages || [];
    var joinTwo = function (arr) { return state.lang === 'tr' ? arr.join(' ve ') : arr.join(' and '); };
    var topTwo = joinTwo(langs.slice(0, 2).map(function (l) { return l.name; }));
    var nextTwo = joinTwo(langs.slice(2, 4).map(function (l) { return l.name; }));
    var topShare = (langs.slice(0, 2).reduce(function (a, l) { return a + l.bytes; }, 0)) / totalBytes;
    var snapYear = DATA.snapshot ? DATA.snapshot.slice(0, 4) : '';
    var createdThisYear = (DATA.repos || []).filter(function (r) { return r.created && r.created.slice(0, 4) === snapYear; }).length;
    return {
      login: PROFILE.login,
      snapshotYear: snapYear,
      allTime: DATA.totals.contributions,
      latestYear: latestActive.year,
      latestTotal: latestActive.total,
      latestDays: latestActive.days.length,
      reposCount: (DATA.repos || []).length,
      originalRepos: PROFILE.originalRepos || (DATA.repos || []).length,
      createdThisYear: createdThisYear,
      topTwo: topTwo,
      nextTwo: nextTwo,
      topShare: fmtPct(topShare),
      totalSize: nf(totalBytes / 1048576, 1) + ' MB'
    };
  }
  function t(key, vars) {
    var s = (STR[state.lang] && STR[state.lang][key]) || STR.en[key] || key;
    var all = dataVars();
    if (vars) { Object.keys(vars).forEach(function (k) { all[k] = vars[k]; }); }
    if (s.indexOf('{') !== -1) {
      s = s.replace(/\{(\w+)\}/g, function (_, k) { return all[k] == null ? '' : all[k]; });
    }
    return s;
  }
  function parseISO(s) {
    var p = s.split('-').map(Number);
    return new Date(Date.UTC(p[0], p[1] - 1, p[2]));
  }
  function fmtDate(s, opts) {
    var o = { day: 'numeric', month: 'short', year: 'numeric', timeZone: 'UTC' };
    if (opts) { Object.keys(opts).forEach(function (k) { o[k] = opts[k]; }); }
    return new Intl.DateTimeFormat(locale(), o).format(parseISO(s));
  }
  function nf(n, digits) {
    var o = {};
    if (digits != null) { o.minimumFractionDigits = digits; o.maximumFractionDigits = digits; }
    return new Intl.NumberFormat(locale(), o).format(n);
  }
  function fmtPct(frac) {
    var v = nf(frac * 100, 1);
    return state.lang === 'tr' ? '%' + v : v + '%';
  }
  function fmtKB(bytes) {
    if (!bytes) { return t('work.noCode'); }
    return nf(Math.round(bytes / 1024)) + ' KB';
  }
  function fmtContrib(n) {
    return t(n === 1 ? 'signal.contribOne' : 'signal.contribMany', { n: nf(n) });
  }
  function luminance(hex) {
    var c = hex.replace('#', '');
    if (c.length === 3) { c = c.split('').map(function (x) { return x + x; }).join(''); }
    var rgb = [0, 2, 4].map(function (i) {
      var u = parseInt(c.slice(i, i + 2), 16) / 255;
      return u <= 0.03928 ? u / 12.92 : Math.pow((u + 0.055) / 1.055, 2.4);
    });
    return 0.2126 * rgb[0] + 0.7152 * rgb[1] + 0.0722 * rgb[2];
  }
  function textOn(hex) { return luminance(hex) > 0.36 ? 'var(--ink)' : 'var(--paper)'; }

  function applyStatic() {
    document.documentElement.lang = state.lang;
    document.title = t('doc.title');
    $$('[data-i18n]').forEach(function (el) { el.textContent = t(el.dataset.i18n); });
    $$('[data-i18n-placeholder]').forEach(function (el) { el.setAttribute('placeholder', t(el.dataset.i18nPlaceholder)); });
    $$('[data-i18n-aria]').forEach(function (el) { el.setAttribute('aria-label', t(el.dataset.i18nAria)); });
    $$('[data-i18n-date]').forEach(function (el) {
      el.textContent = t(el.dataset.i18nDate, { date: fmtDate(el.dataset.date), login: PROFILE.login });
    });
    $$('.lang-switch [data-lang]').forEach(function (b) {
      b.setAttribute('aria-pressed', String(b.dataset.lang === state.lang));
    });
    var stats = {
      repos: PROFILE.publicRepos,
      stars: DATA.totals.stars,
      forks: DATA.totals.forks,
      followers: PROFILE.followers,
      contributions: DATA.totals.contributions
    };
    $$('[data-stat]').forEach(function (el) {
      if (el.dataset.stat in stats) { el.textContent = nf(stats[el.dataset.stat]); }
    });
  }

  function yearData(y) {
    return DATA.years.filter(function (x) { return x.year === y; })[0];
  }
  function peakDay(y) {
    var best = null;
    yearData(y).days.forEach(function (d) {
      if (!best || d[1] > best[1]) { best = [d[0], d[1]]; }
    });
    return best;
  }
  function yearSeries(y) {
    var startDate = new Date(Date.UTC(y, 0, 1));
    var snapYear = Number(DATA.snapshot.slice(0, 4));
    var endDate = y === snapYear ? parseISO(DATA.snapshot) : new Date(Date.UTC(y, 11, 31));
    var n = Math.round((endDate.getTime() - startDate.getTime()) / 86400000) + 1;
    var map = {};
    yearData(y).days.forEach(function (d) { map[d[0]] = d[1]; });
    var days = [];
    for (var i = 0; i < n; i++) {
      var date = new Date(startDate.getTime() + i * 86400000);
      var iso = date.toISOString().slice(0, 10);
      days.push({ iso: iso, date: date, count: map[iso] || 0 });
    }
    return { days: days, n: n, startDate: startDate, endDate: endDate };
  }

  function currentActive() {
    var iso = hoverIso || state.day;
    if (!iso) { return null; }
    var found = yearData(state.year).days.filter(function (d) { return d[0] === iso; })[0];
    return found ? { iso: iso, count: found[1] } : null;
  }

  function updateReadout() {
    var el = $('#signal-readout');
    var info = yearData(state.year);
    var active = currentActive();
    if (active) {
      el.textContent = t('signal.readoutDay', { date: fmtDate(active.iso), n: fmtContrib(active.count) });
    } else {
      el.textContent = t('signal.readoutDefault', { year: String(state.year), n: fmtContrib(info.total) });
    }
  }

  function syncLogPressed() {
    $$('.log-row').forEach(function (b) {
      b.setAttribute('aria-pressed', String(b.dataset.iso === state.day));
    });
  }

  function applyChartCursor() {
    if (!chartRefs) { return; }
    var active = currentActive();
    if (!active || !chartRefs.isoIndex.has(active.iso)) {
      chartRefs.cursor.setAttribute('visibility', 'hidden');
      chartRefs.dot.setAttribute('visibility', 'hidden');
      return;
    }
    var i = chartRefs.isoIndex.get(active.iso);
    var x = chartRefs.sx(i);
    var y = chartRefs.sy(chartRefs.days[i].count);
    chartRefs.cursor.setAttribute('x1', x.toFixed(1));
    chartRefs.cursor.setAttribute('x2', x.toFixed(1));
    chartRefs.cursor.setAttribute('visibility', 'visible');
    chartRefs.dot.setAttribute('cx', x.toFixed(1));
    chartRefs.dot.setAttribute('cy', y.toFixed(1));
    chartRefs.dot.setAttribute('visibility', 'visible');
  }

  function renderYearTabs() {
    var host = $('#year-tabs');
    host.innerHTML = DATA.years.map(function (y) {
      return '<button type="button" class="year-tab" data-year="' + y.year + '" aria-pressed="' + (y.year === state.year) + '">' +
        '<span class="yt-year">' + y.year + '</span>' +
        '<span class="yt-total">' + esc(fmtContrib(y.total)) + '</span>' +
        '</button>';
    }).join('');
  }

  function renderSignal() {
    renderYearTabs();
    var info = yearData(state.year);
    var peak = peakDay(state.year);

    var statsHtml = [
      ['signal.contrib', nf(info.total)],
      ['signal.activeDays', nf(info.days.length)],
      ['signal.commits', nf(info.commits)],
      ['signal.repos', nf(info.repos)]
    ].map(function (pair) {
      return '<div><dt>' + esc(t(pair[0])) + '</dt><dd>' + pair[1] + '</dd></div>';
    }).join('');
    statsHtml += '<div><dt>' + esc(t('signal.peak')) + '</dt><dd class="small">' +
      (peak ? esc(fmtDate(peak[0], { day: 'numeric', month: 'short', year: undefined })) + ' · ' + nf(peak[1]) : '0') +
      '</dd></div>';
    $('#year-stats').innerHTML = statsHtml;

    var logHost = $('#signal-log');
    if (!info.days.length) {
      logHost.innerHTML = '<li class="log-empty">' + esc(t('signal.logEmpty', { year: state.year })) + '</li>';
    } else {
      var maxC = Math.max.apply(null, info.days.map(function (d) { return d[1]; }));
      logHost.innerHTML = info.days.map(function (d) {
        var iso = d[0], c = d[1];
        var pct = Math.max(6, Math.round(c / maxC * 100));
        return '<li><button type="button" class="log-row" data-iso="' + iso + '" aria-pressed="' + (state.day === iso) + '" aria-label="' +
          esc(t('signal.dayAria', { date: fmtDate(iso), n: fmtContrib(c) })) + '">' +
          '<span class="log-date">' + esc(fmtDate(iso, { day: 'numeric', month: 'short', year: undefined })) + '</span>' +
          '<span class="log-bar-wrap" aria-hidden="true"><span class="log-bar" style="width:' + pct + '%"></span></span>' +
          '<span class="log-count">' + nf(c) + '</span>' +
          '</button></li>';
      }).join('');
    }

    drawSignalChart();
    updateReadout();
    syncLogPressed();
  }

  function drawSignalChart() {
    var host = $('#signal-chart');
    var info = yearData(state.year);

    if (!info.days.length) {
      chartRefs = null;
      lastChartW = Math.round(host.clientWidth || 0);
      host.innerHTML = '<div class="chart-empty">' +
        '<svg viewBox="0 0 120 40" width="120" height="40" aria-hidden="true">' +
        '<line x1="0" y1="30" x2="120" y2="30" stroke="var(--rule-strong)" stroke-width="1" stroke-dasharray="3 4"/>' +
        '<line x1="0" y1="30" x2="116" y2="30" stroke="var(--signal)" stroke-width="1.5" opacity=".45"/>' +
        '</svg>' +
        '<div><p class="empty-title">' + esc(t('signal.emptyTitle', { year: state.year })) + '</p>' +
        '<p class="empty-body">' + esc(t('signal.emptyBody')) + '</p></div></div>';
      return;
    }

    var hostW = Math.round(host.clientWidth || 0);
    lastChartW = hostW;
    var W = Math.max(268, hostW || 680);
    var narrow = W < 560;
    var H = narrow ? 214 : 250;
    var m = { t: 34, r: 14, b: 32, l: narrow ? 30 : 42 };
    var x0 = m.l, x1 = W - m.r, y0 = m.t, y1 = H - m.b;
    var series = yearSeries(state.year);
    var days = series.days;
    var n = series.n;
    var maxC = Math.max.apply(null, info.days.map(function (d) { return d[1]; }));
    var sx = function (i) { return x0 + (n <= 1 ? 0 : (i / (n - 1)) * (x1 - x0)); };
    var sy = function (c) { return y1 - (c / maxC) * (y1 - y0); };
    var peak = peakDay(state.year);
    var peakIso = peak ? peak[0] : null;

    var s = '<svg class="chart-svg" viewBox="0 0 ' + W + ' ' + H + '" width="' + W + '" height="' + H + '" role="img" aria-label="' +
      esc(t('signal.chartAria', { year: String(state.year), n: fmtContrib(info.total), days: nf(info.days.length) })) + '">';

    var tickStep = maxC <= 2 ? 1 : Math.ceil(maxC / 2);
    var ticks = [];
    for (var v = 0; v <= maxC; v += tickStep) { ticks.push(v); }
    if (ticks[ticks.length - 1] !== maxC) { ticks.push(maxC); }
    ticks.forEach(function (v) {
      var y = sy(v);
      if (v > 0) {
        s += '<line class="grid-line" x1="' + x0 + '" x2="' + x1 + '" y1="' + y.toFixed(1) + '" y2="' + y.toFixed(1) + '"/>';
      }
      s += '<text class="axis-label" x="' + (x0 - 6) + '" y="' + (y + 3).toFixed(1) + '" text-anchor="end">' + nf(v) + '</text>';
    });
    s += '<line class="axis" x1="' + x0 + '" x2="' + x1 + '" y1="' + y1 + '" y2="' + y1 + '"/>';

    var monthFmt = new Intl.DateTimeFormat(locale(), { month: 'short', timeZone: 'UTC' });
    for (var mo = 0; mo < 12; mo++) {
      if (narrow && mo % 3 !== 0) { continue; }
      var idx = -1;
      for (var j = 0; j < n; j++) { if (days[j].date.getUTCMonth() === mo) { idx = j; break; } }
      if (idx < 0) { continue; }
      var mx = sx(idx);
      var anchor = mx > x1 - 26 ? 'end' : 'start';
      s += '<line class="tick" x1="' + mx.toFixed(1) + '" x2="' + mx.toFixed(1) + '" y1="' + y1 + '" y2="' + (y1 + 4) + '"/>';
      s += '<text class="axis-label" x="' + (mx + (anchor === 'end' ? -2 : 2)).toFixed(1) + '" y="' + (y1 + 18) + '" text-anchor="' + anchor + '">' +
        monthFmt.format(new Date(Date.UTC(state.year, mo, 1))) + '</text>';
    }

    var line = '';
    for (var i = 0; i < n; i++) {
      line += (i === 0 ? 'M' : 'L') + sx(i).toFixed(1) + ' ' + sy(days[i].count).toFixed(1) + ' ';
    }
    var area = line + 'L ' + x1.toFixed(1) + ' ' + y1 + ' L ' + x0 + ' ' + y1 + ' Z';
    s += '<path class="area" d="' + area + '"/>';
    s += '<path class="line" d="' + line.trim() + '"/>';

    var isoIndex = new Map();
    days.forEach(function (d, k) { if (d.count > 0) { isoIndex.set(d.iso, k); } });
    info.days.forEach(function (d) {
      var k = isoIndex.get(d[0]);
      if (k == null) { return; }
      var isPeak = d[0] === peakIso && maxC >= 3;
      s += '<circle class="' + (isPeak ? 'peak-dot' : 'day-dot') + '" cx="' + sx(k).toFixed(1) + '" cy="' + sy(d[1]).toFixed(1) + '" r="' + (isPeak ? 4 : 2.3) + '"/>';
    });

    if (peakIso && maxC >= 3) {
      var pi = isoIndex.get(peakIso);
      var label = fmtDate(peakIso, { day: 'numeric', month: 'short', year: undefined }) + ' · ' + nf(maxC);
      var half = label.length * 3.1;
      var tx = Math.min(Math.max(sx(pi), x0 + half), x1 - half);
      var ty = Math.max(12, sy(maxC) - 11);
      s += '<text class="peak-label" x="' + tx.toFixed(1) + '" y="' + ty.toFixed(1) + '" text-anchor="middle">' + esc(label) + '</text>';
    }

    s += '<line class="cursor" x1="' + x0 + '" x2="' + x0 + '" y1="' + (y0 - 6) + '" y2="' + (y1 + 5) + '" visibility="hidden"/>';
    s += '<circle class="cursor-dot" cx="' + x0 + '" cy="' + y1 + '" r="3.6" visibility="hidden"/>';
    s += '<rect class="chart-hit" x="' + x0 + '" y="' + (y0 - 8) + '" width="' + (x1 - x0) + '" height="' + (y1 - y0 + 14) + '" fill="transparent"/>';
    s += '</svg>';
    host.innerHTML = s;

    var svg = host.querySelector('svg');
    chartRefs = {
      svg: svg,
      cursor: svg.querySelector('.cursor'),
      dot: svg.querySelector('.cursor-dot'),
      days: days,
      n: n,
      sx: sx,
      sy: sy,
      isoIndex: isoIndex
    };

    svg.addEventListener('pointermove', function (ev) {
      if (!chartRefs) { return; }
      var rect = svg.getBoundingClientRect();
      var scale = W / rect.width;
      var px = (ev.clientX - rect.left) * scale;
      var k = Math.min(n - 1, Math.max(0, Math.round(((px - x0) / (x1 - x0)) * (n - 1))));
      var iso = days[k].iso;
      if (hoverIso !== iso) {
        hoverIso = iso;
        applyChartCursor();
        updateReadout();
      }
    });
    svg.addEventListener('pointerleave', function () {
      if (hoverIso !== null) {
        hoverIso = null;
        applyChartCursor();
        updateReadout();
      }
    });
    applyChartCursor();
  }

  function renderStack() {
    var total = DATA.languages.reduce(function (a, l) { return a + l.bytes; }, 0);
    var bar = $('#stack-bar');
    bar.innerHTML = DATA.languages.map(function (l) {
      var share = l.bytes / total;
      var lbl = share >= 0.08
        ? '<span class="seg-label" style="color:' + textOn(l.color) + '">' + esc(l.name) + ' <span class="seg-pct">' + fmtPct(share) + '</span></span>'
        : '';
      return '<div class="seg" data-lang="' + esc(l.name) + '" style="flex:' + l.bytes + ' 1 0;background:' + l.color + '" aria-hidden="true">' + lbl + '</div>';
    }).join('');
    var list = DATA.languages.slice(0, 4).map(function (l) { return l.name + ' ' + fmtPct(l.bytes / total); }).join(', ') + ', ' + t('stack.andOthers');
    bar.setAttribute('aria-label', t('stack.barAria', { list: list }));

    $('#lang-rows').innerHTML = DATA.languages.map(function (l) {
      var share = l.bytes / total;
      return '<tr data-lang="' + esc(l.name) + '">' +
        '<td><span class="lang-name"><span class="swatch" style="background:' + l.color + '" aria-hidden="true"></span>' + esc(l.name) + '</span></td>' +
        '<td class="num">' + fmtPct(share) + '</td>' +
        '<td class="num">' + fmtKB(l.bytes) + '</td>' +
        '<td class="num">' + nf(l.primary) + '</td>' +
        '</tr>';
    }).join('');
    $('#stack-total').textContent = t('stack.total', { size: nf(total / 1048576, 1) + ' MB', n: nf(DATA.repos.length) });
  }

  function featuredIndex(r) {
    for (var i = 0; i < DATA.repos.length; i++) { if (DATA.repos[i].name === r.name) { return i; } }
    return 99;
  }
  function filteredRepos() {
    var list = DATA.repos.slice();
    if (state.filterLang !== 'all') {
      list = list.filter(function (r) { return r.lang === state.filterLang; });
    }
    var q = state.query.trim().toLowerCase();
    if (q) {
      list = list.filter(function (r) {
        return (r.name + ' ' + (r.desc || '') + ' ' + r.topics.join(' ') + ' ' + (r.lang || '')).toLowerCase().indexOf(q) !== -1;
      });
    }
    if (state.sort === 'newest') {
      list.sort(function (a, b) { return parseISO(b.created) - parseISO(a.created); });
    } else if (state.sort === 'stars') {
      list.sort(function (a, b) { return b.stars - a.stars || (parseISO(b.created) - parseISO(a.created)); });
    } else {
      list.sort(function (a, b) { return featuredIndex(a) - featuredIndex(b); });
    }
    return list;
  }

  function renderChips() {
    var counts = { all: DATA.repos.length };
    DATA.repos.forEach(function (r) {
      if (r.lang) { counts[r.lang] = (counts[r.lang] || 0) + 1; }
    });
    var langs = DATA.languages.filter(function (l) { return l.primary > 0; }).map(function (l) { return l.name; });
    var items = [['all', t('work.all')]];
    langs.forEach(function (l) { items.push([l, l]); });
    $('#lang-chips').innerHTML = items.map(function (it) {
      return '<button type="button" class="chip" data-filter="' + esc(it[0]) + '" aria-pressed="' + (state.filterLang === it[0]) + '">' +
        esc(it[1]) + '<span class="n" aria-hidden="true">' + nf(counts[it[0]] || 0) + '</span></button>';
    }).join('');
  }

  function repoRow(r, i) {
    var id = repoSlug(r.name);
    var pinned = r.pinned ? '<span class="pin">' + esc(t('work.pinned')) + '</span>' : '';
    var desc = r.desc ? esc(r.desc) : esc(t('work.noDesc'));
    var langHtml = r.lang
      ? '<span class="lang"><span class="lang-dot" style="background:' + r.color + '" aria-hidden="true"></span>' + esc(r.lang) + '</span>'
      : '<span class="lang no-lang"><span class="lang-dot" aria-hidden="true"></span>' + esc(t('work.noLang')) + '</span>';
    var facts = [
      [t('work.created'), fmtDate(r.created)],
      [t('work.pushed'), fmtDate(r.pushed)],
      [t('work.license'), r.license || t('work.none')],
      [t('work.code'), fmtKB(r.bytes)],
      [t('work.language'), r.lang || t('work.noLang')]
    ].map(function (f) {
      return '<div><dt>' + esc(f[0]) + '</dt><dd>' + esc(f[1]) + '</dd></div>';
    }).join('');
    var tags = r.topics.length
      ? '<div class="tags-wrap"><span class="field-label">' + esc(t('work.topics')) + '</span><div class="tags">' +
        r.topics.map(function (x) { return '<span class="tag">' + esc(x) + '</span>'; }).join('') +
        '</div></div>'
      : '';
    var siteLink = r.site
      ? '<a class="link-btn" href="' + esc(r.site) + '" target="_blank" rel="noopener noreferrer">' + ICON.ext + '<span>' + esc(t('work.site')) + '</span></a>'
      : '';

    return '<li class="repo" id="repo-' + id + '" data-name="' + esc(r.name) + '">' +
      '<button type="button" class="repo-head" aria-expanded="false" aria-controls="body-' + id + '">' +
        '<span class="repo-idx" aria-hidden="true">' + String(i + 1).padStart(2, '0') + '</span>' +
        '<span class="repo-main">' +
          '<span class="repo-title">' + esc(r.name) + pinned + '</span>' +
          '<span class="repo-desc' + (r.desc ? '' : ' none') + '">' + desc + '</span>' +
        '</span>' +
        '<span class="repo-meta">' +
          '<span class="meta-line">' + langHtml + '</span>' +
          '<span class="meta-line" aria-label="' + esc(nf(r.stars) + ' ' + t('meta.stars') + ', ' + nf(r.forks) + ' ' + t('meta.forks')) + '">' +
            ICON.star + '<span aria-hidden="true">' + nf(r.stars) + '</span>' +
            '<span class="meta-sep" aria-hidden="true">·</span>' +
            ICON.fork + '<span aria-hidden="true">' + nf(r.forks) + '</span>' +
          '</span>' +
          '<span class="meta-line date" aria-label="' + esc(t('work.pushed') + ' ' + fmtDate(r.pushed)) + '">' + esc(fmtDate(r.pushed)) + '</span>' +
        '</span>' +
        '<span class="chev" aria-hidden="true">' + ICON.plus + '</span>' +
      '</button>' +
      '<div class="repo-body" id="body-' + id + '" role="region" aria-label="' + esc(r.name) + '">' +
        '<div class="repo-body-inner"><div class="repo-detail">' +
          '<dl class="facts">' + facts + '</dl>' +
          tags +
          '<div class="repo-links">' +
            '<a class="link-btn" href="' + esc(r.url) + '" target="_blank" rel="noopener noreferrer">' + ICON.arrow + '<span>' + esc(t('work.open')) + '</span></a>' +
            siteLink +
            '<button type="button" class="link-btn js-copy" data-url="' + esc(r.url) + '">' + ICON.copy + '<span>' + esc(t('work.copy')) + '</span></button>' +
          '</div>' +
          '<p class="repo-url">' + esc(r.url.replace(/^https:\/\//, '')) + '</p>' +
        '</div></div>' +
      '</div>' +
    '</li>';
  }

  function updateOpenStates() {
    $$('#repo-list .repo').forEach(function (li) {
      var open = li.dataset.name === state.openRepo;
      li.classList.toggle('is-open', open);
      var head = $('.repo-head', li);
      if (head) { head.setAttribute('aria-expanded', String(open)); }
      var body = $('.repo-body', li);
      if (body) { body.inert = !open; }
    });
  }

  function renderRepos() {
    var list = filteredRepos();
    var host = $('#repo-list');
    $('#work-count').textContent = t('work.showing', { shown: list.length, total: DATA.repos.length });
    if (!list.length) {
      host.innerHTML = '';
      host.hidden = true;
      $('#work-empty').hidden = false;
    } else {
      $('#work-empty').hidden = true;
      host.hidden = false;
      host.innerHTML = list.map(function (r, i) { return repoRow(r, i); }).join('');
    }
    updateOpenStates();
  }

  function goSection(id) {
    var el = document.getElementById(id);
    if (!el) { return; }
    el.scrollIntoView({ behavior: prefersReduced() ? 'auto' : 'smooth', block: 'start' });
    setActiveNav(id);
  }

  function revealRepo(name) {
    var visible = filteredRepos().some(function (r) { return r.name === name; });
    if (!visible) {
      state.filterLang = 'all';
      state.query = '';
      var inp = $('#repo-search');
      if (inp) { inp.value = ''; }
      renderChips();
      renderRepos();
    }
    state.openRepo = name;
    updateOpenStates();
    var li = document.getElementById('repo-' + repoSlug(name));
    if (!li) { return; }
    li.scrollIntoView({ behavior: prefersReduced() ? 'auto' : 'smooth', block: 'start' });
    var head = $('.repo-head', li);
    if (head) {
      setTimeout(function () {
        try { head.focus({ preventScroll: true }); } catch (e) { head.focus(); }
      }, prefersReduced() ? 0 : 380);
    }
  }

  async function copyText(text) {
    try {
      if (navigator.clipboard && navigator.clipboard.writeText) {
        await navigator.clipboard.writeText(text);
        return true;
      }
    } catch (e) { /* clipboard unavailable in this context */ }
    try {
      var ta = document.createElement('textarea');
      ta.value = text;
      ta.setAttribute('readonly', '');
      ta.style.position = 'fixed';
      ta.style.top = '-1000px';
      ta.style.opacity = '0';
      document.body.appendChild(ta);
      ta.select();
      ta.setSelectionRange(0, ta.value.length);
      var ok = document.execCommand('copy');
      ta.remove();
      return ok;
    } catch (e) { return false; }
  }

  async function handleCopy(btn) {
    var label = btn.querySelector('span');
    var ok = await copyText(btn.dataset.url);
    label.textContent = ok ? t('work.copied') : t('work.copyFail');
    clearTimeout(btn._t);
    btn._t = setTimeout(function () { label.textContent = t('work.copy'); }, 1600);
  }

  async function copyProfileUrl() {
    var ok = await copyText('https://github.com/' + PROFILE.login);
    var st = $('#copy-status');
    st.textContent = ok ? t('footer.copied') : t('footer.copyFail', { login: PROFILE.login });
    clearTimeout(st._t);
    st._t = setTimeout(function () { st.textContent = ''; }, 2400);
  }

  function updateMapInspector(name) {
    var el = $('#map-inspector');
    if (!name) {
      el.textContent = t('map.inspectorDefault');
      return;
    }
    var r = DATA.repos.filter(function (x) { return x.name === name; })[0];
    if (!r) {
      el.textContent = t('map.inspectorDefault');
      return;
    }
    var stars = r.stars === 1 ? t('map.starsOne') : t('map.starsMany', { n: nf(r.stars) });
    var forks = r.forks === 1 ? t('map.forksOne') : t('map.forksMany', { n: nf(r.forks) });
    el.innerHTML = '<b>' + esc(r.name) + '</b> · ' + esc(r.lang || t('work.noLang')) + ' · ' + esc(stars) + ' · ' + esc(forks) + ' · ' + esc(fmtDate(r.created));
  }

  function setMapActive(name) {
    $$('#map-chart .map-node').forEach(function (a) {
      a.classList.toggle('is-active', a.dataset.name === name);
    });
    updateMapInspector(name);
  }

  function renderMap() {
    var host = $('#map-chart');
    var hostW = Math.round(host.clientWidth || 0);
    lastMapW = hostW;
    var W = Math.max(280, hostW || 900);
    var narrow = W < 620;
    var H = narrow ? 252 : 336;
    var m = { t: 30, r: narrow ? 14 : 24, b: narrow ? 56 : 60, l: narrow ? 28 : 42 };
    var x0 = m.l, x1 = W - m.r, y0 = m.t, y1 = H - m.b;
    var dates = DATA.repos.map(function (r) { return parseISO(r.created).getTime(); });
    var minT = Math.min.apply(null, dates);
    var maxT = Math.max.apply(null, dates);
    var padT = (maxT - minT) * 0.07;
    var t0 = minT - padT, t1 = maxT + padT;
    var sx = function (ms) { return x0 + ((ms - t0) / (t1 - t0)) * (x1 - x0); };
    var maxStars = Math.max(18, Math.max.apply(null, DATA.repos.map(function (r) { return r.stars; })));
    var maxBytes = Math.max.apply(null, DATA.repos.map(function (r) { return r.bytes; }).concat([1]));
    var sy = function (s) { return y1 - (Math.sqrt(s) / Math.sqrt(maxStars)) * (y1 - y0); };
    var radius = function (b) { return Math.max(4, 4 + 8 * Math.sqrt(b / maxBytes)); };

    var s = '<svg class="map-svg" viewBox="0 0 ' + W + ' ' + H + '" width="' + W + '" height="' + H + '" role="img" aria-label="' + esc(t('map.figureAria')) + '">';
    s += '<text class="axis-title" x="' + x0 + '" y="12">↑ ' + esc(t('map.starsAxis')) + '</text>';
    s += '<text class="axis-title" x="' + x1 + '" y="' + (H - 10) + '" text-anchor="end">' + esc(t('map.timeAxis')) + ' →</text>';

    var yTicks = [1, 2, 5, 10, maxStars].filter(function (v, i, arr) { return arr.indexOf(v) === i && v <= maxStars; });
    yTicks.forEach(function (v) {
      var y = sy(v);
      s += '<line class="grid" x1="' + x0 + '" x2="' + x1 + '" y1="' + y.toFixed(1) + '" y2="' + y.toFixed(1) + '"/>';
      s += '<text class="tick" x="' + (x0 - 6) + '" y="' + (y + 3).toFixed(1) + '" text-anchor="end">' + nf(v) + '</text>';
    });
    s += '<line class="axis" x1="' + x0 + '" x2="' + x1 + '" y1="' + y1 + '" y2="' + y1 + '"/>';
    s += '<text class="tick" x="' + (x0 - 6) + '" y="' + (y1 + 3) + '" text-anchor="end">0</text>';

    var xTicks = [
      new Date(Date.UTC(2025, 9, 1)),
      new Date(Date.UTC(2026, 0, 1)),
      new Date(Date.UTC(2026, 3, 1)),
      new Date(Date.UTC(2026, 6, 1)),
      new Date(Date.UTC(2026, 9, 1))
    ];
    var myFmt = new Intl.DateTimeFormat(locale(), { month: 'short', year: 'numeric', timeZone: 'UTC' });
    xTicks.forEach(function (d, i) {
      if (narrow && i % 2 !== 1) { return; }
      var x = sx(d.getTime());
      if (x < x0 || x > x1) { return; }
      var anchor = x > x1 - 30 ? 'end' : 'middle';
      s += '<line class="tick" x1="' + x.toFixed(1) + '" x2="' + x.toFixed(1) + '" y1="' + y1 + '" y2="' + (y1 + 4) + '"/>';
      s += '<text class="tick" x="' + x.toFixed(1) + '" y="' + (y1 + 34) + '" text-anchor="' + anchor + '">' + esc(myFmt.format(d)) + '</text>';
    });

    var repos = DATA.repos.slice().sort(function (a, b) { return b.bytes - a.bytes; });
    var nodes = repos.map(function (r) {
      return { r: r, cx: sx(parseISO(r.created).getTime()), cy: sy(r.stars), rr: radius(r.bytes) };
    });
    var ordered = nodes.slice().sort(function (a, b) { return a.cx - b.cx; });
    for (var ni = 1; ni < ordered.length; ni++) {
      var na = ordered[ni - 1], nb = ordered[ni];
      var minGap = na.rr + nb.rr + 4;
      if (Math.abs(na.cy - nb.cy) < na.rr + nb.rr && nb.cx - na.cx < minGap) {
        var push = (minGap - (nb.cx - na.cx)) / 2;
        na.cx = Math.max(x0 + na.rr, na.cx - push);
        nb.cx = Math.min(x1 - nb.rr, nb.cx + push);
      }
    }
    nodes.forEach(function (n) {
      var r = n.r;
      var cx = n.cx;
      var cy = n.cy;
      var rr = n.rr;
      var fill = r.color || 'var(--paper-2)';
      var stars = r.stars === 1 ? t('map.starsOne') : t('map.starsMany', { n: nf(r.stars) });
      var aria = t('map.nodeAria', { name: r.name, stars: stars, lang: r.lang || t('work.noLang'), date: fmtDate(r.created) });
      var lx = cx, ly = cy - rr - 7, anchor = 'middle';
      if (r.labelPos === 'below') { ly = cy + rr + 13; }
      else if (r.labelPos === 'left') { lx = cx - rr - 6; ly = cy + 4; anchor = 'end'; }
      else if (r.labelPos === 'right') { lx = cx + rr + 6; ly = cy + 4; anchor = 'start'; }
      s += '<a class="map-node" href="#repo-' + repoSlug(r.name) + '" data-name="' + esc(r.name) + '" aria-label="' + esc(aria) + '">' +
        '<circle cx="' + cx.toFixed(1) + '" cy="' + cy.toFixed(1) + '" r="' + rr.toFixed(1) + '" fill="' + fill + '" aria-hidden="true"/>' +
        '<text class="label" x="' + lx.toFixed(1) + '" y="' + ly.toFixed(1) + '" text-anchor="' + anchor + '" aria-hidden="true">' + esc(r.mapLabel) + '</text>' +
        '</a>';
    });
    s += '</svg>';
    host.innerHTML = s;

    var legendLangs = DATA.languages.filter(function (l) { return l.primary > 0; });
    $('#map-legend').innerHTML = legendLangs.map(function (l) {
      return '<li><span class="swatch" style="background:' + l.color + '" aria-hidden="true"></span>' + esc(l.name) + '</li>';
    }).join('') + '<li><span class="swatch swatch-none" aria-hidden="true"></span>' + esc(t('work.noLang')) + '</li>';
    updateMapInspector(null);
  }

  function tickClock() {
    var el = $('#clock');
    if (el) { el.textContent = new Date().toLocaleTimeString('en-GB', { timeZone: 'UTC', hour12: false }) + ' UTC'; }
  }

  function setActiveNav(id) {
    $$('.topnav a').forEach(function (a) {
      if (a.dataset.nav === id) { a.setAttribute('aria-current', 'location'); }
      else { a.removeAttribute('aria-current'); }
    });
  }

  function bindStackHover() {
    var bar = $('#stack-bar');
    var tbody = $('#lang-rows');
    var clear = function () {
      $$('.seg', bar).forEach(function (s) { s.classList.remove('dim', 'hot'); });
      $$('tr', tbody).forEach(function (tr) { tr.classList.remove('dim'); });
    };
    var apply = function (lang) {
      $$('.seg', bar).forEach(function (s) {
        s.classList.toggle('dim', s.dataset.lang !== lang);
        s.classList.toggle('hot', s.dataset.lang === lang);
      });
      $$('tr', tbody).forEach(function (tr) { tr.classList.toggle('dim', tr.dataset.lang !== lang); });
    };
    [bar, tbody].forEach(function (el) {
      el.addEventListener('pointerover', function (e) {
        var tEl = e.target.closest('[data-lang]');
        if (tEl) { apply(tEl.dataset.lang); }
      });
      el.addEventListener('pointerleave', clear);
    });
  }

  function bindMap() {
    var host = $('#map-chart');
    host.addEventListener('pointerover', function (e) {
      var a = e.target.closest('.map-node');
      if (a) { setMapActive(a.dataset.name); }
    });
    host.addEventListener('pointerout', function (e) {
      var a = e.target.closest('.map-node');
      if (a && !a.contains(e.relatedTarget)) { setMapActive(null); }
    });
    host.addEventListener('focusin', function (e) {
      var a = e.target.closest('.map-node');
      if (a) { setMapActive(a.dataset.name); }
    });
    host.addEventListener('focusout', function (e) {
      var a = e.target.closest('.map-node');
      if (a) { setMapActive(null); }
    });
    host.addEventListener('click', function (e) {
      var a = e.target.closest('.map-node');
      if (!a) { return; }
      e.preventDefault();
      setMapActive(null);
      revealRepo(a.dataset.name);
    });
  }

  var palette = $('#palette');
  var palInput = $('#palette-input');
  var palList = $('#palette-list');
  var palItems = [];
  var palActive = 0;
  var palQuery = '';

  function openExternal(url) {
    var a = document.createElement('a');
    a.href = url;
    a.target = '_blank';
    a.rel = 'noopener noreferrer';
    document.body.appendChild(a);
    a.click();
    a.remove();
  }

  function paletteData() {
    var items = [];
    [['signal', 'nav.signal', '01'], ['stack', 'nav.stack', '02'], ['work', 'nav.work', '03'], ['map', 'nav.map', '04']].forEach(function (s) {
      items.push({ group: 'sections', label: t(s[1]), hint: s[2], run: function () { closePalette(); goSection(s[0]); } });
    });
    DATA.repos.forEach(function (r) {
      items.push({ group: 'repos', label: r.name, hint: r.lang || t('work.noLang'), run: function () { closePalette(); revealRepo(r.name); } });
    });
    items.push({ group: 'actions', label: t('palette.openProfile'), hint: '', run: function () { closePalette(); openExternal('https://github.com/' + PROFILE.login); } });
    items.push({ group: 'actions', label: t('palette.copyUrl'), hint: '', run: function () { closePalette(); copyProfileUrl(); } });
    items.push({ group: 'actions', label: t('palette.toOther'), hint: state.lang === 'tr' ? 'EN' : 'TR', run: function () { closePalette(); setLang(state.lang === 'tr' ? 'en' : 'tr'); } });
    return items;
  }

  function updatePalActive(scroll) {
    $$('.palette-opt', palList).forEach(function (el) {
      el.setAttribute('aria-selected', String(Number(el.dataset.idx) === palActive));
    });
    if (palItems.length) {
      palInput.setAttribute('aria-activedescendant', 'pal-' + palActive);
      var el = document.getElementById('pal-' + palActive);
      if (el && scroll) { el.scrollIntoView({ block: 'nearest' }); }
    }
  }

  function renderPalette() {
    var groups = {
      sections: t('palette.groupSections'),
      repos: t('palette.groupRepos'),
      actions: t('palette.groupActions')
    };
    var q = palQuery.trim().toLowerCase();
    palItems = paletteData().filter(function (it) {
      return !q || it.label.toLowerCase().indexOf(q) !== -1 || (it.hint || '').toLowerCase().indexOf(q) !== -1;
    });
    if (!palItems.length) {
      palList.innerHTML = '<li class="palette-empty">' + esc(t('palette.empty', { q: palQuery.trim() })) + '</li>';
      palInput.setAttribute('aria-activedescendant', '');
      return;
    }
    if (palActive >= palItems.length) { palActive = palItems.length - 1; }
    if (palActive < 0) { palActive = 0; }
    var html = '';
    var last = '';
    palItems.forEach(function (it, idx) {
      if (it.group !== last) {
        last = it.group;
        html += '<li class="palette-group" role="presentation">' + esc(groups[it.group]) + '</li>';
      }
      html += '<li class="palette-opt" role="option" id="pal-' + idx + '" data-idx="' + idx + '" aria-selected="' + (idx === palActive) + '">' +
        '<span>' + esc(it.label) + '</span><span class="hint">' + esc(it.hint || '') + '</span></li>';
    });
    palList.innerHTML = html;
    updatePalActive(false);
  }

  function openPalette() {
    palQuery = '';
    palActive = 0;
    palInput.value = '';
    renderPalette();
    try { palette.showModal(); } catch (e) { palette.setAttribute('open', ''); }
    palInput.focus();
  }

  function closePalette() {
    try { palette.close(); } catch (e) { palette.removeAttribute('open'); }
  }

  function setLang(l) {
    if (l !== 'tr' && l !== 'en') { return; }
    if (l === state.lang) { return; }
    state.lang = l;
    applyStatic();
    renderSignal();
    renderStack();
    renderChips();
    renderRepos();
    renderMap();
    if (palette.hasAttribute('open')) { renderPalette(); }
  }

  function isTyping(el) {
    if (!el) { return false; }
    var tag = el.tagName;
    return tag === 'INPUT' || tag === 'TEXTAREA' || tag === 'SELECT' || el.isContentEditable;
  }

  function init() {
    applyStatic();

    $$('.lang-switch [data-lang]').forEach(function (b) {
      b.addEventListener('click', function () { setLang(b.dataset.lang); });
    });

    $$('.topnav a').forEach(function (a) {
      a.addEventListener('click', function () { setActiveNav(a.dataset.nav); });
    });

    $('#year-tabs').addEventListener('click', function (e) {
      var b = e.target.closest('.year-tab');
      if (!b) { return; }
      var y = Number(b.dataset.year);
      if (y === state.year) { return; }
      state.year = y;
      state.day = null;
      hoverIso = null;
      renderSignal();
    });

    var log = $('#signal-log');
    log.addEventListener('click', function (e) {
      var b = e.target.closest('.log-row');
      if (!b) { return; }
      state.day = state.day === b.dataset.iso ? null : b.dataset.iso;
      syncLogPressed();
      applyChartCursor();
      updateReadout();
    });
    log.addEventListener('focusin', function (e) {
      var b = e.target.closest('.log-row');
      if (b) { hoverIso = b.dataset.iso; applyChartCursor(); updateReadout(); }
    });
    log.addEventListener('focusout', function (e) {
      var b = e.target.closest('.log-row');
      if (b) { hoverIso = null; applyChartCursor(); updateReadout(); }
    });

    $('#repo-search').addEventListener('input', function (e) {
      state.query = e.target.value;
      renderRepos();
    });
    $('#repo-sort').addEventListener('change', function (e) {
      state.sort = e.target.value;
      renderRepos();
    });
    $('#lang-chips').addEventListener('click', function (e) {
      var b = e.target.closest('.chip');
      if (!b) { return; }
      state.filterLang = b.dataset.filter;
      renderChips();
      renderRepos();
    });
    $('#repo-list').addEventListener('click', function (e) {
      var head = e.target.closest('.repo-head');
      if (!head) { return; }
      var li = head.closest('.repo');
      state.openRepo = state.openRepo === li.dataset.name ? null : li.dataset.name;
      updateOpenStates();
    });
    $('#work-empty').addEventListener('click', function (e) {
      if (!e.target.closest('#clear-filters')) { return; }
      state.filterLang = 'all';
      state.query = '';
      $('#repo-search').value = '';
      renderChips();
      renderRepos();
      $('#repo-search').focus();
    });
    document.addEventListener('click', function (e) {
      var b = e.target.closest('.js-copy');
      if (b) { handleCopy(b); }
    });
    $('#copy-profile').addEventListener('click', copyProfileUrl);

    $('#cmd-trigger').addEventListener('click', openPalette);
    $('#palette-close').addEventListener('click', closePalette);
    palette.addEventListener('click', function (e) { if (e.target === palette) { closePalette(); } });
    palette.addEventListener('close', function () {
      var trig = $('#cmd-trigger');
      if (trig) { trig.focus({ preventScroll: true }); }
    });
    palInput.addEventListener('input', function () {
      palQuery = palInput.value;
      palActive = 0;
      renderPalette();
    });
    palInput.addEventListener('keydown', function (e) {
      if (e.key === 'ArrowDown') {
        e.preventDefault();
        if (!palItems.length) { return; }
        palActive = (palActive + 1) % palItems.length;
        updatePalActive(true);
      } else if (e.key === 'ArrowUp') {
        e.preventDefault();
        if (!palItems.length) { return; }
        palActive = (palActive - 1 + palItems.length) % palItems.length;
        updatePalActive(true);
      } else if (e.key === 'Enter') {
        e.preventDefault();
        var it = palItems[palActive];
        if (it) { it.run(); }
      }
    });
    palList.addEventListener('click', function (e) {
      var li = e.target.closest('.palette-opt');
      if (!li) { return; }
      var it = palItems[Number(li.dataset.idx)];
      if (it) { it.run(); }
    });

    document.addEventListener('keydown', function (e) {
      if ((e.metaKey || e.ctrlKey) && !e.altKey && e.key.toLowerCase() === 'k') {
        e.preventDefault();
        if (palette.hasAttribute('open')) { closePalette(); } else { openPalette(); }
        return;
      }
      if (e.key === '/' && !palette.hasAttribute('open') && !isTyping(e.target)) {
        e.preventDefault();
        goSection('work');
        var inp = $('#repo-search');
        if (inp) {
          setTimeout(function () { try { inp.focus({ preventScroll: true }); } catch (er) { inp.focus(); } }, prefersReduced() ? 0 : 320);
        }
      }
    });

    bindStackHover();
    bindMap();

    renderSignal();
    renderStack();
    renderChips();
    renderRepos();
    renderMap();

    if ('IntersectionObserver' in window) {
      var spy = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
          if (entry.isIntersecting) { setActiveNav(entry.target.id); }
        });
      }, { rootMargin: '-35% 0px -60% 0px', threshold: 0 });
      ['signal', 'stack', 'work', 'map'].forEach(function (id) {
        var el = document.getElementById(id);
        if (el) { spy.observe(el); }
      });
    }

    if ('ResizeObserver' in window) {
      var ro = new ResizeObserver(function (entries) {
        entries.forEach(function (entry) {
          var w = Math.round(entry.contentRect.width);
          if (entry.target.id === 'signal-chart') {
            if (w > 0 && w !== lastChartW) { drawSignalChart(); }
          } else if (entry.target.id === 'map-chart') {
            if (w > 0 && w !== lastMapW) { renderMap(); }
          }
        });
      });
      ro.observe($('#signal-chart'));
      ro.observe($('#map-chart'));
    } else {
      window.addEventListener('resize', function () {
        drawSignalChart();
        renderMap();
      });
    }

    tickClock();
    setInterval(tickClock, 1000);
  }

  init();
})();
</script>
</body>
</html>
