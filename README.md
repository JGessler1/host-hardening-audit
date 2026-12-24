# Linux Host Hardening Audit

Ran Lynis 3.1.6 against an Ubuntu Server 26.04 LTS VM (ARM64, running on UTM on macOS), fixed the highest-priority findings, and mapped each control to NIST 800-53. The hardening index went from **59 to 63**.

## Results

| Finding | Description | Fix applied | NIST 800-53 | Before | After |
|---------|-------------|-------------|-------------|--------|-------|
| ACCT-9628 | Enable auditd to collect audit information | Installed and enabled `auditd` | AU-2 | Suggestion listed | Resolved |
| FINT-4350 | Install a file integrity tool | Installed AIDE, built baseline database | SI-7 | Suggestion listed | Resolved |
| BANN-7126 / BANN-7130 | Add legal banner to `/etc/issue` and `/etc/issue.net` | Wrote a legal notice to both files (keywords: legal, authorized, access, monitored, prohibited) | AC-8 | Suggestion listed | Resolved |
| DEB-0880 | Install fail2ban to ban IPs after repeated failed logins | Installed fail2ban, enabled the sshd jail, copied `jail.conf` to `jail.local` | AC-7 | Suggestion listed | Resolved |

## Notes on the fixes
- **AIDE:** The first check flagged changes in log files (`/var/log/audit/audit.log`, `/var/log/sysstat/`) and runtime files (`/run/sudo-rs/`). These change constantly, so a production setup would exclude them and focus on `/etc`, `/bin`, and `/usr/bin`. This is the next tuning step.
- **Legal banner:** Lynis's BANN-7126 check looks for five legal keywords. The first version had four, so I added "Legal notice:" to reach five.
- **fail2ban:** The sshd jail is active. No IPs were banned during the audit.

## Not addressed (and why)
- **BOOT-5122 (GRUB password):** Changing boot settings can lock out the VM, and a mistake needs a reinstall to fix.
- **FILE-6310 (separate partitions):** Needs a reinstall with a partition layout.

## Limits of this audit
- Single VM, one tool (Lynis), no authenticated scan.
- Lynis checks configuration, not whether controls are working under attack.
- The VM isn't production, so changes were made without business impact review.

## Authorship note
The results, fixes, and writeup are James's work, run on his own VM. `scripts/run_audit.sh` is a starter wrapper that was written by Claude (the AI assistant).
