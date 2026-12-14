# C12 bridge run on Anvil: every base from 10⁶ to 1.6·10⁷

This package checks conjecture 12 (two-run numbers) in every base b with 10⁶ < b ≤ B, all digits, using one
self-contained C program (`bridge.c`, libc only; the same program already checked every base up to 10⁶). Bases
b ≡ 1 (mod 5) are skipped: no nice number exists in them. Two tiers; T2 includes T1, and T1's results are reused
if you go on to T2:

| tier | bases b | number of bases | estimated units (core-hours) |
|---|---|---|---|
| T1 | 1,000,001 … 8,000,000 | 5,600,000 | ≈ 1,800 (range 1,300–2,400) |
| T2 | 1,000,001 … 16,000,000 | 12,000,000 | ≈ 7,300 (range 5,100–9,500) |

16,000,000 is the largest base the program accepts. The calibration job replaces these estimates with measured
figures (see "Cost" below).

Requirements: a C compiler (`gcc` or `cc`), bash, coreutils, gzip and python3. No network, no extra modules. The
earlier nice jobs loaded no modules either. If `gcc` is missing, run `module load gcc` first. Everything runs in the
unpacked directory. Use scratch space: T2 writes about 2 GB.

## Before submitting: account and partition

`calib.sbatch` and `run.sbatch` contain `#SBATCH -A CHANGE_ME_ALLOCATION` and `#SBATCH -p wholenode`, copied from the earlier
nice CPU job. Check them (`mybalance`, `sinfo`) and edit both files if they are wrong. Each job takes one whole node
(128 cores).

## The three commands

    tar xzf anvil-c12.tar.gz && cd anvil-c12        # 1. unpack (in scratch)
    sbatch calib.sbatch                             # 2. calibrate: ≤ 20 min on one node (about 3 expected)
    sbatch --array=1-N --time=H:00:00 run.sbatch T1 # 3. the run: N nodes, tier T1 or T2

**Step 2** writes `calib-JOBID.txt`. It should contain `VALIDATION PASSED` and `LIMIT OK`. If it shows anything
else, stop and send the file back. Otherwise it ends with lines such as

    ESTIMATE T1: 5600000 bases, 1800 units (core-hours) ...
      recommended: 2 nodes, about 7.0 h each: sbatch --array=1-2 --time=9:00:00 run.sbatch T1

**Step 3:** use the recommended line for the tier you choose. Each array task is one node with 128 workers, and all
tasks share the `run/` directory. Each job first rebuilds the program on its node and re-checks 15 reference bases;
if that check fails, the job stops without computing anything.

## Progress

    python3 progress.py run T1          # or T2

This prints the blocks done, bases done, cost fraction, failed blocks, live jobs, and the time left at the rate of
the last hour. The last line is `all done` only when every block of the tier is complete. Each job's
`slurm-c12-run-*.out` ends with the same report.

## Time limit, failed node, more nodes, going on to T2

Resubmit the same `sbatch` line. Finished blocks are never redone. The run is cut into about 20,400 blocks of about
20 minutes each (T1 is the first 5,040). When a job hits its time limit, its workers release their blocks. Blocks
held by a node that died are taken over by the next job about 10 minutes after the dead node's last heartbeat. A
cut-off job loses at most one block's time per worker. You can add nodes at any time with another
`sbatch --array=...` line. After T1 says `all done`, submit with `T2` to continue to 16,000,000.

Do not delete `run/` between submissions.

If `progress.py` reports FAILED blocks (a program error, not expected), nothing is retried automatically. Finish the
rest and send everything back: the failed output is kept in `run/failed/`.

## What to send back

One tarball, made in `anvil-c12/` when `progress.py` says `all done` (or whenever you stop):

    tar cf c12-anvil-results.tar calib-*.txt slurm-c12-*.out run/blocks.txt run/progress.txt run/done run/failed run/logs

Expected size: **about 130 MB for T1, about 270 MB for T2.** The block outputs are already gzipped; the raw text is
about 0.8 and 1.7 GB.

## Cost

One unit = one core-hour, so a whole node costs 128 units per hour. The program's time per base is proportional to
b (measured exponent 1.02), so the total cost is k · Σb, with Σb = 2.52·10¹³ for T1 and 1.02·10¹⁴ for T2.

The estimate in the table uses k ≈ 2.5·10⁻⁷ s per unit of b per core. That figure comes from k = 6.6·10⁻⁷ CPU-s
measured on a loaded 6-core AMD FX-6300 (16 bases across the range) and k = 2.9·10⁻⁷ measured earlier on an EPYC
Rome core. It assumes that one EPYC 7763 core in a full node is about 2.6× the FX-6300 core (1.15× the Rome core).
It adds 3 % for job start, the last-block tail and resubmissions. This is an estimate only.

The calibration job measures k directly: 128 processes at once, each running 32 bases spread over 8 strata of the
range. This captures a full node's memory and frequency effects. It prints units for T1 and T2 with their sampling
error; use its figures instead of the table's. Peak memory is about 72 MB per process at b = 8·10⁶ and about 142 MB
at 1.6·10⁷ (18 GB per node).

## Files

`bridge.c` (the program, sha256 in `SHA256SUMS`) · `calib.sbatch` → `calib.sh` · `run.sbatch` → `runjob.sh` →
`worker.sh` · `blocks.py` (the block rule; it checks the rule's output against `CHECKSUMS`, so no base list is
shipped) · `progress.py` · `merge.py` (verification on our side) · `ref/` (21 reference bases and their outputs
from earlier verified runs).
