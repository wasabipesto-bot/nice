# Notes: DESIGN.md re-based on the final head `02b1916a`, and the cut for review (2026-12-02)

Brief: `DOC/BRIEF-5.md`. Started 14:13:45 UTC, finished about 14:21 UTC (`date -u`). Files changed, all under
`~/projects/nice/scratchpad/2026-11-midout-design/`: `DESIGN.md`, `interactive/midout-map.html`, `README.md`,
`tools/check_refs.py`, `tools/print_inline_refs.py`. Code only read (`git show/diff/log/rev-list` between `09f1c641`,
`02b1916a`, `4c4432fa` and the 19 `fork/prs/midout-*` refs already fetched); `gh run view` and `gh pr list`
(read-only). No build, no code change, no push, no fetch, no worktree touched. The map was **not rendered**. A copy
of the folder as it was at the start is in my session scratchpad (not kept).

**Reference checker, last line:** `python3 tools/check_refs.py interactive/midout-map.html` → `documented commit
02b1916a | origin/main 4c4432fa` … **`125 refs, 0 bad`**. At the start with `DOC_HEAD = '02b1916a'`: 24 bad of 124.
All 24 were moved by a line mapping between the two heads (difflib over each file's two versions), and each new line
was printed and contains its identifier. One target no longer exists: `midout_findings` (`midout_jobs.rs:494`) became
`midout_totals` (`:472`) and `report_new_midout_findings` (`:622`): two refs, hence 125. Inline refs in `DESIGN.md`
(120 printed by `print_inline_refs.py`): 10 moved the same way, `:494` → `:472`, four new (`api/src/midout.rs:150`,
`:154`, `midout_jobs.rs:622`, migration line 134); 0 `OUT OF RANGE`; every ref into a changed file read by me. Refs
into files unchanged since `09f1c641` (`gpu.rs`, `cpu.rs`, `coord.rs`, `route.rs`, …) were left: the files are
byte-identical. Both script blocks of the map pass `node --check`.

## What changed, by the brief's items

1. **Re-base.** Header (final head, two fix rounds, the cut, §11); §1 one clause (the final head on the RTX 3060);
   every moved `file:line`; §11's branch paragraph (`74b11cd7` merge + second fix round; 28,201 / 101 lines against
   `4c4432fa`) and file table (re-counted at `02b1916a`: `mod.rs` 207, `validate.rs` 681, `db_util/midout.rs` 975,
   `midout_jobs.rs` 696, `api/src/midout.rs` 1,495, `jobs/src/main.rs` +151/−16, migration 221, `schema.sql` +83,
   tests 1,063 and 574, `midout_route.rs` 951, CHANGELOG +13); `DOC_HEAD` in both tools; README and the map's
   sub-title, "how to read", data comment and `repoNote`.
2. **§7 and §4's server half.** §7: `midout_job_state`'s second cursor; the submit table (NUL outside telemetry 400;
   >64 numbers 422 before the claim lookup; NUL in telemetry → telemetry dropped, recorded, WARN); the "differs from
   the proposal" list (3); the jobs' findings bullet (totals each run, findings once under a `SHARE`-lock watermark,
   missing canon every run); the jobs' timing caveat; rollout undo 4/5 rewritten (close B, lock its fields, delete),
   a "Closing B" paragraph (9999-12-31, why not `'infinity'`, the test that runs the notes' own SQL under client
   loops), one hazard added. §4: disagreements and numbers reported once; ≤ 64 numbers, first 8 logged; "What is
   loud" rewritten (capped lines, telemetry WARN, totals/once/every-run, watermark WARN). Nothing else rewritten.
3. **§8 and §9.** §8: CI at `02b1916a`; server tests at `02b1916a` (365/0/52) with the new cases; e2e without a card
   (79 of 79; 69 reported once); the card runs as two blocks by head: `ad3dbac6` (134 submissions, 103 canons, 31
   agreeing checks on four backends, 77777, interruptions, jobs, the two defects now merged) and `02b1916a` (S3c: same
   counts, crafted disagreement reported once, `ffcf859c` on a card, restart, Vulkan exit 139). §9: a new table of
   seconds per field per backend with head (S3b §6, S3c §6), plus the PR branches' dev-server times; branch size.
4. **§10.** First item (two heads); new items: CI at the final head; nothing opened; the 64-lane run planned (one
   sentence from the runbook's "What the window decides"); the four choices of item 7 kept; the exit-139 note added
   to "Smaller". The "series is not cut" item removed.
5. **§11.** The cut: a paragraph (how cut, how checked, not run anywhere, bodies drafted, none opened) and a 19-row
   table (number, branch, what it adds, lines, device code).

Map (text only, besides refs): the submission panel (refusals, 79 cases, capped lines), the jobs panel (findings once),
the client-mode panel (S3c sentence). README head and history line. Prose over 116 columns re-wrapped (word sequence
checked identical). `DESIGN.md` 1,166 → 1,297 lines, about 17,400 → 19,500 words.

## Disagreements and choices of mine (listed, not resolved)

1. **CI.** `G2/BUILD-B.md`'s log (12:47 UTC) says the cross-platform run's only non-green job, `Build macOS-x86_64`,
   was cancelled by GitHub in the queue and re-queued. `gh run view 46845345828` at 14:14 UTC: attempt 4, that job
   cancelled again, run conclusion "failure", every other job green. DESIGN gives both. The device run
   (46845340475, attempt 3) is green.
2. **Lines per branch.** `STATE.md` gives +/− for 01–09 only; I computed all 19 with `git diff --shortstat` against
   the branch before (they match STATE where it has them).
3. **"Device code"** is my definition (kernels and drivers: `gpu.rs`, `gpu_wide.rs`, `audit.rs`, `cubecl_join.rs`).
   07 touches `gpu.rs` with a test only ("a test only"); 08 and 19 only bench timing behind `midout-bench`; 17 also
   restores a doc line in `gpu.rs`.
4. **The 2 % slower fields at `02b1916a`** are attributed to a loaded host by S3c, without a bench beside them;
   labelled [judged].
5. "Fourteen commits of the server side (`c8f77cea..09f1c641`)" is carried from NOTES-4; `rev-list --count
   5cdb1746..09f1c641` = 14.

## Not verified, or left out

- No test or measurement re-run; numbers are from NOTES-S3B, S3C, S4FIX2, STATE.md and BUILD-B.md. I did not check
  the raw files under `G2/BUILD/e2e-cards/` or read the 19 drafted PR bodies.
- That no PR is open: `gh pr list --search "head:prs/midout"` on `wasabipesto/nice` returned nothing at 14:14 UTC.
- The map is not rendered; the overview image (`static/`) still shows no server, and the screenshots are of
  2026-11-30.
- Left out: the S3b finding that the API's 5 s pool timeout equals the client's (still in §8 as measured, not in
  `DECISIONS.md`); the PR review (`G2/PRS/REVIEW.md`), which was not there when I wrote.
- Tooling: nothing was denied.
