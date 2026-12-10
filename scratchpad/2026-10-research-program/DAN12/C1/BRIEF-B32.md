# Brief: count the pair-balanced levels Q_j(32) for (n, n²) on the Apple M4

You are an engineer. Work alone: spawn no subagents. Everything you need to know about the existing counter is
in `/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C8/README.md` (read all of it first)
and the files it names (`../C8/src/pairs.c`, `bounds.py`, `slow.py`, `diagcheck.sh`, `run_m4.sh`, `collect.sh`,
`sumlog.py`, `../C8/model/edge_model3.py`). Read `SKETCH.md` in this directory for the purpose and the rules.

**Your working directory is
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C1/`**. Copy what you need from `../C8/`
into `C1/src/` and `C1/model/` and change the copies; do not edit anything under `../C8/` or anywhere else.
Edit files with the file-editing tool, not with shell commands. Touch no git repository, push nothing, contact no
website. Take times from `date -u` at the moment you write them. **If the harness declines a tool call, stop
that step and say so in your hand-back; do not do the same thing by another tool.**

## Machines

- **ivory** (this machine, 4 cores, 7 GB): builds and short validation only, under `nice -n 19`, one build at a
  time, every command under a `timeout`.
- **The M4** (`ssh justin@mayalaran`, the owner's own account): write ONLY inside `~/claude`; no services; at most
  six processes of ours at `nice -n 19`; no OpenMP there (one process per piece). Use a new directory
  `~/claude/runs/pairs32-1210/` (src/, bin/, logs/). Remove nothing that exists on that machine. Record the PID of
  everything you start in `logs/`. **Never use `pkill` or `pgrep -f`; if a process of yours must be stopped, kill
  it by its recorded PID only.** Before starting anything, look at `uptime` and `ps` for a counter already
  running there, and do not start a second one.

## Steps, in this order

1. **Bounds.** With the copy of `bounds.py`: the first and last n with ℓ(n) + ℓ(n²) = 32 in base 32, the residues
   of n modulo 31, the candidate count (expected about 3.4 × 10¹⁴). Write them to `runs/bounds32.txt`.
2. **The counter at base 32.** b = 32 has m = 16 pairs: sixteen 4-bit fields fill the 64-bit word exactly, and the
   README says "m ≤ 15 fields" and gives an overflow argument that uses "b·16¹⁴ < 2⁶²". Audit every constant, mask,
   table size, limb width (n has 11 digits, n² has 21: low limb 12 digits, high limb 9; b¹² = 2⁶⁰) and the
   overflow argument for m = 16, and write the audit down (`NOTES.md`): which argument still holds (fields ≤ 14 on
   the counted path), which does not, and what you changed. If sixteen fields cannot be made safe in one word,
   use a second word and say so. Build `pairs32` and the `-DDIAG` build `pairs32d` on ivory and on the M4 from the
   same source (compare sha256).
3. **Validation before any count.** (a) The changed counter still reproduces base 24 on a window (compare with
   `../C8/runs/` logs) and the small bases the Python reference covers, **including base 16 in full if the
   counter's limb layout allows it** (a power of two with eight fields; say so if it does not). (b) `-DDIAG`
   windows at base 32, every candidate through the exact path: at least four windows of 2²⁸ candidates or more
   (both ends of the range, two interior, both residue classes), on ivory and on the M4, with equal checksums
   and histograms on the two machines. (c) One window of at least 10⁶ candidates at base 32 against `slow.py`
   (pure Python integers), level vector equal. Any MISMATCH or disagreement: stop and hand back.
4. **Freeze the prediction.** Run the copy of `edge_model3.py` for base 32 exactly as it was run for base 30
   (same code; only the base). Save its output as `model/pred_v3_b32.txt`, then write
   `model/pred_done_b32.txt` with the sha256 of that file, of the model source and of `pairs.c`, and the UTC time.
   This must exist before step 5 starts. If the model needs more than two hours on ivory, run it on the M4 inside
   `~/claude/runs/pairs32-1210/` at `nice -n 19` and say how long it took.
5. **Launch on the M4** with a copy of `run_m4.sh` adapted to base 32: at least 600 disjoint pieces (so that an
   interruption loses little), `xargs -P 6`, each piece `nice -n 19`, under `caffeinate -i`, a progress file with a
   start line and one line per finished piece with its return code, restartable (finished chunks skipped).
   After ten minutes: the measured rate, the expected finish (UTC date), and a check that no error line exists.
6. **Collection script, not run now:** `src/collect32.sh` adapted from `collect.sh` (all pieces rc = 0, no counter
   process left, logs copied to `runs/m4/` and compared by sha256, coverage of the range, `sumlog.py` totals with
   every listed root re-verified, the level table into `runs/sum_b32.txt`, then the comparison with the frozen
   prediction into `runs/compare_b32.out`). Unlike the old script it must NOT delete anything on the M4.
7. **`README.md`** in this directory: what was built, the audit in three lines, the validation table, the launch
   (directory, PIDs, time, rate, expected finish), and the exact command to collect.

## Hand back (at most 250 words)

Bounds and candidate count; what had to change for sixteen fields; the validation results as a table; the
prediction file's sha256 and time; launch time, PIDs, measured rate, expected finish; anything declined or
doubtful, most doubtful first.
