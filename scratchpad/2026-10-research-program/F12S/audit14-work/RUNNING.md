# Audit 14 (round 9) phase 2: rebuild from empty, ENDED 01:52:43 UTC, status 0

- eventeo `~/research/f12s-r9-audit/`, driver `driver.sh` (detached with nohup/setsid), log `driver.log`.
- PID 137065 (driver PID on eventeo), started 2026-12-24T00:04:30Z (eventeo `date -u`); recorded on ivory at 2026-12-24T00:05:00Z.
- 595 entries in `order.txt`: 140 package/Lumen/WeylTop/F12/round-6 modules TAKEN (olean copied) from
  `~/research/f12s-r8-audit/build` (source sha256 equal), 455 compiled from source (376 Mathlib-free outside the lock in
  a 4 GB scope, 79 Mathlib-dependent in lock batches of <= 8, <= 150 s holding), then 72 files again with
  autoImplicit off (no olean), then the forbidden-construct grep.
- Marker: `~/research/f12s-r9-audit/DONE2` (`status <n>`); last log line `END <time> status <n>`.
- Kill only the PID above (and its children) if needed.
