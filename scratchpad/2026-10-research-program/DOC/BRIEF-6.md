# Re-base the design document on the last source commit, and describe the final series (brief, 2026-12-02 22:47 UTC)

You are a technical writer who reads Rust and SQL. Work alone (no subagents), on ivory, **reading code and
editing documents only: no builds, no code changes, no pushes, nothing on any other machine.** Read `DOC/BRIEF-4.md`,
`DOC/NOTES-4.md`, `DOC/BRIEF-5.md` and `DOC/NOTES-5.md` under `~/projects/nice/scratchpad/2026-10-research-program/`
(`…/` below): the same documents (`~/projects/nice/scratchpad/2026-11-midout-design/`: `DESIGN.md`,
`interactive/midout-map.html`, `tools/`), the same reader and rules.

The documents describe the fork branch `dev/mo-server` at `caec0a8a` (I re-based the head sentences, the size
line and two line references by hand twice today; the body still reads as written for `02b1916a`). The head is now
**`f5a82640`**, meant to be the last source commit (`git -C ~/projects/nice show --stat f5a82640`; 17 files, 134
lines added, 339 removed; against `main` `4c4432fa`: 51 files, 27,970 added, 101 removed). What it changed, from
the second review of the series (`…/G2/PRS/REVIEW2.md`, items A1–A17) as decided in `…/G2/PRS/ADDENDUM-V2-2.md`:
- the (4, 9, 6) coordinate is the constant `K9` and is described by what it fixes, no longer as the "older" or
  "first" coordinate; `coord.rs`'s sentences about which bases clients search are rewritten;
- two tests that needed data from outside the repository are removed (`b64_slice_vs_staged`,
  `wide_slice_vs_staged`), and a profile that asserted nothing (`expansion_bits_profile`);
- `scripts/midout_audit.py` reads only the records the development server writes; the development server's
  `--legacy-path` is `--n-range-paths`;
- module and client comments state facts (`mod.rs`, `client/src/main.rs`, the fault setters, the Metal warning);
  `insert_midout_field_rows` is private; a doubled `#[cfg(test)]` is gone;
- the operator notes (in `mod.rs`, mirrored in the migration's header) say how to run the tests that need a
  database; `just lint` also compiles the `midout-box-tests` tests.
No behaviour changed.

The work is now cut for review a third and last time: **twenty** stacked local branches `prs3/midout-01…20`
(`git -C ~/projects/nice branch --list 'prs3/*'`; one commit each on `4c4432fa`; the tree of the last equals
`f5a82640`; state and the round's checks in `…/G2/PRS/STATE2.md`, section "RUNNER 3" and after; descriptions in
`…/G2/PRS/bodies2/`, with `00-series-overview.md`). They are not pushed yet and their commit ids may still change;
`prs/…` (19) and `prs2/…` are superseded cuts.

The job:
1. Set `DOC_HEAD` in `tools/check_refs.py` to `f5a82640`; fix every line reference in the map until the checker
   ends at 0 bad (a reference whose identifier was renamed or removed is rewritten to what the code now has, or
   dropped with its sentence if the thing is gone). Then every inline `file:line` of `DESIGN.md`
   (`tools/print_inline_refs.py` prints them): each must show the line it claims.
2. Prose: wherever the document or the map says "older"/"first" coordinate, `OLDER`, the staged tests, the
   expansion profile, `--legacy-path`, or anything else the list above changed, bring it to what the code now
   says. Search for each of those words; do not rewrite what is not affected.
3. Head sentences (the preamble of `DESIGN.md`, §11's first paragraph, the map's sub-title, its notes and the two
   strings in its script that name the head) and the size line: `f5a82640`, with the three cleanup commits after
   `02b1916a` named once (`8fa1b88d` wording and changelog; `caec0a8a` an uncalled query and a stale attribute;
   `f5a82640` as above). Measurements keep the head they were made at.
4. §8/§9/§10: add what today's round measured, only from what `…/G2/PRS/STATE2.md` records as finished with a
   result (for example the device tests on the Apple M4 at two commits of the series, and whole fields searched
   there with the real client against the local server); say for each which commit and device. Do not copy a
   number that STATE2 marks as pending or superseded. CI: as `…/G2/BUILD-B.md`'s log gives it (every job passing at
   `caec0a8a` except the two macOS jobs cancelled for lack of runners; runs dispatched on `f5a82640` at 22:46 UTC,
   results not in yet).
5. §11: replace the table of 19 by the table of the twenty `prs3` branches: number, name, what it adds, whether
   it touches device code. **No commit ids and no line counts per branch** (they may still change; point to
   `…/G2/PRS/STATE2.md` for them). Say that none is pushed or opened, that two earlier cuts exist on the fork under
   `prs/…` and `prs2/…` and are superseded, and why the series was cut three times (two independent reviews) in
   one sentence.
6. Render the map and look at it: from `~/projects/nice/scratchpad/2026-11-midout-design`,
   `podman run --rm --network none -v "$PWD":/page:Z -v ~/browser-harness/node_modules:/nm:ro,Z -e NODE_PATH=/nm mcr.microsoft.com/playwright:v1.62.0-noble node /page/tools/shot_map.cjs`
   must end with `errors []`; look at one of the screenshots it writes.

Write `DOC/NOTES-6.md`: what you changed (sections and counts), every reference you dropped and why, anything in
the document you now believe is wrong but did not change, and the checker's and the renderer's last lines.
Record times with `date -u` and write the time the clock shows. If the harness declines a file write, do not work
around it: hand back the text and say so. Hand back in under 200 words.
