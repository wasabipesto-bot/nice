# C12 second run on Anvil: every base from 1,000,001 to 16,000,000 again, with a different program

## What this run is for

The first Anvil run (package `anvil-c12`, program `bridge.c`) found no nice two-run number in any base from
1,000,001 to 16,000,000. That result rests on one program. This run repeats the same 12,000,000 bases (every b in
that range with b mod 5 ≠ 1; the bases with b mod 5 = 1 have no nice number and are skipped) with a second
program, `c12x.c`, which shares no code with the first. Its blocks, worker scripts and checks are also new. When
the results come back we compare the two runs base by base.

## Cost

About **7,000 core-hours** (units), with a range of **4,900–9,200**, for the main part of the work. That is about 55
node-hours, for example 6 nodes for about 9 hours each. The estimate comes from timings on a slower x86 machine,
so the calibration job measures the real figure on an Anvil node. It also estimates a second, separate part: a
slow final check that the program runs for a few thousand rare cases. The calibration adds the two and prints
whether the total is within the limit of **10,000 core-hours**. If it is above, do not submit; send the
calibration file back.

The calibration itself takes one node for about 5–10 minutes (limit 20 minutes), so it costs at most about 43 units.

Requirements: gcc, bash 4.4 or later, coreutils, gzip and python3 3.6 or later. No network and no extra modules.
If `gcc` is missing, run `module load gcc` first. Work in scratch space: the results are about 2 GB unpacked
(about 0.3 GB gzipped, which is how they are stored).

## Before submitting: account and partition

`calib2.sbatch` and `run2.sbatch` contain `#SBATCH -A CHANGE_ME_ALLOCATION` and `#SBATCH -p wholenode`. Put in the
allocation used for the first run in **both** files. Each job takes one whole node (128 cores).

## The three commands

    tar xzf anvil-c12x.tar.gz && cd anvil-c12x       # 1. unpack (in scratch)
    sbatch calib2.sbatch                             # 2. calibrate: one node, 5-10 minutes
    sbatch --array=1-N --time=H:00:00 run2.sbatch    # 3. the run: copy this line from the calibration file

**Step 2** writes `calib2-JOBID.txt`. Check three things in it:
- the line `VALIDATION PASSED`;
- the line `COST WITHIN THE LIMIT`;
- the last lines, which look like this (the numbers will differ):

      submit (6 nodes, about 9.1 h each):
          sbatch --array=1-6 --time=12:00:00 run2.sbatch

If the file says `VALIDATION FAILED`, `COST ABOVE THE LIMIT` or `DO NOT SUBMIT`, stop and send the file back.

**Step 3:** submit the printed line. Each array task is one node with 128 workers, and all tasks share the `run/`
directory. At its start each job builds the program, checks its hash, and runs the program's self-test. If the
self-test fails, the job stops without computing anything. The start of each `slurm-c12x-run-*.out` shows these
checks.

## Progress

    python3 progress2.py run

This prints the blocks done (of 21,000), the bases done, the share of the cost done, failed blocks, live jobs, and
the time left at the rate of the last hour. The last line is `all done` only when every block is complete. Each
job's `slurm-c12x-run-*.out` ends with the same report.

## After a time limit, a failed node, or to add nodes

Submit the same `sbatch` line again (with a smaller `--array=1-N` if few blocks are left). Finished blocks are never
redone. A block that was running when the time limit came is discarded and done again from the start; that loses
at most about 20 minutes per core. Blocks held by a node that died are taken over about 10 minutes after that node
stopped. You can add nodes at any time with another `sbatch --array=...` line.

Do not delete `run/` between submissions.

If `progress2.py` reports FAILED blocks (a program error; not expected), they are not retried. Let the rest finish
and send everything back: the failed output is kept in `run/failed/`.

## What to send back

One tar file, made in `anvil-c12x/` when `progress2.py` says `all done` (or whenever you stop):

    tar cf c12x-anvil-results.tar calib2-*.txt slurm-c12x-*.out run/blocks2.txt run/progress2.txt run/PROGRAM.lock run/done run/failed run/logs

Expected size: about 0.3 GB (the block outputs are already gzipped).

## Files

`c12x.c` (the program; its sha256 is the one line of `PROGRAM.sha256`) · `calib2.sbatch` → `calib2.sh` ·
`run2.sbatch` → `runjob2.sh` → `worker2.sh` · `blocks2.py` (the block rule, checked against `CHECKSUMS2`) ·
`progress2.py` · `merge2.py` and `compare12.py` (checks on our side; the calibration also uses `compare12.py`) ·
`ref2/run1_ref.txt` (the first run's lines at 8 bases, which the calibration compares against) · `SHA256SUMS`
(sha256 of every file, as shipped: `sha256sum -c SHA256SUMS`; the two `.sbatch` lines show as changed after you edit
them, which is expected).
