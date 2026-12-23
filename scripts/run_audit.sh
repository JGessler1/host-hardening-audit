#!/usr/bin/env bash
# Starter wrapper: run a baseline Lynis audit and save the report.
# Usage: sudo ./scripts/run_audit.sh baseline   (or: after)
set -euo pipefail
name="${1:?usage: run_audit.sh <baseline|after>}"
out="reports/${name}.txt"
sudo lynis audit system --quiet --logfile "reports/${name}.log" --report-file "reports/${name}.dat" > "$out" 2>&1 || true
echo "Saved $out. Grep it for 'Warning' and 'Suggestion' lines."
