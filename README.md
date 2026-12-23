# Linux Host Hardening Audit

Run Lynis (or OpenSCAP) against a Linux VM, fix the highest-priority findings, and map the controls to NIST 800-53.

## Setup
- [ ] Linux VM running (Ubuntu recommended)
- [ ] Lynis installed (or OpenSCAP with a benchmark profile)
- [ ] Baseline audit run before any changes; report saved to `reports/baseline.txt`

## Findings to fix
Record each change: the finding, the fix, and the re-scan result.

| # | Finding (Lynis test ID or OpenSCAP rule) | Fix applied | Before | After | NIST 800-53 control |
|---|------------------------------------------|-------------|--------|-------|---------------------|
| 1 | | | | | |

## Re-scan
- [ ] Re-run the audit after fixes and save to `reports/after.txt`
- [ ] Compare the hardening index before and after

## Writeup checklist
- [ ] Which findings you fixed and why they matter
- [ ] Which findings you skipped and why (for example, would break a service)
- [ ] Limits of the audit (single VM, one tool, no authenticated scan)
