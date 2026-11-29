# The middle-out join: a second independent soundness audit, at today's head (brief, 2026-11-29 05:55 UTC)

You are an independent auditor. You did not write this code and you are not here to like it. Work alone (do
not start subagents). **Hard stop 12:30 UTC today**; hand back earlier if you are done.

## Why

"nice" is a distributed exhaustive search for a number whose square and cube together use every digit of a
base once. Its expected result is *nothing found*; its whole value is that a base declared empty really is
empty. A redesigned GPU search join ("the middle-out join", `common/src/midout/` on the fork branch
`dev/mo-mode`, head **`23823929`**, worktree `~/projects/nice/.worktrees/mo-group` on ivory: read-only for you)
is meant to search base 64 and base 65. Base 64 alone holds about 73 % of all the odds the project can still
reach, and most of it will run on one AMD card (RX 9070 XT, Vulkan through wgpu, **64-lane planes**).

The first independent audit was on 2026-11-18 (`G2/AUDIT-MO.md`; its findings were fixed by the accounts of
`EXPERIMENTS.md` MO.5). Since then eleven days of changes went in, each tested and most reviewed one at a
time, but **nobody has asked the whole-path question at the current head**:

**Can this code lose a candidate n, or record a field as searched when part of it was not, without any
check noticing? Find the ways before a base depends on it.** A finding with a reproduction is worth more than
ten suspicions; a suspicion with a file and line is still worth writing down. "I looked at X and found it
sound, because …" is a result too: say what you covered.

All paths below are under `~/projects/nice/scratchpad/2026-10-research-program/` on ivory unless they start
with `~`.

## Read first

1. `../2026-11-midout-design/DESIGN.md` §1–§5 and §7 (the pipeline, what a field is, the accounts, the data
   between stages, the tests). **Its line numbers are for an older commit (`0b6e22e1`)**: use it for the ideas,
   read the code at `23823929`.
