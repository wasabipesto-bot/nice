# The second audit's findings fixed on the branch (brief, 2026-11-29 08:25 UTC)

You are the engineer. Work alone (do not start subagents). **Hard stop 13:30 UTC today**; hand back earlier if
done. All paths are under `~/projects/nice/scratchpad/2026-10-research-program/` on ivory unless they start
with `~`.

## Context

"nice" is a distributed exhaustive search whose expected result is *nothing found*; its value is that a base
declared empty is empty. The redesigned GPU join ("middle-out", `common/src/midout/`, fork branch
`dev/mo-mode` at `23823929`) was audited this morning by an independent auditor. **Read `AUD2/AUDIT.md` in
full first** (its findings B1–B4 and C1–C2, the table of hand-overs, and §9, which says what its tests are and
how it ran them on eventeo). No way to lose a candidate with every check passing was found, but four gaps
were, each reproduced by a test on the fork branch **`aud/mo-soundness-2`** (head `561d97a7`, five commits on
`23823929`: tests, host-side fault bits, and one fault block inside `if comptime!(emul)`).

Your job is to close them, smallest first, and to turn the audit's reproductions into regression tests that
assert the *fixed* behaviour.

## The work, in this order (stop where the time ends; a finished smaller set beats an unfinished larger one)

Cut **`dev/mo-aud2-fixes`** from `aud/mo-soundness-2` (`561d97a7`); one commit per item.

1. **B1 (base 65):** `run_field_wide` reads the field's nice numbers after the sampled slice's rerun, so a nice
   number in the sampled slice is reported twice. Read them before, as `gpu.rs` does. The audit's base-10 test
   must then give `[69]` with the sampled check on and off; put it in the CI-sized tier (it runs in seconds on
   lavapipe).
2. **B4 (base 65):** the in-field comparison of the sampled slice compares survivors only; record and compare
   checked as well, as base 64 does. The audit's field-only fault must be loud on both paths.
3. **C1:** delete the dead group-wide word `C_LSLOTS` and `my_lslots` (both paths; it wraps and nothing reads
   it). Say in a comment at the group-size bound which per-unit words are telemetry only and what their
   measured margin is at 128 and 256 (the audit's §3).
4. **B2 (both paths): put the final check under the sampled check.** Today nothing compares what the check
   kernel does with anything. In the sampled slice's rerun (it runs alone, once per field), run the check in
   its existing probe mode (`CHECK_PROBE` of production's `check_kernel` for base 64; `probe` of
   `wcheck_kernel` for base 65) over that slice's prefiltered list and compare every entry with the host
   (base 64: the n it rebuilt against the list's n; base 65: its distinct-digit count against
   `arith::unique_digits`). **Do not change production's `check_kernel`** (`cubecl_join.rs` is production code
   shared with today's join): use its probe mode as it is. The audit's check-input fault must become loud
   through the field path on both paths. State precisely in the notes what this does and does not cover (in
   particular: the probe-compiled variant is another compile of the kernel than the one that tests the
   field's entries; and at base 64 probe mode shows the rebuilt n, not the digit test).
5. **B3 (both paths): a count for the phase-2 transposes.** As the audit proposes: every valid child has
   exactly 20 distinct digits, so a chunk's columns hold exactly 20 · nv bits; each lane adds the popcount of
   its column words per task into a shared word, compared at the round's end (an error word like the
   `C_ERR_*`; mind the SPIR-V trap: never two atomic stores of one value in one basic block; mind planes that
   are partly filled and the wide path's digits 64.. and pad row). The audit's one-bit fault must be loud on
   every slice it touches, with the sampled check off. If you see a cheap way to also catch bits moved to a
   wrong column (the audit's weighted sum), say what it would cost; build it only if it is small.
   **Timing line for item 5:** if it costs more than 1.0 % of a base-64 field on the RTX 3060 through Vulkan
   or through CUDA (two alternating rounds against the head without it, the timed field t 77777 after a
   warm-up, `--no-cpu-check`), keep it as the last commit, report the number, and do not try to tune it today.
6. **C2:** the narrow `tdigz2`'s padding of an empty top mask (unreachable at base 64): make it explicit as
   the wide kernel does, or fail loudly; only if time remains.

**Tests.** Rename the audit's tests and messages so that they describe what they show (no "aud2" or "AUD2" in
code or test names; nothing in the repository refers to an audit, an agent, or these notes). Each reproduction
becomes a test that asserts the loud outcome (or the single report). Keep the fault bits host-side or inside
the emulation build, as they are.

**Verification before hand-back** (state exactly what ran):
- the full device set through CUDA and through Vulkan/SPIR-V on eventeo's RTX 3060 (`B65/scripts/fixes/tests_fx.sh`
  shows the set) plus the new tests; counts of base-64 field 77777 and base-65 field 77777 equal to
  `B65/runs/group2/` (48,216,914,309 / 1,384,731,444 and 69,601,522,205 / 2,222,575,676);
- the CI-sized tier and the new tests on the M4 through Metal (`ssh justin@mayalaran`; `~/claude/README.md`,
  `~/claude/scripts/`; write only inside `~/claude`; clear `~/claude/t` when done);
- `just lint` clean (run it on the M4 or eventeo, not on ivory) and both fork workflows green on the final
  head: `gh workflow run "GPU Device Parity" -R wasabipesto-bot/nice --ref dev/mo-aud2-fixes` and
  `gh workflow run "Rust Cross-Platform Build, Test, and Release" -R wasabipesto-bot/nice --ref dev/mo-aud2-fixes`
  (if GitHub cancels macOS jobs for lack of runners, `gh run rerun <id> --failed`); if the matrix has not
  finished by your stop, say which jobs were still running;
- timing of the final head against `23823929`'s benches on the RTX 3060 (`hk1-bench-*` on eventeo is `6abf5743`,
  the same kernels as `23823929`): base 64 narrow and base 65 wide, CUDA and Vulkan, two alternating rounds.

## Machines and rules

- **eventeo** (off now): wake from ivory with `~/.local/bin/wake-eventeo`; `ssh claude@eventeo`; first
  `touch ~/research/keep-up.fix`; every script sources `~/research/scripts/env.sh`; the auditor's scripts are in
  `AUD2/runs/scripts/` and on the box under `~/research/aud2/scripts/`, its tree `~/projects/nice/.worktrees/aud2`
  and target `~/research/t/aud2` (reuse them: a rebuild is minutes). At the end: copy results to
  `AUD2/runs-fixes/` on ivory **before** anything else, `rm ~/research/keep-up.fix`,
  `bash -l ~/research/scripts/off_if_idle.sh`, one changelog line in `~/SYSTEM_STATE.md`.
- **ivory**: reading, git, notes; no cargo builds.
- Never contact the production API; never touch the server, the live fleet or upstream `main`; open no pull
  request; rent nothing; do not ask for the RX 9070 XT.
- You push only `dev/mo-aud2-fixes` (new commits; never force-push, never amend a pushed commit). You do not
  merge into `dev/mo-mode`: the director reads the diff and merges after a review.
- Never `pkill -f` or `pgrep -f` with a pattern that appears in the same command line; kill by recorded PID.
- If a tool or permission is denied, do not work around it: say so in the hand-back.

## Deliverable (by 13:30 UTC)

`AUD2/FIXES-NOTES.md`: per item what changed (file and function), the test that shows it, its output before
and after on each runtime, what it costs (item 5 and the whole series, per runtime and base), what is left
uncovered, and anything you found on the way. A final report to me of at most 15 lines.
