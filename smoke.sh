#!/bin/bash
# Local funnel-shape smoke test for halcyon-bakery-cafe-memphis server.js
cd "$(dirname "$0")"
export PORT=8097 BREVO_API_KEY=
node server.js > /tmp/hbc_local.log 2>&1 &
SRV=$!
sleep 0.9
echo "== healthz"; curl -s localhost:8097/healthz; echo
echo "== / title"; curl -s localhost:8097/ | grep -o '<title>[^<]*' | head -1
echo "== /menu title"; curl -s localhost:8097/menu | grep -o '<title>[^<]*' | head -1
echo "== /community title"; curl -s localhost:8097/community | grep -o '<title>[^<]*' | head -1
echo "== utm GET"; curl -s -o /dev/null -w '%{http_code}\n' 'localhost:8097/?utm_content=smoke-utm'
echo "== /open"; curl -s -o /dev/null -w 'code=%{http_code} type=%{content_type} size=%{size_download}\n' 'localhost:8097/open?t=local-smoke'
echo "== index.html 301-or-direct"; curl -s -o /dev/null -w '%{http_code} -> %{redirect_url}\n' localhost:8097/index.html
echo "== style.css"; curl -s -o /dev/null -w 'code=%{http_code} type=%{content_type}\n' localhost:8097/style.css
echo "== shop img (pre-inject: 404 expected)"; curl -s -o /dev/null -w 'code=%{http_code} type=%{content_type} size=%{size_download}\n' localhost:8097/assets/shop/halcyon-bakery-cafe-memphis-1.jpg
echo "== x-robots header"; curl -s -I localhost:8097/ | grep -i x-robots
echo "== 404 body code"; curl -s -o /dev/null -w '%{http_code}\n' localhost:8097/nope
echo "== POST contact (no key -> 502 + CONTACT logged)"; curl -s -o /dev/null -w '%{http_code}\n' -X POST localhost:8097/contact --data-urlencode 'name=Smoke Test' --data-urlencode 'email=smoke@example.com' --data-urlencode 'message=Local shape probe.' --data-urlencode 'purpose=Office delivery' --data-urlencode 't=smoke-form'
echo "== POST contact missing fields -> 400"; curl -s -o /dev/null -w '%{http_code}\n' -X POST localhost:8097/contact --data-urlencode 'name=OnlyName'
echo "== funnel log lines"
grep -E '^(OPEN|CLICK|CONTACT|MAILERR|listening) ' /tmp/hbc_local.log
sleep 0.2
kill $SRV 2>/dev/null
wait $SRV 2>/dev/null
echo "SMOKE-DONE"
