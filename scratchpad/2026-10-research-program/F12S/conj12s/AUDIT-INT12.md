# F12S `conj12s`: integration audit of round INT12 (`Remaining17`, `Remaining18`; final theorem `conj12_of_remaining18`)

This package is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from 13 named hypotheses. It is
**not a Lean proof of conjecture 12**.

The audit is by an independent auditor working alone; I wrote none of the audited files. In `F12S/conj12s/` I
create only this report. My evidence is in `F12S/audit18-work/`; my build is in `eventeo:~/research/f12s-int12-audit/`.

## State and next step

(2026-12-24 12:05 UTC, `date -u`.)

**Running.** The from-empty rebuild of the 1,097-module tree has been running on eventeo since 12:05:03 UTC, driven
by `run-audit.sh`.
- PIDs: `run-audit.sh` 102578 (session leader), `build-all.sh` 102581, `build11.py` 102603 (recorded in
  `run-audit.pid`).
- Log: `build-all.log`.
- **End marker** `~/research/f12s-int12-audit/END`. It is written after the build, my check file, the
  `autoImplicit`-off elaboration of the two new stages and the export, and reads
  `END <UTC> status <n> checks <n> export <n> sources-after OK|CHANGED`. Expected about 15:30 UTC.
- After END, the same driver runs nanoda on the export (one thread, 6 h limit). It writes
  `audit/cmp/NANODA-END`.
- Hold file: `~/research/keep-up.f12s-int12-audit`.

**Next.** Source checks during the build. On resume: read the END marker and the log, then write the verdict.

## 0. Verdict

Pending.
