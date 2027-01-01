#!/usr/bin/env bash
# Run on the Easl web host. Only the aggregate leaves this host, never its access log.
set -euo pipefail
until_at=$(date -u +%Y-%m-%dT%H:%M:%SZ)
counts=$(docker logs --since 24h --until "$until_at" term-nginx 2>/dev/null | awk '
  NF == 4 && $1 == "easl-landing" && $2 ~ /^[0-9]+[.][0-9]+$/ && ($3 == 200 || $3 == 304) {
    if (!requests || $2 < first) first = $2
    requests++
    if (!seen[$4]++) ips++
  }
  END { if (requests) printf "%d %d %d\n", int(first), requests, ips }
')
if [[ -z "$counts" ]]; then exit 0; fi
read -r first requests ips <<< "$counts"
from=$(date -u -d "@$first" +%Y-%m-%dT%H:%M:%SZ)
[[ "$from" < "$until_at" ]] || exit 0
printf '{"traffic":{"from":"%s","to":"%s","visitKind":"requests","visits":%d,"visitorKind":"ips","visitors":%d,"source":"Easl NGINX landing requests (HTTP 200/304) retained in the last 24 hours, starting at the first retained request. Excludes DNT and GPC; includes bots and checks."}}\n' "$from" "$until_at" "$requests" "$ips"
