# Halcyon Bakery & Cafe — deploy notes (built 2026-12-23, card t_46b1dd1e)

- Repo: github.com/gnaritas/halcyon-bakery-cafe-memphis (public, no secrets)
- Railway: project onsmalltalk-fleet-3 (c4a606c9-6c73-406b-b09c-f7b8f1bb16bd),
  service halcyon-bakery-cafe-memphis (cf0a96ee-a83e-464a-a2ec-480d5b90e4ab), env production
- Service origin: https://halcyon-bakery-cafe-memphis-demo.up.railway.app
- Pitch URL (wildcard router): https://halcyon-bakery-cafe-memphis.onsmalltalk.com
  (map.json entry added 12-23, router head deploy proves mapped:189; healthz mapped-count is the proof, deploy status lies)
- Railpack pin present (provider node, startCommand node server.js) — node serves:
  healthz 200 + x-robots-tag header + /open 200 image/gif proved post-final-deploy
- Form relay: Brevo HTTP API (BREVO_API_KEY service var, set via --stdin from
  secrets file xkeysib-onward extraction); POST /contact -> 303 /thanks live-proved 12-23
- Funnel lines canonical OPEN/CLICK/CONTACT live in container logs 12-23 (fleetcheck/utm/probe tokens)
- Photos: 4 own IG @halcyonbakerycafe pop-up photos (GBP NOMATCH rc6 = no own listing;
  predecessor Bluff City pid). Contact-sheet vision audit 12-23 clean. Injected via
  shop_photos_inject.py (gph-sec gallery on home, 117KB, INJECT-OK verify)
- Render sweep 2026-12-23: render_sweep PASS (0 overflow, headers, iframes, console clean
  on all 20 shots); vision battery 20 shots: 18 CLEAN, 2 adjudicated CLEAN by single-shot
  vision (MAP-BLANK = sweep-browser artifact; embed markup + resource 200 proved;
  notfound nav = flex-wrap centered per DOM rects)
- lane.db: deploys + services rows set via sites_agency_state.py; export+verify 5x IDENTICAL
- Send: _pitch_halcyon-bakery-cafe-memphis.send.py staged 12-23, CHECK-ONLY PASS 109w/2 links;
  tz America/Chicago seeded; send parked to 2026-12-24T07:30:00-06:00 (tz_gate stamp)
