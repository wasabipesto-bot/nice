# C12 second run on Anvil: every base from 1,000,001 to 16,000,000 again, with a different program

## What this run is for

The first Anvil run (package `anvil-c12`, program `bridge.c`) found no nice two-run number in any base from
1,000,001 to 16,000,000. That result rests on one program. This run repeats the same 12,000,000 bases (every b in
that range with b mod 5 ≠ 1; the bases with b mod 5 = 1 have no nice number and are skipped) with a second
program, `c12x.c`, which shares no code with the first. Its blocks, worker scripts and checks are also
new. When the results come back we compare the two runs base by base.

## Cost

About **7,000 core-hours** (units), with a range of **4,900–9,400**. That is about 55 node-hours, for example 6 nodes
for about 9 hours each. The estimate comes from timings on a slower x86 machine. The calibration job measures the
real figure on an Anvil node, including the rarer, slower bases. It prints whether the total is within the limit
of **10,000 core-hours**. If it is above, do not submit; send the calibration file back.

The calibration itself takes one node for about 5–10 minutes (limit 20 minutes), so it costs at most about 43 units.

## What a node needs

- 128 cores (a whole `wholenode` node).
- Memory: one process uses about 150–200 MB, and up to about 560 MB at the rare bases with extra work. If all 128
  happened to be at such a base at once, that would be about 71 GB. An Anvil node (256 GB) is ample. The calibration
  prints the largest size it saw (`PEAK MEMORY`) and refuses if a node could not hold 128 of them.
- gcc, bash 4.4 or later, coreutils, gzip and python3 3.6 or later. No network and no extra modules. If `gcc` is
  missing, run `module load gcc` first.
- Scratch space: the results are about 1.5 GB unpacked, 0.3–0.5 GB gzipped (they are stored gzipped).

## Before submitting: account and partition

`calib2.sbatch` and `run2.sbatch` contain `#SBATCH -A CHANGE_ME_ALLOCATION` and `#SBATCH -p wholenode`. Put in the
allocation used for the first run in **both** files.

## The three commands

    tar xzf anvil-c12x.tar.gz && cd anvil-c12x       # 1. unpack (in scratch)
    sbatch calib2.sbatch                             # 2. calibrate: one node, 5-10 minutes
    sbatch --array=1-N --time=H:00:00 run2.sbatch    # 3. the run: copy this line from the calibration file

**Step 2** writes `calib2-JOBID.txt`. Check four things in it:
- the line `VALIDATION PASSED`;
- the line `PEAK MEMORY: ... MEMORY OK`;
- the line `COST WITHIN THE LIMIT`;
- the last lines, which look like this (the numbers will differ):

      submit (6 nodes, about 9.1 h each):
          sbatch --array=1-6 --time=12:00:00 run2.sbatch

If the file says `VALIDATION FAILED`, `MEMORY TOO SMALL`, `COST ABOVE THE LIMIT` or `DO NOT SUBMIT`, stop and send
the file back.

**Step 3:** submit the printed line. Each array task is one node with 128 workers, and all tasks share the `run/`
directory. At its start each job builds the program, checks its hash and runs the program's self-test (1–2
minutes). If the self-test fails, the job stops without computing anything. The start of each
`slurm-c12x-run-*.out` shows these checks.

## Progress

    python3 progress2.py run

This prints the blocks done (of 21,000), the bases done, the share of the cost done, failed blocks, live jobs, and
the time left at the rate of the last hour. The last line is `all done` only when every block is complete.

## After a time limit, a failed node, or to add nodes

Submit the same `sbatch` line again (with a smaller `--array=1-N` if few blocks are left). Finished blocks are never
redone. A block that was running when the time limit came is discarded and done again from the start; that loses
at most about 20 minutes per core. Blocks held by a node that died are taken over about 10 minutes after that node
stopped. You can add nodes at any time with another `sbatch --array=...` line.

Do not delete `run/` between submissions.

## If a block fails

This is not expected. The program checks its own arithmetic as it goes; if a check fails, or it cannot write its
output, the block is kept in `run/failed/` and the whole run stops: every job finishes the block it is on and
ends with a line `RUN HALTED: ...` in its `slurm-c12x-run-*.out`, `progress2.py` says `RUN HALTED`, and new jobs
refuse to start. Do not resubmit; send everything back as below.

## What to send back

One tar file, made in `anvil-c12x/` when `progress2.py` says `all done` (or whenever you stop):

    tar cf c12x-anvil-results.tar calib2-*.txt slurm-c12x-*.out run/blocks2.txt run/progress2.txt run/PROGRAM.lock run/done run/failed run/logs

(add `run/HALT` if it exists). Expected size: 0.3–0.5 GB (the block outputs are already gzipped).

## Files

`c12x.c` (the program; its sha256 is the one line of `PROGRAM.sha256`) · `calib2.sbatch` → `calib2.sh` ·
`run2.sbatch` → `runjob2.sh` → `worker2.sh` · `blocks2.py` (the block rule, checked against `CHECKSUMS2`) ·
`progress2.py` · `merge2.py` and `compare12.py` (checks on our side; the calibration also uses `compare12.py`) ·
`ref2/run1_ref.txt` (the first run's lines at 12 bases, which the calibration compares against) · `ref2/wbases.txt`
(bases with extra work, which the calibration times) · `SHA256SUMS` (sha256 of every file, as shipped:
`sha256sum -c SHA256SUMS`; the two `.sbatch` files show as changed after you edit them, which is expected).
