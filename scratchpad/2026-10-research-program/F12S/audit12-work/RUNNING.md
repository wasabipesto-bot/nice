# Round-7 audit phase 2: running on eventeo (written 2026-12-24 00:05:41 UTC)

- Tree: eventeo `~/research/f12s-r7-audit/` (own; `build/` = a one-time copy of the round-6 auditor's
  `~/research/f12s-r6-audit/build/`, 226 oleans; his sources copied to `ref6/` for the hash check).
- Driver: `driver.sh` (nohup, setsid), **PID 137437**, started 2026-12-24T00:05:31Z (`date -u` on eventeo in
  the same call as the start). A first start at 00:05:14Z (PID 137284) exited at once (no `lean-toolchain` in the
  tree; nothing compiled); its outputs are in `attempt1/`.
- Entries: 91 lines of `order.txt` = 60 compiles (44 round-7 manifest modules, 15 link/check/integration
  drafts incl. `R6Remaining12`, own `Audit12`) + 31 elaborations with autoImplicit off (no olean).
- Lock: `flock ~/research/pr-lean.lock` once per batch of at most 8 Mathlib-dependent modules, no new module after
  150 s of holding; Mathlib-free modules outside the lock in a 5 GB `systemd-run --user --scope`; each compile
  `timeout 900` through `wrap.py` (peak RSS recorded).
- End: line `END <time> status <n>` in `driver.log`, marker file `DONE2` (`status <n>`); `grep.txt`
  (forbidden-construct grep over `src/` and `ref6/`), `axioms.txt`.
- Kill only PID 137437 (and its children) if needed.
- ENDED 2026-12-24T00:32:32Z status 0 (read 2026-12-24 00:42:04 UTC).
