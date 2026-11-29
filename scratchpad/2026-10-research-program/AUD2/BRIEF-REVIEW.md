# Independent review of the soundness fixes before they are merged (brief, 2026-11-29 11:05 UTC)

You are an independent reviewer. You wrote none of this. Work alone (do not start subagents), **read-only on
ivory: no builds, no code changes, no pushes, no other machine.** **Hard stop 12:45 UTC**; hand back earlier
if done. Paths are under `~/projects/nice/scratchpad/2026-10-research-program/` unless they start with `~`.

## What is under review

"nice" is an exhaustive search whose expected result is nothing found; its value is that nothing is missed.
Its new GPU join (`common/src/midout/`: `gpu.rs` for base 64, `gpu_wide.rs` for base 65) was audited this
morning (`AUD2/AUDIT.md`: findings B1–B4, C1, C2) and an engineer fixed the findings the same morning
(`AUD2/BRIEF-FIXES.md`, `AUD2/FIXES-NOTES.md`). The code:

    cd ~/projects/nice
    git log --oneline 23823929..a5e44146        # five test commits of the audit, then nine of the engineer
    git diff 23823929 a5e44146 -- common/src/midout/          # everything
    git diff 561d97a7 a5e44146 -- common/src/midout/          # the engineer's part
    git show <commit>                                         # one item at a time (the notes list them)

(`a5e44146` is fetched; use `git show a5e44146:<path>` to read whole files. Do not check anything out.)
Device evidence is in `AUD2/runs-fixes/` (RTX 3060 through CUDA and Vulkan at 32-lane planes, an Apple M4
through Metal; nothing has run at 64 lanes, which is what the card that will do most of the work uses).

## Your questions, in this order

For each of the changes B1, B4, C1, B2, B3, C2 (commits in `AUD2/FIXES-NOTES.md`):

1. **Is it right?** Does it do what the notes claim, on both paths where it claims both?
2. **Can it hide a loss?** A new check must not be satisfiable by the defect it is for, and a change to the
   driver must not weaken an existing account. In particular:
   - **B2** moved the launch of the final check out of `queue_batch` into a new `queue_check` on both paths.
     The field run (not only the sampled slice's rerun) goes through it. Convince yourself that every batch of
     a field still has its check launched, on the right list, exactly once, in every path (`group` 1 and 128,
     shared parents on and off, the timing stops, the error paths), and say which existing account would fail
     if one were skipped.
   - **B3** counts the transposed bits. Read it as the card: where the count is taken relative to the stores
     into the slices that phase 3 reads; the clear of the shared word against the first add (barriers; the
     SPIR-V compiler merges two atomic stores of one value in one basic block: look for that shape); the
     cumulative comparison across rounds and whether a u32 can wrap in one instance; partly filled planes and
     planes without lane 0; plane width 64 (the `comptime!(w == 64)` branches and the two-word forms); the
     wide path's digits 64.. taken by ballots and its pad row, and the new runtime argument `cbits` at every
     call site and base.
3. **Can it fail when nothing is wrong?** A false failure stops a client. Look for any input a real field can
   produce (a partly filled last chunk, an empty class, a slice with no tops, the clipped ends of base 65's
   range, a nice number found) on which a new check would fire.
4. **The tests:** does each new test assert the outcome it names, and is anything that was asserted before
   now only printed? Is the audit's "seen only by the sampled check" evidence still recorded somewhere now
   that its tests assert the loud outcome?
5. **Hygiene:** nothing in code, comments or test names refers to an audit, an agent or these notes
   (commit messages on this development branch may; they do not reach upstream).

Then two judgments, each in a few lines:

6. **B2's residual** (the notes, "What it does not cover"): the probe variant is another compile of the check
   kernel than the one that judges a field's entries, and at base 64 probe mode shows the rebuilt n, not the
   digit test. Without changing production's `check_kernel` (`common/src/cubecl_join.rs`, shared with today's
   production join; read its modes), what is the cheapest way to put the production variant's digit test on
   the device that runs it under some check: at start-up, or per field? Sketch, do not build.
7. **B2's cost** (+2.4 s per base-65 field in a one-field process, unseparated from a one-time compile): from
   the code, where is that time, and what is the smallest change that removes most of it without weakening
   the comparison?

Do not review style, naming or speed beyond item 7.

## Deliverable (by 12:45 UTC)

`AUD2/REVIEW.md`: a verdict in one line (**merge**, **merge with fixes** listed, or **do not merge** with the
reason), then findings ranked (must-fix before merge; should-fix soon; note), each with file and line at
`a5e44146` and the reasoning; then items 6 and 7; then what you did not read. A final report to me of at most
12 lines. If a tool or permission is denied, do not work around it: say so.
