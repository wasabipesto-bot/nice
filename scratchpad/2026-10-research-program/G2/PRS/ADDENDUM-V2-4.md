# Addendum 4 to BRIEF-V2: after the director's verification (director, 2026-12-03 04:22 UTC)

Read after `ADDENDUM-V2-3.md` and `STATE2.md` (the FINAL table at its top, and the section "DIRECTOR, … one doc
line fixed in 01–12" at its very end). Everything in addenda 2 and 3 stands. Still: nothing of the series is
pushed, no workflow dispatched, no pull request, no force-push, nothing killed that is not yours.

## What I found and did

Runner 4 handed back a complete round. My verification passed (chain, tree of 20 equal to `f5a82640`, messages,
descriptions without placeholders or private names) except for one leftover that a mechanical scan found: the doc
comment of `K9` in `common/src/midout/coord.rs` still read "The first coordinate, …" in branches 01–12 and was
corrected only at 13. I fixed that line in 01–12 and re-parented 13–20 on their unchanged trees; the local
branches `prs3/*` point to the new commits; old → new ids are at the end of `STATE2.md`.

## Job A: repeat the checks of 01–12 on the new commits

Their trees changed (one doc line each), so by this round's rule their checks are repeated: for 01–12 lint, the
default members' tests, the GPU library's tests, both client builds; for 03–07 clippy on both device feature sets
and the device tests on the RTX 3060 through CUDA and Vulkan; 06's WGSL lint step; 07's bench as before; 09–12
the database tests with `--workspace`; on the Apple M4 the device tests at 07 again. Use the existing scripts
(they resolve branches by name; eventeo's clone needs the new commits first). Then replace the runs in the FINAL
table.

## Job B: 13–20 keep their runs; say so exactly

Their trees are unchanged, so their runs stand. In the FINAL table give, for every branch, the commit id **and
the tree hash** (`git rev-parse <commit>^{tree}`), and for 13–20 note that the runs were made on the same tree
under the earlier commit id (name it). In the descriptions: **remove a branch's own commit id wherever it is
cited** and say "on this branch" (a maintainer cannot use the ids, and they change at every re-parenting); ids of
other things (a workflow run, the earlier measurements that name their commit and device) stay.

## Job C: the Vulkan client's exit status 139

Runner 4 saw the Vulkan client end with status 139 (SIGSEGV) after it had logged that its field was searched and
recorded (`p3r14`); the same was seen once on 2026-12-02 after a stop by signal (`../BUILD/NOTES-S3C.md`, "Finding
(captured, not fixed)"). Nothing was lost either time, but it is a crash a user would see. Find out what it is,
on eventeo's RTX 3060, when the card is free of Job A (never two device jobs on one card):
1. **How often, and when.** The series' final client through Vulkan against the local API (127.0.0.1): at least
   ten runs that end normally after one field (use the shortest real field or the mode's own stop variable if it
   ends the run the same way: say which) and ten that are stopped by SIGTERM mid-field; the exit status of each.
   The same twenty through CUDA as the comparison.
2. **Is it this series?** The same counts with `main`'s client (`origin/main` `4c4432fa`, built with the same
   Vulkan feature) in its ordinary nice-only mode on the device, ended the same two ways (use the client's
   offline or benchmark mode if it has one; otherwise a local API with a few n-range fields: 127.0.0.1 only,
   never the production API). If `main`'s client also ends with 139 on this driver, it is not the series'
   defect: write that down with the numbers and stop.
3. **If only the middle-out mode does it:** find where (the order in which the device, its thread and the process
   end; `std::process::exit` while a device call is in flight; a destructor of the Vulkan instance after its
   device), with a backtrace if one can be had without root (`RUST_BACKTRACE`, `catchsegv`-style handlers, a
   debug build), and **propose** the smallest fix as a diff in your notes. Do not commit it to `dev/mo-server`
   and do not change the series: I decide.
Write `../BUILD/NOTES-EXIT139.md`: the table of exit statuses (runtime × client × way of ending), the
classification, the backtrace or the reason none could be had, the proposed diff if any, and what the
descriptions of 13, 14 and 18 should say.

## Hand-back

`STATE2.md` current; a summary: Job A's results per branch, Job B done or not, Job C's classification in one
sentence, and anything to decide. If you run low on context, hand back early with `STATE2.md` current and a list
"next, in order".
