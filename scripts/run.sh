#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../src"
for u in 35 50; do
  librelane --run-tag "REPRO_UTIL${u}_$(date +%Y%m%d_%H%M%S)" "config_final_${u}.json"
done
