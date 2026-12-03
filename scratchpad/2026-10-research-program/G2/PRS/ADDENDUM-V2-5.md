# Addendum 5 to BRIEF-V2: the stop path's exit, and the last eight branches (director, 2026-12-03 07:14 UTC)

Read after `ADDENDUM-V2-4.md`, `STATE2.md` (the FINAL table at its top) and `../BUILD/NOTES-EXIT139.md`. Everything
earlier stands. State: branches 01–12 are **on the fork** as `prs3/midout-01…12` (pushed by me at 07:13 UTC after
runner 5's rechecks; parity runs dispatched by me on the device branches, two at a time). **13–20 are local and are
not pushed yet**, because of the decision below.

## The decision

Runner 5 showed (`../BUILD/NOTES-EXIT139.md`): at a normal end the exit status 139 comes from NVIDIA's Vulkan
driver (`main`'s client does it too, at the same address): not this series' defect. **But after a stop by signal
the mode's handler path calls `std::process::exit(128 + sig)` (`client/src/midout_route.rs`) while a device call
is still in flight; libc then runs the driver's exit handler and the client segfaults, ten times out of ten on
that driver, where `main`'s client ends with 143.** That is this series' defect and it is fixed in the series.

## Job 1: the fix, as one more commit on `dev/mo-server`

After a stop by signal the client must end **without running any library's exit handlers and without looking like
a crash to a supervisor**. Choose the smallest correct way and say why in the commit message:
- restore the signal's default disposition and re-raise it (the process dies by the signal: a shell shows 143, a
  supervisor sees "terminated by SIGTERM"), or
- `_exit(128 + sig)` after the log is flushed (exit code 143, no handlers).
Either needs `libc` as a direct optional dependency of the client beside `signal-hook-registry` (it is already in
the tree transitively: check `Cargo.lock` does not change beyond the client's entry), or `signal-hook`'s
`low_level` module instead of the registry crate if that is smaller. Whatever the mode prints and records before
it ends on a stop (the stop lines, the submission of a finished field) must be unchanged and flushed. Existing
tests of the stop path keep their meaning: adapt an assertion on the exit status only if the way of ending makes
it necessary, and say so. Windows and macOS must still build (the handler's `cfg` as it is now). Nothing else in
the commit.

Checks on eventeo before pushing (plain fast-forward): `just lint`; the workspace tests with the database tests;
both client builds; the mode's own tests; then **on the RTX 3060: ten stops by SIGTERM mid-field through Vulkan and
ten through CUDA with the fixed client against the local API (127.0.0.1): every one must end by the signal or with
143, none with 139, and the server's state after each must be what it was before the fix (the field claimable
again or recorded, as designed); three stops by SIGINT each; ten normal ends through Vulkan for the record (the
driver's own 139 may still appear there: count it).** Add the table to `../BUILD/NOTES-EXIT139.md` under a new
heading "After the fix".

## Job 2: re-cut 13–20, checks scoped to what changed

The fix belongs in the branch that introduces the handler (13). Re-cut 13–20 locally on it (one commit per branch;
01–12 are on the fork and are not touched; the tree of 20 must equal the new head of `dev/mo-server`). Then:
- Record for every branch 13–20 the tree hash of `common/`, `api/`, `jobs/`, `schema/`, `web/`, `scripts/` before and
  after (`git rev-parse <commit>:<dir>`). **Where a directory's tree hash is unchanged, the checks that build only
  from it stand** (the device tests of `nice_common` on the RTX 3060 and the M4, the database tests of `api` and
  `jobs`, the insertion runs), recorded in the FINAL table as "same tree of <dir>".
- Repeat on the new commits everything that compiles the client: lint, the default-member tests, both client
  builds on 13–20; the real client against the local API on real fields at 13, 14 and 18 (RTX 3060, as before); on
  the Apple M4 the two base-64 fields at 13 and the base-65 field at 18.
- Run my scan again after the cut: no branch may contain a line that any of the four source commits after
  `02b1916a` removed or reworded (compare every removed line of `git diff 02b1916a <new head>` against every
  branch's files; lines that the final tree still has elsewhere do not count).

## Job 3: descriptions

- 13: what a stop does and how it was tested (the table's numbers); that at a normal end NVIDIA's Vulkan driver can
  crash in its own exit handler (seen 2 in 10 here and 1 in 10 with `main`'s client in its benchmark mode), with
  nothing lost; no commit ids of the branch itself.
- 14 and 18: where they mention the status 139, the same sentence, shorter.
- The overview: one line under "what was run where".

## Hand-back

`STATE2.md` current (FINAL table with the new commits, tree hashes and which checks were repeated), nothing of
13–20 pushed (I push after verifying), and a summary: the new head of `dev/mo-server`, the way of ending you
chose and why, the stop table, the eight new commits, what was repeated and what stands by tree hash, anything to
decide. The three core dumps in `runs/p5x` on eventeo may be deleted at the end (they are the investigation's own
files). If you run low on context, hand back early with `STATE2.md` current and a list "next, in order".
