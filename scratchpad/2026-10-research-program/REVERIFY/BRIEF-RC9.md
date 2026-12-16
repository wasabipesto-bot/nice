# Brief RC9: a full independent recount of conjecture 9's counts on the M4 (written by the research coordinator, 2026-12-16)

You are an engineer for the research coordinator of the "nice numbers" research program. Program directory:
`~/projects/nice/scratchpad/2026-10-research-program` on ivory (called P below). This is rote, careful work: set
up a long count on another machine, validate it first, launch it, leave a collection script, hand back. You do
not wait for the count to finish. Expected agent time: 45 minutes or less.

## Read first (in this order)

1. `P/TOOLS/IVORY-RULES.md`: it binds you. In short: ivory is shared; no compute of more than a few seconds on
   ivory; nothing under `/tmp` or `/dev/shm` on ivory, **including drafts and scratch files** (your default scratch
   directory is under `/tmp`: do not use it; write under `P/REVERIFY/c89/rc9/`); every tool call under ten minutes
   with an explicit timeout; no foreground sleep on ivory; no cargo, lake or npm on ivory.
2. `P/REVERIFY/2026-12-15-conj8-9-recount.md`: what the earlier verifier did for conjecture 9 (the cube counts
   P₃ at bases 27, 28, 30), with which code, what was recounted in full and what only by a 3.2 % sample.
3. The code and data in `P/REVERIFY/c89/`: `cube.c`, `drive2.py`, `gen_queue.py`, `queue.txt`, `compare2.py`,
   `pub_cu27.txt`, `pub_cu28.txt`, `pub_cu30.txt`, the `run_cu*.log` files and the tally. This is the verifier's
   own code: it is the code to use. Do not use the program that produced the published counts.

## Goal

Every chunk of the conjecture 9 count at bases 27, 28 and 30 recounted by `cube.c` on the M4, so that afterwards
each chunk's level counts can be compared with the published per-chunk values and the totals with the published
P₃ counts. A full recount of all chunks is preferred to "the chunks eventeo did not do", so that the result stands
alone; fall back to the remaining chunks only if the full set does not fit the time bound below.

## The M4 (mayalaran): rules

- `ssh justin@mayalaran`. Write **only inside `~/claude`**; make one new run directory
  `~/claude/runs/rc9-1216/` and keep everything of this job in it. Touch nothing else there:
  `~/claude/runs/pairs32-1210/` in particular stays exactly as it is.
- No services, no launchd, no sudo, no package installation. `/usr/bin/cc` and `/opt/homebrew/bin/python3` exist.
- Start the workers with `nohup nice -n 19`, **at most six processes at any time**. Write every PID you start
  into `~/claude/runs/rc9-1216/pids_at_launch.txt` at launch.
- Never `pkill`, never `pgrep -f`. If something of yours must be stopped, kill it by its recorded PID only.
- If the harness declines an action, do not do it by another route: say so in your hand-back.

## Steps

1. **Copy and build.** One compressed tar stream from ivory to the run directory (not file-by-file `scp`, which
   is very slow on this link). Build with `cc -O2` (add only flags the eventeo build used and clang accepts).
   Record the compiler version and the exact command.
2. **Validate before any production chunk.** Re-run on the M4 at least 30 chunks that eventeo already recounted
   (at least 8 per base, 27, 28 and 30; chosen from the existing logs) and compare the output lines with the
   eventeo lines: they must be identical. Also run whatever small-base check against the Python reference the
   earlier verifier used (`ref.py`), if it takes under five minutes. Any difference: stop, do not launch, report.
3. **Measure.** Seconds per chunk with one process and with six in parallel. Compute the wall time for the full
   set. Bound: if the full set would take more than 4 days with six processes, launch only the chunks not yet
   recounted on eventeo, or stop and report if even that exceeds 4 days.
4. **Launch.** A driver that hands chunks to six workers, is restartable (a chunk counts as done only when its
   complete output line is in place; a restart skips done chunks), appends one line per finished chunk to a
   progress file, and writes a last line `all done` when every chunk is done. Logs inside the run directory.
   After launch, check after a few minutes that six workers are running, that finished chunks agree with the
   published per-chunk values so far, and that the rate matches step 3.
5. **Collection script** `P/REVERIFY/c89/collect_rc9.sh`, to be run from ivory by the coordinator later. It must:
   refuse unless the progress file ends with `all done` and no worker is left; copy the outputs in one compressed
   tar stream; compare sha256 of every file with the M4's copy; delete nothing on the M4; and then print the exact
   commands that run the comparison **on eventeo** (`ssh claude@eventeo`, directory `~/research/rc9collect/`,
   `python3 -I`), because the comparison is compute and stays off ivory. The comparison: every chunk present
   exactly once; each chunk's level counts against the published per-chunk values (`pub_cu*.txt`); totals per base
   against the published P₃ counts; every disagreement listed, with a final line `EQUAL` or `DIFFERENT`.
   Every call in the script must finish well inside nine minutes.

## Deliverable and hand-back

`P/REVERIFY/RC9-LAUNCH.md` (short): what was built and how, the validation result, the measured rate, how many
chunks were launched, the expected finish time in UTC (read `date -u` before writing any time), the one `ssh`
command that shows progress, the path of the PID file, how to collect. Hand back the same in a few lines, with
anything you could not do and any rule you may have broken.

Do not record anything in `EXPERIMENTS.md`, the READMEs or the journal; do not publish, sync or push anything;
do not send anything to anyone. One line in `P/PLAN-2026-12-13.md` under "## State (newest first)" when you
launch, beginning "RC9 engineer:".
