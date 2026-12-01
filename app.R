# ==============================================================================
# WOMEN SAFETY IN TOURISM - SPATIAL RISK ANALYTICS (v14) - SINGLE-FILE EDITION
# Simpan sebagai app.R lalu klik "Run App" (atau shiny::runApp()).
# Paket: shiny, jsonlite. Butuh R >= 4.0 (raw string). Browser perlu internet.
# ==============================================================================

ASSET_CSS <- r"-----(:root{
  --forest-900:#081c15; --forest-800:#1b4332; --forest-700:#2d6a4f; --forest-600:#40916c;
  --sage-500:#52b788; --sage-400:#74c69d; --sage-200:#b7e4c7; --sage-100:#d8f3dc; --sage-50:#eef7f1;
  --gold:#d49a43; --gold-soft:#faedcd; --risk-low:#10b981; --risk-med:#f59e0b; --risk-high:#ef4444;
  --bg:#f3f7f5; --card:#ffffff; --ink:#0f2419; --ink-2:#3d5a4c; --line:#dce8e1; --radius:16px;
  --shadow:0 2px 6px rgba(8,28,21,.04),0 10px 28px rgba(8,28,21,.07);
}
*{box-sizing:border-box}
html,body{margin:0;background:var(--bg);color:var(--ink);font-family:'Plus Jakarta Sans','Noto Sans Arabic','Noto Sans JP','Noto Sans KR',system-ui,sans-serif;font-size:14px;line-height:1.5}
body.lang-ar{direction:rtl}
.app{display:grid;grid-template-columns:295px 1fr;min-height:100vh}
.side{background:linear-gradient(180deg,var(--forest-900),var(--forest-800));color:#e8f5ec;padding:20px 16px;position:sticky;top:0;height:100vh;overflow-y:auto}
.brand{display:flex;gap:12px;align-items:center;margin-bottom:18px}
.brand-mark{width:42px;height:42px;border-radius:12px;background:var(--forest-700);display:grid;place-items:center;flex:none}
.brand-name{font-weight:800;letter-spacing:.3px;color:#fff;font-size:13.5px;line-height:1.2}
.brand-sub{font-size:11px;color:var(--sage-200);margin-top:2px}
.lang-box{margin-bottom:16px}
.lang-box label,.filters label{font-size:11px;text-transform:uppercase;letter-spacing:.7px;color:var(--sage-200);font-weight:700;margin-bottom:4px;display:block}
.lang-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:6px}
.lang-btn{background:rgba(255,255,255,.06);border:1px solid rgba(255,255,255,.14);color:#e8f5ec;border-radius:10px;padding:7px 4px;font:inherit;font-size:12px;font-weight:600;cursor:pointer;transition:.15s}
.lang-btn:hover{background:rgba(255,255,255,.14)}
.lang-btn.on{background:var(--sage-400);color:var(--forest-900);border-color:var(--sage-400)}
.menu{display:flex;flex-direction:column;gap:3px;margin:6px 0 18px}
.menu button{display:flex;align-items:center;gap:10px;background:none;border:0;color:#cfe8d7;text-align:start;font:inherit;font-weight:600;font-size:13px;padding:9px 12px;border-radius:11px;cursor:pointer;transition:.15s}
.menu button:hover{background:rgba(255,255,255,.08);color:#fff}
.menu button.on{background:var(--sage-100);color:var(--forest-800)}
.menu svg{width:18px;height:18px;flex:none}
.filters{border-top:1px solid rgba(255,255,255,.12);padding-top:14px}
.filters h4{margin:0 0 10px;font-size:12px;color:#fff;letter-spacing:.5px}
.filters .form-group{margin-bottom:10px}
.filters select{width:100%;background:rgba(255,255,255,.08);color:#fff;border:1px solid rgba(255,255,255,.18);border-radius:10px;padding:8px 10px;font:inherit;font-size:13px}
.filters select option{color:#0f2419}
.filters .radio label,.filters .shiny-options-group label{text-transform:none;letter-spacing:0;font-size:13px;color:#e8f5ec;font-weight:500}
.filters .radio{margin:3px 0}
#btn_reset{width:100%;background:transparent;border:1px solid var(--sage-400);color:var(--sage-100);border-radius:10px;padding:8px;font:inherit;font-weight:700;cursor:pointer;margin-top:4px}
#btn_reset:hover{background:var(--sage-400);color:var(--forest-900)}
.main{padding:22px 28px 40px;min-width:0}
.hero{background:linear-gradient(120deg,var(--forest-900) 0%,var(--forest-800) 55%,var(--forest-700) 100%);color:#fff;border-radius:20px;padding:24px 28px;margin-bottom:18px;position:relative;overflow:hidden}
.hero:after{content:"";position:absolute;inset-inline-end:-60px;top:-60px;width:260px;height:260px;border-radius:50%;background:radial-gradient(circle,rgba(116,198,157,.35),transparent 70%)}
.hero h1{margin:0;font-size:24px;font-weight:800;letter-spacing:.4px}
.hero .sub{color:var(--sage-200);font-weight:600;margin:2px 0 8px}
.hero p{margin:0;max-width:850px;color:#d7ecdf;font-size:13.5px}
.hero.gold{background:linear-gradient(120deg,var(--forest-900),var(--forest-800) 58%,var(--forest-700))}
.tab{display:none}.tab.on{display:block;animation:fade .25s}
@keyframes fade{from{opacity:0;transform:translateY(4px)}to{opacity:1}}
.grid{display:grid;gap:16px;margin-bottom:16px;min-width:0}.grid>*{min-width:0}
.g2{grid-template-columns:repeat(2,minmax(0,1fr))}
@media(max-width:900px){.g2{grid-template-columns:minmax(0,1fr)}}
#ch-2d .js-plotly-plot,#ch-2d .plot-container,#ch-2d .svg-container{width:100%!important;max-width:100%}
.g4{grid-template-columns:repeat(4,minmax(0,1fr))}
.g2{grid-template-columns:repeat(2,minmax(0,1fr))}
.g32{grid-template-columns:minmax(0,1.65fr) minmax(0,1fr)}
.g23{grid-template-columns:minmax(0,1fr) minmax(0,1.5fr)}
.g3{grid-template-columns:repeat(3,minmax(0,1fr))}
.g5{grid-template-columns:repeat(5,minmax(0,1fr))}
@media(max-width:1100px){.g4,.g5{grid-template-columns:repeat(2,1fr)}.g32,.g23,.g2,.g3{grid-template-columns:1fr}}
/* Mobile sidebar: collapsible drawer */
.mobile-nav-toggle{display:none}
.mobile-nav-backdrop{display:none}
@media(max-width:860px){
 .app{grid-template-columns:1fr}.main{padding:14px;min-width:0}
 .side{position:fixed;z-index:1200;top:0;bottom:0;left:0;width:min(86vw,340px);height:100dvh;overflow-y:auto;transform:translateX(-110%);transition:transform .25s ease;box-shadow:0 12px 35px rgba(0,0,0,.3)}
 body.nav-open .side{transform:translateX(0)}
 body.nav-open .mobile-nav-backdrop{display:block;position:fixed;inset:0;background:rgba(0,0,0,.48);z-index:1190}
 .mobile-nav-toggle{display:flex;align-items:center;gap:10px;width:100%;margin:0 0 12px;background:linear-gradient(135deg,var(--forest-900),var(--forest-700));color:#fff;border:0;border-radius:13px;padding:12px 15px;font:inherit;font-weight:800;box-shadow:var(--shadow);cursor:pointer}
 .mobile-nav-toggle svg{width:20px;height:20px}
}
.card{background:var(--card);border:1px solid var(--line);border-radius:var(--radius);box-shadow:var(--shadow);padding:18px}
.card h3{margin:0 0 6px;font-size:14.5px;font-weight:800;color:var(--forest-800)}
.card .hint{color:var(--ink-2);font-size:12px;margin:0 0 8px}
.kpi{position:relative;overflow:hidden}
.kpi .lab{font-size:11px;text-transform:uppercase;letter-spacing:.7px;color:var(--ink-2);font-weight:700}
.kpi .val{font-size:27px;font-weight:800;color:var(--forest-800);line-height:1.15;margin:4px 0}
.kpi .sub{font-size:12px;color:var(--ink-2)}
.kpi:before{content:"";position:absolute;inset-inline-start:0;top:0;bottom:0;width:5px;background:var(--sage-500)}
.kpi.gold:before{background:var(--sage-500)}.kpi.risk:before{background:var(--risk-high)}.kpi.pine:before{background:var(--forest-700)}
.chart{width:100%;height:320px}.chart.tall{height:430px}.chart.s{height:260px}

/* Modern Google-Maps-like Map Container & Controls */
.map-wrap{position:relative;width:100%;height:580px;border-radius:16px;overflow:hidden;border:1px solid #cbd5e1;box-shadow:0 4px 20px rgba(0,0,0,.08)}
#map{width:100%;height:100%;background:#e5e9ec;z-index:1}
.map-hud-top{position:absolute;top:12px;left:12px;right:12px;z-index:1000;display:flex;justify-content:space-between;align-items:flex-start;gap:10px;pointer-events:none;flex-wrap:wrap}
.map-pill-bar{pointer-events:auto;background:rgba(255,255,255,.95);backdrop-filter:blur(10px);padding:6px 10px;border-radius:999px;box-shadow:0 2px 12px rgba(0,0,0,.14);display:flex;gap:6px;flex-wrap:wrap;align-items:center;border:1px solid rgba(0,0,0,.06)}
.map-style-bar{pointer-events:auto;background:rgba(255,255,255,.95);backdrop-filter:blur(10px);padding:4px;border-radius:12px;box-shadow:0 2px 12px rgba(0,0,0,.14);display:flex;gap:4px;border:1px solid rgba(0,0,0,.06)}
.style-btn{border:0;background:transparent;color:#334155;font:inherit;font-size:11.5px;font-weight:700;padding:6px 10px;border-radius:8px;cursor:pointer;transition:.15s}
.style-btn:hover{background:#f1f5f9}
.style-btn.on{background:var(--forest-800);color:#fff}
.gm-pin{display:flex;align-items:center;justify-content:center;border-radius:50% 50% 50% 0;transform:rotate(-45deg);border:2.5px solid #fff;box-shadow:0 3px 8px rgba(0,0,0,.35);transition:transform .15s}
.gm-pin span{transform:rotate(45deg);color:#fff;font-weight:800;font-size:10px;line-height:1}
.gm-pin:hover{transform:rotate(-45deg) scale(1.18)}
.leaflet-control-zoom{border:0!important;box-shadow:0 2px 10px rgba(0,0,0,.15)!important;border-radius:12px!important;overflow:hidden}
.leaflet-control-zoom a{width:34px!important;height:34px!important;line-height:34px!important;color:#1e293b!important;font-weight:700!important}
.leaflet-popup-content-wrapper{background:#ffffff!important;color:#183326!important;border-radius:14px!important;box-shadow:0 10px 25px rgba(0,0,0,.22)!important;padding:2px!important}
.leaflet-popup-tip{background:#ffffff!important}
.leaflet-popup-content{font-family:inherit;font-size:12.5px;line-height:1.55;min-width:240px;margin:12px 14px!important;color:#24382e!important}
.leaflet-popup-content h4{margin:0 0 7px;font-size:15px;color:#102d20!important;font-weight:800}
.leaflet-popup-content p{color:#263b30!important;font-weight:500}
.leaflet-popup-content p b{color:#102d20!important;font-weight:800}
.leaflet-popup-content p[style*="color"]{color:#263b30!important}
.leaflet-popup-content .badge{color:#173b2a!important;font-weight:800}
.leaflet-popup-content .badge.risk{color:#8f1d1d!important}
.leaflet-popup-content .badge.med,.leaflet-popup-content .badge.gold{color:#754500!important}
.leaflet-popup-content .badge.grey{color:#263b30!important}
.leaflet-popup-content a{color:#075e42!important;text-decoration:underline;font-weight:700}

.maplegend{display:flex;gap:14px;flex-wrap:wrap;margin:10px 2px 0;font-size:12px;color:var(--ink-2);align-items:center}
.dot{display:inline-block;width:11px;height:11px;border-radius:50%;margin-inline-end:5px;vertical-align:-1px;border:2px solid #fff;box-shadow:0 0 0 1px rgba(0,0,0,.18)}
.note{font-size:12px;color:var(--ink-2);background:var(--sage-50);border:1px solid var(--line);border-radius:12px;padding:10px 12px;margin-top:10px}
.note.warn{background:#fff8e8;border-color:#f0d9a4;color:#6b4a0f}
.prio{display:flex;flex-direction:column;gap:8px;max-height:580px;overflow:auto}
.prio-item{display:grid;grid-template-columns:34px 1fr;gap:10px;padding:10px;border:1px solid var(--line);border-radius:12px;cursor:pointer;transition:.15s;background:#fff}
.prio-item:hover{border-color:var(--sage-500);background:var(--sage-50)}
.prio-rank{width:34px;height:34px;border-radius:10px;display:grid;place-items:center;font-weight:800;color:#fff;font-size:12px}
.prio-name{font-weight:700;font-size:13px}
.prio-text{font-size:12px;color:var(--ink-2)}
.badge{display:inline-block;font-size:11px;font-weight:700;border-radius:999px;padding:2px 9px;background:var(--sage-100);color:var(--forest-800);margin-inline-end:4px}
.badge.gold{background:var(--gold-soft);color:#8a5a0c}.badge.risk{background:#fee2e2;color:#b91c1c}.badge.med{background:#fef3c7;color:#b45309}.badge.grey{background:#eceff0;color:#4a5a52}
label.fl{display:block;font-size:12px;font-weight:700;color:var(--ink-2);margin:10px 0 3px}
.card input[type=text],.card input[type=search],.card select{width:100%;padding:9px 11px;border:1px solid var(--line);border-radius:10px;font:inherit;background:#fff;color:var(--ink)}
.card .irs--shiny .irs-bar{background:var(--forest-700);border-color:var(--forest-700)}
.card .irs--shiny .irs-handle{background:var(--forest-700);border-color:#fff}
.card .irs--shiny .irs-from,.card .irs--shiny .irs-to,.card .irs--shiny .irs-single{background:var(--forest-700)}
.result{background:linear-gradient(135deg,var(--forest-800),var(--forest-700));color:#fff;border-radius:14px;padding:14px;text-align:center}
.result .n{font-size:24px;font-weight:800;color:#fff}
.result .l{font-size:11.5px;opacity:.9}
.stats{display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin-top:12px}
table.t{width:100%;border-collapse:collapse;font-size:12.5px}
table.t th{background:var(--sage-50);color:var(--forest-800);text-align:start;padding:9px 10px;border-bottom:2px solid var(--sage-200);position:sticky;top:0;z-index:2}
table.t td{padding:9px 10px;border-bottom:1px solid var(--line);vertical-align:top}
table.t tr:hover td{background:#fafdfb}
.scroll{max-height:520px;overflow:auto;border:1px solid var(--line);border-radius:12px}
.rcard{border:1px solid var(--line);border-radius:14px;padding:14px;margin-bottom:12px;background:#fff}
.rcard h4{margin:0 0 4px;font-size:14px;color:var(--forest-800)}
.rcard .by{font-size:12px;color:var(--ink-2);margin-bottom:8px}
.rcard .find{background:var(--sage-50);border-inline-start:4px solid var(--sage-500);padding:9px 11px;border-radius:8px;font-size:12.5px;margin:8px 0}
.rcard .biz{background:#fffaf0;border:1px solid #f0dfba;padding:8px 11px;border-radius:8px;font-size:12.5px;color:#7a5517}
.btn{background:var(--sage-50);border:1px solid var(--sage-200);color:var(--forest-800);font:inherit;font-size:12px;font-weight:700;padding:7px 13px;border-radius:9px;cursor:pointer}
.btn:hover{background:var(--forest-700);color:#fff}
.dl{display:inline-block;margin:0 8px 10px 0;background:var(--forest-700);color:#fff!important;padding:8px 14px;border-radius:10px;font-weight:700;text-decoration:none;font-size:12.5px}
.tabs-in{display:flex;gap:6px;margin-bottom:12px;flex-wrap:wrap}
.tabs-in button{border:1px solid var(--line);background:#fff;color:var(--ink-2);padding:7px 14px;border-radius:999px;font:inherit;font-weight:700;font-size:12.5px;cursor:pointer}
.tabs-in button.on{background:var(--forest-700);color:#fff;border-color:var(--forest-700)}
.pane{display:none}.pane.on{display:block}
.dlg-bg{position:fixed;inset:0;background:rgba(8,28,21,.55);display:none;place-items:center;z-index:9999;padding:20px}
.dlg-bg.on{display:grid}
.dlg{background:#fff;border-radius:18px;max-width:820px;width:100%;max-height:88vh;overflow:auto;padding:24px 26px}
.dlg h2{margin:0 0 6px;font-size:18px;color:var(--forest-800)}
.dlg h5{margin:14px 0 4px;font-size:12px;text-transform:uppercase;letter-spacing:.6px;color:var(--forest-700)}
.dlg p{margin:0;font-size:13px}
.cite{background:var(--sage-50);border-radius:10px;padding:10px 12px;font-size:12.5px}
.checks label{display:flex;gap:10px;align-items:flex-start;padding:9px 10px;border:1px solid var(--line);border-radius:11px;margin-bottom:7px;cursor:pointer;background:#fff;font-size:13px}
.checks label:hover{background:var(--sage-50)}
.checks input{margin-top:3px;accent-color:#2d6a4f}
.checks small{display:block;color:var(--ink-2)}
.footer{margin-top:24px;color:var(--ink-2);font-size:12px;text-align:center}
ul.plain{margin:6px 0 0;padding-inline-start:18px}ul.plain li{margin-bottom:6px;font-size:13px}
.pulse{animation:pulse 2s infinite}
@keyframes pulse{0%{opacity:.95}50%{opacity:.55}100%{opacity:.95}}
.theme-toggle{width:100%;margin:0 0 14px;padding:8px 10px;border:1px solid rgba(255,255,255,.25);border-radius:10px;background:rgba(255,255,255,.08);color:#fff;font:inherit;font-size:12px;font-weight:700;cursor:pointer}
body.theme-dark{--bg:#101a16;--card:#182720;--ink:#e6f0e9;--ink-2:#b2c7ba;--line:#30463a;--sage-50:#20372b;--sage-100:#294536;--sage-200:#416650;--forest-800:#b7e4c7;--forest-700:#74c69d;--shadow:0 2px 8px rgba(0,0,0,.25)}
body.theme-dark .card,body.theme-dark .rcard,body.theme-dark .prio-item,body.theme-dark .tabs-in button,body.theme-dark .chip,body.theme-dark .card input,body.theme-dark .card select{background:#182720;color:#e6f0e9;border-color:#30463a}
body.theme-dark .hero{filter:brightness(.9)}
body.theme-dark table.t th{background:#20372b;color:#d8f3dc}
body.theme-dark table.t tr:hover td{background:#20372b}
body.theme-dark .desc-box{background:#182720}
body.theme-dark .note{background:#20372b;color:#d8e8dc}
body.theme-dark .dlg{background:#182720;color:#e6f0e9}
body.theme-dark .dlg h2,body.theme-dark .dlg h5,body.theme-dark .rcard h4{color:#b7e4c7}
body.theme-dark .rcard .find{background:#20372b}
body.theme-dark .maplegend{color:#b2c7ba}

.chips{display:flex;gap:6px;flex-wrap:wrap;margin-bottom:10px}
.chip{border:1px solid var(--line);background:#fff;color:var(--ink-2);padding:5px 11px;border-radius:999px;font:inherit;font-size:11.5px;font-weight:700;cursor:pointer;opacity:.75;transition:.15s}
.chip.on{opacity:1;background:var(--sage-100);color:var(--forest-800);border-color:var(--sage-400)}
.chip.scope{opacity:1}.chip.scope:hover{background:var(--sage-100)}
.desc-box{background:linear-gradient(180deg,#ffffff,#f8fbf9);border:1px solid var(--sage-200);border-radius:14px;padding:16px 18px;margin-top:16px}
.desc-grid{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:10px;margin:10px 0 12px}
@media(max-width:900px){.desc-grid{grid-template-columns:repeat(2,1fr)}}
.desc-stat{background:var(--sage-50);border-radius:10px;padding:10px 12px;border:1px solid var(--line)}
.desc-stat .dlb{font-size:11px;color:var(--ink-2);font-weight:700;text-transform:uppercase}
.desc-stat .dvl{font-size:17px;font-weight:800;color:var(--forest-800);margin-top:2px}

/* Dark mode: forest-green counterpart of the white light theme */
body.theme-dark{
  --bg:#071b14;--card:#10291f;--ink:#e8f5ec;--ink-2:#b8d2c2;--line:#294b3a;
  --sage-50:#173729;--sage-100:#204735;--sage-200:#37664d;
  --forest-900:#06170f;--forest-800:#c9ead5;--forest-700:#8bd3a7;--forest-600:#62bd86;
  --shadow:0 8px 28px rgba(0,0,0,.30)
}
body.theme-dark .side{background:linear-gradient(180deg,#04140d,#0b2b1d)}
body.theme-dark .card,body.theme-dark .rcard,body.theme-dark .prio-item,
body.theme-dark .tabs-in button,body.theme-dark .chip,body.theme-dark .card input,
body.theme-dark .card select,body.theme-dark .card textarea{
 background:#10291f!important;color:#e8f5ec!important;border-color:#294b3a!important
}
body.theme-dark .card{box-shadow:0 8px 24px rgba(0,0,0,.2)}
body.theme-dark .hero{filter:none;background:linear-gradient(125deg,#06170f,#12452e 62%,#1c6542)!important;border:1px solid #2d6949}
body.theme-dark .theme-toggle{background:linear-gradient(135deg,#17452f,#0b2b1d);border-color:#397653;color:#e8f5ec}
body.theme-dark table.t th{background:#1b4933;color:#e1f4e7}
body.theme-dark table.t td{border-color:#294b3a}
body.theme-dark table.t tr:hover td{background:#173729}
body.theme-dark .desc-box,body.theme-dark .dlg{background:#10291f;color:#e8f5ec;border-color:#294b3a}
body.theme-dark .note{background:#173729;color:#d5eadc;border-color:#315c43}
body.theme-dark .rcard .find{background:#173729}
body.theme-dark .maplegend{color:#b8d2c2}
/* Map popup is intentionally kept light in both themes; use dark, high-contrast ink. */
body.theme-dark .leaflet-popup-content-wrapper,body.theme-dark .leaflet-popup-tip{background:#ffffff!important}
body.theme-dark .leaflet-popup-content,body.theme-dark .leaflet-popup-content p{color:#24382e!important}
body.theme-dark .leaflet-popup-content h4,body.theme-dark .leaflet-popup-content p b{color:#102d20!important}
body.theme-dark .leaflet-popup-content p[style*="color"]{color:#263b30!important}
body.theme-dark .leaflet-popup-content .badge{color:#173b2a!important}
body.theme-dark .leaflet-popup-content .badge.risk{color:#8f1d1d!important}
body.theme-dark .leaflet-popup-content .badge.med,body.theme-dark .leaflet-popup-content .badge.gold{color:#754500!important}
body.theme-dark .leaflet-popup-content .badge.grey{color:#263b30!important}
body.theme-dark .prio-item:hover{background:#1b4933!important;border-color:#62bd86!important}
body.theme-dark .badge{background:#244d38;color:#e1f4e7}
body.theme-dark .tabs-in button.active,body.theme-dark .chip.active{background:#2d6a4f;color:#fff}
body.theme-dark .card h3,body.theme-dark .card h4{color:#e8f5ec}
body.theme-dark .card,body.theme-dark .card p,body.theme-dark .card label,body.theme-dark .card summary,body.theme-dark .card li,body.theme-dark .card .hint,body.theme-dark .card .lab,body.theme-dark .card .sub{color:#e8f5ec}
body.theme-dark .result{background:linear-gradient(135deg,#123b29,#1d6544);color:#fff;border:1px solid #397653}
body.theme-dark .result .n,body.theme-dark .result .l{color:#fff}
body.theme-dark .hero.gold{background:linear-gradient(125deg,#06170f,#12452e 62%,#1c6542)!important}
body.theme-dark .note.warn{background:#173729;color:#e8f5ec;border-color:#315c43}
body.theme-dark .badge.gold{background:#244d38;color:#e8f5ec}
body.theme-dark .prio-tools input,body.theme-dark .prio-tools select{background:#10291f;color:#fff;border-color:#397653}
body.theme-dark .prio-tools input::placeholder{color:#b8d2c2}
body.theme-dark .hint,body.theme-dark .muted{color:#b8d2c2!important}
body.theme-dark .map-pill-bar,body.theme-dark .map-style-bar{background:rgba(13,39,27,.94);border-color:#315c43}
body.theme-dark .style-btn{color:#e1f4e7}
body.theme-dark .style-btn:hover{background:#244d38}
body.theme-dark .style-btn.on{background:#2d6a4f;color:#fff}
.prio-tools{display:grid;grid-template-columns:minmax(0,1.5fr) minmax(150px,.8fr);gap:8px;margin:0 0 10px}
.prio-tools input,.prio-tools select{width:100%;min-width:0;padding:9px 11px;border:1px solid var(--line);border-radius:10px;background:var(--card);color:var(--ink);font:inherit}
.prio-count{font-size:11px;color:var(--ink-2);margin:0 0 8px}
@media(max-width:600px){.prio-tools{grid-template-columns:1fr}}

#ch-quad{min-width:0;width:100%;height:440px;overflow:hidden}
#ch-quad .plot-container,#ch-quad .svg-container{max-width:100%}
@media(max-width:900px){#ch-quad{height:390px}}
@media(max-width:600px){#ch-quad{height:350px}}
.regression-select .selectize-control,.card .selectize-control{min-width:0;width:100%}
.card .selectize-input{white-space:normal;min-height:42px;line-height:1.45}
/* Final dark-mode contrast pass: keep all text readable on forest surfaces. */
body.theme-dark, body.theme-dark .main, body.theme-dark .content{color:#f3fbf5!important}
body.theme-dark .card *, body.theme-dark .rcard *, body.theme-dark .prio-item *,
body.theme-dark .desc-box *, body.theme-dark .dlg *, body.theme-dark .note *,
body.theme-dark .table-responsive *, body.theme-dark .plain *,
body.theme-dark .form-group label, body.theme-dark .control-label,
body.theme-dark .shiny-input-container label{color:#f0faf3}
body.theme-dark .card h1,body.theme-dark .card h2,body.theme-dark .card h3,
body.theme-dark .card h4,body.theme-dark .card h5,body.theme-dark .card h6,
body.theme-dark .rcard h1,body.theme-dark .rcard h2,body.theme-dark .rcard h3,
body.theme-dark .rcard h4,body.theme-dark .dlg h2,body.theme-dark .dlg h5{color:#ffffff!important}
body.theme-dark .muted,body.theme-dark .hint,body.theme-dark .sub,
body.theme-dark .prio-text,body.theme-dark .prio-count,body.theme-dark .footer,
body.theme-dark .by,body.theme-dark .maplegend,body.theme-dark small{color:#c8dfd0!important}
body.theme-dark .card input,body.theme-dark .card select,body.theme-dark .card textarea,
body.theme-dark .selectize-input,body.theme-dark .selectize-dropdown,
body.theme-dark .selectize-dropdown-content,body.theme-dark option{background:#10291f!important;color:#f3fbf5!important;border-color:#527861!important}
body.theme-dark input::placeholder,body.theme-dark textarea::placeholder{color:#b8d2c2!important;opacity:1}
body.theme-dark table.t th{color:#ffffff!important}
body.theme-dark table.t td{color:#edf8f0!important}
body.theme-dark .badge,body.theme-dark .chip,body.theme-dark .btn{color:#f3fbf5!important}
body.theme-dark .result,body.theme-dark .result *{color:#ffffff!important}
body.theme-dark .desc-stat .dlb{color:#c8dfd0!important}
body.theme-dark .desc-stat .dvl{color:#ffffff!important}
body.theme-dark .prio-rank{color:#ffffff!important}
/* Plotly SVG text is outside normal HTML selectors; enforce high-contrast labels. */
body.theme-dark .js-plotly-plot .xtick text,
body.theme-dark .js-plotly-plot .ytick text,
body.theme-dark .js-plotly-plot .g-xtitle text,
body.theme-dark .js-plotly-plot .g-ytitle text,
body.theme-dark .js-plotly-plot .legend text,
body.theme-dark .js-plotly-plot .annotation-text,
body.theme-dark .js-plotly-plot .bartext,
body.theme-dark .js-plotly-plot .scattertext{fill:#f4fff7!important;color:#f4fff7!important}
body.theme-dark .js-plotly-plot .gridlayer path{stroke:#365344!important}
body.theme-dark .js-plotly-plot .zerolinelayer path{stroke:#547362!important}
body.theme-dark .js-plotly-plot .modebar{background:transparent!important}

/* v12: universal contrast rules for every dark-surface component */
body.theme-dark .card *, body.theme-dark .rcard *, body.theme-dark .prio-item *,
body.theme-dark .desc-box *, body.theme-dark .dlg *, body.theme-dark .note *,
body.theme-dark .checks *, body.theme-dark .result *, body.theme-dark .desc-stat *,
body.theme-dark .tabs-in *, body.theme-dark .plain *, body.theme-dark .kpi *,
body.theme-dark .biz *, body.theme-dark .roi *, body.theme-dark .simulator * {
  text-shadow:none!important;
}
body.theme-dark .checks label {
  background:#123b29!important;color:#f5fff8!important;border-color:#47765a!important;
}
body.theme-dark .checks label span, body.theme-dark .checks label b,
body.theme-dark .checks label small {color:#f5fff8!important;opacity:1!important}
body.theme-dark .checks label small {color:#d7eadf!important}
body.theme-dark .checks label:hover {background:#1a5137!important}
body.theme-dark .checks input {accent-color:#8bd3a7}
body.theme-dark .card .hint,body.theme-dark .card .muted,body.theme-dark .card .sub,
body.theme-dark .card small,body.theme-dark .card .by,body.theme-dark .card .prio-text,
body.theme-dark .card .prio-count,body.theme-dark .card .footer {color:#d7eadf!important;opacity:1!important}
body.theme-dark .card h1,body.theme-dark .card h2,body.theme-dark .card h3,
body.theme-dark .card h4,body.theme-dark .card h5,body.theme-dark .card h6,
body.theme-dark .card strong,body.theme-dark .card b {color:#ffffff!important}
body.theme-dark .card .badge,body.theme-dark .card .chip,body.theme-dark .card .btn,
body.theme-dark .card .prio-rank {color:#ffffff!important}
body.theme-dark .rcard .find,body.theme-dark .rcard .biz,
body.theme-dark .desc-stat,body.theme-dark .cite {background:#173729!important;color:#f1fff5!important;border-color:#47765a!important}
body.theme-dark .rcard .find *,body.theme-dark .rcard .biz *,
body.theme-dark .desc-stat *,body.theme-dark .cite * {color:#f1fff5!important}
body.theme-dark .kpi .lab,body.theme-dark .kpi .sub {color:#d7eadf!important}
body.theme-dark .kpi .val {color:#ffffff!important}
body.theme-dark .footer,body.theme-dark .footer * {color:#d7eadf!important}
body.theme-dark .js-plotly-plot .textpoint text,
body.theme-dark .js-plotly-plot .pointtext,
body.theme-dark .js-plotly-plot .infolayer text,
body.theme-dark .js-plotly-plot .annotation-text-g text,
body.theme-dark .js-plotly-plot .gtitle {fill:#f4fff7!important;color:#f4fff7!important}
body.theme-dark .js-plotly-plot .annotation-text {fill:#ffffff!important}
body.theme-dark .js-plotly-plot .hovertext text {fill:#ffffff!important}
body.theme-dark .js-plotly-plot .gauge .number {fill:#ffffff!important}

/* v13: fix muted category headings in the opportunity catalogue. */
body.theme-dark #biz-cat details > summary,
body.theme-dark #biz-cat details > summary * {
  color:#f5fff8!important; opacity:1!important;
}
body.theme-dark #biz-cat .plain,
body.theme-dark #biz-cat .plain li {color:#e8f5ec!important; opacity:1!important}
body.theme-dark #biz-cat .badge {color:#ffffff!important;background:#285a40!important}

/* Keep CPTED checklist card surfaces unchanged (white); only correct text contrast. */
body.theme-dark .checks label {
  background:#ffffff!important; color:#173729!important; border-color:#d7e4dc!important;
}
body.theme-dark .checks label span,
body.theme-dark .checks label b {color:#173729!important; opacity:1!important}
body.theme-dark .checks label small {color:#355746!important; opacity:1!important}
body.theme-dark .checks label .badge {color:#ffffff!important;background:#285a40!important}
body.theme-dark .checks label:hover {background:#f4faf6!important}
body.theme-dark .checks input {accent-color:#246b49!important}
/* Homepage research overview and unified regression navigation */
.home-intro{background:#f0f8f2;border:2px solid #b7e4c7;border-radius:16px;padding:20px 22px;margin:0 0 16px}
.home-intro h3{color:#40916c;margin:0 0 8px;font-size:17px}.home-intro p{margin:0;color:#3d5a4c;line-height:1.7}
.pillar-grid{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:14px;margin:0 0 16px}
.pillar-card{background:#fff;border:1px solid var(--line);border-radius:15px;padding:16px;min-height:150px;box-shadow:var(--shadow)}
.pillar-card .pill{display:inline-block;background:#d8f3dc;color:#1b4332;border-radius:999px;padding:4px 10px;font-size:11px;font-weight:800;margin-bottom:8px}
.pillar-card h4{font-size:14px;margin:0 0 7px;color:#1b4332}.pillar-card p{font-size:13px;margin:0;color:#52665b;line-height:1.55}
.corpus-summary{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:12px;margin:0 0 16px}
.corpus-stat{background:#fff;border:1px solid var(--line);border-radius:13px;padding:14px}.corpus-stat b{display:block;font-size:24px;color:#1b4332}.corpus-stat span{font-size:12px;color:#52665b}
.reg-switch{display:flex;gap:8px;flex-wrap:wrap;margin:0 0 14px}.reg-switch button{border:1px solid var(--line);background:#fff;color:#1b4332;padding:9px 15px;border-radius:10px;font:inherit;font-weight:700;cursor:pointer}.reg-switch button.active{background:#1b4332;color:#fff;border-color:#1b4332}
@media(max-width:1000px){.pillar-grid{grid-template-columns:repeat(2,minmax(0,1fr))}}@media(max-width:600px){.pillar-grid,.corpus-summary{grid-template-columns:1fr}.home-intro{padding:16px}}
/* Dark-mode contrast fix: regional opportunity details in Business & ROI. */
body.theme-dark #biz-region-cat,
body.theme-dark #biz-region-cat details,
body.theme-dark #biz-region-cat details > summary,
body.theme-dark #biz-region-cat details > summary *,
body.theme-dark #biz-region-cat ul,
body.theme-dark #biz-region-cat li,
body.theme-dark #biz-region-cat li b,
body.theme-dark #biz-region-cat .plain,
body.theme-dark #biz-region-cat .plain * {
  color:#ffffff!important;
  opacity:1!important;
}
body.theme-dark #biz-region-cat details > summary {cursor:pointer}
body.theme-dark #biz-region-cat ul {margin-top:8px}

/* Opportunity catalogue + ROI dashboard refresh */
.biz-opportunity-group{margin-bottom:16px}
.biz-opportunity-group h4{margin:0 0 10px;color:var(--forest-800);font-size:14px;display:flex;align-items:center;gap:8px}
.biz-opportunity-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:12px}
.biz-opportunity-card{border:1px solid var(--line);background:var(--card);border-radius:15px;padding:15px;box-shadow:var(--shadow);transition:.18s}
.biz-opportunity-card:hover{transform:translateY(-2px);border-color:var(--sage-400)}
.biz-opportunity-card .opp-title{font-size:13px;font-weight:800;color:var(--forest-800);line-height:1.5;margin-bottom:8px}
.biz-opportunity-card .opp-body{font-size:13px;line-height:1.65;color:var(--ink-2)}
.biz-opportunity-card .opp-meta{display:flex;flex-wrap:wrap;gap:6px;margin-top:10px}
.biz-opportunity-card .opp-source{font-size:11px;background:var(--sage-50);border:1px solid var(--line);padding:3px 8px;border-radius:999px;color:var(--ink-2)}
.roi-layout{display:grid;grid-template-columns:minmax(270px,.85fr) minmax(0,1.5fr);gap:16px;align-items:start}
.roi-results{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:12px;margin-bottom:14px}
.roi-results .kpi,.roi-results .result{min-height:118px;display:flex;flex-direction:column;justify-content:center}
.roi-results .result{border-radius:15px}
.roi-chart-card{margin-bottom:14px}
@media(max-width:900px){.biz-opportunity-grid,.roi-layout{grid-template-columns:1fr}.roi-results{grid-template-columns:1fr}}
)-----"

ASSET_I18N <- r"-----(/* ============================================================================
   WOMEN SAFETY IN TOURISM - Spatial Risk Analytics | i18n dictionary (6 languages)
   en (USD), id (IDR), ar (SAR), de (EUR), ja (JPY), ko (KRW)
   ============================================================================ */
window.I18N = {
  en: {
    brand_sub: "Spatial & Geospatial Safety Analytics", nav_overview: "Executive Overview", nav_map: "Global & National Risk Map",
    nav_business: "Business Opportunities", nav_reg2d: "2D Regression Simulation", nav_reg: "3D Regression Simulation", nav_research: "Research Articles",
    nav_cpted: "CPTED Hotel Simulator", nav_data: "Data Explorer", nav_about: "Method & Limitations",
    filters: "Spatial & Scope Filter", f_scope: "Dataset Scope", f_year: "Analysis year", f_zone: "Region / Zone", f_cat: "Destination Type",
    f_seg: "Traveler segment", reset: "Reset filters", lang: "Language",
    scope_both: "All (National + International)", scope_nat: "National (Indonesia)", scope_intl: "International (Global Hotspots)",
    zone_all: "All Regions", zone_bali: "Bali & Nusa Tenggara", zone_jawa: "Java", zone_sumatera: "Sumatra",
    zone_sulawesi: "Sulawesi", zone_papua: "Papua & Maluku", zone_kalimantan: "Kalimantan",
    zone_latam: "Latin America & Caribbean", zone_mea: "Middle East & Africa", zone_sasia: "South & Southeast Asia", zone_eur: "Europe & Eurasia",
    zone_africa: "Africa", zone_asia: "Asia", zone_europe: "Europe", zone_namerica: "North America", zone_samerica: "South America",
    cat_all: "All destination types", cat_bahari: "Marine & islands", cat_alam: "Nature & mountains",
    cat_budaya: "Heritage & culture", cat_urban: "Urban & metropolis", cat_tradisi: "Tradition & rural",
    seg_total: "Total female visitors", seg_wisnus: "Domestic", seg_wisman: "International",
    y2026: "2026 (projection)", y2025: "2025", y2024: "2024", y2023: "2023", y2022: "2022",
    hero_title: "WOMEN SAFETY IN TOURISM", hero_sub: "National & International Spatial Risk Analytics",
    hero_desc: "Global & Indonesian spatial risk intelligence platform for solo female traveler safety: real-world crime & street harassment hotspots, micro-spatial design (CPTED), 2D & 3D econometrics, and high-yield safety hospitality.",
    kpi_travelers: "Female Visitor Volume", kpi_safety: "Spatial Safety Index", kpi_occ: "Hotel Occupancy", kpi_corpus: "Research Corpus",
    kpi_corpus_sub: "verified archive articles", kpi_risk: "High-Vulnerability Sites",
    ch_trend: "Seasonal Mobility (Monthly)", ch_landscape: "Destination Type Composition", ch_topsafe: "Destinations Ranked by Spatial Safety Index",
    ch_quadrant: "Safety Index vs. Visitor Volume Quadrant", ch_vuln: "Vulnerability Level Distribution",
    lg_dom: "Domestic", lg_intl: "International", thousand: "thousand", sites: "sites", visitors: "visitors",
    q_safe_pop: "Safe & Popular", q_safe_niche: "Safe & Niche", q_risk_pop: "Popular but Vulnerable", q_risk_niche: "Vulnerable & Niche",
    xlab_safety: "Spatial Safety Index (0-100)", ylab_visitors: "Visitors (thousand)",
    map_title: "Women Safety in Tourism: Global & National Risk Map", map_sub: "Interactive modern map covering real-world international high-risk zones and Indonesian destinations",
    map_layer_nat: "National (Indonesia)", map_layer_intl: "International (Real Data)", map_layer_res: "Archive Study Sites", map_layer_zones: "Risk Radius",
    style_road: "Google-Style Map", style_sat: "Satellite", risk_low: "Low Risk", risk_med: "Medium Risk", risk_high: "High Risk", risk_level: "Vulnerability Level", safety_index: "Safety Index",
    risk_factor: "Real-World Spatial Risk & Data", opportunity: "Safety Business Opportunity", evidence: "Empirical Evidence", source: "Data Source",
    map_note: "International markers integrate real-world 2025-2026 safety indicators (Women Peace & Security Index, Riskline Female Traveler Risk Map, UNODC/WHO violence & night-walk safety rates). National markers reflect Indonesian spatial tourism risk indices.",
    map_priority: "Priority Safety Intervention List", map_offline: "Map requires internet connection.",
    desc_title: "Descriptive Statistical Analysis (Active Dataset)", desc_n: "Total Locations", desc_mean_safe: "Mean Safety Index", desc_sd_safe: "Std. Dev (SD)", desc_med_safe: "Median / IQR", desc_mean_spend: "Mean Spend / Trip",
    biz_title: "Women Safety in Tourism: Business & ROI Simulator", biz_sub: "Monetizing CPTED certification, safe boutique stays & women-centric travel",
    biz_kpi1: "Opportunities Mapped", biz_kpi2: "Safety Dimensions", biz_kpi3: "Mapped Corpus", biz_kpi4: "Scenario Payback",
    biz_calc: "Hotel Safety Investment Feasibility Calculator", rooms: "Number of rooms", adr: "Average Daily Rate (ADR)", capex: "CPTED Safety Retrofit Capex",
    occ: "Current occupancy (%)", prem: "ADR premium after CPTED (%)", uplift: "Occupancy uplift (%)", margin: "Operating margin (%)",
    add_rev: "Additional Annual Revenue", roi: "Annual ROI", payback: "Payback Period", years: "years", never: "no payback",
    roi_cap_note: "ROI is calculated from incremental net operating profit relative to initial investment; results follow the simulation assumptions and are not capped at 100%.",
    assumption_note: "Financial inputs are displayed as numeric values without currency conversion. Adjust sliders to test local market assumptions.",
    biz_by_dim: "Opportunities by Safety Dimension", biz_catalog: "Opportunity Catalogue from Research Corpus",
    biz_rev_chart: "Annual Room Revenue: Baseline vs. CPTED-Certified", baseline: "Baseline", cpted: "CPTED-Certified",
    reg2d_title: "2D Bivariate Regression Simulation", reg2d_plot_title: "Scatter Plot, Regression Line & 95% Confidence Interval", reg2d_sub: "Interactive OLS linear regression exploring how Spatial Safety Index (X) drives Hotel Occupancy or Visitor Volume (Y)",
    reg2d_x: "Predictor Variable (X)", reg2d_x_safe: "Spatial Safety Index (0-100)", reg2d_x_spend: "Average Spend per Trip (numeric)",
    reg2d_sim_x: "Simulate Predictor Value (X)", reg2d_line: "OLS Regression Line", reg2d_band: "95% Confidence Band",
    reg_title: "3D Multiple Regression Simulation", reg_sub: "Live OLS plane fitted in R across active National & International dataset; drag to rotate",
    reg_y: "Outcome Variable (Y)", reg_y_occ: "Hotel Occupancy (%)", reg_y_vis: "Visitors (thousand)", reg_x1: "Spatial Safety Index (X1)", reg_x2: "Average Spend per Trip (X2)",
    reg_scenario: "Simulated Scenario", reg_pred: "Predicted Y", reg_ci: "95% Confidence Interval", reg_coef: "OLS Model Coefficients",
    reg_term: "Term", reg_est: "Estimate", reg_se: "Std. Error", reg_p: "p-value", reg_fit: "Model Fit", reg_n: "Observations",
    reg_note: "Live OLS model fitted via R lm() on selected National/International destinations. Literature benchmark: Bhautik (2026) found R² = 0.684 (n = 577) linking spatial safety cues to hotel selection.",
    reg_surface: "Fitted OLS Plane", reg_obs: "Destinations", reg_you: "Your Scenario", reg_intercept: "Intercept",
    res_title: "International Research Repository", res_search: "Search title, author, region or topic...", res_method: "Methodology", res_dim: "Safety dimension",
    res_region: "Region", res_source: "Source", all: "All", src_archive: "Verified Archive", src_extra: "Supplementary",
    res_method_chart: "Articles by methodology", res_year_chart: "Articles by publication year", res_region_chart: "Articles by region",
    shown: "shown", open_details: "In-depth analysis & citation", find: "Key finding", method: "Research design", sample: "Sample & population",
    collection: "Data collection", analysis: "Data analysis", biz_opp: "Business opportunity", apa: "Citation", close: "Close", folder: "Archive folder",
    journal: "Journal / source", validity: "Validity, limitations & ethics", focus: "Focus", unverified: "Supplementary entry",
    content_note: "Article summaries are shown in their source language; interface labels and currencies follow the selected language.",
    cpted_title: "CPTED Hotel Spatial Safety Simulator", cpted_sub: "Tick the safety features a hotel already has to compute its readiness score",
    cpted_score: "Spatial Safety Readiness Score", cpted_recs: "Priority Interventions", cpted_gold: "Gold Safety Standard", cpted_silver: "Silver Safety Standard",
    cpted_bronze: "Bronze Safety Standard", cpted_urgent: "Urgent Safety Intervention Needed", cpted_all: "All 10 safety standards met", weight: "Weight",
    data_dest: "National & International Destinations", data_corpus: "Research Corpus", data_cpted: "CPTED Standards", dl_dest: "Download Destinations CSV", dl_corpus: "Download Corpus CSV",
    about_title: "Method & Data Sources",
    about_1: "Dual Dataset Architecture: Combines 12 Indonesian National destinations with 14 International high-risk & benchmark locations sourced from real-world indices (WPS Index, Riskline 2026 Female Traveler Risk Map, Squaremouth/Numbeo Crime & Night-Walk Safety).",
    about_2: "Dynamic Currency Localization: Monetary values automatically convert and format into USD ($), IDR (Rp), SAR (﷼), EUR (€), JPY (¥), and KRW (₩) based on the active language.",
    about_3: "2D & 3D Econometrics: Both bivariate (2D) and multivariate (3D) regressions are computed live in R using lm() with 95% confidence intervals.",
    about_4: "ROI is calculated from incremental operating profit relative to initial investment, without an arbitrary percentage cap.",
    footer: "Women Safety in Tourism - Spatial Risk Analytics | Group 7", total: "Total", articles: "articles", opportunities: "opportunities", noData: "No data for this filter",
    scope_id: "Zoom Indonesia", scope_world: "Zoom World", shown_of: "of", no_hot: "No locations match filter.", intervene: "Recommended safety intervention", peak: "Peak"
  },
  id: {
    brand_sub: "Analitik Spasial Keselamatan Wisatawan Wanita", nav_overview: "Beranda", nav_map: "Peta Keamanan",
    nav_business: "Bisnis & Perhitungan ROI", nav_regression: "Analisis Regresi 2D & 3D", nav_reg2d: "Regresi 2D", nav_reg: "Regresi 3D", nav_research: "Artikel dan Hasil Riset",
    nav_cpted: "Simulasi Keamanan Hotel", nav_data: "Data Penelitian", nav_about: "Metode dan Sumber Data",
    filters: "Atur Tampilan Data", f_scope: "Pilih cakupan", f_year: "Pilih tahun", f_zone: "Pilih wilayah", f_cat: "Jenis destinasi",
    f_seg: "Segmen wisatawan", reset: "Reset filter", lang: "Bahasa",
    scope_both: "Semua (Nasional + Internasional)", scope_nat: "Nasional (Indonesia)", scope_intl: "Internasional (Daerah Rawan Dunia)",
    zone_all: "Semua Wilayah", zone_bali: "Bali & Nusa Tenggara", zone_jawa: "Jawa", zone_sumatera: "Sumatera",
    zone_sulawesi: "Sulawesi", zone_papua: "Papua & Maluku", zone_kalimantan: "Kalimantan",
    zone_latam: "Amerika Latin & Karibia", zone_mea: "Timur Tengah & Afrika", zone_sasia: "Asia Selatan & Tenggara", zone_eur: "Eropa & Eurasia",
    zone_africa: "Afrika", zone_asia: "Asia", zone_europe: "Eropa", zone_namerica: "Amerika Utara", zone_samerica: "Amerika Selatan",
    cat_all: "Semua tipe destinasi", cat_bahari: "Bahari & kepulauan", cat_alam: "Alam & pegunungan",
    cat_budaya: "Cagar budaya", cat_urban: "Urban & metropolitan", cat_tradisi: "Tradisi & pedesaan",
    seg_total: "Total wisatawan wanita", seg_wisnus: "Nusantara", seg_wisman: "Mancanegara",
    y2026: "2026 (proyeksi)", y2025: "2025", y2024: "2024", y2023: "2023", y2022: "2022",
    hero_title: "WOMEN SAFETY IN TOURISM", hero_sub: "Analitik Risiko Spasial Nasional & Internasional",
    hero_desc: "Platform intelijen risiko spasial Indonesia & global untuk keselamatan wisatawan wanita (solo female traveler): pemetaan daerah rawan nyata di seluruh dunia, desain mikro-spasial (CPTED), simulasi regresi 2D & 3D, serta kelayakan bisnis perhotelan aman.",
    kpi_travelers: "Volume Wisatawan Wanita", kpi_safety: "Indeks Keamanan Spasial", kpi_occ: "Okupansi Hotel", kpi_corpus: "Korpus Riset",
    kpi_corpus_sub: "seluruh entri dalam dataset", kpi_risk: "Lokasi Kerentanan Tinggi",
    ch_trend: "Mobilitas Musiman (Bulanan)", ch_landscape: "Komposisi Tipe Destinasi", ch_topsafe: "Peringkat Destinasi Menurut Indeks Keamanan Spasial",
    ch_quadrant: "Kuadran Keamanan Spasial vs Volume Kunjungan", ch_vuln: "Distribusi Tingkat Kerentanan",
    lg_dom: "Nusantara", lg_intl: "Mancanegara", thousand: "ribu", sites: "lokasi", visitors: "wisatawan",
    q_safe_pop: "Aman & Populer", q_safe_niche: "Aman & Niche", q_risk_pop: "Populer tapi Rentan", q_risk_niche: "Rentan & Niche",
    xlab_safety: "Indeks Keamanan Spasial (0-100)", ylab_visitors: "Wisatawan (ribu)",
    map_title: "Women Safety in Tourism: Peta Risiko Dunia & Nasional", map_sub: "Peta modern interaktif menampilkan daerah rawan wisatawan wanita di dunia (data real) dan destinasi nasional Indonesia",
    map_layer_nat: "Nasional (Indonesia)", map_layer_intl: "Internasional (Data Real)", map_layer_res: "Lokasi Studi Arsip", map_layer_zones: "Radius Risiko",
    style_road: "Peta ala Google Maps", style_sat: "Satelit",
    risk_low: "Risiko Rendah", risk_med: "Risiko Sedang", risk_high: "Risiko Tinggi", risk_level: "Tingkat Kerentanan", safety_index: "Indeks Keamanan",
    risk_factor: "Faktor Risiko & Data Real", opportunity: "Peluang Bisnis Keamanan", evidence: "Bukti Empiris", source: "Sumber Data",
    map_note: "Penanda Internasional bersumber dari data nyata 2025-2026 (Women Peace & Security Index, Riskline Female Traveler Risk Map, UNODC/WHO, serta survei keamanan berjalan kaki malam). Penanda Nasional mencerminkan indeks risiko spasial pariwisata Indonesia.",
    map_priority: "Daftar Prioritas Intervensi Keamanan", map_offline: "Peta memerlukan koneksi internet.",
    desc_title: "Analisis Statistik Deskriptif (Dataset Aktif)", desc_n: "Jumlah Lokasi", desc_mean_safe: "Rata-rata Indeks Keamanan", desc_sd_safe: "Simpangan Baku (SD)", desc_med_safe: "Median / IQR", desc_mean_spend: "Rata-rata Belanja",
    biz_title: "Women Safety in Tourism: Peluang Bisnis & Simulator ROI", biz_sub: "Komersialisasi sertifikasi CPTED, akomodasi butik aman, dan produk wisata ramah wanita",
    biz_kpi1: "Peluang Terpetakan", biz_kpi2: "Dimensi Keamanan", biz_kpi3: "Korpus Terpetakan", biz_kpi4: "Payback Skenario",
    biz_calc: "Kalkulator Kelayakan Investasi Keamanan Hotel", rooms: "Jumlah kamar", adr: "Tarif Rata-Rata Kamar (ADR)", capex: "Biaya Retrofit Keamanan CPTED",
    occ: "Okupansi saat ini (%)", prem: "Premi ADR setelah CPTED (%)", uplift: "Kenaikan okupansi (%)", margin: "Margin operasional (%)",
    add_rev: "Tambahan Pendapatan Tahunan", roi: "ROI Tahunan", payback: "Periode Balik Modal", years: "tahun", never: "tidak balik modal",
    roi_cap_note: "ROI dihitung dari laba operasional tambahan bersih dibandingkan investasi awal; hasil mengikuti asumsi simulasi dan tidak dibatasi 100%.",
    assumption_note: "Nilai keuangan ditampilkan sebagai angka tanpa konversi mata uang. Geser slider untuk simulasi pasar.",
    biz_by_dim: "Peluang Menurut Dimensi Keamanan", biz_catalog: "Katalog Peluang dari Korpus Riset",
    biz_rev_chart: "Pendapatan Kamar Tahunan: Baseline vs Bersertifikat CPTED", baseline: "Baseline", cpted: "Bersertifikat CPTED",
    reg2d_title: "Simulasi Regresi Bivariat 2 Dimensi (2D)", reg2d_plot_title: "Diagram Sebar, Garis Regresi & Interval Kepercayaan 95%", reg2d_sub: "Regresi linear OLS interaktif untuk menguji pengaruh Indeks Keamanan Spasial (X) terhadap Okupansi atau Kunjungan (Y)",
    reg2d_x: "Variabel Prediktor (X)", reg2d_x_safe: "Indeks Keamanan Spasial (0-100)", reg2d_x_spend: "Rata-rata Belanja per Perjalanan (angka)",
    reg2d_sim_x: "Simulasikan Nilai Prediktor (X)", reg2d_line: "Garis Regresi OLS", reg2d_band: "Pita Kepercayaan 95%",
    reg_title: "Simulasi Regresi Berganda 3 Dimensi (3D)", reg_sub: "Bidang OLS dihitung langsung di R pada dataset Nasional & Internasional; seret untuk memutar",
    reg_y: "Variabel Hasil (Y)", reg_y_occ: "Okupansi Hotel (%)", reg_y_vis: "Wisatawan (ribu)", reg_x1: "Indeks Keamanan Spasial (X1)", reg_x2: "Rata-rata Belanja per Perjalanan (X2)",
    reg_scenario: "Skenario Simulasi", reg_pred: "Prediksi Y", reg_ci: "Interval Kepercayaan 95%", reg_coef: "Koefisien Model OLS",
    reg_term: "Variabel", reg_est: "Estimasi", reg_se: "Galat Baku", reg_p: "p-value", reg_fit: "Kecocokan Model", reg_n: "Observasi",
    reg_note: "Model OLS dihitung langsung oleh fungsi lm() R pada dataset destinasi Nasional/Internasional aktif. Rujukan literatur: Bhautik (2026) melaporkan R² = 0,684 (n = 577) pada pemilihan hotel berbasis keamanan.",
    reg_surface: "Bidang Terfit OLS", reg_obs: "Destinasi", reg_you: "Skenario Anda", reg_intercept: "Intersep",
    res_title: "Repositori Riset Internasional", res_search: "Cari judul, penulis, wilayah, atau topik...", res_method: "Metodologi", res_dim: "Dimensi keamanan",
    res_region: "Wilayah", res_source: "Sumber", all: "Semua", src_archive: "Bersumber dari arsip", src_extra: "Katalog referensi",
    res_method_chart: "Artikel menurut metodologi", res_year_chart: "Artikel menurut tahun terbit", res_region_chart: "Artikel menurut wilayah",
    shown: "ditampilkan", open_details: "Analisis mendalam & sitasi", find: "Temuan kunci", method: "Desain penelitian", sample: "Sampel & populasi",
    collection: "Pengumpulan data", analysis: "Analisis data", biz_opp: "Peluang bisnis", apa: "Sitasi", close: "Tutup", folder: "Folder arsip",
    journal: "Jurnal / sumber", validity: "Validitas, keterbatasan & etika", focus: "Fokus", unverified: "Entri tambahan",
    content_note: "Ringkasan artikel ditampilkan dalam bahasa sumber; label antarmuka dan mata uang mengikuti bahasa yang dipilih.",
    cpted_title: "Simulator Desain Keamanan Spasial Hotel CPTED", cpted_sub: "Centang fitur keamanan yang dimiliki hotel untuk menghitung skor kesiapan",
    cpted_score: "Skor Kesiapan Keamanan Spasial", cpted_recs: "Intervensi Prioritas", cpted_gold: "Standar Emas Keamanan", cpted_silver: "Standar Perak Keamanan",
    cpted_bronze: "Standar Perunggu Keamanan", cpted_urgent: "Perlu Intervensi Keamanan Segera", cpted_all: "Seluruh 10 standar keamanan terpenuhi", weight: "Bobot",
    data_dest: "Destinasi Nasional & Internasional", data_corpus: "Korpus Riset", data_cpted: "Standar CPTED", dl_dest: "Unduh CSV Destinasi", dl_corpus: "Unduh CSV Korpus",
    about_title: "Metode & Sumber Data",
    about_1: "Arsitektur Data Ganda: Menggabungkan 12 destinasi Nasional Indonesia dan 14 titik rawan Internasional berbasis data real (WPS Index, Riskline 2026 Female Traveler Risk Map, UNODC/WHO, serta indeks keamanan jalan kaki malam).",
    about_2: "Lokalisasi Mata Uang Otomatis: Nilai moneter otomatis dikonversi dan diformat ke Rupiah (Rp) untuk Bahasa Indonesia, USD ($) untuk Inggris, SAR untuk Arab, EUR (€) untuk Jerman, JPY (¥) untuk Jepang, dan KRW (₩) untuk Korea.",
    about_3: "Ekonometrika 2D & 3D: Regresi bivariat (2D) dan berganda (3D) dihitung secara live di R menggunakan lm() lengkap dengan interval kepercayaan 95%.",
    about_4: "ROI dihitung dari laba operasional tambahan bersih dibandingkan investasi awal tanpa batas persentase arbitrer.",
    footer: "Women Safety in Tourism - Analitik Risiko Spasial | Kelompok 7", total: "Total", articles: "artikel", opportunities: "peluang", noData: "Tidak ada data untuk filter ini",
    scope_id: "Fokus Indonesia", scope_world: "Fokus Dunia", shown_of: "dari", no_hot: "Tidak ada lokasi sesuai filter.", intervene: "Rekomendasi intervensi keamanan", peak: "Puncak"
  },
  ar: {
    brand_sub: "تحليلات سلامة المرأة في السياحة", nav_overview: "نظرة عامة تنفيذية", nav_map: "خريطة المخاطر العالمية والمحلية",
    nav_business: "فرص الأعمال والعائد", nav_reg2d: "محاكاة الانحدار ثنائي الأبعاد", nav_reg: "محاكاة الانحدار ثلاثي الأبعاد", nav_research: "المقالات البحثية",
    nav_cpted: "محاكي فنادق CPTED", nav_data: "مستكشف البيانات", nav_about: "المنهجية ومصادر البيانات",
    filters: "عوامل التصفية المكانية", f_scope: "نطاق البيانات", f_year: "سنة التحليل", f_zone: "المنطقة", f_cat: "نوع الوجهة",
    f_seg: "فئة المسافرين", reset: "إعادة الضبط", lang: "اللغة والعملة",
    scope_both: "الكل (محلي + دولي)", scope_nat: "محلي (إندونيسيا)", scope_intl: "دولي (بؤر المخاطر العالمية)",
    zone_all: "كل المناطق", zone_bali: "بالي ونوسا تنغارا", zone_jawa: "جاوة", zone_sumatera: "سومطرة",
    zone_sulawesi: "سولاويزي", zone_papua: "بابوا وملوكو", zone_kalimantan: "كاليمانتان",
    zone_latam: "أمريكا اللاتينية والكاريبي", zone_mea: "الشرق الأوسط وأفريقيا", zone_sasia: "جنوب وجنوب شرق آسيا", zone_eur: "أوروبا وأوراسيا",
    cat_all: "كل أنواع الوجهات", cat_bahari: "بحري وجزر", cat_alam: "طبيعة وجبال",
    cat_budaya: "تراث وثقافة", cat_urban: "حضري ومتروبوليتان", cat_tradisi: "تقاليد وريف",
    seg_total: "إجمالي المسافرات", seg_wisnus: "محلي", seg_wisman: "دولي",
    y2026: "2026 (توقعات)", y2025: "2025 (فعلي)", y2024: "2024",
    hero_title: "WOMEN SAFETY IN TOURISM", hero_sub: "تحليلات المخاطر المكانية الوطنية والدولية",
    hero_desc: "منصة تحليلية عالمية ومحلية لسلامة المرأة في السياحة: بيانات حقيقية للمناطق عالية الخطورة حول العالم، التصميم المكاني الآمن (CPTED)، محاكاة الانحدار ثنائي وثلاثي الأبعاد، وجدوى الاستثمار الفندقي.",
    kpi_travelers: "حجم الزائرات", kpi_safety: "مؤشر الأمان المكاني", kpi_occ: "إشغال الفنادق", kpi_corpus: "المجموعة البحثية",
    kpi_corpus_sub: "مقالات موثقة", kpi_risk: "مواقع عالية الخطورة",
    ch_trend: "التنقل الموسمي (شهري)", ch_landscape: "تركيب أنواع الوجهات", ch_topsafe: "ترتيب الوجهات حسب مؤشر الأمان المكاني",
    ch_quadrant: "ربعية الأمان مقابل حجم الزوار", ch_vuln: "توزيع مستويات المخاطر",
    lg_dom: "محلي", lg_intl: "دولي", thousand: "ألف", sites: "مواقع", visitors: "زائر",
    q_safe_pop: "آمن وشائع", q_safe_niche: "آمن ومتخصص", q_risk_pop: "شائع لكنه خطير", q_risk_niche: "خطير ومتخصص",
    xlab_safety: "مؤشر الأمان المكاني (0-100)", ylab_visitors: "الزوار (ألف)",
    map_title: "سلامة المرأة في السياحة: خريطة المخاطر العالمية والمحلية", map_sub: "خريطة تفاعلية حديثة تعرض المناطق الخطرة عالمياً ببيانات حقيقية والوجهات في إندونيسيا",
    map_layer_nat: "محلي (إندونيسيا)", map_layer_intl: "دولي (بيانات حقيقية)", map_layer_res: "مواقع الدراسات", map_layer_zones: "نطاق الخطر",
    style_road: "خريطة حديثة", style_sat: "قمر صناعي", risk_low: "خطر منخفض", risk_med: "خطر متوسط", risk_high: "خطر مرتفع", risk_level: "مستوى الخطر", safety_index: "مؤشر الأمان",
    risk_factor: "عوامل الخطر والبيانات الحقيقية", opportunity: "فرصة أعمال الأمان", evidence: "الدليل التجريبي", source: "مصدر البيانات",
    map_note: "تعتمد العلامات الدولية على بيانات حقيقية لعامي 2025-2026 (مؤشر المرأة والسلام والأمن، خريطة Riskline لمخاطر المسافرات، وبيانات الأمم المتحدة حول الأمان الليلي).",
    map_priority: "قائمة أولويات التدخل الأمني", map_offline: "تحتاج الخريطة إلى اتصال بالإنترنت.",
    desc_title: "التحليل الإحصائي الوصفي (البيانات النشطة)", desc_n: "عدد المواقع", desc_mean_safe: "متوسط مؤشر الأمان", desc_sd_safe: "الانحراف المعياري", desc_med_safe: "الوسيط / المدى الربيعي", desc_mean_spend: "متوسط الإنفاق للرحلة",
    biz_title: "سلامة المرأة في السياحة: فرص الأعمال ومحاكاة العائد", biz_sub: "تسويق شهادات الأمان CPTED والضيافة الشاملة للمرأة",
    biz_kpi1: "فرص مرصودة", biz_kpi2: "أبعاد الأمان", biz_kpi3: "من الأرشيف", biz_kpi4: "فترة الاسترداد",
    biz_calc: "حاسبة جدوى الاستثمار في أمان الفنادق", rooms: "عدد الغرف", adr: "متوسط السعر اليومي للغرفة", capex: "تكلفة تحديث الأمان CPTED",
    occ: "الإشغال الحالي (%)", prem: "علاوة السعر بعد CPTED (%)", uplift: "زيادة الإشغال (%)", margin: "هامش التشغيل (%)",
    add_rev: "الإيراد السنوي الإضافي", roi: "العائد السنوي ROI (بحد أقصى 100%)", payback: "فترة الاسترداد", years: "سنة", never: "لا استرداد",
    roi_cap_note: "يُحسب العائد من صافي الربح التشغيلي الإضافي مقارنة بالاستثمار الأولي، دون سقف 100%.",
    assumption_note: "تُعرض القيم المالية كأرقام دون تحويل العملات.",
    biz_by_dim: "الفرص حسب بُعد الأمان", biz_catalog: "فهرس الفرص من المجموعة البحثية",
    biz_rev_chart: "إيراد الغرف السنوي: الأساس مقابل المعتمد CPTED", baseline: "الأساس", cpted: "معتمد CPTED",
    reg2d_title: "محاكاة الانحدار الخطي ثنائي الأبعاد (2D)", reg2d_sub: "تحليل انحدار OLS تفاعلي لقياس أثر مؤشر الأمان المكاني (X) على الإشغال أو عدد الزوار (Y)",
    reg2d_x: "المتغير المستقل (X)", reg2d_x_safe: "مؤشر الأمان المكاني (0-100)", reg2d_x_spend: "متوسط الإنفاق للرحلة",
    reg2d_sim_x: "محاكاة قيمة المتغير (X)", reg2d_line: "خط الانحدار OLS", reg2d_band: "نطاق ثقة 95%",
    reg_title: "محاكاة الانحدار المتعدد ثلاثي الأبعاد (3D)", reg_sub: "سطح انحدار OLS يُحسب مباشرة في R للبيانات الوطنية والدولية",
    reg_y: "المتغير التابع (Y)", reg_y_occ: "إشغال الفنادق (%)", reg_y_vis: "الزوار (ألف)", reg_x1: "مؤشر الأمان المكاني (X1)", reg_x2: "متوسط الإنفاق للرحلة (X2)",
    reg_scenario: "السيناريو المحاكى", reg_pred: "القيمة المتوقعة Y", reg_ci: "فاصل ثقة 95%", reg_coef: "معاملات النموذج",
    reg_term: "الحد", reg_est: "التقدير", reg_se: "الخطأ المعياري", reg_p: "القيمة p", reg_fit: "جودة النموذج", reg_n: "المشاهدات",
    reg_note: "نموذج OLS محسوب مباشرة عبر R على الوجهات الوطنية والدولية المختارة.",
    reg_surface: "السطح المقدَّر", reg_obs: "الوجهات", reg_you: "سيناريوك", reg_intercept: "الحد الثابت",
    res_title: "المستودع البحثي الدولي", res_search: "ابحث بالعنوان أو المؤلف أو المنطقة...", res_method: "المنهجية", res_dim: "بُعد الأمان",
    res_region: "المنطقة", res_source: "المصدر", all: "الكل", src_archive: "أرشيف موثق", src_extra: "إضافي",
    res_method_chart: "المقالات حسب المنهجية", res_year_chart: "المقالات حسب سنة النشر", res_region_chart: "المقالات حسب المنطقة",
    shown: "معروضة", open_details: "تحليل معمّق والاستشهاد", find: "النتيجة الرئيسية", method: "تصميم البحث", sample: "العينة",
    collection: "جمع البيانات", analysis: "تحليل البيانات", biz_opp: "فرصة الأعمال", apa: "الاستشهاد", close: "إغلاق", folder: "مجلد الأرشيف",
    journal: "المجلة / المصدر", validity: "الصلاحية والقيود", focus: "التركيز", unverified: "مدخل إضافي",
    content_note: "تُعرض ملخصات المقالات بلغتها الأصلية، بينما تتبع الواجهة والعملة اللغة المختارة.",
    cpted_title: "محاكي التصميم المكاني الآمن للفنادق CPTED", cpted_sub: "حدّد ميزات الأمان المتوفرة في الفندق لحساب درجة الجاهزية",
    cpted_score: "درجة الجاهزية المكانية للأمان", cpted_recs: "تدخلات ذات أولوية", cpted_gold: "المعيار الذهبي للأمان", cpted_silver: "المعيار الفضي للأمان",
    cpted_bronze: "المعيار البرونزي للأمان", cpted_urgent: "تدخل أمني عاجل مطلوب", cpted_all: "تم استيفاء المعايير العشرة", weight: "الوزن",
    data_dest: "الوجهات الوطنية والدولية", data_corpus: "المجموعة البحثية", data_cpted: "معايير CPTED", dl_dest: "تنزيل CSV الوجهات", dl_corpus: "تنزيل CSV المقالات",
    about_title: "المنهجية ومصادر البيانات",
    about_1: "بنية بيانات مزدوجة تجمع بين 12 وجهة وطنية في إندونيسيا و14 موقعاً دولياً عالي الخطورة مستندة إلى مؤشرات حقيقية.",
    about_2: "تحويل العملات تلقائياً حسب اللغة المختارة.",
    about_3: "تحليل انحدار ثنائي (2D) وثلاثي الأبعاد (3D) مباشر عبر R.",
    about_4: "يُحسب العائد من صافي الربح التشغيلي الإضافي مقارنة بالاستثمار الأولي دون حدّ اعتباطي.",
    footer: "Women Safety in Tourism - تحليلات المخاطر المكانية | المجموعة 7", total: "الإجمالي", articles: "مقالات", opportunities: "فرص", noData: "لا توجد بيانات",
    scope_id: "إندونيسيا", scope_world: "العالم", shown_of: "من", no_hot: "لا توجد مواقع مطابقة.", intervene: "التدخل الأمني المقترح", peak: "الذروة"
  },
  de: {
    brand_sub: "Räumliche Sicherheitsanalytik im Tourismus", nav_overview: "Überblick", nav_map: "Globale & Nationale Risikokarte",
    nav_business: "Geschäftschancen & ROI", nav_reg2d: "2D-Regressionssimulation", nav_reg: "3D-Regressionssimulation", nav_research: "Forschungsartikel",
    nav_cpted: "CPTED-Hotelsimulator", nav_data: "Daten-Explorer", nav_about: "Methode & Datenquellen",
    filters: "Räumliche Filter & Bereich", f_scope: "Datensatzbereich", f_year: "Analysejahr", f_zone: "Region / Zone", f_cat: "Destinationstyp",
    f_seg: "Reisesegment", reset: "Filter zurücksetzen", lang: "Sprache & Währung",
    scope_both: "Alle (National + International)", scope_nat: "National (Indonesien)", scope_intl: "International (Globale Risikozonen)",
    zone_all: "Alle Regionen", zone_bali: "Bali & Nusa Tenggara", zone_jawa: "Java", zone_sumatera: "Sumatra",
    zone_sulawesi: "Sulawesi", zone_papua: "Papua & Molukken", zone_kalimantan: "Kalimantan",
    zone_latam: "Lateinamerika & Karibik", zone_mea: "Naher Osten & Afrika", zone_sasia: "Süd- & Südostasien", zone_eur: "Europa & Eurasien",
    cat_all: "Alle Destinationstypen", cat_bahari: "Meer & Inseln", cat_alam: "Natur & Berge",
    cat_budaya: "Kulturerbe", cat_urban: "Urban & Metropole", cat_tradisi: "Tradition & ländlich",
    seg_total: "Alle weiblichen Besucher", seg_wisnus: "Inländisch", seg_wisman: "International",
    y2026: "2026 (Prognose)", y2025: "2025 (Ist)", y2024: "2024",
    hero_title: "WOMEN SAFETY IN TOURISM", hero_sub: "Nationale & Internationale Raumrisiko-Analytik",
    hero_desc: "Analytikplattform für die Sicherheit alleinreisender Frauen: reale globale Kriminalitäts- und Belästigungs-Hotspots, mikroräumliches Design (CPTED), 2D- & 3D-Ökonometrie sowie renditestarke Sicherheits-Hotellerie.",
    kpi_travelers: "Weibliches Besuchsvolumen", kpi_safety: "Räumlicher Sicherheitsindex", kpi_occ: "Hotelauslastung", kpi_corpus: "Forschungskorpus",
    kpi_corpus_sub: "verifizierte Artikel", kpi_risk: "Orte hoher Verletzlichkeit",
    ch_trend: "Saisonale Mobilität (monatlich)", ch_landscape: "Destinationstypen", ch_topsafe: "Destinationen nach Sicherheitsindex",
    ch_quadrant: "Quadrant Sicherheit vs. Besucherzahl", ch_vuln: "Verteilung der Risikostufen",
    lg_dom: "Inländisch", lg_intl: "International", thousand: "Tsd.", sites: "Orte", visitors: "Besucher",
    q_safe_pop: "Sicher & beliebt", q_safe_niche: "Sicher & Nische", q_risk_pop: "Beliebt, aber riskant", q_risk_niche: "Riskant & Nische",
    xlab_safety: "Räumlicher Sicherheitsindex (0-100)", ylab_visitors: "Besucher (Tsd.)",
    map_title: "Women Safety in Tourism: Globale & Nationale Risikokarte", map_sub: "Interaktive moderne Karte mit realen internationalen Risikogebieten und indonesischen Destinationen",
    map_layer_nat: "National (Indonesien)", map_layer_intl: "International (Reale Daten)", map_layer_res: "Studienstandorte", map_layer_zones: "Risikoradius",
    style_road: "Moderne Karte", style_sat: "Satellit",
    risk_low: "Niedriges Risiko", risk_med: "Mittleres Risiko", risk_high: "Hohes Risiko", risk_level: "Risikostufe", safety_index: "Sicherheitsindex",
    risk_factor: "Räumlicher Risikofaktor & Reale Daten", opportunity: "Sicherheits-Geschäftschance", evidence: "Empirischer Beleg", source: "Datenquelle",
    map_note: "Internationale Marker basieren auf realen Sicherheitsindikatoren 2025–2026 (Women Peace & Security Index, Riskline Female Traveler Risk Map, UNODC/WHO).",
    map_priority: "Prioritäre Sicherheitsmaßnahmen", map_offline: "Karte benötigt Internetverbindung.",
    desc_title: "Deskriptive Statistik (Aktiver Datensatz)", desc_n: "Standorte gesamt", desc_mean_safe: "Mittelwert Sicherheitsindex", desc_sd_safe: "Standardabw. (SD)", desc_med_safe: "Median / IQR", desc_mean_spend: "Ø Ausgaben / Reise",
    biz_title: "Women Safety in Tourism: Geschäftschancen & ROI-Simulator", biz_sub: "Kommerzialisierung von CPTED-Zertifizierung und sicherer Hotellerie",
    biz_kpi1: "Erfasste Chancen", biz_kpi2: "Sicherheitsdimensionen", biz_kpi3: "Aus dem Archiv", biz_kpi4: "Amortisation",
    biz_calc: "Hotel-Sicherheits-Investitionsrechner", rooms: "Zimmeranzahl", adr: "Durchschnittspreis (ADR)", capex: "CPTED-Sicherheitsumbau (Capex)",
    occ: "Aktuelle Auslastung (%)", prem: "ADR-Aufschlag nach CPTED (%)", uplift: "Auslastungsplus (%)", margin: "Betriebsmarge (%)",
    add_rev: "Zusätzlicher Jahresumsatz", roi: "Jährlicher ROI (Max. 100%)", payback: "Amortisationsdauer", years: "Jahre", never: "keine Amortisation",
    roi_cap_note: "Der ROI basiert auf dem zusätzlichen Nettobetriebsgewinn im Verhältnis zur Anfangsinvestition und ist nicht auf 100 % begrenzt.",
    assumption_note: "Finanzwerte werden ohne Währungsumrechnung als Zahlen angezeigt.",
    biz_by_dim: "Chancen nach Sicherheitsdimension", biz_catalog: "Chancenkatalog aus dem Forschungskorpus",
    biz_rev_chart: "Jährlicher Zimmerumsatz: Basis vs. CPTED-zertifiziert", baseline: "Basis", cpted: "CPTED-zertifiziert",
    reg2d_title: "2D-Bivariate Regressionssimulation", reg2d_sub: "Interaktive lineare OLS-Regression zwischen Räumlichem Sicherheitsindex (X) und Auslastung/Besuchern (Y)",
    reg2d_x: "Prädiktorvariable (X)", reg2d_x_safe: "Räumlicher Sicherheitsindex (0-100)", reg2d_x_spend: "Ø Ausgaben pro Reise",
    reg2d_sim_x: "Prädiktorwert simulieren (X)", reg2d_line: "OLS-Regressionsgerade", reg2d_band: "95%-Konfidenzband",
    reg_title: "3D-Multiple Regressionssimulation", reg_sub: "OLS-Ebene live in R auf dem nationalen & internationalen Datensatz geschätzt",
    reg_y: "Zielgröße (Y)", reg_y_occ: "Hotelauslastung (%)", reg_y_vis: "Besucher (Tsd.)", reg_x1: "Räumlicher Sicherheitsindex (X1)", reg_x2: "Ø Ausgaben pro Reise (X2)",
    reg_scenario: "Simuliertes Szenario", reg_pred: "Prognose Y", reg_ci: "95%-Konfidenzintervall", reg_coef: "OLS-Modellkoeffizienten",
    reg_term: "Term", reg_est: "Schätzer", reg_se: "Std.-Fehler", reg_p: "p-Wert", reg_fit: "Modellgüte", reg_n: "Beobachtungen",
    reg_note: "Live-OLS-Modell in R auf ausgewählten nationalen/internationalen Destinationen.",
    reg_surface: "Angepasste Ebene", reg_obs: "Destinationen", reg_you: "Ihr Szenario", reg_intercept: "Achsenabschnitt",
    res_title: "Internationale Forschungsbibliothek", res_search: "Titel, Autor, Region suchen...", res_method: "Methodik", res_dim: "Sicherheitsdimension",
    res_region: "Region", res_source: "Quelle", all: "Alle", src_archive: "Verifiziertes Archiv", src_extra: "Zusätzlich",
    res_method_chart: "Artikel nach Methodik", res_year_chart: "Artikel nach Jahr", res_region_chart: "Artikel nach Region",
    shown: "angezeigt", open_details: "Detailanalyse & Zitat", find: "Kernergebnis", method: "Forschungsdesign", sample: "Stichprobe",
    collection: "Datenerhebung", analysis: "Datenanalyse", biz_opp: "Geschäftschance", apa: "Zitat", close: "Schließen", folder: "Archivordner",
    journal: "Zeitschrift", validity: "Validität & Grenzen", focus: "Fokus", unverified: "Zusatzeintrag",
    content_note: "Artikelzusammenfassungen erscheinen in der Originalsprache; Oberfläche und Währung folgen der gewählten Sprache.",
    cpted_title: "CPTED-Hotel-Raumsicherheitssimulator", cpted_sub: "Vorhandene Sicherheitsmerkmale ankreuzen, um den Bereitschaftswert zu berechnen",
    cpted_score: "Räumlicher Sicherheitswert", cpted_recs: "Prioritäre Maßnahmen", cpted_gold: "Gold-Sicherheitsstandard", cpted_silver: "Silber-Sicherheitsstandard",
    cpted_bronze: "Bronze-Sicherheitsstandard", cpted_urgent: "Dringender Sicherheitsbedarf", cpted_all: "Alle 10 Standards erfüllt", weight: "Gewicht",
    data_dest: "Nationale & Internationale Destinationen", data_corpus: "Forschungskorpus", data_cpted: "CPTED-Standards", dl_dest: "Destinationen-CSV laden", dl_corpus: "Korpus-CSV laden",
    about_title: "Methode & Datenquellen",
    about_1: "Duale Datenarchitektur: 12 indonesische Destinationen plus 14 reale internationale Hochrisiko- und Benchmark-Standorte.",
    about_2: "Automatische Währungsumrechnung je nach gewählter Sprache.",
    about_3: "Live-2D- & 3D-Regressionen in R mit 95%-Konfidenzintervallen.",
    about_4: "Der ROI basiert auf dem zusätzlichen Nettobetriebsgewinn im Verhältnis zur Anfangsinvestition, ohne willkürliche Obergrenze.",
    footer: "Women Safety in Tourism - Raumrisiko-Analytik | Gruppe 7", total: "Gesamt", articles: "Artikel", opportunities: "Chancen", noData: "Keine Daten",
    scope_id: "Indonesien", scope_world: "Welt", shown_of: "von", no_hot: "Keine Orte gefunden.", intervene: "Empfohlene Sicherheitsmaßnahme", peak: "Spitze"
  },
  ja: {
    brand_sub: "観光における女性の安全・空間リスク分析", nav_overview: "エグゼクティブ概要", nav_map: "世界・国内リスクマップ",
    nav_business: "ビジネス機会とROI", nav_reg2d: "2D回帰シミュレーション", nav_reg: "3D回帰シミュレーション", nav_research: "研究論文",
    nav_cpted: "CPTEDホテルシミュレーター", nav_data: "データエクスプローラー", nav_about: "方法とデータ出典",
    filters: "空間・範囲フィルター", f_scope: "データ範囲", f_year: "分析年", f_zone: "地域・ゾーン", f_cat: "観光地タイプ",
    f_seg: "旅行者セグメント", reset: "リセット", lang: "言語と通貨",
    scope_both: "すべて（国内＋国際）", scope_nat: "国内（インドネシア）", scope_intl: "国際（世界の危険・要注意地域）",
    zone_all: "全地域", zone_bali: "バリ・ヌサトゥンガラ", zone_jawa: "ジャワ", zone_sumatera: "スマトラ",
    zone_sulawesi: "スラウェシ", zone_papua: "パプア・マルク", zone_kalimantan: "カリマンタン",
    zone_latam: "中南米・カリブ海", zone_mea: "中東・アフリカ", zone_sasia: "南アジア・東南アジア", zone_eur: "欧州・ユーラシア",
    cat_all: "すべてのタイプ", cat_bahari: "海洋・島嶼", cat_alam: "自然・山岳",
    cat_budaya: "文化遺産", cat_urban: "都市・メトロポリス", cat_tradisi: "伝統・農村",
    seg_total: "女性訪問者合計", seg_wisnus: "国内", seg_wisman: "海外",
    y2026: "2026年（予測）", y2025: "2025年（実績）", y2024: "2024年",
    hero_title: "WOMEN SAFETY IN TOURISM", hero_sub: "国内・国際 空間リスク分析プラットフォーム",
    hero_desc: "女性ひとり旅の安全のための国際・国内空間リスク分析：世界の実際の危険地域データ、防犯環境設計（CPTED）、2D・3D回帰シミュレーション、安全認証ホテルの投資採算性を統合。",
    kpi_travelers: "女性訪問者数", kpi_safety: "空間安全指数", kpi_occ: "ホテル稼働率", kpi_corpus: "研究コーパス",
    kpi_corpus_sub: "検証済み論文", kpi_risk: "高リスク地点",
    ch_trend: "季節別の移動動態（月次）", ch_landscape: "観光地タイプ構成", ch_topsafe: "空間安全指数ランキング",
    ch_quadrant: "安全指数×訪問者数の四象限", ch_vuln: "リスクレベルの分布",
    lg_dom: "国内", lg_intl: "海外", thousand: "千", sites: "地点", visitors: "人",
    q_safe_pop: "安全・人気", q_safe_niche: "安全・ニッチ", q_risk_pop: "人気だが高リスク", q_risk_niche: "高リスク・ニッチ",
    xlab_safety: "空間安全指数 (0-100)", ylab_visitors: "訪問者 (千人)",
    map_title: "Women Safety in Tourism：世界・国内リスクマップ", map_sub: "世界の実際の女性旅行者危険地域データとインドネシア国内観光地を表示する最新マップ",
    map_layer_nat: "国内（インドネシア）", map_layer_intl: "国際（実データ）", map_layer_res: "研究根拠地点", map_layer_zones: "リスク半径",
    style_road: "標準マップ", style_sat: "航空写真", risk_low: "低リスク", risk_med: "中リスク", risk_high: "高リスク", risk_level: "リスクレベル", safety_index: "安全指数",
    risk_factor: "空間リスク要因・実データ", opportunity: "安全ビジネス機会", evidence: "実証的根拠", source: "データ出典",
    map_note: "国際マーカーは2025〜2026年の実データ（WPS指数、Riskline女性旅行者リスクマップ、UNODC/WHO夜間歩行安全率）に基づきます。",
    map_priority: "優先安全介入リスト", map_offline: "地図の読み込みにはインターネット接続が必要です。",
    desc_title: "記述統計分析（選択データセット）", desc_n: "総地点数", desc_mean_safe: "平均安全指数", desc_sd_safe: "標準偏差 (SD)", desc_med_safe: "中央値 / 四分位範囲", desc_mean_spend: "1旅行あたり平均支出",
    biz_title: "Women Safety in Tourism：ビジネス機会とROIシミュレーター", biz_sub: "CPTED安全認証と女性向け安心ホスピタリティの収益化",
    biz_kpi1: "特定した機会", biz_kpi2: "安全ディメンション", biz_kpi3: "アーカイブ由来", biz_kpi4: "回収期間",
    biz_calc: "ホテル安全投資採算性計算機", rooms: "客室数", adr: "平均客室単価 (ADR)", capex: "CPTED安全改修費用",
    occ: "現在の稼働率 (%)", prem: "CPTED後のADRプレミアム (%)", uplift: "稼働率上昇 (%)", margin: "営業利益率 (%)",
    add_rev: "年間追加収益", roi: "年間ROI（上限100%）", payback: "回収期間", years: "年", never: "回収不可",
    roi_cap_note: "ROIは初期投資額に対する追加純営業利益で算出し、100%の上限は設けません。",
    assumption_note: "金額は通貨換算せず数値で表示します。",
    biz_by_dim: "安全ディメンション別の機会", biz_catalog: "研究コーパスの機会カタログ",
    biz_rev_chart: "年間客室収益：ベースライン vs CPTED認証", baseline: "ベースライン", cpted: "CPTED認証",
    reg2d_title: "2次元（2D）単回帰シミュレーション", reg2d_sub: "空間安全指数（X）がホテル稼働率や訪問者数（Y）に与える影響を分析する対話型OLS回帰",
    reg2d_x: "説明変数 (X)", reg2d_x_safe: "空間安全指数 (0-100)", reg2d_x_spend: "1旅行あたり平均支出",
    reg2d_sim_x: "説明変数のシミュレーション値 (X)", reg2d_line: "OLS回帰直線", reg2d_band: "95%信頼区間帯",
    reg_title: "3次元（3D）重回帰シミュレーション", reg_sub: "国内・国際データセットでRがOLS平面をリアルタイム推定",
    reg_y: "目的変数 (Y)", reg_y_occ: "ホテル稼働率 (%)", reg_y_vis: "訪問者 (千人)", reg_x1: "空間安全指数 (X1)", reg_x2: "1旅行あたり平均支出 (X2)",
    reg_scenario: "シミュレーション条件", reg_pred: "予測値 Y", reg_ci: "95%信頼区間", reg_coef: "OLS回帰係数",
    reg_term: "項目", reg_est: "推定値", reg_se: "標準誤差", reg_p: "p値", reg_fit: "適合度", reg_n: "観測数",
    reg_note: "選択された国内・国際観光地データに対しRのlm()でライブ推定したOLSモデルです。",
    reg_surface: "推定平面", reg_obs: "観光地", reg_you: "あなたの条件", reg_intercept: "切片",
    res_title: "国際学術リポジトリ", res_search: "題名・著者・地域で検索...", res_method: "方法論", res_dim: "安全ディメンション",
    res_region: "地域", res_source: "出典", all: "すべて", src_archive: "検証済みアーカイブ", src_extra: "補足",
    res_method_chart: "方法論別の論文数", res_year_chart: "発行年別の論文数", res_region_chart: "地域別の論文数",
    shown: "件表示", open_details: "詳細分析と引用", find: "主要な知見", method: "研究デザイン", sample: "標本",
    collection: "データ収集", analysis: "データ分析", biz_opp: "ビジネス機会", apa: "引用", close: "閉じる", folder: "フォルダ",
    journal: "雑誌・出典", validity: "妥当性と限界", focus: "焦点", unverified: "補足データ",
    content_note: "論文要約は原語で表示され、UIラベルと通貨は選択言語に従います。",
    cpted_title: "CPTEDホテル空間安全シミュレーター", cpted_sub: "ホテルの安全設備を選択して準備度スコアを算出",
    cpted_score: "空間安全準備度スコア", cpted_recs: "優先介入項目", cpted_gold: "ゴールド安全基準", cpted_silver: "シルバー安全基準",
    cpted_bronze: "ブロンズ安全基準", cpted_urgent: "早急な安全対策が必要", cpted_all: "全10基準を達成", weight: "重み",
    data_dest: "国内・国際観光地データ", data_corpus: "研究コーパス", data_cpted: "CPTED基準", dl_dest: "観光地CSVをダウンロード", dl_corpus: "コーパスCSVをダウンロード",
    about_title: "方法とデータ出典",
    about_1: "インドネシア国内12地点と世界の実際の危険・比較14地点を統合したデュアルデータセット。",
    about_2: "言語に応じた自動通貨変換（円・ルピア・ドル・ユーロ・リヤル・ウォン）。",
    about_3: "Rによる2Dおよび3D回帰のライブ推定と95%信頼区間。",
    about_4: "ROIは初期投資額に対する追加純営業利益で算出し、恣意的な上限は設けません。",
    footer: "Women Safety in Tourism - 空間リスク分析 | グループ7", total: "合計", articles: "編", opportunities: "件", noData: "データなし",
    scope_id: "インドネシア", scope_world: "世界全体", shown_of: "/", no_hot: "該当なし", intervene: "推奨される安全介入", peak: "ピーク"
  },
  ko: {
    brand_sub: "관광 분야 여성 안전 및 공간 위험 분석", nav_overview: "총괄 개요", nav_map: "글로벌·국내 위험 지도",
    nav_business: "비즈니스 기회 및 ROI", nav_reg2d: "2D 회귀 시뮬레이션", nav_reg: "3D 회귀 시뮬레이션", nav_research: "연구 논문",
    nav_cpted: "CPTED 호텔 시뮬레이터", nav_data: "데이터 익스플로러", nav_about: "방법 및 데이터 출처",
    filters: "공간 및 범위 필터", f_scope: "데이터 범위", f_year: "분석 연도", f_zone: "지역 / 권역", f_cat: "관광지 유형",
    f_seg: "여행객 구분", reset: "초기화", lang: "언어 및 통화",
    scope_both: "전체 (국내 + 국제)", scope_nat: "국내 (인도네시아)", scope_intl: "국제 (전 세계 위험 지역)",
    zone_all: "전체 지역", zone_bali: "발리 및 누사퉁가라", zone_jawa: "자바", zone_sumatera: "수마트라",
    zone_sulawesi: "술라웨시", zone_papua: "파푸아 및 말루쿠", zone_kalimantan: "칼리만탄",
    zone_latam: "라틴아메리카 및 카리브해", zone_mea: "중동 및 아프리카", zone_sasia: "남아시아 및 동남아시아", zone_eur: "유럽 및 유라시아",
    cat_all: "모든 유형", cat_bahari: "해양 및 섬", cat_alam: "자연 및 산악",
    cat_budaya: "문화유산", cat_urban: "도시 및 메트로폴리스", cat_tradisi: "전통 및 농촌",
    seg_total: "전체 여성 방문객", seg_wisnus: "내국인", seg_wisman: "외국인",
    y2026: "2026 (전망)", y2025: "2025 (실적)", y2024: "2024",
    hero_title: "WOMEN SAFETY IN TOURISM", hero_sub: "국내 및 국제 공간 위험 분석 플랫폼",
    hero_desc: "여성 단독 여행자 안전을 위한 국제·국내 공간 위험 분석: 실제 전 세계 위험 지역 데이터, 범죄예방 환경설계(CPTED), 2D·3D 회귀 시뮬레이션, 안전 인증 호텔 투자 타당성을 통합합니다.",
    kpi_travelers: "여성 방문객 규모", kpi_safety: "공간 안전 지수", kpi_occ: "호텔 점유율", kpi_corpus: "연구 코퍼스",
    kpi_corpus_sub: "검증된 논문", kpi_risk: "고위험 지점",
    ch_trend: "계절별 이동성 (월별)", ch_landscape: "관광지 유형 구성", ch_topsafe: "공간 안전 지수별 순위",
    ch_quadrant: "안전 지수 대 방문객 사분면", ch_vuln: "위험 수준 분포",
    lg_dom: "내국인", lg_intl: "외국인", thousand: "천", sites: "곳", visitors: "명",
    q_safe_pop: "안전·인기", q_safe_niche: "안전·틈새", q_risk_pop: "인기 있으나 위험", q_risk_niche: "위험·틈새",
    xlab_safety: "공간 안전 지수 (0-100)", ylab_visitors: "방문객 (천 명)",
    map_title: "Women Safety in Tourism: 글로벌·국내 위험 지도", map_sub: "실제 전 세계 여성 여행자 위험 지역과 인도네시아 관광지를 보여주는 최신 인터랙티브 지도",
    map_layer_nat: "국내 (인도네시아)", map_layer_intl: "국제 (실제 데이터)", map_layer_res: "연구 근거 지점", map_layer_zones: "위험 반경",
    style_road: "기본 지도", style_sat: "위성 지도", risk_low: "저위험", risk_med: "중위험", risk_high: "고위험", risk_level: "위험 수준", safety_index: "안전 지수",
    risk_factor: "공간 위험 요인 및 실제 데이터", opportunity: "안전 비즈니스 기회", evidence: "실증 근거", source: "데이터 출처",
    map_note: "국제 마커는 2025-2026년 실제 안전 지표(WPS 지수, Riskline 여성 여행자 위험 지도, UNODC/WHO 야간 보행 안전율)를 기반으로 합니다.",
    map_priority: "우선 안전 개입 목록", map_offline: "지도를 불러오려면 인터넷 연결이 필요합니다.",
    desc_title: "기술통계 분석 (활성 데이터셋)", desc_n: "총 지점 수", desc_mean_safe: "평균 안전 지수", desc_sd_safe: "표준편차 (SD)", desc_med_safe: "중앙값 / IQR", desc_mean_spend: "여행당 평균 지출",
    biz_title: "Women Safety in Tourism: 비즈니스 기회 및 ROI 시뮬레이터", biz_sub: "CPTED 안전 인증 및 여성 친화적 호텔의 수익화 모델",
    biz_kpi1: "도출된 기회", biz_kpi2: "안전 차원", biz_kpi3: "아카이브 출처", biz_kpi4: "회수 기간",
    biz_calc: "호텔 안전 투자 타당성 계산기", rooms: "객실 수", adr: "평균 객실 요금 (ADR)", capex: "CPTED 안전 개보수 비용",
    occ: "현재 점유율 (%)", prem: "CPTED 후 ADR 프리미엄 (%)", uplift: "점유율 상승 (%)", margin: "영업 이익률 (%)",
    add_rev: "연간 추가 매출", roi: "연간 ROI (최대 100%)", payback: "회수 기간", years: "년", never: "회수 불가",
    roi_cap_note: "ROI는 초기 투자 대비 추가 순영업이익으로 계산하며 100% 상한을 두지 않습니다.",
    assumption_note: "통화는 선택한 언어(한국어 선택 시 원화 ₩)에 맞춰 자동 변환됩니다.",
    biz_by_dim: "안전 차원별 기회", biz_catalog: "연구 코퍼스의 기회 목록",
    biz_rev_chart: "연간 객실 매출: 기준 대 CPTED 인증", baseline: "기준", cpted: "CPTED 인증",
    reg2d_title: "2차원(2D) 단순 회귀 시뮬레이션", reg2d_sub: "공간 안전 지수(X)가 호텔 점유율 또는 방문객 수(Y)에 미치는 영향을 분석하는 인터랙티브 OLS 회귀",
    reg2d_x: "설명변수 (X)", reg2d_x_safe: "공간 안전 지수 (0-100)", reg2d_x_spend: "여행당 평균 지출",
    reg2d_sim_x: "설명변수 시뮬레이션 값 (X)", reg2d_line: "OLS 회귀선", reg2d_band: "95% 신뢰대",
    reg_title: "3차원(3D) 다중 회귀 시뮬레이션", reg_sub: "국내·국제 데이터셋으로 R에서 실시간 추정한 OLS 회귀 평면",
    reg_y: "종속변수 (Y)", reg_y_occ: "호텔 점유율 (%)", reg_y_vis: "방문객 (천 명)", reg_x1: "공간 안전 지수 (X1)", reg_x2: "여행당 평균 지출 (X2)",
    reg_scenario: "시뮬레이션 시나리오", reg_pred: "예측값 Y", reg_ci: "95% 신뢰구간", reg_coef: "OLS 모델 계수",
    reg_term: "항", reg_est: "추정치", reg_se: "표준오차", reg_p: "p값", reg_fit: "모델 적합도", reg_n: "관측치",
    reg_note: "선택된 국내·국제 관광지 데이터에 대해 R의 lm()으로 실시간 추정한 OLS 모델입니다.",
    reg_surface: "적합 평면", reg_obs: "관광지", reg_you: "내 시나리오", reg_intercept: "절편",
    res_title: "국제 학술 연구 저장소", res_search: "제목, 저자, 지역 검색...", res_method: "방법론", res_dim: "안전 차원",
    res_region: "지역", res_source: "출처", all: "전체", src_archive: "검증된 아카이브", src_extra: "보충",
    res_method_chart: "방법론별 논문 수", res_year_chart: "발행 연도별 논문 수", res_region_chart: "지역별 논문 수",
    shown: "건 표시", open_details: "심층 분석 및 인용", find: "핵심 발견", method: "연구 설계", sample: "표본",
    collection: "자료 수집", analysis: "자료 분석", biz_opp: "비즈니스 기회", apa: "인용", close: "닫기", folder: "폴더",
    journal: "학술지", validity: "타당성 및 한계", focus: "초점", unverified: "보충 항목",
    content_note: "논문 요약은 원문 언어로 표시되며, UI 라벨과 통화는 선택한 언어를 따릅니다.",
    cpted_title: "CPTED 호텔 공간 안전 시뮬레이터", cpted_sub: "호텔의 안전 시설을 선택해 준비도 점수를 계산하세요",
    cpted_score: "공간 안전 준비도 점수", cpted_recs: "우선 개입 항목", cpted_gold: "골드 안전 기준", cpted_silver: "실버 안전 기준",
    cpted_bronze: "브론즈 안전 기준", cpted_urgent: "긴급 안전 개선 필요", cpted_all: "10개 안전 기준 모두 충족", weight: "가중치",
    data_dest: "국내·국제 관광지 데이터", data_corpus: "연구 코퍼스", data_cpted: "CPTED 기준", dl_dest: "관광지 CSV 다운로드", dl_corpus: "코퍼스 CSV 다운로드",
    about_title: "방법 및 데이터 출처",
    about_1: "인도네시아 국내 12개 관광지와 전 세계 실제 위험·벤치마크 14개 지점을 통합한 이중 데이터셋.",
    about_2: "언어별 자동 통화 변환(원, 루피아, 달러, 유로, 리얄, 엔).",
    about_3: "R을 이용한 실시간 2D 및 3D 회귀 분석과 95% 신뢰구간.",
    about_4: "ROI는 초기 투자 대비 추가 순영업이익으로 계산하며 임의의 상한을 두지 않습니다.",
    footer: "Women Safety in Tourism - 공간 위험 분석 | 7조", total: "합계", articles: "편", opportunities: "건", noData: "데이터 없음",
    scope_id: "인도네시아", scope_world: "전 세계", shown_of: "/", no_hot: "해당 없음", intervene: "권장 안전 개입", peak: "정점"
  }
};
)-----"

ASSET_JS <- r"-----(/* ============================================================================
   WOMEN SAFETY IN TOURISM - Spatial Risk Analytics v12 (client side)
   Supports: National + International real datasets, Language-only interface without currency switching,
   OpenStreetMap Leaflet map, Descriptive Statistics, 2D & 3D Regression,
   and Uncapped ROI model.
   ============================================================================ */
(function () {
  'use strict';

  var LOC = { en: 'en-US', id: 'id-ID', ar: 'ar-u-nu-latn', de: 'de-DE', ja: 'ja-JP', ko: 'ko-KR' };
  // Monetary values are shown as plain numeric values; language selection does not change currency.
  var CURR = {
    en: { code: '', sym: '', rate: 1, dec: 0, unitLabel: '' },
    id: { code: '', sym: '', rate: 1, dec: 0, unitLabel: '' },
    ar: { code: '', sym: '', rate: 1, dec: 0, unitLabel: '' },
    de: { code: '', sym: '', rate: 1, dec: 0, unitLabel: '' },
    ja: { code: '', sym: '', rate: 1, dec: 0, unitLabel: '' },
    ko: { code: '', sym: '', rate: 1, dec: 0, unitLabel: '' }
  };

  var FONT = 'Plus Jakarta Sans, Noto Sans Arabic, Noto Sans JP, Noto Sans KR, sans-serif';
  var C = {
    f9: '#081c15', f8: '#1b4332', f7: '#2d6a4f', f6: '#40916c', s5: '#52b788', s4: '#74c69d', s2: '#b7e4c7',
    gold: '#52b788', low: '#10b981', med: '#f59e0b', high: '#ef4444', ink: '#1e3a2f', grid: '#e6eee9'
  };
  var VULN = {
    Rendah: { k: 'risk_low', c: C.low, b: '' },
    Sedang: { k: 'risk_med', c: C.med, b: 'med' },
    Tinggi: { k: 'risk_high', c: C.high, b: 'risk' }
  };
  var CATK = {
    'Bahari': 'cat_bahari', 'Alam & Pegunungan': 'cat_alam', 'Budaya & Sejarah': 'cat_budaya',
    'Budaya & Belanja': 'cat_urban', 'Budaya & Tradisi': 'cat_tradisi', 'Urban & Metropolitan': 'cat_urban'
  };
  var ZONEK = {
    'all': 'zone_all', 'Bali & Nusa Tenggara': 'zone_bali', 'Jawa': 'zone_jawa', 'Sumatera': 'zone_sumatera',
    'Sulawesi': 'zone_sulawesi', 'Papua & Maluku': 'zone_papua', 'Kalimantan': 'zone_kalimantan',
    'Latin America & Caribbean': 'zone_latam', 'Middle East & Africa': 'zone_mea',
    'South & Southeast Asia': 'zone_sasia', 'Europe & Eurasia': 'zone_eur',
    'Africa': 'zone_africa', 'Asia': 'zone_asia', 'Europe': 'zone_europe',
    'North America': 'zone_namerica', 'South America': 'zone_samerica'
  };
  var CATSEL = {
    'all': 'cat_all', 'Bahari': 'cat_bahari', 'Alam & Pegunungan': 'cat_alam',
    'Budaya & Sejarah': 'cat_budaya', 'Urban & Metropolitan': 'cat_urban', 'Budaya & Tradisi': 'cat_tradisi'
  };
  var SCOPESEL = { 'both': 'scope_both', 'national': 'scope_nat', 'international': 'scope_intl' };
  var SEGSEL = { 'total': 'seg_total', 'wisnus': 'seg_wisnus', 'wisman': 'seg_wisman' };
  var YEARSEL = { '2026': 'y2026', '2025': 'y2025', '2024': 'y2024', '2023': 'y2023', '2022': 'y2022' };
  var REGYSEL = { 'occ': 'reg_y_occ', 'vis': 'reg_y_vis' };
  var REG2XSEL = { 'x1': 'reg2d_x_safe', 'x2': 'reg2d_x_spend' };

  var ICONS = {
    overview: 'M3 13h4v8H3zM10 3h4v18h-4zM17 9h4v12h-4z',
    map: 'M12 2a7 7 0 0 0-7 7c0 5 7 13 7 13s7-8 7-13a7 7 0 0 0-7-7zm0 9.5A2.5 2.5 0 1 1 12 6.5a2.5 2.5 0 0 1 0 5z',
    business: 'M3 7h18v13H3zM8 7V4h8v3M3 13h18',
    reg2d: 'M3 3v18h18M7 15l4-4 4 2 5-6',
    reg: 'M12 2 3 7v10l9 5 9-5V7zM3 7l9 5 9-5M12 12v10',
    research: 'M5 3h11a3 3 0 0 1 3 3v15H8a3 3 0 0 1-3-3zM8 7h8M8 11h8',
    cpted: 'M3 21V8l9-5 9 5v13zM9 21v-6h6v6',
    data: 'M4 5c0-1.7 3.6-3 8-3s8 1.3 8 3-3.6 3-8 3-8-1.3-8-3zm0 0v14c0 1.7 3.6 3 8 3s8-1.3 8-3V5M4 12c0 1.7 3.6 3 8 3s8-1.3 8-3',
    about: 'M12 22a10 10 0 1 0 0-20 10 10 0 0 0 0 20zM12 16v-5M12 8h.01'
  };
  var NAV = [
    ['overview', 'nav_overview'],
    ['map', 'nav_map'],
    ['business', 'nav_business'],
    ['reg2d', 'nav_regression'],
    ['research', 'nav_research'],
    ['cpted', 'nav_cpted'],
    ['data', 'nav_data'],
    ['about', 'nav_about']
  ];
  var LANGS = [['en', 'English'], ['id', 'Indonesia'], ['ar', 'العربية'], ['de', 'Deutsch'], ['ja', '日本語'], ['ko', '한국어']];

  var LANG = 'id', TAB = 'overview';
  var S = { dest: [], trend: [], year: 2025, corpus: [], checklist: [], hot: [], reg: null, reg2d: null, biz: null, desc: null };
  var sel = {}; [1, 3, 4, 6].forEach(function (i) { sel[i] = true; });
  var dirty = {};
  var rf = { q: '', method: 'all', dim: 'all', region: 'all', src: 'all' };
  var resBuilt = '';
  var map = null, tileLayer = null, curStyle = 'road';
  var layers = {}, markers = {}, show = { nat: true, intl: true, res: true, halo: true };

  // ---- formatting helpers -----------------------------------------------------
  function T(k) { var d = window.I18N[LANG] || {}; return d[k] != null ? d[k] : (window.I18N.en[k] != null ? window.I18N.en[k] : k); }
  function esc(s) { return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) { return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]; }); }
  function num(v, d) { return new Intl.NumberFormat(LOC[LANG], { maximumFractionDigits: d == null ? 0 : d, minimumFractionDigits: d == null ? 0 : d }).format(v); }
  function compact(v) { return new Intl.NumberFormat(LOC[LANG], { notation: 'compact', maximumFractionDigits: 2 }).format(v); }
  function money(usdVal, isCompact) {
    return num(usdVal || 0, isCompact ? 1 : 0);
  }
  function $(id) { return document.getElementById(id); }
  function mean(a) { return a.length ? a.reduce(function (x, y) { return x + y; }, 0) / a.length : 0; }
  function riskText(d) { return LANG === 'id' ? d.risk_id : d.risk_en; }
  function bizText(d) { return LANG === 'id' ? d.biz_id : d.biz_en; }
  function stripParen(s) { return s.replace(/\s*\(.*\)\s*$/, ''); }
  function months() { var o = []; for (var i = 0; i < 12; i++) o.push(new Date(2025, i, 1).toLocaleString(LOC[LANG], { month: 'short' })); return o; }
  function lay(extra) {
    return Object.assign({
      paper_bgcolor: 'rgba(0,0,0,0)', plot_bgcolor: 'rgba(0,0,0,0)',
      font: { family: FONT, color: C.ink, size: 12 },
      margin: { l: 48, r: 16, t: 10, b: 40 },
      hoverlabel: { bgcolor: C.f9, bordercolor: C.f9, font: { color: '#fff', family: FONT } }
    }, extra || {});
  }
  var CFG = { displaylogo: false, responsive: true, displayModeBar: false };
  function plot(id, data, layout, cfg) {
    var el = $(id); if (!el) return;
    if (!window.Plotly) { el.innerHTML = '<div class="note warn">' + esc(T('map_offline')) + '</div>'; return; }
    /* Keep Plotly labels readable in both themes, including SVG axis labels. */
    var dark = document.body.classList.contains('theme-dark');
    var fg = dark ? '#f4fff7' : '#1e3a2f';
    var muted = dark ? '#d7eadf' : '#496557';
    layout = layout || {};
    layout.font = Object.assign({}, layout.font || {}, { family: FONT, color: fg });
    layout.hoverlabel = Object.assign({}, layout.hoverlabel || {}, { bgcolor: dark ? '#10291f' : '#081c15', bordercolor: dark ? '#6da985' : '#081c15', font: { color: '#ffffff', family: FONT } });
    /* Force trace labels and annotations to use the active theme contrast. */
    (data || []).forEach(function (tr) {
      if (tr.textfont) tr.textfont = Object.assign({}, tr.textfont, { color: fg });
      if (tr.insidetextfont) tr.insidetextfont = Object.assign({}, tr.insidetextfont, { color: fg });
      if (tr.outsidetextfont) tr.outsidetextfont = Object.assign({}, tr.outsidetextfont, { color: fg });
      if (tr.type === 'indicator' && tr.number) tr.number = Object.assign({}, tr.number, { font: Object.assign({}, tr.number.font || {}, { color: fg }) });
    });
    if (Array.isArray(layout.annotations)) layout.annotations = layout.annotations.map(function (a) {
      a.font = Object.assign({}, a.font || {}, { color: dark ? '#f4fff7' : (a.font && a.font.color ? a.font.color : '#1e3a2f') });
      return a;
    });
    ['xaxis','yaxis','xaxis2','yaxis2'].forEach(function (axis) {
      layout[axis] = layout[axis] || {};
      layout[axis].tickfont = Object.assign({}, layout[axis].tickfont || {}, { color: fg });
      if (layout[axis].title && typeof layout[axis].title === 'object') {
        layout[axis].title.font = Object.assign({}, layout[axis].title.font || {}, { color: fg });
      }
      layout[axis].zerolinecolor = dark ? '#547362' : '#cbd9d1';
      layout[axis].gridcolor = layout[axis].gridcolor || (dark ? '#365344' : '#e6eee9');
    });
    window.Plotly.react(el, data, layout, cfg || CFG);
  }
  function groupCount(arr, fn) { var m = {}; arr.forEach(function (x) { var k = fn(x); m[k] = (m[k] || 0) + 1; }); return m; }
  function methodGroup(s) {
    s = s || '';
    if (/mixed/i.test(s)) return 'Mixed Methods';
    if (/literature|slr|prisma/i.test(s)) return 'Literature Review';
    if (/komputasional|nlp/i.test(s)) return 'Computational / NLP';
    if (/kuantitatif/i.test(s)) return 'Quantitative';
    if (/kualitatif|delphi/i.test(s)) return 'Qualitative';
    return s;
  }
  function isArchive(r) { return /^Arsip/i.test(String(r.Sumber_Data || '')); }
  function hasDetailedMethod(r) { return !!(r.Metode_Penelitian_Lengkap || r.Analisis_Data || r.Teknik_Pengumpulan_Data); }
  function corpusStatus(r) { return hasDetailedMethod(r) ? 'Informasi metode tersedia; perlu verifikasi sumber primer' : 'Katalog referensi; rincian metode belum tersedia'; }

  // ---- language sync ----------------------------------------------------------
  function translateSelect(id, mapObj) {
    var el = $(id); if (!el) return;
    Array.prototype.forEach.call(el.options, function (o) { if (mapObj[o.value]) o.text = T(mapObj[o.value]); });
  }
  function updateCurrencyLabels() {
    var cu = CURR[LANG] || CURR.en;
    var adrLbl = document.querySelector('label[for="biz_adr"]');
    if (adrLbl) adrLbl.textContent = T('adr');
    var capLbl = document.querySelector('label[for="biz_capex"]');
    if (capLbl) capLbl.textContent = T('capex');
    var x2Lbl = document.querySelector('label[for="reg_x2"]');
    if (x2Lbl) x2Lbl.textContent = T('reg_x2') + '';
  }
  function applyLang(l) {
    LANG = l;
    document.documentElement.lang = l;
    document.documentElement.dir = l === 'ar' ? 'rtl' : 'ltr';
    document.body.classList.toggle('lang-ar', l === 'ar');
    Array.prototype.forEach.call(document.querySelectorAll('[data-i18n]'), function (e) { e.textContent = T(e.getAttribute('data-i18n')); });
    Array.prototype.forEach.call(document.querySelectorAll('[data-i18n-ph]'), function (e) { e.setAttribute('placeholder', T(e.getAttribute('data-i18n-ph'))); });
    translateSelect('filter_scope', SCOPESEL);
    translateSelect('filter_zona', ZONEK);
    translateSelect('filter_kategori', CATSEL);
    translateSelect('filter_tahun', YEARSEL);
    translateSelect('reg_y', REGYSEL);
    translateSelect('reg2_y', REGYSEL);
    translateSelect('reg2_x', REG2XSEL);
    updateCurrencyLabels();
    var segs = document.querySelectorAll('#filter_segmen input[type=radio]');
    Array.prototype.forEach.call(segs, function (r) { var s = r.parentNode.querySelector('span'); if (s && SEGSEL[r.value]) s.textContent = T(SEGSEL[r.value]); });
    Array.prototype.forEach.call(document.querySelectorAll('.lang-btn'), function (b) { b.classList.toggle('on', b.getAttribute('data-l') === l); });
    document.title = T('hero_title') + ' - ' + T('brand_sub');
    buildNav();
    resBuilt = '';
    dirty = {}; ['overview', 'map', 'business', 'reg2d', 'reg', 'research', 'cpted', 'data', 'about'].forEach(function (t) { dirty[t] = true; });
    renderActive();
    try { if (window.Shiny && Shiny.setInputValue) Shiny.setInputValue('app_lang', l); } catch (e) {}
  }
  function buildNav() {
    var h = '';
    NAV.forEach(function (n) {
      h += '<button data-tab="' + n[0] + '" class="' + ((TAB === n[0] || (n[0] === 'reg2d' && TAB === 'reg')) ? 'on' : '') + '"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="' + ICONS[n[0]] + '"/></svg><span>' + esc(T(n[1])) + '</span></button>';
    });
    $('nav').innerHTML = h;
  }
  function showTab(t) {
    TAB = t;
    Array.prototype.forEach.call(document.querySelectorAll('.tab'), function (e) { e.classList.toggle('on', e.id === 'tab-' + t); });
    Array.prototype.forEach.call(document.querySelectorAll('#nav button'), function (b) { b.classList.toggle('on', b.getAttribute('data-tab') === t || (b.getAttribute('data-tab') === 'reg2d' && t === 'reg')); });
    renderActive();
    window.scrollTo(0, 0);
  }
  function renderActive() {
    var f = { overview: rOverview, map: rMap, business: rBusiness, reg2d: rReg2d, reg: rReg, research: rResearch, cpted: rCpted, data: rData, about: rAbout }[TAB];
    if (f && dirty[TAB] !== false) { dirty[TAB] = false; try { f(); } catch (e) { if (window.console) console.error(TAB, e); } }
  }
  function markDirty(tabs) { tabs.forEach(function (t) { dirty[t] = true; }); renderActive(); }

  // ---- OVERVIEW --------------------------------------------------------------
  function rOverview() {
    var d = S.dest, act = d.map(function (x) { return x.aktif; });
    var arch = S.corpus.length;
    $('kpi-vis').textContent = d.length ? compact(act.reduce(function (a, b) { return a + b; }, 0)) : '-';
    $('kpi-safe').textContent = d.length ? num(mean(d.map(function (x) { return x.indeks; })), 1) + ' / 100' : '-';
    $('kpi-occ').textContent = d.length ? num(mean(d.map(function (x) { return x.okupansi; })), 1) + '%' : '-';
    $('kpi-corpus').textContent = arch + ' ' + T('articles');
    var detailed = S.corpus.filter(hasDetailedMethod).length;
    var catalog = Math.max(0, S.corpus.length - detailed);
    var sum = $('corpus-summary');
    if (sum) sum.innerHTML = '<div class="corpus-stat"><b>' + S.corpus.length + '</b><span>Total artikel/entri dalam dataset</span></div><div class="corpus-stat"><b>' + detailed + '</b><span>Entri dengan informasi metode lebih lengkap</span></div><div class="corpus-stat"><b>' + catalog + '</b><span>Entri katalog yang perlu dilengkapi atau ditinjau</span></div>';
    $('kpi-risk').textContent = d.filter(function (x) { return x.vuln === 'Tinggi'; }).length + ' / ' + d.length;
    $('kpi-year').textContent = S.year;

    var m = months();
    var tr = S.trend;
    var wn = tr.map(function (x) { return x.wisnus / 1000; }), wm = tr.map(function (x) { return x.wisman / 1000; });
    var iMax = wn.indexOf(Math.max.apply(null, wn));
    plot('ch-trend', [
      { x: m, y: wm, name: T('lg_intl'), type: 'scatter', mode: 'lines+markers', fill: 'tozeroy', fillcolor: 'rgba(212,154,67,.18)', line: { color: C.gold, width: 3, shape: 'spline' }, marker: { size: 7, color: C.gold, line: { color: '#fff', width: 2 } }, hovertemplate: '%{y:,.0f} ' + T('thousand') + '<extra>' + T('lg_intl') + '</extra>' },
      { x: m, y: wn, name: T('lg_dom'), type: 'scatter', mode: 'lines+markers', fill: 'tozeroy', fillcolor: 'rgba(45,106,79,.20)', line: { color: C.f7, width: 3, shape: 'spline' }, marker: { size: 7, color: C.f7, line: { color: '#fff', width: 2 } }, hovertemplate: '%{y:,.0f} ' + T('thousand') + '<extra>' + T('lg_dom') + '</extra>' }
    ], lay({
      margin: { l: 52, r: 16, t: 28, b: 36 }, legend: { orientation: 'h', y: 1.14, x: 0 }, hovermode: 'x unified',
      xaxis: { gridcolor: C.grid, showline: false, fixedrange: true }, yaxis: { gridcolor: C.grid, zeroline: false, ticksuffix: 'K', fixedrange: true },
      annotations: [{ x: m[iMax], y: wn[iMax], text: T('peak') + ' ' + compact(wn[iMax] * 1000), showarrow: true, arrowhead: 0, arrowcolor: C.f8, ay: -34, bgcolor: C.f8, font: { color: '#fff', size: 11 }, borderpad: 4 }]
    }));

    var agg = {}; d.forEach(function (x) { agg[x.kategori] = (agg[x.kategori] || 0) + x.aktif; });
    var ks = Object.keys(agg), tot = ks.reduce(function (a, k) { return a + agg[k]; }, 0);
    plot('ch-land', [{
      type: 'pie', hole: .62, labels: ks.map(function (k) { return T(CATK[k] || 'cat_all'); }), values: ks.map(function (k) { return agg[k]; }), sort: true,
      marker: { colors: [C.f8, C.gold, C.s5, C.s4, C.s2], line: { color: '#fff', width: 3 } }, textinfo: 'percent', textfont: { color: '#fff', size: 12 },
      hovertemplate: '%{label}<br>%{value:,.0f} ' + T('visitors') + '<extra></extra>'
    }], lay({
      margin: { l: 8, r: 8, t: 8, b: 8 }, showlegend: true, legend: { orientation: 'h', y: -0.08, font: { size: 11 } },
      annotations: [{ text: '<b>' + compact(tot) + '</b><br><span style="font-size:11px;color:#3d5a4c">' + esc(T('total')) + '</span>', showarrow: false, font: { size: 20, color: C.f8 } }]
    }));

    var top = d.slice().sort(function (a, b) { return a.indeks - b.indeks; });
    plot('ch-top', [{
      type: 'bar', orientation: 'h', x: top.map(function (x) { return x.indeks; }),
      y: top.map(function (x) { return x.nama + (x.scope === 'international' ? ' 🌍' : ' 🇮🇩'); }),
      marker: { color: top.map(function (x) { return VULN[x.vuln].c; }), line: { width: 0 } },
      text: top.map(function (x) { return num(x.indeks, 1); }), textposition: 'outside', cliponaxis: false,
      hovertemplate: '%{y}<br>' + T('safety_index') + ': %{x:.1f}<extra></extra>'
    }], lay({
      margin: { l: 195, r: 38, t: 6, b: 28 }, xaxis: { range: [25, 102], gridcolor: C.grid, fixedrange: true },
      yaxis: { automargin: true, fixedrange: true, tickfont: { size: 11 } }, bargap: .32
    }));
  }

  // ---- MODERN GOOGLE-MAPS-STYLE MAP & DESCRIPTIVE ANALYSIS -------------------
  var TILE_STYLES = {
    road: { url: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', attr: '&copy; OpenStreetMap contributors' },
    sat: { url: 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}', attr: '&copy; Esri World Imagery' }
  };

  function setMapStyle(st) {
    if (!map || !TILE_STYLES[st]) return;
    curStyle = st;
    if (tileLayer) map.removeLayer(tileLayer);
    tileLayer = L.tileLayer(TILE_STYLES[st].url, { attribution: TILE_STYLES[st].attr, maxZoom: 18 }).addTo(map);
    Array.prototype.forEach.call(document.querySelectorAll('.style-btn'), function (b) {
      b.classList.toggle('on', b.getAttribute('data-style') === st);
    });
  }

  function ensureMap() {
    if (map) return true;
    var el = $('map');
    if (!window.L) { el.innerHTML = '<div class="note warn" style="margin:20px">' + esc(T('map_offline')) + '</div>'; return false; }
    el.innerHTML = '';
    map = L.map('map', { zoomControl: false, scrollWheelZoom: true, worldCopyJump: true }).setView([10, 45], 2);
    L.control.zoom({ position: 'bottomright' }).addTo(map);
    tileLayer = L.tileLayer(TILE_STYLES.road.url, { attribution: TILE_STYLES.road.attr, maxZoom: 18 }).addTo(map);
    layers.halo = L.layerGroup().addTo(map);
    layers.nat = L.layerGroup().addTo(map);
    layers.intl = L.layerGroup().addTo(map);
    layers.res = L.layerGroup().addTo(map);
    return true;
  }

  function makePinIcon(col, label, isIntl) {
    var sz = isIntl ? 30 : 26;
    var bg = col;
    var ring = isIntl ? 'box-shadow:0 0 0 3px rgba(239,68,68,.25), 0 4px 10px rgba(0,0,0,.35);' : 'box-shadow:0 3px 8px rgba(0,0,0,.35);';
    return L.divIcon({
      className: '',
      iconSize: [sz, sz],
      iconAnchor: [sz / 2, sz],
      popupAnchor: [0, -sz + 2],
      html: '<div class="gm-pin" style="width:' + sz + 'px;height:' + sz + 'px;background:' + bg + ';' + ring + '"><span>' + esc(label) + '</span></div>'
    });
  }

  function popupDest(d) {
    var v = VULN[d.vuln];
    var flag = d.scope === 'international' ? '🌍 International' : '🇮🇩 Indonesia';
    return '<h4>' + esc(d.nama) + '</h4>' +
      '<div style="margin-bottom:6px"><span class="badge ' + v.b + '">' + esc(T(v.k)) + '</span>' +
      '<span class="badge">' + esc(T('safety_index')) + ': ' + num(d.indeks, 1) + '/100</span>' +
      '<span class="badge grey">' + flag + '</span></div>' +
      '<p style="margin:6px 0 4px"><b>' + esc(T('risk_factor')) + ':</b> ' + esc(riskText(d)) + '</p>' +
      '<p style="margin:4px 0;color:#7a5517"><b>' + esc(T('opportunity')) + ':</b> ' + esc(bizText(d)) + '</p>' +
      '<p style="margin:4px 0 0;font-size:11.5px;color:#475569"><b>' + esc(T('source')) + ':</b> ' + esc(d.sumber_data) + ' &middot; <b>Spend:</b> ' + money(d.spend_usd, false) + '</p>';
  }

  function popupHot(h) {
    var v = VULN[h.level];
    return '<h4>' + esc(h.name) + '</h4><span class="badge ' + v.b + '">' + esc(T(v.k)) + '</span><span class="badge grey">' + esc(h.country) + '</span>' +
      '<p style="margin:8px 0 3px"><b>' + esc(T('evidence')) + ':</b> ' + esc(LANG === 'id' ? h.finding_id : h.finding_en) + '</p>' +
      '<p style="margin:0;color:#3d5a4c"><b>' + esc(T('source')) + ':</b> ' + esc(h.source) + '</p>';
  }

  function rMap() {
    renderQuadrant(); renderVuln(); renderPriority(); renderDescriptive();
    if (!ensureMap()) return;
    layers.halo.clearLayers(); layers.nat.clearLayers(); layers.intl.clearLayers(); layers.res.clearLayers(); markers = {};
    var pts = [];
    S.dest.forEach(function (d) {
      var col = VULN[d.vuln].c;
      var isIntl = d.scope === 'international';
      pts.push([d.lat, d.lon]);
      L.circle([d.lat, d.lon], {
        radius: (100 - d.indeks) * (isIntl ? 6500 : 2800),
        stroke: true, color: col, weight: 1, opacity: 0.45,
        fillColor: col, fillOpacity: .15, interactive: false
      }).addTo(layers.halo);

      var mk = L.marker([d.lat, d.lon], { icon: makePinIcon(col, Math.round(d.indeks), isIntl) })
        .bindPopup(popupDest(d), { maxWidth: 320 })
        .bindTooltip('<b>' + esc(d.nama) + '</b> (' + num(d.indeks, 1) + ')', { direction: 'top', offset: [0, -24] });

      mk.addTo(isIntl ? layers.intl : layers.nat);
      markers['d' + d.id] = mk;
    });

    S.hot.forEach(function (h) {
      var col = VULN[h.level].c;
      var ic = L.divIcon({
        className: '', iconSize: [20, 20], iconAnchor: [10, 10],
        html: '<div style="width:14px;height:14px;margin:3px;transform:rotate(45deg);background:' + col + ';border:2px solid #fff;box-shadow:0 0 0 1.5px #081c15"></div>'
      });
      var mk = L.marker([h.lat, h.lon], { icon: ic }).bindPopup(popupHot(h), { maxWidth: 300 }).bindTooltip(h.name, { direction: 'top' });
      mk.addTo(layers.res); markers['h' + h.id] = mk;
    });

    ['halo', 'nat', 'intl', 'res'].forEach(function (k) {
      var on = show[k];
      if (on && !map.hasLayer(layers[k])) layers[k].addTo(map);
      if (!on && map.hasLayer(layers[k])) map.removeLayer(layers[k]);
    });

    setTimeout(function () {
      map.invalidateSize();
      if (pts.length) map.fitBounds(L.latLngBounds(pts).pad(0.22), { maxZoom: 6 });
    }, 90);
  }

  function renderDescriptive() {
    var ds = S.desc;
    var el = $('desc-analysis');
    if (!el || !ds) return;
    var narrative = LANG === 'id' ? ds.text_id : ds.text_en;
    el.innerHTML =
      '<h3>📊 ' + esc(T('desc_title')) + '</h3>' +
      '<div class="desc-grid">' +
        '<div class="desc-stat"><div class="dlb">' + esc(T('desc_n')) + '</div><div class="dvl">' + ds.n + ' (' + ds.n_nat + ' ID / ' + ds.n_intl + ' Global)</div></div>' +
        '<div class="desc-stat"><div class="dlb">' + esc(T('desc_mean_safe')) + '</div><div class="dvl">' + num(ds.mean_safe, 2) + ' / 100</div></div>' +
        '<div class="desc-stat"><div class="dlb">' + esc(T('desc_sd_safe')) + ' &middot; ' + esc(T('desc_med_safe')) + '</div><div class="dvl">' + num(ds.sd_safe, 2) + ' &middot; ' + num(ds.med_safe, 1) + ' (IQR ' + num(ds.iqr_safe, 1) + ')</div></div>' +
        '<div class="desc-stat"><div class="dlb">' + esc(T('desc_mean_spend')) + '</div><div class="dvl">' + money(ds.mean_spend_usd, true) + '</div></div>' +
      '</div>' +
      '<p style="margin:0;font-size:13px;color:var(--ink);line-height:1.6">' + esc(narrative) + '</p>';
  }

  function renderPriority() {
    var all = S.dest.slice().sort(function (a, b) { return a.indeks - b.indeks; });
    var q = (($('prio-search') && $('prio-search').value) || '').trim().toLowerCase();
    var risk = ($('prio-risk') && $('prio-risk').value) || 'all';
    var d = all.filter(function (x) {
      var hay = [x.nama, x.wilayah, x.zona, riskText(x), bizText(x), x.sumber_data].join(' ').toLowerCase();
      return (!q || hay.indexOf(q) >= 0) && (risk === 'all' || x.vuln === risk);
    });
    if ($('prio-count')) $('prio-count').textContent = 'Menampilkan ' + d.length + ' dari ' + all.length + ' destinasi (nasional + global)';
    if (!d.length) { $('prio').innerHTML = '<div class="note">Tidak ada daerah yang sesuai dengan pencarian atau tingkat kerawanan.</div>'; return; }
    $('prio').innerHTML = d.map(function (x, i) {
      var badgeFlag = x.scope === 'international' ? '🌍' : '🇮🇩';
      return '<div class="prio-item" data-m="d' + x.id + '"><div class="prio-rank" style="background:' + VULN[x.vuln].c + '">' + (i + 1) + '</div><div><div class="prio-name">' + badgeFlag + ' ' + esc(x.nama) + ' <span class="badge ' + VULN[x.vuln].b + '">' + esc(x.vuln) + ' · ' + num(x.indeks, 1) + '</span></div>' +
        '<div class="prio-text"><b>Wilayah/Zona:</b> ' + esc(x.wilayah || '-') + ' / ' + esc(x.zona || '-') + '</div>' +
        '<div class="prio-text">' + esc(riskText(x)) + '</div><div class="prio-text"><b>' + esc(T('intervene')) + ':</b> ' + esc(bizText(x)) + '</div></div></div>';
    }).join('');
  }

  function renderQuadrant() {
    var d = S.dest; if (!d.length) { plot('ch-quad', [], lay({})); return; }
    var xs = d.map(function (x) { return x.indeks; }), ys = d.map(function (x) { return x.aktif / 1000; });
    var x0 = Math.min.apply(null, xs) - 4, x1 = Math.max.apply(null, xs) + 4, ym = mean(ys), ymax = Math.max.apply(null, ys) * 1.15;
    var cut = 72;
    plot('ch-quad', [{
      type: 'scatter', mode: 'markers+text', x: xs, y: ys,
      text: d.map(function (x) { return x.nama.split(',')[0].split('&')[0].trim(); }),
      textposition: 'top center', textfont: { size: 9.5, color: C.ink },
      marker: { size: d.map(function (x) { return 10 + (100 - x.indeks) * .22; }), color: d.map(function (x) { return VULN[x.vuln].c; }), opacity: .88, line: { color: '#fff', width: 2 } },
      customdata: d.map(function (x) { return [T(VULN[x.vuln].k), x.nama]; }),
      hovertemplate: '<b>%{customdata[1]}</b><br>' + T('safety_index') + ': %{x:.1f}<br>' + T('ylab_visitors') + ': %{y:,.0f}<br>%{customdata[0]}<extra></extra>'
    }], lay({
      margin: { l: 72, r: 24, t: 24, b: 76 }, showlegend: false,
      xaxis: { title: { text: T('xlab_safety'), standoff: 14 }, automargin: true, range: [x0, x1], gridcolor: C.grid, zeroline: false, fixedrange: true },
      yaxis: { title: { text: T('ylab_visitors'), standoff: 12 }, automargin: true, range: [0, ymax], gridcolor: C.grid, zeroline: false, fixedrange: true },
      shapes: [
        { type: 'rect', xref: 'x', yref: 'y', x0: x0, x1: cut, y0: ym, y1: ymax, fillcolor: 'rgba(239,68,68,.06)', line: { width: 0 }, layer: 'below' },
        { type: 'rect', xref: 'x', yref: 'y', x0: cut, x1: x1, y0: ym, y1: ymax, fillcolor: 'rgba(16,185,129,.08)', line: { width: 0 }, layer: 'below' },
        { type: 'line', x0: cut, x1: cut, y0: 0, y1: ymax, line: { color: C.f7, width: 1.5, dash: 'dot' } },
        { type: 'line', x0: x0, x1: x1, y0: ym, y1: ym, line: { color: C.f7, width: 1.5, dash: 'dot' } }
      ],
      annotations: [
        { xref: 'paper', yref: 'paper', x: .99, y: .99, xanchor: 'right', yanchor: 'top', text: T('q_safe_pop'), showarrow: false, font: { size: 11, color: C.f7 } },
        { xref: 'paper', yref: 'paper', x: .01, y: .99, xanchor: 'left', yanchor: 'top', text: T('q_risk_pop'), showarrow: false, font: { size: 11, color: C.high } },
        { xref: 'paper', yref: 'paper', x: .99, y: .02, xanchor: 'right', yanchor: 'bottom', text: T('q_safe_niche'), showarrow: false, font: { size: 11, color: C.ink } },
        { xref: 'paper', yref: 'paper', x: .01, y: .02, xanchor: 'left', yanchor: 'bottom', text: T('q_risk_niche'), showarrow: false, font: { size: 11, color: C.ink } }
      ]
    }));
  }

  function renderVuln() {
    var lv = ['Rendah', 'Sedang', 'Tinggi'], cnt = groupCount(S.dest, function (x) { return x.vuln; });
    plot('ch-vuln', [{
      type: 'bar', x: lv.map(function (k) { return T(VULN[k].k); }), y: lv.map(function (k) { return cnt[k] || 0; }),
      marker: { color: lv.map(function (k) { return VULN[k].c; }), line: { width: 0 } },
      text: lv.map(function (k) { return (cnt[k] || 0) + ' ' + T('sites'); }), textposition: 'outside', cliponaxis: false, hovertemplate: '%{x}: %{y}<extra></extra>'
    }], lay({ margin: { l: 36, r: 8, t: 22, b: 36 }, yaxis: { gridcolor: C.grid, dtick: 2, rangemode: 'tozero', fixedrange: true }, xaxis: { fixedrange: true }, bargap: .45 }));
  }

  // ---- BUSINESS & ROI (CAPPED AT 100%) ---------------------------------------
  function rBusiness() {
    updateCurrencyLabels();
    var arch = S.corpus, opp = arch.filter(function (r) { return r.Peluang_Bisnis; });
    var byDim = groupCount(opp, function (r) { return r.Dimensi_Keamanan; });
    var dims = Object.keys(byDim).sort(function (a, b) { return byDim[b] - byDim[a]; });
    $('biz-k1').textContent = opp.length; $('biz-k2').textContent = dims.length; $('biz-k3').textContent = arch.length + ' / ' + S.corpus.length;
    var b = S.biz;
    var cu = CURR[LANG] || CURR.en;
    if ($('biz-adr-conv')) $('biz-adr-conv').textContent = '= ' + money(b ? b.adr_usd : 120, false) + ' / malam';
    if ($('biz-cap-conv')) $('biz-cap-conv').textContent = '= ' + money(b ? b.capex_usd : 45000, true);

    $('biz-k4').textContent = b ? (b.payback == null || b.payback > 50 ? T('never') : num(b.payback, 1) + ' ' + T('years')) : '-';
    if (b) {
      $('calc-rev').textContent = money(b.add_rev, true);
      $('calc-roi').textContent = num(b.roi, 1) + '%';
      $('calc-pay').textContent = (b.payback == null || b.payback > 50) ? T('never') : num(b.payback, 1) + ' ' + T('years');
      var baseConv = b.base * cu.rate;
      var cptedConv = b.cpted * cu.rate;
      plot('ch-biz-rev', [{
        type: 'bar', x: [T('baseline'), T('cpted')], y: [baseConv, cptedConv],
        marker: { color: [C.s4, C.f7], line: { width: 0 } },
        text: [money(b.base, true), money(b.cpted, true)], textposition: 'outside', cliponaxis: false,
        hovertemplate: '%{y:,.0f}<extra></extra>'
      }], lay({
        margin: { l: 75, r: 10, t: 24, b: 36 },
        yaxis: { gridcolor: C.grid, tickprefix: cu.sym, tickformat: '~s', fixedrange: true, rangemode: 'tozero' },
        xaxis: { fixedrange: true }, bargap: .5
      }));
    }
    plot('ch-biz-dim', [{
      type: 'bar', orientation: 'h', x: dims.map(function (k) { return byDim[k]; }), y: dims,
      marker: { color: [C.f8, C.f7, C.f6, C.s5, C.s4, C.s2, C.s5], line: { width: 0 } },
      text: dims.map(function (k) { return byDim[k]; }), textposition: 'outside', cliponaxis: false,
      hovertemplate: '%{y}: %{x} ' + T('opportunities') + '<extra></extra>'
    }], lay({ margin: { l: 210, r: 30, t: 6, b: 28 }, yaxis: { automargin: true, autorange: 'reversed', fixedrange: true }, xaxis: { gridcolor: C.grid, dtick: 1, fixedrange: true }, bargap: .35 }));

    var h = '';
    dims.forEach(function (k) {
      h += '<section class="biz-opportunity-group"><h4>' + esc(k) + ' <span class="badge">' + byDim[k] + ' peluang</span></h4><div class="biz-opportunity-grid">';
      opp.filter(function (r) { return r.Dimensi_Keamanan === k; }).forEach(function (r) {
        h += '<article class="biz-opportunity-card"><div class="opp-title">' + esc(r.Judul_Artikel || r.Judul || 'Artikel Riset') + '</div><div class="opp-body">' + esc(r.Peluang_Bisnis) + '</div><div class="opp-meta"><span class="opp-source">Artikel #' + esc(r.Nomor_Artikel || '-') + '</span><span class="opp-source">' + esc(r.Region_Geografis || 'Wilayah tidak tercatat') + '</span></div></article>';
      });
      h += '</div></section>';
    });
    $('biz-cat').innerHTML = h;

    var byRegion = groupCount(opp, function (r) { return r.Region_Geografis || 'Wilayah belum tercatat'; });
    var regions = Object.keys(byRegion).sort(function (a, b) { return byRegion[b] - byRegion[a]; });
    plot('ch-biz-region', [{ type: 'bar', orientation: 'h', x: regions.map(function (k) { return byRegion[k]; }), y: regions,
      marker: { color: C.gold }, text: regions.map(function (k) { return byRegion[k]; }), textposition: 'outside', cliponaxis: false,
      hovertemplate: '%{y}: %{x} ' + T('opportunities') + '<extra></extra>'
    }], lay({ margin: { l: 160, r: 28, t: 6, b: 28 }, xaxis: { gridcolor: C.grid, dtick: 1, fixedrange: true }, yaxis: { automargin: true, autorange: 'reversed', fixedrange: true }, bargap: .35 }));
    var rh = '';
    regions.forEach(function (region) {
      rh += '<details style="margin-bottom:8px"><summary style="cursor:pointer;font-weight:700;color:#1b4332">' + esc(region) + ' <span class="badge">' + byRegion[region] + '</span></summary><ul class="plain">';
      opp.filter(function (r) { return (r.Region_Geografis || 'Wilayah belum tercatat') === region; }).forEach(function (r) {
        rh += '<li><b>' + esc(r.Judul_Artikel || r.Judul) + ':</b> ' + esc(r.Peluang_Bisnis) + '</li>';
      });
      rh += '</ul></details>';
    });
    if ($('biz-region-cat')) $('biz-region-cat').innerHTML = rh;
  }

  // ---- 2D REGRESSION SIMULATION ----------------------------------------------
  function rReg2d() {
    var r = S.reg2d; if (!r) return;
    var cu = CURR[LANG] || CURR.en;
    var xMult = r.x === 'x2' ? cu.rate : 1;
    var xlab = r.x === 'x1' ? T('reg2d_x_safe') : (T('reg2d_x_spend'));
    var ylab = r.y === 'occ' ? T('reg_y_occ') : T('reg_y_vis');

    var xg = r.xg.map(function (v) { return v * xMult; });
    var obsX = r.obs.x.map(function (v) { return v * xMult; });
    var scX = r.scen.x * xMult;

    var data = [
      {
        type: 'scatter', mode: 'lines', x: xg.concat(xg.slice().reverse()),
        y: r.upr.concat(r.lwr.slice().reverse()),
        fill: 'toself', fillcolor: 'rgba(64,145,108,0.16)', line: { color: 'transparent' },
        name: T('reg2d_band'), hoverinfo: 'skip'
      },
      {
        type: 'scatter', mode: 'lines', x: xg, y: r.fit,
        name: T('reg2d_line'), line: { color: C.f7, width: 3 },
        hovertemplate: 'X: %{x:,.1f}<br>Ŷ: %{y:.2f}<extra>' + T('reg2d_line') + '</extra>'
      },
      {
        type: 'scatter', mode: 'markers+text', name: T('reg_obs'),
        x: obsX, y: r.obs.y,
        text: r.obs.name.map(function (n) { return n.split(',')[0].split('&')[0].trim(); }),
        textposition: 'top center', textfont: { size: 9.5, color: C.ink },
        marker: {
          size: 10,
          color: r.obs.scope.map(function (sc) { return sc === 'international' ? C.high : C.gold; }),
          line: { color: '#fff', width: 2 }
        },
        customdata: r.obs.name,
        hovertemplate: '<b>%{customdata}</b><br>X: %{x:,.1f}<br>Y: %{y:.1f}<extra></extra>'
      },
      {
        type: 'scatter', mode: 'markers', name: T('reg_you'),
        x: [scX], y: [r.scen.fit],
        marker: { size: 14, color: C.f9, symbol: 'diamond', line: { color: '#fff', width: 2 } },
        hovertemplate: '<b>' + T('reg_you') + '</b><br>X: %{x:,.1f}<br>Ŷ: %{y:.2f}<extra></extra>'
      }
    ];

    plot('ch-2d', data, lay({
      margin: { l: 56, r: 20, t: 20, b: 50 },
      legend: { orientation: 'h', y: 1.12, x: 0 },
      xaxis: { title: xlab, gridcolor: C.grid, zeroline: false },
      yaxis: { title: ylab, gridcolor: C.grid, zeroline: false }
    }));

    var rows = r.coef.map(function (c, idx) {
      var nm = idx === 0 ? T('reg_intercept') : stripParen(xlab);
      var estVal = idx === 1 ? (c.est / xMult) : c.est;
      var seVal = idx === 1 ? (c.se / xMult) : c.se;
      return '<tr><td>' + esc(nm) + '</td><td>' + num(estVal, 4) + '</td><td>' + num(seVal, 4) + '</td><td>' + (c.p < 0.001 ? '&lt;0.001' : num(c.p, 3)) + '</td></tr>';
    }).join('');
    $('reg2-table').innerHTML = '<table class="t"><thead><tr><th>' + esc(T('reg_term')) + '</th><th>' + esc(T('reg_est')) + '</th><th>' + esc(T('reg_se')) + '</th><th>' + esc(T('reg_p')) + '</th></tr></thead><tbody>' + rows + '</tbody></table>';
    $('reg2-fit').innerHTML = '<span class="badge">R² = ' + num(r.r2, 3) + '</span><span class="badge">r = ' + num(r.corr, 3) + '</span><span class="badge">p = ' + (r.fp < 0.001 ? '&lt;0.001' : num(r.fp, 3)) + '</span><span class="badge grey">' + esc(T('reg_n')) + ' = ' + r.n + '</span>';
    $('reg2-pred').textContent = num(r.scen.fit, 1) + (r.y === 'occ' ? '%' : ' ' + T('thousand'));
    $('reg2-ci').textContent = T('reg_ci') + ': ' + num(r.scen.lwr, 1) + ' - ' + num(r.scen.upr, 1);
  }

  // ---- 3D REGRESSION SIMULATION ----------------------------------------------
  function rReg() {
    var r = S.reg; if (!r) return;
    updateCurrencyLabels();
    var cu = CURR[LANG] || CURR.en;
    var zlab = r.y === 'occ' ? T('reg_y_occ') : T('reg_y_vis');
    var x2gConv = r.x2g.map(function (v) { return v * cu.rate; });
    var obsX2Conv = r.obs.x2.map(function (v) { return v * cu.rate; });
    var scX2Conv = r.scen.x2 * cu.rate;

    var lx = [], ly = [], lz = [];
    r.obs.x1.forEach(function (x, i) {
      lx.push(x, x, null);
      ly.push(obsX2Conv[i], obsX2Conv[i], null);
      lz.push(r.obs.y[i], r.obs.fit[i], null);
    });
    var zmin = Math.min.apply(null, [].concat.apply([], r.z)), sc = r.scen;
    var data = [
      {
        type: 'surface', x: r.x1g, y: x2gConv, z: r.z, name: T('reg_surface'), showscale: false, opacity: .92,
        colorscale: [[0, '#1b4332'], [.3, '#40916c'], [.6, '#74c69d'], [.85, '#faedcd'], [1, '#d49a43']],
        contours: { z: { show: true, usecolormap: true, highlightcolor: '#fff', project: { z: true } } },
        hovertemplate: 'X1 %{x:.1f}<br>X2 ' + cu.sym + '%{y:,.0f}<br>Y %{z:.1f}<extra>' + T('reg_surface') + '</extra>'
      },
      { type: 'scatter3d', mode: 'lines', x: lx, y: ly, z: lz, line: { color: 'rgba(8,28,21,.5)', width: 2.5 }, hoverinfo: 'skip', showlegend: false },
      {
        type: 'scatter3d', mode: 'markers', name: T('reg_obs'), x: r.obs.x1, y: obsX2Conv, z: r.obs.y, text: r.obs.name,
        marker: { size: 6, color: r.obs.scope.map(function (s) { return s === 'international' ? C.high : C.gold; }), line: { color: '#fff', width: 1.5 } },
        hovertemplate: '<b>%{text}</b><br>X1 %{x:.1f}<br>X2 ' + cu.sym + '%{y:,.0f}<br>Y %{z:.1f}<extra></extra>'
      },
      { type: 'scatter3d', mode: 'lines', x: [sc.x1, sc.x1], y: [scX2Conv, scX2Conv], z: [zmin, sc.fit], line: { color: C.f9, width: 4, dash: 'dash' }, hoverinfo: 'skip', showlegend: false },
      {
        type: 'scatter3d', mode: 'markers', name: T('reg_you'), x: [sc.x1], y: [scX2Conv], z: [sc.fit],
        marker: { size: 9, color: C.f9, symbol: 'diamond', line: { color: '#fff', width: 2 } },
        hovertemplate: T('reg_you') + '<br>Y %{z:.1f}<extra></extra>'
      }
    ];
    plot('ch-3d', data, lay({
      margin: { l: 0, r: 0, t: 0, b: 0 }, uirevision: 'keep', legend: { orientation: 'h', y: 0.02, x: 0.02, bgcolor: 'rgba(255,255,255,.75)' },
      scene: {
        camera: { eye: { x: 1.55, y: -1.55, z: 0.85 } }, aspectmode: 'cube',
        xaxis: { title: stripParen(T('reg_x1')), backgroundcolor: '#f3f8f5', gridcolor: '#dfe9e3', showbackground: true },
        yaxis: { title: stripParen(T('reg_x2')) + '', backgroundcolor: '#f3f8f5', gridcolor: '#dfe9e3', showbackground: true },
        zaxis: { title: zlab, backgroundcolor: '#eef5f0', gridcolor: '#dfe9e3', showbackground: true }
      }
    }), { displaylogo: false, responsive: true, modeBarButtonsToRemove: ['toImage', 'sendDataToCloud'] });

    var names = { '(Intercept)': T('reg_intercept'), x1: stripParen(T('reg_x1')), x2: stripParen(T('reg_x2')) + '' };
    var rows = r.coef.map(function (c) {
      var est = c.term === 'x2' ? (c.est / cu.rate) : c.est;
      var se = c.term === 'x2' ? (c.se / cu.rate) : c.se;
      return '<tr><td>' + esc(names[c.term] || c.term) + '</td><td>' + num(est, 4) + '</td><td>' + num(se, 4) + '</td><td>' + (c.p < 0.001 ? '&lt;0.001' : num(c.p, 3)) + '</td></tr>';
    }).join('');
    $('reg-table').innerHTML = '<table class="t"><thead><tr><th>' + esc(T('reg_term')) + '</th><th>' + esc(T('reg_est')) + '</th><th>' + esc(T('reg_se')) + '</th><th>' + esc(T('reg_p')) + '</th></tr></thead><tbody>' + rows + '</tbody></table>';
    $('reg-fit').innerHTML = '<span class="badge">R² = ' + num(r.r2, 3) + '</span><span class="badge">adj. R² = ' + num(r.adjr2, 3) + '</span><span class="badge">p(F) = ' + (r.fp < 0.001 ? '&lt;0.001' : num(r.fp, 3)) + '</span><span class="badge grey">' + esc(T('reg_n')) + ' = ' + r.n + '</span>';
    $('reg-pred').textContent = num(sc.fit, 1) + (r.y === 'occ' ? '%' : ' ' + T('thousand'));
    $('reg-ci').textContent = T('reg_ci') + ': ' + num(sc.lwr, 1) + ' - ' + num(sc.upr, 1);
  }

  // ---- RESEARCH --------------------------------------------------------------
  function fillSelect(id, vals, cur) {
    var h = '<option value="all">' + esc(T('all')) + '</option>' + vals.map(function (v) { return '<option value="' + esc(v) + '">' + esc(v) + '</option>'; }).join('');
    var el = $(id); el.innerHTML = h; el.value = cur;
  }
  function filteredCorpus() {
    return S.corpus.filter(function (r) {
      if (rf.method !== 'all' && methodGroup(r.Kategori_Metode) !== rf.method) return false;
      if (rf.dim !== 'all' && r.Dimensi_Keamanan !== rf.dim) return false;
      if (rf.region !== 'all' && r.Region_Geografis !== rf.region) return false;
      if (rf.src === 'detailed' && !hasDetailedMethod(r)) return false;
      if (rf.src === 'catalog' && hasDetailedMethod(r)) return false;
      if (rf.q) { var q = rf.q.toLowerCase(); var hay = [r.Judul_Artikel, r.Penulis, r.Fokus_Topik_Utama, r.Peluang_Bisnis, r.Region_Geografis, r.Temuan_Utama].join(' ').toLowerCase(); if (hay.indexOf(q) < 0) return false; }
      return true;
    });
  }
  function rResearch() {
    var c = S.corpus; if (!c.length) return;
    var key = LANG + c.length;
    if (resBuilt !== key) {
      var uniq = function (f) { var s = {}; c.forEach(function (r) { s[f(r)] = 1; }); return Object.keys(s).sort(); };
      fillSelect('rf-method', uniq(function (r) { return methodGroup(r.Kategori_Metode); }), rf.method);
      fillSelect('rf-dim', uniq(function (r) { return r.Dimensi_Keamanan; }), rf.dim);
      fillSelect('rf-region', uniq(function (r) { return r.Region_Geografis; }), rf.region);
      var so = $('rf-src'); so.innerHTML = '<option value="all">' + esc(T('all')) + '</option><option value="detailed">Informasi metode tersedia</option><option value="catalog">Katalog referensi</option>'; so.value = rf.src;
      resBuilt = key;
      var mg = groupCount(c, function (r) { return methodGroup(r.Kategori_Metode); }), mk = Object.keys(mg).sort(function (a, b) { return mg[a] - mg[b]; });
      plot('ch-rm', [{ type: 'bar', orientation: 'h', x: mk.map(function (k) { return mg[k]; }), y: mk, marker: { color: C.f7 }, text: mk.map(function (k) { return mg[k]; }), textposition: 'outside', cliponaxis: false, hovertemplate: '%{y}: %{x}<extra></extra>' }],
        lay({ margin: { l: 130, r: 28, t: 6, b: 28 }, xaxis: { gridcolor: C.grid, fixedrange: true }, yaxis: { automargin: true, fixedrange: true }, bargap: .35 }));
      var yg = groupCount(c, function (r) { return r.Tahun; }), yk = Object.keys(yg).sort();
      plot('ch-ry', [{ type: 'bar', x: yk, y: yk.map(function (k) { return yg[k]; }), marker: { color: yk.map(function (k) { return +k >= 2024 ? C.gold : C.s5; }) }, hovertemplate: '%{x}: %{y}<extra></extra>' }],
        lay({ margin: { l: 32, r: 8, t: 8, b: 40 }, xaxis: { type: 'category', tickangle: -45, fixedrange: true }, yaxis: { gridcolor: C.grid, dtick: 1, fixedrange: true }, bargap: .3 }));
      var rg = groupCount(c, function (r) { return r.Region_Geografis; }), rk = Object.keys(rg).sort(function (a, b) { return rg[a] - rg[b]; }).slice(-8);
      plot('ch-rr', [{ type: 'bar', orientation: 'h', x: rk.map(function (k) { return rg[k]; }), y: rk, marker: { color: C.s5 }, text: rk.map(function (k) { return rg[k]; }), textposition: 'outside', cliponaxis: false, hovertemplate: '%{y}: %{x}<extra></extra>' }],
        lay({ margin: { l: 130, r: 28, t: 6, b: 28 }, xaxis: { gridcolor: C.grid, fixedrange: true }, yaxis: { automargin: true, fixedrange: true }, bargap: .35 }));
    }
    drawCards();
  }
  function drawCards() {
    var list = filteredCorpus();
    $('rf-count').textContent = list.length + ' ' + T('shown_of') + ' ' + S.corpus.length + ' ' + T('shown');
    $('rcards').innerHTML = list.map(function (r) {
      return '<div class="rcard"><h4>#' + esc(r.Nomor_Artikel) + '. ' + esc(r.Judul_Artikel) + '</h4><div class="by">' + esc(r.Penulis) + ' (' + esc(r.Tahun) + ') &middot; ' + esc(r.Region_Geografis) + '</div>' +
        '<span class="badge">' + esc(r.Dimensi_Keamanan) + '</span><span class="badge grey">' + esc(r.Kategori_Metode) + '</span>' +
        (hasDetailedMethod(r) ? '<span class="badge gold">Informasi metode tersedia</span>' : '<span class="badge risk">Katalog referensi</span>') +
        '<div class="find"><b>' + esc(T('find')) + ':</b> ' + esc(r.Temuan_Utama) + '</div>' +
        (r.Peluang_Bisnis ? '<div class="biz"><b>' + esc(T('biz_opp')) + ':</b> ' + esc(r.Peluang_Bisnis) + '</div>' : '') +
        '<div style="margin-top:10px;text-align:end"><button class="btn" data-open="' + esc(r.Nomor_Artikel) + '">' + esc(T('open_details')) + '</button></div></div>';
    }).join('');
  }
  function openModal(no) {
    var r = S.corpus.filter(function (x) { return String(x.Nomor_Artikel) === String(no); })[0]; if (!r) return;
    var sec = function (k, v) { return v ? '<h5>' + esc(T(k)) + '</h5><p>' + esc(v) + '</p>' : ''; };
    var apa = r.Penulis + ' (' + r.Tahun + '). ' + r.Judul_Artikel + '.' + (r.Jurnal_Sumber ? ' ' + r.Jurnal_Sumber + '.' : '');
    $('modal-body').innerHTML = '<h2>' + esc(r.Judul_Artikel) + '</h2><p style="color:#3d5a4c">' + esc(r.Penulis) + ' (' + esc(r.Tahun) + ') &middot; ' + esc(r.Region_Geografis) + '</p>' +
      (!hasDetailedMethod(r) ? '<div class="note warn">' + esc(corpusStatus(r)) + '</div>' : '<div class="note">' + esc(corpusStatus(r)) + '</div>') +
      sec('focus', r.Fokus_Topik_Utama) + sec('method', r.Metode_Penelitian_Lengkap) + sec('sample', r.Sampel_dan_Populasi) + sec('collection', r.Teknik_Pengumpulan_Data) + sec('analysis', r.Analisis_Data) +
      sec('find', r.Temuan_Utama) + sec('journal', r.Jurnal_Sumber) + sec('validity', r.Validitas_Keterbatasan) + sec('biz_opp', r.Peluang_Bisnis) + (r.Folder_Arsip ? sec('folder', r.Folder_Arsip) : '') +
      '<h5>' + esc(T('apa')) + '</h5><div class="cite">' + esc(apa) + '</div><div style="text-align:end;margin-top:16px"><button class="btn" id="modal-close">' + esc(T('close')) + '</button></div>';
    $('modal-bg').classList.add('on');
  }

  // ---- CPTED -----------------------------------------------------------------
  function rCpted() {
    var cl = S.checklist; if (!cl.length) return;
    $('cp-list').innerHTML = cl.map(function (c) {
      return '<label><input type="checkbox" data-cp="' + c.id + '"' + (sel[c.id] ? ' checked' : '') + '><span><b>' + esc(c.area) + '</b> <span class="badge gold">' + c.bobot + '%</span><small>' + esc(LANG === 'id' ? c.fitur_id : c.fitur_en) + '</small></span></label>';
    }).join('');
    cptedScore();
  }
  function cptedScore() {
    var cl = S.checklist, sc = 0; cl.forEach(function (c) { if (sel[c.id]) sc += c.bobot; });
    var pred = sc >= 85 ? ['cpted_gold', 'gold'] : sc >= 60 ? ['cpted_silver', ''] : sc >= 40 ? ['cpted_bronze', 'med'] : ['cpted_urgent', 'risk'];
    var col = sc >= 85 ? C.f7 : sc >= 60 ? C.s5 : sc >= 40 ? C.med : C.high;
    plot('cp-gauge', [{
      type: 'indicator', mode: 'gauge+number', value: sc, number: { suffix: '%', font: { size: 40, color: document.body.classList.contains('theme-dark') ? '#ffffff' : C.f8, family: FONT } },
      gauge: {
        axis: { range: [0, 100], tickcolor: document.body.classList.contains('theme-dark') ? '#e8f5ec' : C.ink, tickfont: { color: document.body.classList.contains('theme-dark') ? '#f4fff7' : C.ink } }, bar: { color: col, thickness: .6 }, bgcolor: document.body.classList.contains('theme-dark') ? '#10291f' : '#fff', borderwidth: 0,
        steps: [{ range: [0, 40], color: '#fee2e2' }, { range: [40, 60], color: '#fef3c7' }, { range: [60, 85], color: '#e3f4ea' }, { range: [85, 100], color: '#c8ecd6' }]
      }
    }], lay({ margin: { l: 24, r: 24, t: 10, b: 0 } }));
    $('cp-pred').innerHTML = '<span class="badge ' + pred[1] + '" style="font-size:13px;padding:5px 14px">' + esc(T(pred[0])) + '</span>';
    var miss = cl.filter(function (c) { return !sel[c.id]; }).sort(function (a, b) { return b.bobot - a.bobot; }).slice(0, 4);
    $('cp-recs').innerHTML = miss.length ? miss.map(function (c) { return '<div class="note" style="margin:0 0 6px"><b>' + esc(c.area) + ':</b> ' + esc(LANG === 'id' ? c.fitur_id : c.fitur_en) + ' <span class="badge gold">+' + c.bobot + '%</span></div>'; }).join('') : '<div class="note">' + esc(T('cpted_all')) + '</div>';
  }

  // ---- DATA / ABOUT ----------------------------------------------------------
  function rData() {
    var d = S.dest;
    $('tb-dest').innerHTML = '<table class="t"><thead><tr><th>#</th><th>Scope</th><th>' + esc(T('nav_map')) + '</th><th>' + esc(T('f_zone')) + '</th><th>' + esc(T('safety_index')) + '</th><th>' + esc(T('risk_level')) + '</th><th>' + esc(T('desc_mean_spend')) + '</th><th>' + esc(T('risk_factor')) + '</th><th>' + esc(T('source')) + '</th></tr></thead><tbody>' +
      d.map(function (x, i) {
        return '<tr><td>' + (i + 1) + '</td><td>' + (x.scope === 'international' ? '🌍 Intl' : '🇮🇩 Nat') + '</td><td><b>' + esc(x.nama) + '</b></td><td>' + esc(T(ZONEK[x.zona] || 'zone_all')) + '</td><td>' + num(x.indeks, 1) + '</td><td><span class="badge ' + VULN[x.vuln].b + '">' + esc(T(VULN[x.vuln].k)) + '</span></td><td>' + money(x.spend_usd, false) + '</td><td>' + esc(riskText(x)) + '</td><td>' + esc(x.sumber_data) + '</td></tr>';
      }).join('') + '</tbody></table>';
    $('tb-corpus').innerHTML = '<table class="t"><thead><tr><th>No.</th><th>Judul Artikel</th><th>Penulis</th><th>Tahun</th><th>Wilayah</th><th>Metode</th><th>' + esc(T('res_source')) + '</th><th>' + esc(T('biz_opp')) + '</th></tr></thead><tbody>' +
      S.corpus.map(function (r) { return '<tr><td>' + esc(r.Nomor_Artikel) + '</td><td><b>' + esc(r.Judul_Artikel) + '</b></td><td>' + esc(r.Penulis) + '</td><td>' + esc(r.Tahun) + '</td><td>' + esc(r.Region_Geografis) + '</td><td>' + esc(r.Kategori_Metode) + '</td><td>' + (hasDetailedMethod(r) ? '<span class="badge gold">Metode tersedia</span>' : '<span class="badge risk">Katalog</span>') + '</td><td>' + esc(r.Peluang_Bisnis) + '</td></tr>'; }).join('') + '</tbody></table>';
    $('tb-cpted').innerHTML = '<table class="t"><thead><tr><th>ID</th><th>Area</th><th>CPTED</th><th>' + esc(T('weight')) + '</th></tr></thead><tbody>' +
      S.checklist.map(function (c) { return '<tr><td>' + c.id + '</td><td><b>' + esc(c.area) + '</b></td><td>' + esc(LANG === 'id' ? c.fitur_id : c.fitur_en) + '</td><td>' + c.bobot + '%</td></tr>'; }).join('') + '</tbody></table>';
  }
  function rAbout() {
    $('about-list').innerHTML = ['about_1', 'about_2', 'about_3', 'about_4', 'content_note'].map(function (k) { return '<li>' + esc(T(k)) + '</li>'; }).join('');
  }

  // ---- init ------------------------------------------------------------------
  function init() {
    $('lang-grid').innerHTML = LANGS.map(function (l) { return '<button class="lang-btn" data-l="' + l[0] + '">' + l[1] + '</button>'; }).join('');
    document.addEventListener('click', function (e) {
      var t = e.target.closest ? e.target : e.target.parentNode;
      var b;
      if ((b = t.closest('#theme-toggle'))) {
        document.body.classList.toggle('theme-dark');
        b.textContent = document.body.classList.contains('theme-dark') ? '☀  Light mode' : '☾  Dark mode';
        dirty[TAB] = true;
        renderActive();
      }
      else if ((b = t.closest('.lang-btn'))) applyLang(b.getAttribute('data-l'));
      else if ((b = t.closest('#mobile-nav-toggle'))) document.body.classList.toggle('nav-open');
      else if (t.id === 'mobile-nav-backdrop') document.body.classList.remove('nav-open');
      else if ((b = t.closest('#nav button'))) { showTab(b.getAttribute('data-tab')); document.body.classList.remove('nav-open'); }
      else if ((b = t.closest('[data-biz-pane]'))) { Array.prototype.forEach.call(document.querySelectorAll('[data-biz-pane]'), function(x){x.classList.toggle('on',x===b);}); Array.prototype.forEach.call(document.querySelectorAll('#tab-business .pane'), function(x){x.classList.toggle('on',x.id==='biz-pane-'+b.getAttribute('data-biz-pane'));}); if(b.getAttribute('data-biz-pane')==='roi'){dirty.business=true;renderActive();} }
      else if ((b = t.closest('[data-reg-view]'))) showTab(b.getAttribute('data-reg-view'));
      else if ((b = t.closest('[data-open]'))) openModal(b.getAttribute('data-open'));
      else if (t.closest('#modal-close') || t.id === 'modal-bg') $('modal-bg').classList.remove('on');
      else if ((b = t.closest('.prio-item'))) {
        var mk = markers[b.getAttribute('data-m')];
        if (mk && map) {
          map.flyTo(mk.getLatLng(), 7, { duration: .8 });
          setTimeout(function () { mk.openPopup(); }, 850);
          window.scrollTo({ top: $('map').offsetTop - 80, behavior: 'smooth' });
        }
      }
      else if ((b = t.closest('[data-layer]'))) {
        var k = b.getAttribute('data-layer');
        show[k] = !show[k];
        b.classList.toggle('on', show[k]);
        if (map) { var g = layers[k]; if (show[k]) g.addTo(map); else map.removeLayer(g); }
      }
      else if ((b = t.closest('[data-style]'))) {
        setMapStyle(b.getAttribute('data-style'));
      }
      else if ((b = t.closest('[data-scope]'))) {
        if (map) {
          if (b.getAttribute('data-scope') === 'world') map.setView([15, 20], 2);
          else map.setView([-2.5, 118], 5);
        }
      }
      else if ((b = t.closest('[data-pane]'))) {
        var p = b.getAttribute('data-pane');
        Array.prototype.forEach.call(document.querySelectorAll('[data-pane]'), function (x) { x.classList.toggle('on', x === b); });
        Array.prototype.forEach.call(document.querySelectorAll('.pane'), function (x) { x.classList.toggle('on', x.id === 'pane-' + p); });
      }
    });
    document.addEventListener('change', function (e) {
      var t = e.target;
      if (t.getAttribute && t.getAttribute('data-cp')) { sel[+t.getAttribute('data-cp')] = t.checked; cptedScore(); }
      else if (t.id === 'rf-method') { rf.method = t.value; drawCards(); }
      else if (t.id === 'rf-dim') { rf.dim = t.value; drawCards(); }
      else if (t.id === 'rf-region') { rf.region = t.value; drawCards(); }
      else if (t.id === 'rf-src') { rf.src = t.value; drawCards(); }
    });
    $('rf-q').addEventListener('input', function (e) { rf.q = e.target.value.trim(); drawCards(); });
    if ($('prio-search')) $('prio-search').addEventListener('input', renderPriority);
    if ($('prio-risk')) $('prio-risk').addEventListener('change', renderPriority);
    applyLang('id');
  }

  init();

  // ---- Shiny messages --------------------------------------------------------
  function bind() {
    Shiny.addCustomMessageHandler('wit_static', function (m) {
      S.corpus = m.corpus || []; S.checklist = m.checklist || []; S.hot = m.hot || [];
      resBuilt = ''; markDirty(['overview', 'map', 'business', 'research', 'cpted', 'data', 'about']);
    });
    Shiny.addCustomMessageHandler('wit_data', function (m) {
      S.dest = m.dest || []; S.trend = m.trend || []; S.year = m.year; S.desc = m.desc || null;
      markDirty(['overview', 'map', 'data']);
    });
    Shiny.addCustomMessageHandler('wit_reg2d', function (m) { S.reg2d = m; markDirty(['reg2d']); });
    Shiny.addCustomMessageHandler('wit_reg', function (m) { S.reg = m; markDirty(['reg']); });
    Shiny.addCustomMessageHandler('wit_biz', function (m) { S.biz = m; markDirty(['business']); });
    jQuery(document).on('shiny:connected', function () {
      Shiny.setInputValue('app_lang', LANG);
      Shiny.setInputValue('client_ready', Date.now());
    });
  }
  if (window.Shiny && window.jQuery) { bind(); }
})();
)-----"

ASSET_CSV <- r"-----(Nomor_Artikel,Judul_Artikel,Penulis,Tahun,Fokus_Topik_Utama,Metode_Penelitian_Lengkap,Sampel_dan_Populasi,Teknik_Pengumpulan_Data,Analisis_Data,Temuan_Utama,Kategori_Metode,Dimensi_Keamanan,Region_Geografis,Peluang_Bisnis,Sumber_Data,Folder_Arsip,Jurnal_Sumber,Validitas_Keterbatasan,Konteks_Lokasi
1,Towards Inclusive Hotel Interior Design: An Exploratory Analysis of Women Travelers's Preferences,Putu Ari Darmastuti,2025,"Desain interior hotel inklusif, preferensi wisatawan perempuan, elemen mikro-interior, keamanan dan kenyamanan spasial.",Exploratory descriptive design dengan pendekatan mixed-method (kuantitatif dan kualitatif).,29 responden perempuan valid usia 25-60 tahun dengan pengalaman menginap hotel untuk kerja/liburan.,"Survei online Google Form (14 pertanyaan: pilihan ganda, skala Likert, dan 1 pertanyaan terbuka).",Analisis kuantitatif (frekuensi dan persentase) dan analisis tematik kualitatif (induktif) dengan triangulasi.,"3 tema utama: Isyarat keselamatan visual, interior hangat (2700K-3000K), dan detail mikro-interior inklusif.",Mixed Methods,Spasial & Mikro-Interior,Asia-Pacific,"Sertifikasi CPTED Interior Hotel, potensi kenaikan ADR +18%",Arsip,Ghina,"Pendhapa Vol. 16, No. 1, June 2025, pp. 23-32","Validitas konstruk diperkuat dengan bahasa non-teknis dan triangulasi data.",Hotel / Industri Perhotelan
2,Research and Design for Hotel Security Experience for Women Traveling Alone,Hong-Jiao Wang & Chi-Hua Wu,2020,Pengalaman keamanan hotel untuk wanita solo traveler di Tiongkok berbasis User Journey Map dan Mirror Theory.,Mixed-method dan User Experience (UX) Design Research.,181 responden kuesioner valid dan 16 informan wawancara mendalam perempuan usia 18-26 tahun.,Kuesioner online dan wawancara mendalam semi-terstruktur tatap muka.,"Analisis statistik kuesioner, pemetaan User Journey Map, dan aplikasi Mirror Theory.","Inovasi lift dengan otentikasi biometrik, ambang pintu dengan kamera cerdas, dan tombol silent alarm darurat.",Mixed Methods & Design Research,Teknologi & Keamanan Fisik,East Asia,Pengembangan IoT smart hotel security & smart lock licensing,Arsip,Ghina,"IOP Conf. Ser.: Mater. Sci. Eng. 825","Verifikasi ganda data kuantitatif dan kualitatif.",Tiongkok
3,Eksplorasi Pengalaman terhadap Risiko Berwisata pada Konsumen Wisata Perempuan di Indonesia,"Peni Zulandari Suroto, Maria Zefanya Sampe, Made Handijaya Dewantara",2020,Pengalaman risiko wisata domestik oleh konsumen perempuan di Indonesia berdasarkan 6 dimensi risiko Carballo & Yang.,Kualitatif deskriptif fenomenologis.,9 informan perempuan WNI usia 22-54 tahun.,Focus Group Discussion (FGD) terstruktur mendalam.,"Reduksi data, pengkodean kata per kata, dan analisis tematik naratif.","Identifikasi 6 risiko: kondisi alam ekstrem, isolasi geografis, diskriminasi ras, pelecehan verbal (catcalling), dan cedera fisik.",Kualitatif,Sosial & Lingkungan,Southeast Asia,Paket tur ramah perempuan dengan pemandu lokal wanita bersertifikat,Arsip,"Clara, Ghina","Journal of Tourism Destination and Attraction","Saturasi data tercapai pada 9 informan.",Indonesia
4,Mapping Gendered Safety in Solo Female Travel: A Scoping Review of Computational Approaches and Digital Discourse,"Nur Shamilla Selamat, Jawahir Binti Che Mustafa @ Yusuf, Juliana Binti Jaafar",2026,Tinjauan scoping review keselamatan bergender dalam solo female travel menggunakan pendekatan komputasional.,Scoping Review sistematis berpedoman pada PRISMA-ScR (2020-2025).,45 studi peer-reviewed terpilih dari 318 catatan.,Penelusuran basis data multi-sumber dan ekstraksi terstruktur Excel.,Sintesis kualitatif NVivo 14 dan evaluasi komputasional.,"73% studi masih kualitatif konvensional, hanya 2% komputasional; urgensi Aspect-Based Sentiment Analysis (ABSA) real-time.",Literature Review (PRISMA),Komputasional & Multidimensi,Global,SaaS analitik sentimen keselamatan destinasi untuk DMO & Hotel,Arsip,Ghina,"IJSCWED Vol. 26","Cohen's Kappa k=0.82.",Global
5,"Solo Female Travel: Destination Desirability, Empowerment, and the Geography of Fear",Lana Slavuj Borčić & Leona Matotek,2026,"Destinasi yang diinginkan, pemberdayaan perempuan, dan geografi ketakutan dalam solo travel.",Mixed-method dengan fokus kualitatif didukung survei kuantitatif.,818 responden survei online dan 11 informan wawancara mendalam.,Survei Google Forms dan wawancara semi-terstruktur.,"Statistik deskriptif, uji Kruskal-Wallis H, uji Mann-Whitney U di SPSS 27, dan pemetaan ArcMap.",Rasa takut tidak menghambat perjalanan tetapi mendorong adaptasi taktik spasial (pemilihan akomodasi terpusat & navigasi siang hari).,Mixed Methods,Geografi Ketakutan & Perilaku,Europe,Aplikasi navigasi rute aman (Safe Route Navigation) untuk pelancong wanita,Arsip,"Clara, Ghina","Geographia Polonica, Vol. 99","Penyesuaian alfa Bonferroni.",Kroasia dan Eropa
6,Individual and spatial dimensions of women's fear of crime: a Scandinavian study case,Anna Yates & Vania Ceccato,2020,Dimensi individual dan spasial rasa takut perempuan terhadap kejahatan di lingkungan perkotaan Skandinavia.,Analisis kuantitatif data survei cross-sectional Stockholm Safety Survey.,16.434 responden pada gelombang 2014.,Survei pos dengan tingkat respons 51.1%.,Tabulasi silang dan Regresi Logistik Biner di SPSS.,"Faktor spasial (pencahayaan buruk OR=3.42, halte transportasi sepi OR=2.87) secara signifikan meningkatkan peluang rasa takut ekstrem.",Kuantitatif,Spasial & Mikro-Interior,Europe,Infrastruktur pedestrian safe-corridor dan instalasi penerangan pintar,Arsip,Ghina,"Int. J. Comp. Appl. Crim. Justice","Penggabungan 3 gelombang survei.",Stockholm, Swedia
7,Constructing Space and Self through Risk Taking - A Case of Asian Solo Female Travelers,"Elaine Chiao Ling Yang, Catheryn Khoo-Lattimore, Charles Arcodia",2017,Konstruksi ruang dan transformasi diri perempuan Asia melalui pengambilan risiko dalam solo female travel.,Kualitatif (Constructivist Grounded Theory).,35 informan perempuan dari 10 negara Asia Timur dan Tenggara.,Wawancara semi-terstruktur dan observasi partisipan di Thailand.,Line-by-line coding dan constant comparative method.,Wisatawan perempuan Asia menegosiasikan norma patriarkal dan batasan spasial untuk meraih agensi personal dan kemandirian.,Kualitatif,Geografi Ketakutan & Perilaku,Asia-Pacific,Program retret transformatif & pendampingan solo travel perempuan Asia,Arsip,Ghina,Journal of Travel Research,"Member checking kepada partisipan.",Asia
8,A Typology of Solo Independent Women Travellers,Karen Elizabeth McNamara & Bruce Prideaux,2010,"Tipologi karakteristik, motivasi, dan persepsi keselamatan wisatawan perempuan independen solo.",Studi kuantitatif longitudinal skala besar di bandara keberangkatan.,2.618 total wisatawan (228 solo independent women travellers).,Kuesioner terstruktur mandiri 4 halaman di Bandara Cairns.,Analisis statistik multivariat menggunakan SPSS 16.0.,"Solo women terbagi dalam tipologi Explorer, Relaxer, dan Safety-conscious, dengan kebutuhan informasi keamanan destinasi yang tinggi.",Kuantitatif,Sosial & Lingkungan,Australia & Oceania,Pusat informasi bandara terpadu khusus pelancong wanita independen,Arsip,Ghina,Int. J. Tourism Research,"Piloting instrumen.",Cairns, Australia
9,Sustainable Tourist Environment: Perception of International women travelers on safety and security in Kuala Lumpur,"Mohd Noor Ismawi Ismail, Ahmad Fitri Amir, Toh Poh See, Norliza Aminuddin",2014,Persepsi wisatawan perempuan internasional terhadap keamanan lingkungan pariwisata berkelanjutan di Kuala Lumpur.,Kuantitatif deskriptif melalui survei lapangan di atraksi wisata utama.,156 wisatawan perempuan internasional.,Kuesioner terstruktur siang vs malam.,Analisis statistik deskriptif.,"99% merasa aman pada siang hari, namun turun 15% pada malam hari; CCTV dan patroli polisi dinilai paling efektif menurunkan kecemasan.",Kuantitatif,Spasial & Mikro-Interior,Southeast Asia,Jaringan pengawasan CCTV terpadu & pos bantuan ramah wisatawan,Arsip,"Clara, Ghina",Procedia - Social and Behavioral Sciences,"Indikator keamanan lingkungan wisata.",Kuala Lumpur, Malaysia
10,Empowering Solo Female Travelers: Safety Perceptions Choices and Hospitality's Pivotal Role,Dr. Prerna N. Bhautik,2026,Peran krusial industri perhotelan dan persepsi keselamatan dalam membentuk keputusan destinasi solo female travelers.,Kuantitatif cross-sectional.,577 solo female travelers valid lintas benua.,Survei online mandiri skala Likert 1-5.,EFA/CFA dan Regresi Berganda (Multiple Regression).,"Model regresi berganda (R2=0.684, p<0.001) membuktikan persepsi keamanan fisik dan isyarat perhotelan adalah faktor penentu pemilihan hotel.",Kuantitatif,Spasial & Mikro-Interior,Global,Program audit akreditasi hotel ramah perempuan mandiri Women-Choice Hospitality,Arsip,Laisa,Hospitality Safety Review,"Attention-check dan pre-test instrumen.",Global
)-----"

# ==============================================================================
# WOMEN SAFETY IN TOURISM - SPATIAL RISK ANALYTICS (v7.0)
# ==============================================================================

library(shiny)
library(jsonlite)

# ------------------------------------------------------------------------------
# 1. DUAL DATASET: NATIONAL (INDONESIA) + INTERNATIONAL (REAL-WORLD HOTSPOTS)
# ------------------------------------------------------------------------------
# Monetary values (`pengeluaran_rata_usd`) are stored in USD as canonical base,
# and automatically converted in the UI/Server to IDR (Rp), SAR, EUR, JPY, KRW.
get_master_destinasi <- function() {
  nat <- data.frame(
    id = 1:12,
    scope = rep("national", 12),
    nama = c("Nusa Penida & Kuta, Bali", "Candi Borobudur & Prambanan", "Labuan Bajo & Komodo",
             "Kawah Bromo & Semeru", "Danau Toba & Samosir", "Mandalika & Gili Trawangan",
             "Raja Ampat - Misool & Wayag", "Malioboro & Keraton Jogja", "Kepulauan Derawan & Kakaban",
             "Bunaken & Likupang", "Tana Toraja", "Kawah Ijen Blue Fire"),
    wilayah = c("Bali", "Jawa Tengah", "Nusa Tenggara Timur", "Jawa Timur", "Sumatera Utara",
                "Nusa Tenggara Barat", "Papua Barat Daya", "D.I. Yogyakarta", "Kalimantan Timur",
                "Sulawesi Utara", "Sulawesi Selatan", "Jawa Timur"),
    zona = c("Bali & Nusa Tenggara", "Jawa", "Bali & Nusa Tenggara", "Jawa", "Sumatera",
             "Bali & Nusa Tenggara", "Papua & Maluku", "Jawa", "Kalimantan", "Sulawesi", "Sulawesi", "Jawa"),
    kategori = c("Bahari", "Budaya & Sejarah", "Bahari", "Alam & Pegunungan", "Alam & Pegunungan",
                 "Bahari", "Bahari", "Urban & Metropolitan", "Bahari", "Bahari", "Budaya & Tradisi", "Alam & Pegunungan"),
    kunjungan_wisnus = c(1850000, 1420000, 480000, 890000, 760000, 620000, 110000, 2100000, 145000, 310000, 240000, 510000),
    kunjungan_wisman = c(2450000, 680000, 520000, 310000, 180000, 390000, 290000, 450000, 120000, 210000, 130000, 280000),
    okupansi_hotel = c(78.5, 64.2, 72.8, 61.0, 55.4, 69.1, 74.0, 76.5, 58.2, 63.4, 52.0, 65.8),
    pengeluaran_rata_usd = c(240, 125, 360, 135, 150, 225, 570, 115, 305, 200, 170, 140),
    indeks_keamanan_spasial = c(76.5, 87.0, 79.4, 68.5, 75.8, 84.2, 80.0, 86.5, 67.2, 77.0, 74.5, 65.8),
    tingkat_kerentanan = c("Sedang", "Rendah", "Sedang", "Tinggi", "Sedang", "Rendah", "Sedang", "Rendah", "Tinggi", "Sedang", "Sedang", "Tinggi"),
    lat = c(-8.7275, -7.6079, -8.4967, -7.9425, 2.6667, -8.3529, -0.5000, -7.7926, 2.2833, 1.6244, -3.0000, -8.0582),
    lon = c(115.5444, 110.2038, 119.8877, 112.9530, 98.8333, 116.0340, 130.5000, 110.3658, 118.2333, 124.7611, 119.9000, 114.2420),
    risk_id = c("Kepadatan sirkulasi malam & pantai minim penerangan", "Area terbuka luas & keterbatasan transportasi malam",
                "Isolasi maritim & rute jalan kaki minim penerangan", "Topografi curam, suhu ekstrem & visibilitas kabut",
                "Jarak antar spot berjauhan & jalan pedesaan sepi", "Sirkulasi gang malam pantai & minim petugas jaga",
                "Isolasi pulau terluar & keterbatasan sinyal komunikasi", "Kepadatan pedestrian & potensi catcalling/pelecehan",
                "Keterbatasan fasilitas kesehatan darurat & transportasi", "Akses dermaga malam & sirkulasi pesisir terbuka",
                "Jalan berliku lereng bukit & pencahayaan minim", "Pendakian malam dini hari, gas belerang & jurang terjal"),
    risk_en = c("Night-time crowding and poorly lit beach paths", "Large open grounds and limited night transport",
                "Maritime isolation and dimly lit walking routes", "Steep terrain, extreme cold and fog-limited visibility",
                "Long distances between sites and quiet rural roads", "Night beach alleys and few security personnel",
                "Remote-island isolation and limited communication signal", "Dense pedestrian flow and catcalling/harassment risk",
                "Limited emergency health facilities and transport", "Night jetty access and open coastal circulation",
                "Winding hillside roads and poor lighting", "Pre-dawn night hike, sulphur gas and steep cliffs"),
    biz_id = c("Resort butik ramah perempuan & shuttle pantai malam", "Paket wisata budaya privat & hotel CPTED bintang 4",
               "Kapal wisata eksklusif berkelompok & eco-lodge aman", "Glamping berpemanas & jalur terpandu",
               "Resor tepi danau dengan penerangan berkelanjutan", "Kompleks villa solo traveler & akses cerdas",
               "Liveaboard khusus wanita & sistem satelit darurat", "Hostel butik bersertifikat CPTED & tur kuliner aman",
               "Pusat konservasi penyu & homestay berstandar keamanan", "Resort menyelam khusus wanita dengan instruktur terakreditasi",
               "Pusat retret budaya & kerajinan tenun", "Basecamp pendakian terakreditasi & pemandu wanita"),
    biz_en = c("Women-friendly boutique resort and night beach shuttle", "Private cultural tours and 4-star CPTED hotels",
               "Exclusive group boats and safe eco-lodge", "Heated glamping and guided trails",
               "Lakeside resort with sustainable lighting", "Solo-traveler villa complex with smart access",
               "Women-only liveaboard and emergency satellite system", "CPTED-certified urban boutique hostel and safe food tours",
               "Turtle conservation centre and safety-standard homestays", "Women-only dive resort with accredited instructors",
               "Cultural retreat centre and weaving crafts", "Accredited climbing basecamp with female guides"),
    sumber_data = rep("Indeks Spasial Kemenparekraf / Riset Nasional", 12),
    stringsAsFactors = FALSE
  )

  # Real-world International Destinations & High-Risk Hotspots for Women Travelers
  # Sourced from: Georgetown GIWPS Women Peace & Security (WPS) Index, Riskline 2026
  # Female Traveler Risk Map, UNODC Gender Crime Data, and Numbeo/Squaremouth Safety Indices.
  intl <- data.frame(
    id = 101:114,
    scope = rep("international", 14),
    nama = c("Johannesburg & Cape Town, South Africa", "Rio de Janeiro & Sao Paulo, Brazil",
             "New Delhi & Jaipur (Golden Triangle), India", "Mexico City & Cancun, Mexico",
             "Cairo & Giza, Egypt", "Bogota & Medellin, Colombia",
             "Lima & Cusco, Peru", "Caracas, Venezuela",
             "Marrakech & Casablanca, Morocco", "Istanbul, Turkey",
             "Bangkok, Thailand", "Paris (Gare du Nord / Pigalle), France",
             "Tokyo, Japan (Benchmark Aman)", "Reykjavik, Iceland (Benchmark Aman #1)"),
    wilayah = c("South Africa", "Brazil", "India", "Mexico", "Egypt", "Colombia",
                "Peru", "Venezuela", "Morocco", "Turkey", "Thailand", "France", "Japan", "Iceland"),
    zona = c("Africa", "South America", "Asia", "North America",
             "Africa", "South America", "South America", "South America",
             "Africa", "Asia", "Asia", "Europe", "Asia", "Europe"),
    kategori = c("Urban & Metropolitan", "Urban & Metropolitan", "Budaya & Sejarah", "Urban & Metropolitan",
                 "Budaya & Sejarah", "Urban & Metropolitan", "Budaya & Sejarah", "Urban & Metropolitan",
                 "Budaya & Tradisi", "Budaya & Sejarah", "Urban & Metropolitan", "Urban & Metropolitan",
                 "Urban & Metropolitan", "Alam & Pegunungan"),
    kunjungan_wisnus = c(620000, 950000, 1400000, 1100000, 420000, 510000, 480000, 95000, 540000, 890000, 1650000, 2100000, 2600000, 310000),
    kunjungan_wisman = c(1450000, 1850000, 2200000, 3400000, 1950000, 1250000, 1380000, 85000, 1820000, 2950000, 3850000, 4200000, 3900000, 890000),
    okupansi_hotel = c(56.0, 61.5, 63.0, 68.5, 62.0, 59.5, 61.0, 38.0, 64.5, 71.0, 76.0, 81.5, 86.0, 84.5),
    pengeluaran_rata_usd = c(680, 740, 520, 820, 590, 610, 650, 410, 580, 720, 690, 1150, 1280, 1450),
    indeks_keamanan_spasial = c(34.5, 38.2, 41.0, 42.5, 43.8, 44.2, 46.0, 31.0, 51.5, 58.0, 67.5, 69.0, 93.5, 96.2),
    tingkat_kerentanan = c("Tinggi", "Tinggi", "Tinggi", "Tinggi", "Tinggi", "Tinggi", "Tinggi", "Tinggi",
                           "Sedang", "Sedang", "Sedang", "Sedang", "Rendah", "Rendah"),
    lat = c(-26.2041, -22.9068, 28.6139, 19.4326, 30.0444, 4.7110, -12.0464, 10.4806, 31.6295, 41.0082, 13.7563, 48.8809, 35.6762, 64.1466),
    lon = c(28.0473, -43.1729, 77.2090, -99.1332, 31.2357, -74.0721, -77.0428, -66.9036, -7.9811, 28.9784, 100.5018, 2.3553, 139.6503, -21.9426),
    risk_id = c("Tingkat kejahatan kekerasan & pembajakan tinggi; <15% wanita merasa aman berjalan malam (UNODC / WPS Index)",
                "Risiko penjambretan pantai & transportasi malam; skor keamanan jalan malam terendah ke-2 di Amerika Latin",
                "Tingginya pelecehan jalanan (street harassment) & risiko transit malam pada koridor wisata padat (Riskline 2026)",
                "Risiko kartel regional, taksi tidak resmi malam hari & keamanan transit solo (Riskline High Concern)",
                "Pelecehan verbal intensif di ruang publik & ketimpangan akses ruang aman wanita (WPS Index & Survey)",
                "Kejahatan jalanan & pencopetan terorganisir di zona hiburan malam bagi wisatawan solo",
                "Hanya <25% responden merasa aman berjalan malam; risiko isolasi rute Andes & transportasi informal (Squaremouth 2026)",
                "Indeks risiko solo travel tertinggi global (9.74/10); <10% penduduk merasa aman berjalan sendiri saat malam",
                "Catcalling tinggi di area medina padat & keterbatasan navigasi malam hari tanpa pemandu",
                "Risiko penipuan wisatawan malam hari & kerentanan di area transit padat",
                "Risiko keamanan transportasi malam (tuk-tuk/ojek informal) & pelecehan di zona kehidupan malam",
                "Pencopetan & pelecehan verbal di sekitar stasiun transit utama (Gare du Nord) pada larut malam",
                "Benchmark global: gerbong khusus wanita, pencahayaan kota >300 lux & respons darurat cepat (WPS Top 3)",
                "Destinasi teraman #1 dunia bagi wanita (WPS Index #1): kejahatan kekerasan nyaris nol & patroli responsif"),
    risk_en = c("High violent crime & carjacking rate; <15% of women feel safe walking alone at night (UNODC / WPS Index)",
                "Beach mugging & night transit risks; 2nd lowest night-walk safety perception in Latin America",
                "High street harassment & late-night transit vulnerability in dense tourist corridors (Riskline 2026)",
                "Regional cartel risk, unlicensed night taxis & solo transit safety concerns (Riskline High Concern)",
                "Pervasive public street harassment & restricted gender-safe mobility zones (WPS Index & Survey)",
                "Street robbery & organized distraction theft in nightlife districts targeting solo travelers",
                "Under 25% feel safe walking alone at night; informal transit & remote Andean trail risks (Squaremouth 2026)",
                "Highest global solo risk index (9.74/10); fewer than 10% of residents feel safe walking alone at night",
                "Frequent verbal harassment in dense medina alleys & low night-time lighting",
                "Night-time tourist scams & vulnerability in crowded transit hubs",
                "Late-night informal transport risks & harassment in nightlife corridors",
                "Pickpocketing & late-night street harassment around major transit hubs (Gare du Nord)",
                "Global safety benchmark: women-only train cars, >300 lux street lighting & rapid emergency response",
                "World's #1 safest destination for solo women (WPS Index #1): near-zero violent crime & 24/7 response"),
    biz_id = c("Hotel berpagar cerdas dengan transfer bandara terverifikasi & tur kelompok eksklusif",
               "Jaringan hotel butik bersertifikat CPTED dengan shuttle pantai privat 24 jam",
               "Layanan pendamping wanita lokal bersertifikat & armada taksi khusus wanita (Pink Cab)",
               "Platform pelacakan GPS real-time & jaringan akomodasi khusus solo female traveler",
               "Tur sejarah berpemandu wanita & zona akomodasi terintegrasi keamanan",
               "Aplikasi navigasi koridor aman & kemitraan hotel dengan tombol SOS darurat",
               "Operator tur Andes terakreditasi dengan pemandu wanita & komunikasi satelit",
               "Layanan manajemen risiko korporat & evakuasi darurat 24/7",
               "Riad butik khusus wanita dengan layanan antar-jemput pintu-ke-pintu di Medina",
               "Tur jalan kaki malam berpemandu wanita & sertifikasi keamanan hotel",
               "Aplikasi pemesanan transportasi terverifikasi & hostel khusus wanita",
               "Audit pencahayaan koridor transit & layanan concierge keamanan malam",
               "Ekspor model standar emas CPTED & fasilitas khusus wanita ke hotel global",
               "Program pelatihan tata kelola destinasi aman & sertifikasi ISO wisata wanita"),
    biz_en = c("Smart-gated boutique hotels with verified airport transfers & escorted group tours",
               "CPTED-certified boutique hotel network with 24/7 private beach shuttles",
               "Certified local female guide network & women-only Pink Cab transit partnerships",
               "Real-time GPS geofencing app & verified solo female hostel network",
               "Female-led heritage tours & integrated security hospitality zones",
               "Safe-corridor navigation app & hotel partnerships with silent SOS alerts",
               "Accredited Andean tour operators with female guides & satellite tracking",
               "Corporate travel risk management & 24/7 emergency response services",
               "Women-only boutique Riads with door-to-door Medina escort service",
               "Guided women's night walking tours & hotel safety accreditation",
               "Verified ride-hailing safety integration & women-only floor hostels",
               "Transit corridor lighting upgrades & late-night safety concierge",
               "Global licensing of Japanese CPTED & women-only transit/hotel standards",
               "Destination safety governance consulting & ISO women-friendly accreditation"),
    sumber_data = c("UNODC / Georgetown WPS Index 2025-2026", "Riskline 2026 Female Traveler Risk Map",
                    "Riskline 2026 / NCRB & Solo Travel Index", "Riskline 2026 High Concern List",
                    "Georgetown WPS Index / UN Women Data", "Squaremouth 2026 Solo Risk Index (8.38/10)",
                    "Squaremouth 2026 Solo Risk Index (8.87/10)", "Squaremouth 2026 Solo Risk Index (9.74/10)",
                    "World Population Review / WPS Index", "Global Gender Gap & Night Safety Survey",
                    "ASEAN Tourism Safety & Solo Survey", "Marine-Roig et al. (2022) / EU Urban Safety",
                    "Georgetown WPS Index #3 / Japan NPA", "Georgetown WPS Index #1 / Global Peace Index"),
    stringsAsFactors = FALSE
  )

  rbind(nat, intl)
}

get_hotspots <- function() {
  data.frame(
    id = 1:6,
    name = c("Bukit Bintang & KLCC", "Stockholm Urban Transit", "Canggu & Ubud Corridor",
             "Desa Lembanna, Bulukumba", "Pantai Selatan Malang", "Zagreb Night Corridor"),
    country = c("Malaysia", "Sweden", "Indonesia (Bali)", "Indonesia (South Sulawesi)",
                "Indonesia (East Java)", "Croatia"),
    lat = c(3.1466, 59.3293, -8.6478, -5.4500, -8.4000, 45.8150),
    lon = c(101.7107, 18.0686, 115.1385, 120.1900, 112.5333, 15.9819),
    level = c("Sedang", "Sedang", "Sedang", "Sedang", "Sedang", "Sedang"),
    finding_en = c("99% of international women felt safe by day, dropping 15% at night; CCTV and police patrols were most effective.",
                   "Poor lighting (OR 3.42) and quiet transport stops (OR 2.87) significantly raised extreme fear of crime.",
                   "Verbal harassment shifts destination choice toward better-managed CPTED zones.",
                   "Community education and anti-harassment signage created a safer nature tourism environment.",
                   "Beach safety governance requires joint rescue posts, lifeguards and early-warning systems.",
                   "Fear drives spatial tactics: central accommodation and daytime-only navigation."),
    finding_id = c("99% wisatawan perempuan merasa aman siang hari, turun 15% saat malam; CCTV & patroli paling efektif.",
                   "Pencahayaan buruk (OR 3,42) dan halte sepi (OR 2,87) meningkatkan rasa takut kejahatan ekstrem.",
                   "Pelecehan verbal menggeser pilihan destinasi ke area terkelola yang lebih aman.",
                   "Edukasi warga dan rambu anti-pelecehan menciptakan desa wisata alam ramah perempuan.",
                   "Tata kelola keselamatan pantai memerlukan posko terpadu dan sistem peringatan dini.",
                   "Rasa takut mendorong taktik spasial: akomodasi terpusat dan navigasi siang hari."),
    source = c("Ismail et al. (2014)", "Yates & Ceccato (2020)", "Rahjasa et al. (2024)",
               "Tamrin & Asrah (2024)", "Nasywaa & Hakim (2025)", "Slavuj Borcic & Matotek (2026)"),
    stringsAsFactors = FALSE
  )
}

get_tren_bulanan <- function(multiplier = 1.0) {
  pola_wisnus <- c(650, 580, 610, 780, 820, 1150, 1280, 920, 790, 810, 890, 1340)
  pola_wisman <- c(420, 390, 450, 510, 560, 780, 910, 880, 690, 620, 590, 860)
  data.frame(bulan = 1:12, wisnus = round(pola_wisnus * multiplier * 1000), wisman = round(pola_wisman * multiplier * 1000))
}

get_checklist_desain_hotel <- function() {
  data.frame(
    id = 1:10,
    area = c("Lobby & entrance", "Lift & circulation", "Corridors", "Room door", "Room door",
             "Interior & lighting", "Interior & comfort", "Bathroom & vanity", "Emergency technology", "Service & staff"),
    fitur_id = c("Pencahayaan terang menyeluruh (>300 Lux) & staf keamanan 24 jam terlihat jelas",
                 "Akses lift verifikasi biometrik / kartu terproteksi per lantai kamar",
                 "Lorong lurus bebas sudut buta & cermin cembung inspeksi",
                 "Kunci ganda mekanis kokoh (double deadbolt) + grendel pengaman internal",
                 "Lubang intip pintu digital dengan layar video / kamera",
                 "Pencahayaan berlapis hangat (2700K - 3000K) yang menghadirkan rasa tenang",
                 "Tirai kedap cahaya (100% blackout) & insulasi suara dinding",
                 "Cermin ukuran penuh dengan pencahayaan rias merata",
                 "Tombol / kode bisu panggilan darurat (silent panic alert) terhubung ke resepsionis",
                 "Opsi staf wanita pendamping kedatangan & penempatan kamar dekat lift"),
    fitur_en = c("Bright, even lighting (>300 lux) and clearly visible 24-hour security staff",
                 "Biometric / card-protected lift access per guest floor",
                 "Straight corridors without blind spots, plus convex inspection mirrors",
                 "Sturdy mechanical double deadbolt plus internal security latch",
                 "Digital peephole with video screen / camera",
                 "Warm layered lighting (2700-3000K) that creates a sense of calm",
                 "100% blackout curtains and sound-insulating walls",
                 "Full-body mirror with even vanity lighting",
                 "Silent panic alert button/code linked to reception",
                 "Female staff escort on arrival and rooms placed near the lift"),
    bobot = c(10, 10, 10, 15, 10, 10, 10, 10, 10, 5),
    stringsAsFactors = FALSE
  )
}

get_data_riset_perempuan <- function() {
  p <- file.path(getwd(), "data_riset_wisatawan_perempuan.csv")
  if (!file.exists(p)) stop("File data_riset_wisatawan_perempuan.csv tidak ditemukan. Sertakan CSV ini bersama app.R saat deployment.")
  df <- read.csv(p, stringsAsFactors = FALSE, check.names = FALSE, fileEncoding = "UTF-8-BOM")
  # Dataset terbaru memakai kolom Judul; antarmuka menggunakan Judul_Artikel.
  if (!"Judul_Artikel" %in% names(df) && "Judul" %in% names(df)) df$Judul_Artikel <- df$Judul
  if (!"Nomor_Artikel" %in% names(df) && "Artikel" %in% names(df)) df$Nomor_Artikel <- seq_len(nrow(df))
  for (n in c("Sumber_Data", "Folder_Arsip", "Jurnal_Sumber", "Validitas_Keterbatasan", "Konteks_Lokasi", "Status_Kelengkapan", "Judul_Artikel", "Penulis", "Tahun", "Fokus_Topik_Utama", "Metode_Penelitian_Lengkap", "Sampel_dan_Populasi", "Teknik_Pengumpulan_Data", "Analisis_Data", "Temuan_Utama", "Kategori_Metode", "Dimensi_Keamanan", "Region_Geografis", "Peluang_Bisnis")) {
    if (!n %in% names(df)) df[[n]] <- ""
  }
  df[is.na(df)] <- ""
  df$Nomor_Artikel <- as.character(df$Nomor_Artikel)
  df$Tahun <- as.character(df$Tahun)
  df
}

recs <- function(df) unname(lapply(seq_len(nrow(df)), function(i) as.list(df[i, , drop = FALSE])))
vec  <- function(x) as.numeric(unname(x))

# ------------------------------------------------------------------------------
# 2. UI
# ------------------------------------------------------------------------------
tx <- function(key, el = tags$span, ...) el(`data-i18n` = key, ...)
card <- function(...) div(class = "card", ...)
hero <- function(title_key, sub_key, desc_key = NULL, gold = FALSE) {
  div(class = paste("hero", if (gold) "gold" else ""),
      tx(title_key, tags$h1), div(class = "sub", tx(sub_key)),
      if (!is.null(desc_key)) tx(desc_key, tags$p))
}
kpi <- function(id, label_key, cls = "", sub = NULL) {
  div(class = paste("card kpi", cls), div(class = "lab", tx(label_key)), div(class = "val", id = id, "-"), div(class = "sub", sub))
}

sidebar_ui <- tags$aside(
  class = "side", id = "mobile-sidebar",
  div(class = "brand",
      div(div(class = "brand-name", "WOMEN SAFETY IN TOURISM"), div(class = "brand-sub", tx("brand_sub")))),
  tags$button(id = "theme-toggle", class = "theme-toggle", type = "button", "☾  Mode Gelap / Terang"),
  div(class = "lang-box", tags$label(icon("globe"), " ", tx("lang")), div(class = "lang-grid", id = "lang-grid")),
  div(class = "menu", id = "nav"),
  div(class = "filters",
      tags$h4(icon("sliders-h"), " ", tx("filters")),
      selectInput("filter_scope", tx("f_scope"), selectize = FALSE, width = "100%",
                  choices = c("All (National + International)" = "both", "National (Indonesia)" = "national", "International (Global Hotspots)" = "international"),
                  selected = "both"),
      selectInput("filter_tahun", tx("f_year"), selectize = FALSE, width = "100%",
                  choices = c("2026 (projection)" = "2026", "2025" = "2025", "2024" = "2024", "2023" = "2023", "2022" = "2022"), selected = "2026"),
      selectInput("filter_zona", tx("f_zone"), selectize = FALSE, width = "100%",
                  choices = c("All Regions" = "all", "Bali & Nusa Tenggara", "Jawa", "Sumatera", "Sulawesi", "Papua & Maluku", "Kalimantan",
                               "Africa", "Asia", "Europe", "North America", "South America")),
      selectInput("filter_kategori", tx("f_cat"), selectize = FALSE, width = "100%",
                  choices = c("All" = "all", "Bahari", "Alam & Pegunungan", "Budaya & Sejarah", "Urban & Metropolitan", "Budaya & Tradisi")),
      radioButtons("filter_segmen", tx("f_seg"), choices = c("Total" = "total", "Domestic" = "wisnus", "International" = "wisman"), selected = "total"),
      actionButton("btn_reset", tx("reset"))
  )
)

tab_overview <- div(
  class = "tab on", id = "tab-overview",
  hero("hero_title", "hero_sub", "hero_desc"),
  div(class = "home-intro", tags$h3("Mengapa Riset Ini Penting"), tags$p("Keamanan merupakan salah satu pertimbangan penting bagi perempuan ketika bepergian atau berwisata mandiri. Dashboard ini menggabungkan data destinasi dan literatur penelitian untuk membantu memahami risiko, kebutuhan perlindungan, serta peluang perbaikan layanan pariwisata.")),
  div(class = "pillar-grid",
      div(class = "pillar-card", span(class = "pill", "PILAR 1"), tags$h4("Aturan dan Perlindungan Publik"), tags$p("Kebijakan, layanan pengaduan, patroli, dan standar keamanan di destinasi wisata.")),
      div(class = "pillar-card", span(class = "pill", "PILAR 2"), tags$h4("Lokasi dan Tingkat Risiko"), tags$p("Pemetaan area rawan, penerangan, akses jalan, dan kondisi lingkungan sekitar.")),
      div(class = "pillar-card", span(class = "pill", "PILAR 3"), tags$h4("Teknologi dan Tombol Darurat"), tags$p("Pemanfaatan GPS, informasi rute, dan fitur bantuan darurat bagi wisatawan.")),
      div(class = "pillar-card", span(class = "pill", "PILAR 4"), tags$h4("Pengalaman Wisatawan"), tags$p("Pengalaman, persepsi aman, ulasan digital, dan kebutuhan wisatawan perempuan."))),
  div(id = "corpus-summary", class = "corpus-summary"),
  div(class = "grid g5",
      kpi("kpi-vis", "kpi_travelers", "", sub = tags$span(id = "kpi-year")),
      kpi("kpi-safe", "kpi_safety", "pine"),
      kpi("kpi-occ", "kpi_occ", "gold"),
      kpi("kpi-risk", "kpi_risk", "risk"),
      kpi("kpi-corpus", "kpi_corpus", "", sub = tx("kpi_corpus_sub"))),
  div(class = "grid g32",
      card(tx("ch_trend", tags$h3), div(id = "ch-trend", class = "chart")),
      card(tx("ch_landscape", tags$h3), div(id = "ch-land", class = "chart"))),
  card(tx("ch_topsafe", tags$h3), div(id = "ch-top", class = "chart tall"))
)

tab_map <- div(
  class = "tab", id = "tab-map",
  hero("map_title", "hero_sub", "map_sub"),
  div(class = "grid g32",
      card(
        div(class = "map-wrap",
            div(class = "map-hud-top",
                div(class = "map-pill-bar",
                    tags$button(class = "chip on", `data-layer` = "nat", "🇮🇩 ", tx("map_layer_nat")),
                    tags$button(class = "chip on", `data-layer` = "intl", "🌍 ", tx("map_layer_intl")),
                    tags$button(class = "chip on", `data-layer` = "res", "◆ ", tx("map_layer_res")),
                    tags$button(class = "chip on", `data-layer` = "halo", tx("map_layer_zones")),
                    tags$button(class = "chip scope", `data-scope` = "id", tx("scope_id")),
                    tags$button(class = "chip scope", `data-scope` = "world", tx("scope_world"))),
                div(class = "map-style-bar",
                    tags$button(class = "style-btn on", `data-style` = "road", tx("style_road")),
                    
                    tags$button(class = "style-btn", `data-style` = "sat", tx("style_sat")))),
            div(id = "map")),
        div(class = "maplegend",
            span(span(class = "dot", style = "background:#10b981"), tx("risk_low")),
            span(span(class = "dot", style = "background:#f59e0b"), tx("risk_med")),
            span(span(class = "dot", style = "background:#ef4444"), tx("risk_high")),
            span("📍 ", tx("map_layer_nat"), " / ", tx("map_layer_intl"), "   ◆ ", tx("map_layer_res"))),
        div(class = "note", tx("map_note"))),
      card(tx("map_priority", tags$h3),
        div(class = "prio-tools",
            tags$input(id = "prio-search", type = "search", placeholder = "Cari nama daerah / negara...", autocomplete = "off"),
            tags$select(id = "prio-risk",
              tags$option(value = "all", "Semua tingkat kerawanan"),
              tags$option(value = "Tinggi", "Risiko tinggi"),
              tags$option(value = "Sedang", "Risiko sedang"),
              tags$option(value = "Rendah", "Risiko rendah"))),
        div(class = "prio-count", id = "prio-count"),
        div(class = "prio", id = "prio"))),
  div(class = "desc-box", id = "desc-analysis"),
  div(style = "height:16px"),
  div(class = "grid g32",
      card(tx("ch_quadrant", tags$h3), div(id = "ch-quad", class = "chart tall")),
      card(tx("ch_vuln", tags$h3), div(id = "ch-vuln", class = "chart tall")))
)

tab_business <- div(
  class = "tab", id = "tab-business",
  hero("biz_title", "biz_sub", NULL, gold = FALSE),
  div(class = "tabs-in biz-tabs",
      tags$button(class = "on", `data-biz-pane` = "opportunities", "💡 Peluang Bisnis"),
      tags$button(`data-biz-pane` = "roi", "🧮 Analisis ROI")),
  div(class = "pane on", id = "biz-pane-opportunities",
      div(class = "grid g3",
          kpi("biz-k1", "biz_kpi1", "gold"), kpi("biz-k2", "biz_kpi2"), kpi("biz-k3", "biz_kpi3", "pine")),
      card(tx("biz_by_dim", tags$h3), div(id = "ch-biz-dim", class = "chart s")),
      card(tx("biz_catalog", tags$h3), div(id = "biz-cat")),
      div(class = "grid g2",
          card(tags$h3("Peluang Terpetakan Menurut Wilayah"), div(id = "ch-biz-region", class = "chart s")),
          card(tags$h3("Rincian Peluang per Wilayah"), div(id = "biz-region-cat")))),
  div(class = "pane", id = "biz-pane-roi",
      div(class = "roi-results",
          kpi("biz-k4", "biz_kpi4", "risk"),
          div(class = "result", div(class = "l", tx("add_rev")), div(class = "n", id = "calc-rev", "-")),
          div(class = "result", div(class = "l", tx("roi")), div(class = "n", id = "calc-roi", "-"))),
      div(class = "roi-layout",
          card(tx("biz_calc", tags$h3),
               sliderInput("biz_rooms", tx("rooms"), min = 10, max = 300, value = 50, step = 5, width = "100%"),
               sliderInput("biz_adr", tx("adr"), min = 40, max = 400, value = 120, step = 10, width = "100%"),
               div(class = "hint", id = "biz-adr-conv", style = "margin-top:-6px;font-weight:700;color:#2d6a4f"),
               sliderInput("biz_capex", tx("capex"), min = 10000, max = 300000, value = 65000, step = 5000, width = "100%"),
               div(class = "hint", id = "biz-cap-conv", style = "margin-top:-6px;font-weight:700;color:#2d6a4f"),
               sliderInput("biz_occ", tx("occ"), min = 30, max = 90, value = 65, step = 1, width = "100%"),
               sliderInput("biz_prem", tx("prem"), min = 0, max = 30, value = 12, step = 1, width = "100%"),
               sliderInput("biz_uplift", tx("uplift"), min = 0, max = 25, value = 8, step = 1, width = "100%"),
               sliderInput("biz_margin", tx("margin"), min = 10, max = 60, value = 30, step = 1, width = "100%"),
               div(class = "note", tx("roi_cap_note")), div(class = "note", tx("assumption_note"))),
          div(style = "min-width:0",
              card(tx("biz_rev_chart", tags$h3), div(id = "ch-biz-rev", class = "chart tall")),
              card(tags$h3("Ringkasan Periode Balik Modal"), div(class = "result", div(class = "l", tx("payback")), div(class = "n", id = "calc-pay", "-"))))))

)

tab_reg2d <- div(
  class = "tab", id = "tab-reg2d",
  hero("reg2d_title", "hero_sub", "reg2d_sub"),
  div(class = "reg-switch", tags$button(type = "button", class = "active", `data-reg-view` = "reg2d", "Regresi 2D"), tags$button(type = "button", `data-reg-view` = "reg", "Regresi 3D")),
  div(class = "grid g2",
      card(div(tx("reg2d_plot_title", tags$h3)), div(id = "ch-2d", class = "chart", style = "height:600px;min-width:0;width:100%;overflow:visible")),
      div(style = "min-width:0;overflow:visible",
        card(
          selectInput("reg2_y", tx("reg_y"), selectize = TRUE, width = "100%", choices = c("Hotel occupancy (%)" = "occ", "Visitors (thousand)" = "vis")),
          selectInput("reg2_x", tx("reg2d_x"), selectize = TRUE, width = "100%", choices = c("Spatial Safety Index (0-100)" = "x1", "Average Spend per Trip" = "x2")),
          sliderInput("reg2_val", tx("reg2d_sim_x"), min = 30, max = 98, value = 75, step = 1, width = "100%"),
          div(class = "result", div(class = "l", tx("reg_scenario"), " / ", tx("reg_pred")), div(class = "n", id = "reg2-pred", "-"), div(class = "l", id = "reg2-ci"))),
        div(style = "height:16px"),
        card(tx("reg_coef", tags$h3), div(id = "reg2-table"), div(id = "reg2-fit", style = "margin-top:10px")))),
  div(class = "note warn", tx("reg_note"))
)

tab_reg <- div(
  class = "tab", id = "tab-reg",
  hero("reg_title", "hero_sub", "reg_sub"),
  div(class = "reg-switch", tags$button(type = "button", `data-reg-view` = "reg2d", "Regresi 2D"), tags$button(type = "button", class = "active", `data-reg-view` = "reg", "Regresi 3D")),
  div(class = "grid g32",
      card(div(id = "ch-3d", class = "chart", style = "height:600px")),
      div(
        card(
          selectInput("reg_y", tx("reg_y"), selectize = TRUE, width = "100%", choices = c("Hotel occupancy (%)" = "occ", "Visitors (thousand)" = "vis")),
          sliderInput("reg_x1", tx("reg_x1"), min = 30, max = 98, value = 75, step = 1, width = "100%"),
          sliderInput("reg_x2", tx("reg_x2"), min = 100, max = 1500, value = 450, step = 25, width = "100%"),
          div(class = "result", div(class = "l", tx("reg_scenario"), " / ", tx("reg_pred")), div(class = "n", id = "reg-pred", "-"), div(class = "l", id = "reg-ci"))),
        div(style = "height:16px"),
        card(tx("reg_coef", tags$h3), div(id = "reg-table"), div(id = "reg-fit", style = "margin-top:10px")))),
  div(class = "note warn", tx("reg_note"))
)

tab_research <- div(
  class = "tab", id = "tab-research",
  hero("res_title", "hero_sub", "content_note"),
  div(class = "grid g3",
      card(tx("res_method_chart", tags$h3), div(id = "ch-rm", class = "chart s")),
      card(tx("res_year_chart", tags$h3), div(id = "ch-ry", class = "chart s")),
      card(tx("res_region_chart", tags$h3), div(id = "ch-rr", class = "chart s"))),
  card(
    div(class = "grid g4", style = "margin:0 0 6px",
        div(tags$input(type = "search", id = "rf-q", `data-i18n-ph` = "res_search", placeholder = "")),
        div(tags$select(id = "rf-method")), div(tags$select(id = "rf-dim")), div(tags$select(id = "rf-region"))),
    div(class = "grid g4", style = "margin:0 0 6px",
        div(tags$select(id = "rf-src")), div(class = "hint", style = "align-self:center", id = "rf-count"))),
  div(id = "rcards")
)

tab_cpted <- div(
  class = "tab", id = "tab-cpted",
  hero("cpted_title", "hero_sub", "cpted_sub"),
  div(class = "grid g23",
      card(div(class = "checks", id = "cp-list")),
      card(tx("cpted_score", tags$h3), div(id = "cp-gauge", class = "chart s"), div(id = "cp-pred", style = "text-align:center;margin-bottom:12px"),
           tx("cpted_recs", tags$h3), div(id = "cp-recs"))),
  card(
    tags$h3("Prioritas Intervensi Keamanan — Indonesia & Internasional"),
    p(class = "hint", "Daftar ini merupakan agenda intervensi berbasis tema dan lokasi studi dalam korpus, bukan pemeringkatan kriminalitas atau klaim bahwa lokasi tertentu paling berbahaya. Urutan perlu disesuaikan melalui audit lapangan, data insiden resmi, dan konsultasi dengan perempuan setempat."),
    tags$div(class = "prio enrekang-prio",
      tags$div(class = "prio-item", tags$div(class = "prio-rank", style = "background:#b45309", "1"), tags$div(
        tags$div(class = "prio-name", "Seoul, Korea Selatan — gang, ruang publik, dan distrik komersial"),
        tags$div(class = "prio-text", "Prioritaskan penerangan malam, garis pandang yang terbuka, pemangkasan vegetasi yang menutup visibilitas, signage arah, pemeliharaan ruang, dan pengawasan yang proporsional. Uji elemen CPTED secara gabungan dan sensitif budaya."))),
      tags$div(class = "prio-item", tags$div(class = "prio-rank", style = "background:#b45309", "2"), tags$div(
        tags$div(class = "prio-name", "Stockholm dan kota-kota Skandinavia — koridor pejalan kaki dan transit"),
        tags$div(class = "prio-text", "Audit penerangan, halte sepi, akses bantuan, dan kesinambungan jalur pejalan kaki. Gunakan survei rasa aman berdasarkan waktu dan karakteristik pengguna, bukan hanya statistik kejahatan."))),
      tags$div(class = "prio-item", tags$div(class = "prio-rank", style = "background:#b45309", "3"), tags$div(
        tags$div(class = "prio-name", "Kuala Lumpur, Malaysia — kawasan wisata dan ruang publik"),
        tags$div(class = "prio-text", "Perkuat patroli yang akuntabel, CCTV dengan tata kelola privasi, pos bantuan wisatawan, informasi keamanan malam hari, dan kanal pengaduan multibahasa."))),
      tags$div(class = "prio-item", tags$div(class = "prio-rank", style = "background:#b45309", "4"), tags$div(
        tags$div(class = "prio-name", "Rio de Janeiro, Brasil — transportasi publik dan titik perpindahan"),
        tags$div(class = "prio-text", "Evaluasi titik naik-turun, ruang tunggu, pelaporan pelecehan, respons petugas, dan pilihan ruang/layanan perlindungan penumpang. Ukur dampak kebijakan secara berkala dan hindari menganggap satu intervensi cocok untuk semua kota."))),
      tags$div(class = "prio-item", tags$div(class = "prio-rank", style = "background:#b45309", "5"), tags$div(
        tags$div(class = "prio-name", "India — Udupi, Manipal, dan destinasi wisata Madhya Pradesh"),
        tags$div(class = "prio-text", "Tingkatkan konektivitas first/last-mile, halte dan titik tunggu yang terpantau, tempat berlindung aman, petugas terlatih, keterlibatan komunitas, serta protokol krisis untuk wisatawan perempuan asing."))),
      tags$div(class = "prio-item", tags$div(class = "prio-rank", style = "background:#b45309", "6"), tags$div(
        tags$div(class = "prio-name", "Surat Thani, Thailand — destinasi wisata dan layanan pengunjung"),
        tags$div(class = "prio-text", "Bangun SOP keselamatan dan respons krisis, koordinasi pengelola–kepolisian–layanan kesehatan, pusat pengaduan, serta evaluasi berdasarkan pengalaman wisatawan perempuan asing."))),
      tags$div(class = "prio-item", tags$div(class = "prio-rank", style = "background:#b45309", "7"), tags$div(
        tags$div(class = "prio-name", "Destinasi Asia dan perjalanan solo lintas negara"),
        tags$div(class = "prio-text", "Kembangkan protokol anti-pelecehan untuk hotel, operator tur, pemandu, dan transportasi; sediakan pelaporan rahasia, dukungan korban, serta informasi hak dan kontak bantuan lokal."))),
      tags$div(class = "prio-item", tags$div(class = "prio-rank", style = "background:#b45309", "8"), tags$div(
        tags$div(class = "prio-name", "Destinasi global — keamanan digital dan akomodasi"),
        tags$div(class = "prio-text", "Terapkan audit privasi aplikasi, berbagi lokasi yang opt-in, tombol SOS yang diuji, verifikasi akomodasi, akses lift/kamar yang terkendali, panic button, dan pelatihan staf."))),
      tags$div(class = "prio-item", tags$div(class = "prio-rank", style = "background:#b45309", "9"), tags$div(
        tags$div(class = "prio-name", "Indonesia — termasuk Enrekang dan destinasi lain"),
        tags$div(class = "prio-text", "Adaptasikan audit risiko untuk tebing, jalur pendakian, pantai, air terjun, desa wisata, dan koridor malam: rambu, penerangan, pemandu, komunikasi darurat, pencatatan pengunjung, dan SOP evakuasi.")))
    ),
    p(class = "hint", "Bukti riset dan lokasi studi yang mendasari agenda: Seoul (CPTED dan rasa takut di ruang publik), Stockholm (dimensi spasial rasa takut), Kuala Lumpur (persepsi wisatawan perempuan), Rio de Janeiro (ruang aman transportasi), India dan Surat Thani (pengelolaan keselamatan wisatawan perempuan). Rekomendasi operasional tetap memerlukan validasi lokal."),
    tags$p(class = "hint",
      tags$a(href = "https://doi.org/10.1080/13467581.2025.2515510", target = "_blank", "Studi CPTED Seoul"), " · ",
      tags$a(href = "https://doi.org/10.1080/13467581.2021.1941993", target = "_blank", "Rasa takut ruang publik Seoul"), " · ",
      tags$a(href = "https://doi.org/10.14456/rcmrj.2022.247532", target = "_blank", "Manajemen keselamatan Surat Thani"), " · ",
      tags$a(href = "https://doi.org/10.1016/j.jdeveco.2024.103392", target = "_blank", "Safe Space Rio de Janeiro"), " · ",
      tags$a(href = "https://doi.org/10.1016/j.habitatint.2025.103626", target = "_blank", "Persepsi aman India"))
  )
)

tab_data <- div(
  class = "tab", id = "tab-data",
  hero("nav_data", "hero_sub"),
  card(
    div(downloadLink("dl_dest", tx("dl_dest"), class = "dl"), downloadLink("dl_corpus", tx("dl_corpus"), class = "dl")),
    div(class = "tabs-in",
        tags$button(class = "on", `data-pane` = "dest", tx("data_dest")),
        tags$button(`data-pane` = "corpus", tx("data_corpus")),
        tags$button(`data-pane` = "cpted", tx("data_cpted"))),
    div(class = "pane on", id = "pane-dest", div(class = "scroll", id = "tb-dest")),
    div(class = "pane", id = "pane-corpus", div(class = "scroll", id = "tb-corpus")),
    div(class = "pane", id = "pane-cpted", div(class = "scroll", id = "tb-cpted")))
)

tab_about <- div(
  class = "tab", id = "tab-about",
  hero("about_title", "hero_sub"),
  card(tags$ul(class = "plain", id = "about-list"))
)

ui <- fluidPage(
  title = "Women Safety in Tourism - Spatial Risk Analytics",
  tags$head(
    tags$meta(name = "viewport", content = "width=device-width, initial-scale=1"),
    tags$link(rel = "stylesheet", href = "https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Noto+Sans+Arabic:wght@400;600;700&family=Noto+Sans+JP:wght@400;600;700&family=Noto+Sans+KR:wght@400;600;700&display=swap"),
    tags$link(rel = "stylesheet", href = "https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"),
    tags$style(HTML(ASSET_CSS)),
    tags$script(src = "https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"),
    tags$script(src = "https://cdn.plot.ly/plotly-2.35.2.min.js")
  ),
  div(class = "app", sidebar_ui,
      tags$main(class = "main",
                tags$button(id = "mobile-nav-toggle", class = "mobile-nav-toggle", type = "button", icon("bars"), " Menu & Filter Dashboard"),
                tab_overview, tab_map, tab_business, tab_reg2d, tab_reg, tab_research, tab_cpted, tab_data, tab_about,
                div(class = "footer", tx("footer")))),
  div(class = "mobile-nav-backdrop", id = "mobile-nav-backdrop"),
  div(class = "dlg-bg", id = "modal-bg", div(class = "dlg", id = "modal-body")),
  tags$script(HTML(ASSET_I18N)),
  tags$script(HTML(ASSET_JS))
)

# ------------------------------------------------------------------------------
# 3. SERVER
# ------------------------------------------------------------------------------
server <- function(input, output, session) {

  corpus <- get_data_riset_perempuan()
  checklist <- get_checklist_desain_hotel()
  hotspots <- get_hotspots()
  dest_all <- get_master_destinasi()

  observeEvent(input$client_ready, {
    session$sendCustomMessage("wit_static", list(corpus = recs(corpus), checklist = recs(checklist), hot = recs(hotspots)))
  })

  observeEvent(input$btn_reset, {
    updateSelectInput(session, "filter_scope", selected = "both")
    updateSelectInput(session, "filter_tahun", selected = "2026")
    updateSelectInput(session, "filter_zona", selected = "all")
    updateSelectInput(session, "filter_kategori", selected = "all")
    updateRadioButtons(session, "filter_segmen", selected = "total")
  })

  year_mult <- reactive({
    y <- input$filter_tahun
    switch(as.character(y), "2022" = 0.72, "2023" = 0.82, "2024" = 0.91, "2025" = 1.00, "2026" = 1.08, 1.00)
  })

  dest_f <- reactive({
    req(input$filter_scope, input$filter_zona, input$filter_kategori, input$filter_segmen)
    df <- dest_all
    if (input$filter_scope != "both") df <- df[df$scope == input$filter_scope, , drop = FALSE]
    if (input$filter_zona != "all") df <- df[df$zona == input$filter_zona, , drop = FALSE]
    if (input$filter_kategori != "all") df <- df[df$kategori == input$filter_kategori, , drop = FALSE]
    m <- year_mult()
    wnus <- round(df$kunjungan_wisnus * m); wman <- round(df$kunjungan_wisman * m)
    aktif <- switch(input$filter_segmen, wisnus = wnus, wisman = wman, wnus + wman)
    data.frame(
      id = df$id, scope = df$scope, nama = df$nama, wilayah = df$wilayah, zona = df$zona, kategori = df$kategori,
      aktif = aktif, indeks = df$indeks_keamanan_spasial, okupansi = df$okupansi_hotel,
      spend_usd = df$pengeluaran_rata_usd, vuln = df$tingkat_kerentanan,
      risk_id = df$risk_id, risk_en = df$risk_en, biz_id = df$biz_id, biz_en = df$biz_en,
      sumber_data = df$sumber_data, lat = df$lat, lon = df$lon, stringsAsFactors = FALSE
    )
  })

  # Descriptive Statistics calculation
  desc_stats <- reactive({
    df <- dest_f()
    n <- nrow(df)
    if (n == 0) {
      return(list(n = 0, n_nat = 0, n_intl = 0, mean_safe = 0, sd_safe = 0, med_safe = 0, iqr_safe = 0, mean_spend_usd = 0,
                  text_id = "Tidak ada data destinasi untuk filter yang dipilih.",
                  text_en = "No destination records match the active filter."))
    }
    n_nat <- sum(df$scope == "national")
    n_intl <- sum(df$scope == "international")
    m_safe <- mean(df$indeks)
    sd_safe <- if (n > 1) sd(df$indeks) else 0
    med_safe <- median(df$indeks)
    iqr_safe <- IQR(df$indeks)
    min_row <- df[which.min(df$indeks), ]
    max_row <- df[which.max(df$indeks), ]
    n_high <- sum(df$vuln == "Tinggi")
    n_med <- sum(df$vuln == "Sedang")
    n_low <- sum(df$vuln == "Rendah")
    m_spend <- mean(df$spend_usd)

    txt_id <- sprintf(
      "Berdasarkan analisis deskriptif pada %d lokasi terpilih (%d Nasional Indonesia dan %d Internasional), Indeks Keamanan Spasial memiliki nilai rata-rata (mean) sebesar %.2f (SD = %.2f) dengan nilai tengah (median) %.1f (IQR = %.1f). Sebanyak %d lokasi (%.1f%%) masuk kategori kerentanan tinggi, %d lokasi (%.1f%%) sedang, dan %d lokasi (%.1f%%) rendah. Titik paling rawan tercatat di %s (indeks %.1f), sedangkan destinasi paling aman berada di %s (indeks %.1f).",
      n, n_nat, n_intl, m_safe, sd_safe, med_safe, iqr_safe,
      n_high, 100 * n_high / n, n_med, 100 * n_med / n, n_low, 100 * n_low / n,
      min_row$nama, min_row$indeks, max_row$nama, max_row$indeks
    )
    txt_en <- sprintf(
      "Descriptive analysis across %d selected locations (%d National Indonesia and %d International) yields a mean Spatial Safety Index of %.2f (SD = %.2f) and a median of %.1f (IQR = %.1f). Exactly %d sites (%.1f%%) fall into the high-vulnerability tier, %d (%.1f%%) medium, and %d (%.1f%%) low. Highest spatial vulnerability is observed in %s (index %.1f), whereas highest safety is recorded in %s (index %.1f).",
      n, n_nat, n_intl, m_safe, sd_safe, med_safe, iqr_safe,
      n_high, 100 * n_high / n, n_med, 100 * n_med / n, n_low, 100 * n_low / n,
      min_row$nama, min_row$indeks, max_row$nama, max_row$indeks
    )
    list(n = n, n_nat = n_nat, n_intl = n_intl, mean_safe = m_safe, sd_safe = sd_safe,
         med_safe = med_safe, iqr_safe = iqr_safe, mean_spend_usd = m_spend,
         text_id = txt_id, text_en = txt_en)
  })

  observe({
    req(input$client_ready, input$filter_tahun)
    m <- year_mult()
    if (!identical(input$filter_zona, "all")) m <- m * 0.45
    session$sendCustomMessage("wit_data", list(
      dest = recs(dest_f()),
      trend = recs(get_tren_bulanan(m)),
      year = as.integer(input$filter_tahun),
      desc = desc_stats()
    ))
  })

  # ---- Regression dataset (adapts to scope filter if >= 4 rows, else all) -----
  reg_data <- reactive({
    df <- dest_f()
    if (nrow(df) < 4) df <- dest_all
    data.frame(
      name = df$nama,
      scope = df$scope,
      x1 = df$indeks,
      x2 = if ("spend_usd" %in% names(df)) df$spend_usd else df$pengeluaran_rata_usd,
      occ = if ("okupansi" %in% names(df)) df$okupansi else df$okupansi_hotel,
      vis = if ("aktif" %in% names(df)) df$aktif / 1000 else (df$kunjungan_wisnus + df$kunjungan_wisman) / 1000,
      stringsAsFactors = FALSE
    )
  })

  # Update 2D slider range when switching predictor X
  observeEvent(input$reg2_x, {
    d <- reg_data()
    if (identical(input$reg2_x, "x2")) {
      updateSliderInput(session, "reg2_val", min = 100, max = 1500, value = round(mean(d$x2)), step = 25)
    } else {
      updateSliderInput(session, "reg2_val", min = 30, max = 98, value = round(mean(d$x1)), step = 1)
    }
  })

  # ---- 2D Bivariate Regression Simulation ------------------------------------
  observe({
    req(input$client_ready, input$reg2_y, input$reg2_x, input$reg2_val)
    d <- reg_data()
    yv <- if (identical(input$reg2_y, "vis")) "vis" else "occ"
    xv <- if (identical(input$reg2_x, "x2")) "x2" else "x1"
    d$y <- d[[yv]]
    d$x <- d[[xv]]
    fit <- lm(y ~ x, data = d)
    sm <- summary(fit)
    co <- sm$coefficients
    xg <- seq(min(d$x) * 0.92, max(d$x) * 1.05, length.out = 50)
    pr_grid <- predict(fit, data.frame(x = xg), interval = "confidence")
    pr_scen <- predict(fit, data.frame(x = input$reg2_val), interval = "confidence")
    fs <- sm$fstatistic
    fp <- unname(pf(fs[1], fs[2], fs[3], lower.tail = FALSE))
    session$sendCustomMessage("wit_reg2d", list(
      y = yv, x = xv, n = nrow(d), r2 = sm$r.squared, corr = cor(d$x, d$y), fp = fp,
      xg = vec(xg), fit = vec(pr_grid[, "fit"]), lwr = vec(pr_grid[, "lwr"]), upr = vec(pr_grid[, "upr"]),
      obs = list(x = vec(d$x), y = vec(d$y), name = as.character(d$name), scope = as.character(d$scope)),
      coef = recs(data.frame(term = rownames(co), est = co[, 1], se = co[, 2], p = co[, 4], stringsAsFactors = FALSE)),
      scen = list(x = input$reg2_val, fit = unname(pr_scen[1, "fit"]), lwr = unname(pr_scen[1, "lwr"]), upr = unname(pr_scen[1, "upr"]))
    ))
  })

  # ---- 3D Multiple Regression Simulation -------------------------------------
  observe({
    req(input$client_ready, input$reg_y, input$reg_x1, input$reg_x2)
    d <- reg_data()
    yv <- if (identical(input$reg_y, "vis")) "vis" else "occ"
    d$y <- d[[yv]]
    fit <- lm(y ~ x1 + x2, data = d)
    sm <- summary(fit)
    co <- sm$coefficients
    b <- unname(coef(fit))
    x1g <- seq(min(d$x1) - 3, max(d$x1) + 3, length.out = 30)
    x2g <- seq(min(d$x2) * 0.85, max(d$x2) * 1.1, length.out = 30)
    z <- outer(x2g, x1g, function(v2, v1) b[1] + b[2] * v1 + b[3] * v2)
    fs <- sm$fstatistic
    fp <- unname(pf(fs[1], fs[2], fs[3], lower.tail = FALSE))
    pr <- predict(fit, data.frame(x1 = input$reg_x1, x2 = input$reg_x2), interval = "confidence")
    session$sendCustomMessage("wit_reg", list(
      y = yv, n = nrow(d), r2 = sm$r.squared, adjr2 = sm$adj.r.squared, fp = fp,
      x1g = vec(x1g), x2g = vec(x2g), z = unname(lapply(seq_len(nrow(z)), function(i) vec(z[i, ]))),
      obs = list(x1 = vec(d$x1), x2 = vec(d$x2), y = vec(d$y), fit = vec(fitted(fit)), name = as.character(d$name), scope = as.character(d$scope)),
      coef = recs(data.frame(term = rownames(co), est = co[, 1], se = co[, 2], p = co[, 4], stringsAsFactors = FALSE)),
      scen = list(x1 = input$reg_x1, x2 = input$reg_x2, fit = unname(pr[1, "fit"]), lwr = unname(pr[1, "lwr"]), upr = unname(pr[1, "upr"]))
    ))
  })

  # ---- Hotel ROI Model (Uncapped net incremental operating return) -----------
  observe({
    req(input$client_ready, input$biz_rooms, input$biz_adr, input$biz_capex, input$biz_occ)
    occ0 <- input$biz_occ / 100
    occ1 <- min(occ0 * (1 + input$biz_uplift / 100), 0.98)
    base <- input$biz_rooms * input$biz_adr * occ0 * 365
    cpted <- input$biz_rooms * input$biz_adr * (1 + input$biz_prem / 100) * occ1 * 365
    add <- cpted - base
    noi <- add * input$biz_margin / 100
    raw_roi <- if (input$biz_capex > 0) (noi / input$biz_capex) * 100 else 0
    realistic_roi <- raw_roi
    session$sendCustomMessage("wit_biz", list(
      adr_usd = input$biz_adr,
      capex_usd = input$biz_capex,
      base = base,
      cpted = cpted,
      add_rev = add,
      roi = realistic_roi,
      payback = if (noi > 0) input$biz_capex / noi else NA_real_
    ))
  })

  # ---- Downloads -------------------------------------------------------------
  output$dl_dest <- downloadHandler(
    filename = function() paste0("women_safety_tourism_destinations_", Sys.Date(), ".csv"),
    content = function(file) write.csv(dest_f(), file, row.names = FALSE, fileEncoding = "UTF-8")
  )
  output$dl_corpus <- downloadHandler(
    filename = function() paste0("women_safety_tourism_corpus_", Sys.Date(), ".csv"),
    content = function(file) write.csv(corpus, file, row.names = FALSE, fileEncoding = "UTF-8")
  )
}

shinyApp(ui, server)
