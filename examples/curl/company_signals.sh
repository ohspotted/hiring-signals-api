#!/usr/bin/env bash
# Hiring History of a Company – cURL example
# Usage: OHSPOTTED_API_KEY=your-key bash company_signals.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://www.ohspotted.com/api/v1/targets/5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1/signals" \
  -H "Authorization: Bearer ${OHSPOTTED_API_KEY}" \
  --data-urlencode limit=50