2. `G2/AUDIT-MO.md` (the first audit: its method and the defect classes that were real) and `T2/SOUNDNESS.md`
   (the audit of production's join).
3. What changed since the first audit, newest first: `EXPERIMENTS.md` entries B65.10 (the route now
   synchronises every 128 slices; every earlier test and measurement used 16), B65.6 (`B65/HOOKS-NOTES.md`:
   fault emulation is a comptime choice), B65.5 (`B65/FIXES-NOTES.md`: per-lane counts on nine appended lists;
   its table of appends), B65.4 (`B65/LEVERS-RESULTS.md`, `B65/LEVERS-REVIEW.md`: shared parents and a compact
   tops list on the wide path), B65.3 (`B65/READS-RESULTS.md`: batched reads), MODE.1–MODE.3 (`G2/MODE-NOTES.md`,
   `MODE2/REVIEW.md`, `MODE2/FIX-NOTES.md`: the client mode `nice_client midout`, its stop rule, its
   development server), MO.13–MO.16 (the cleaned branch).
4. Compiler traps already met (look for their shapes): `T26B/CUBECL-ISSUE-DRAFT.md` (several atomic stores of
   one value in a basic block are merged into one on the SPIR-V path), `G2/port/CUBECL-LOOP-BREAK-ISSUE-DRAFT.md`,
   the Apple Metal division defect (the WGSL lint, `scripts/wgsl-lint.py`).

## What to do, in this order (base 64's narrow path first: `gpu.rs`; then the wide path `gpu_wide.rs`)

1. **Every hand-over of candidate-bearing data, at this head.** From the field's definition to the submitted
   record: slices of a field (`coord.rs`), tops (the device hierarchy), parents (per slice and shared across a
   digit, clipped range ends included), the main kernel (jobs, probes, the common-mask chunk skip, the ballot
   transposes of phase 2, the pairing of phase 3, the records and slabs), the expansion and its prefilter
   forms, the survivor list, production's check kernel, the nice-number read-out, the group read on the host,
   the sampled CPU check, the client's result and submission. For each hand-over write one row: what a loss
   there would look like; which count, account or check sees it and where in the code; the evidence (an
   existing fault test by name, a test you add, or an argument); what is left uncovered. Known residual to
   start from: the phase-2 ballot transposes are data, not appends, and a lane lost there is seen only by the
   sampled check (`B65/FIXES-NOTES.md`): say how bad that is and whether a cheap count exists.
2. **Every limit again, with 128 slices per group.** Capacities, field widths (16-bit and 32-bit packed
   fields), counters. A group's per-unit counters are u32 (`cnt`, `NCNT`): for each counter, the largest
   value a group of 128 (and 256, the drivers' limit) can reach at base 64 and base 65, the margin, and what
   a wrap would do: **a loud error, a wrong telemetry number, or a wrong account that passes?** The director
   believes the only counter within an order of magnitude of wrapping is the per-unit `flat` (pairs before
   the keep mask) and that it enters no account: verify or refute. Prove behaviour by fault injection where
   you can.
3. **What the sampled CPU check proves, in numbers.** One random slice of a field's 4,096 (4,225 at base 65) is
   recomputed on the CPU. For a defect that corrupts a fraction f of slices, or one slice in every field, or
   only slices with some property: the chance it is seen per field and over a base of about 2.6e5 fields
   (base 64). State plainly which classes of defect nothing but this check would see, and which nothing at
   all would see.
4. **Code that has never run on 64-lane hardware.** The kernels are compiled per plane width; the branches
   `comptime!(w == 64)` (and anything else that differs at 64 lanes) run only on AMD cards. The RX 9070 XT last
   ran this code on 2026-11-25 (`G2/WINDOW3-RESULTS.md`, branch `dev/mo-clean` `66305ada`). List every line
   that executes at width 64 and was added or changed after `66305ada` (`git diff 66305ada 23823929 --
   common/src/midout/`), with what it does and what would go wrong if it were wrong: this is the list of
   things a test run on that card must cover before production. Read those lines as if you were the card:
   lane 0 assumptions, partly filled planes, ballots after branches.
5. **The client path** (`client/src/` midout mode; `G2/MODE-NOTES.md`): can a field be submitted as searched
   when its search failed, was stopped, or covered fewer slices than the field has? Re-verify the review's
   conclusions at this head, including a failure in a later group of a field now that a group is 128 slices.
6. If time remains: a parity sweep on the card of your choice (device against the CPU reference on real
   base-64 slices chosen by a recorded seed, and base-65 slices), with the route's group size of 128.

Do not review style, speed or naming.

## Machines

- **ivory** (this machine): reading, git, notes; no cargo builds here (little disk; four slow cores).
- **eventeo** (the owner's box under our lease; FX-6300, six cores; RTX 3060 12 GB = nvidia-smi index 1 and
  wgpu adapter `DiscreteGpu(1)`; GTX 1060 3 GB = index 0; CUDA, and Vulkan through wgpu at 32-lane planes
  after `. ~/research/scripts/env_vulkan.sh`). `ssh claude@eventeo`, no sudo, write only under `/home/claude`,
  research root `~/research`. It is **off**: wake it from ivory with `~/.local/bin/wake-eventeo` (about 45 s).
  First thing after login: `touch ~/research/keep-up.aud2` (holds the box up); last thing: copy your results
  to ivory (`AUD2/runs/`), `rm ~/research/keep-up.aud2`, `bash -l ~/research/scripts/off_if_idle.sh`, and add
  one changelog line to `~/SYSTEM_STATE.md`. Every script sources `~/research/scripts/env.sh` (it points the
  API address at a closed local port). Build and test scripts to copy from: `B65/scripts/build_t.sh`,
  `build_b65.sh`, `run_b65.sh`, `fixes/tests_fx.sh` (their headers say what they do); the tree is fetched from
  the fork (`git fetch fork <branch>` in `~/projects/nice` on eventeo). A test build takes 5–6 minutes, the
  full device test set about 10 minutes per runtime.
- **mayalaran** (Apple M4, Metal, 32-lane planes; `ssh justin@mayalaran`, the owner's account): only if you
  need Metal; write only inside `~/claude` (`~/claude/README.md`, `~/claude/scripts/`); no services; clear
  `~/claude/t` when done.
- No machine we can use runs 64-lane planes. Do not ask for the RX 9070 XT.
- **Never contact the production API** (never claim from or submit to it); never touch the server, the live
  fleet, upstream `main`; open no pull request; rent nothing.

## Rules for code

- You change nothing on `dev/mo-mode`. Tests and fault switches you write go on a new fork branch
  **`aud/mo-soundness-2`** cut from `23823929` (push new commits only; never force-push, never amend a pushed
  commit; no pull request), or stay as patches under `AUD2/`.
- Never `pkill -f` or `pgrep -f` with a pattern that appears in the same command line: record PIDs and kill by
  PID.
- If a tool or permission is denied, do not work around it: say so in the hand-back.

## Deliverable (by 12:30 UTC)

`AUD2/AUDIT.md`:
1. **Findings**, ranked: (A) a way to lose a candidate or record unsearched work without any check failing,
   with a reproduction (commands, output) or a precise argument; (B) a suspicion with file and line and what
   would settle it; (C) limits and margins. For each: path (narrow, wide, client), runtime(s), what would
   catch it today, and the smallest fix you can see (do not build fixes beyond a test that shows the defect).
2. The table of hand-overs (item 1) and the table of limits (item 2).
3. The sampled check's numbers (item 3).
4. The list for the 64-lane test (item 4).
5. What you did not look at.

A final report to me of at most 15 lines: the findings by rank in one line each, and the three things you
would do before a base runs on this code.
