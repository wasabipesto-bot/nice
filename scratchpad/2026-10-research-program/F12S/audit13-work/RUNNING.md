# Round-8 audit, phase 2: running job on eventeo

- Driver: `~/research/f12s-r8-audit/driver.sh`, started with `nohup setsid` at 2026-12-23 21:22:28 UTC
  (`date -u` 21:22:31), **PID 82085**. Log `~/research/f12s-r8-audit/driver.log`; per-file logs in `logs/`;
  end marker `~/research/f12s-r8-audit/DONE` (`status N`) and an `END` line in the log.
- What it does: compiles 196 modules (the import closure of R8SM3, R8SCheckM3, R8SLink: 74 round-6/8 modules plus
  the package, Lumen, WeylTop, F12 layers; only Mathlib and Dan's NicenessConjectures from leanpath) from an EMPTY
  `build/`, in order `order.txt` (sha256 checked per file), then `AuditM3.lean`, then 22 hand-written R8 files
  elaborated again with `-D autoImplicit=false -D relaxedAutoImplicit=false` (no olean). Mathlib-dependent files under
  `~/research/pr-lean.lock`; the 35 Mathlib-free files (R6Enc, R8SCheck, R8SData*, R8STab_*, R8SRows_*) in
  `systemd-run --user --scope -p MemoryMax=4G`.
- A first start (PID 81761, 21:21:37 UTC) failed for lack of `lean-toolchain` in the directory; I killed PIDs 81761
  and 81774 (mine), cleared build/logs and restarted.

## Restart 2 (batched lock), director's request of 22:02 UTC

- 22:03:57 UTC: stopped driver PID 82085 (and its finished chain 92529/92903/92908/92909). An orphaned `flock`
  of that driver (PID 93031) had already queued and then started WeylTop.Basic. I killed it and its children
  93362, 93371, 93372 at 22:04:10 UTC. Nothing of WeylTop.Basic remained in `build/`.
- Kept `build/`: 15 modules compiled from the empty build of 21:22 UTC (driver.log "exit 0").
- **New driver `driver2.sh`, PID 93234, started 22:03:58 UTC** (`date -u` 22:04:02). Log
  `~/research/f12s-r8-audit/driver2.log`, end marker `DONE`. It skips modules already logged as "exit 0". It takes
  the lock once per batch of at most 8 Mathlib-dependent modules and starts no new module after 150 s of holding.
  Mathlib-free modules are compiled outside the lock in a 4 GB scope. The autoImplicit pass runs in 3 lock batches.
