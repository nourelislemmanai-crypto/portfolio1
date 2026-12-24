#!/usr/bin/env bash
# Check that the portfolio answers. Exit code 0 = healthy, 1 = down.
# Usage: ./scripts/healthcheck.sh [url]
set -uo pipefail

URL="${1:-http://localhost:8080}"
CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "${URL}/health.json")

if [ "$CODE" = "200" ]; then
  echo "✅ UP   ${URL} (HTTP ${CODE})"
  exit 0
else
  echo "❌ DOWN ${URL} (HTTP ${CODE})"
  exit 1
fi
