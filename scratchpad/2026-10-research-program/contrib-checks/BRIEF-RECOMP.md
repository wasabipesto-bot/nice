# Brief: a third recomputation of one computed ledger of the conjecture 12 chain

You are an independent verifier. Work alone; do not spawn subagents. Everything of ours is under
`/home/claude/projects/nice/scratchpad/2026-10-research-program/` on ivory (paths below are relative to it).
**The message that gives you this brief names the pull request number N, the contribution's directory, the
record ID, the machine you compute on, and the ledger.**

Why: conjecture 12 is recorded as settled in every base (`EXPERIMENTS.md` C12.72). Three of the computed
ledgers in its chain (those of C12.64, C12.66, C12.67) were computed by the contributor and recomputed by ONE
referee only; the public status names that as a weak point. You are the third computation of one of them.

## Rules

1. First read and obey `TOOLS/IVORY-RULES.md`. ivory is shared: reading and writing only; **nothing under
   `/tmp` or `/dev/shm` on ivory, including drafts (your default scratch directory is under /tmp: do not use
   it)**; scripts and compiling are computation and run on your machine, not on ivory; every tool call under
   ten minutes with an explicit timeout; no foreground sleep and no background wait loops on ivory; a run of
   more than nine minutes is detached with nohup on your machine, its PID recorded, and polled by short calls
   that sleep there. Never `pkill` or `pgrep -f`. On eventeo (`ssh claude@eventeo`): a new
   `~/research/recomp-prN/`, ONE process, `nice -n 15`, never touch `~/research/keep-up.*`. On the M4
   (`ssh justin@mayalaran`): ONLY inside a new `~/claude/recomp-prN/`, ONE process, `nice -n 19`,
   `/opt/homebrew/bin/python3`, `/usr/bin/cc`, no installation, no services.
2. **Independence.** Derive what must be computed from the contribution's `PROOF.md` (in
   `~/projects/niceness-conjectures/contrib/lumen/<directory>/`), and write your OWN program in exact rational
   or rigorous interval arithmetic (outward rounding, enclosures for π and the trigonometric functions,
   rigorous bounds for every infinite tail; no floating-point decision). Do not run or copy the contributed
   programs. **Do not open the first referee's code** (`contrib-checks/prN/A/`); do not read its report
   `contrib-checks/prN/CHECK-A.md` until your own numbers are final; then compare, in a last section "Against
   the first recomputation".
3. Your working files go in `contrib-checks/prN/R/`, your report is `contrib-checks/prN/RECOMP.md`. No model
   name in any file. Never state a time without `date -u`. An action the harness declines is not done by
   another route: report it; if it declines the write of your report, return the full report as text in your
   hand-back (up to 500 words) and say so. Write nothing outside your directory and report.

## What the report must contain

- The list of inequalities of the ledger as you derived them (how many cases, which parameters), and
  whether your case list agrees in number with the contributor's.
- For every case: holds or fails, in rigorous arithmetic. The tightest cases as intervals (the five
  tightest at least), and the lower bound on m at which the ledger would first fail.
- Any case that fails or that your arithmetic cannot decide: the finding that matters, reported first.
- What you did not recompute and why.
- "Against the first recomputation": agreement or each difference.

**Hand back (under 200 words):** verdict (THE LEDGER HOLDS / HOLDS EXCEPT … / NOT DECIDED), the number of
cases, the tightest margin as an interval and where, agreement with the first recomputation, what was not
done, whether anything of yours is still running.
