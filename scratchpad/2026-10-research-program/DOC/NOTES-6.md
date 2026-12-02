# Notes: DESIGN.md and the map re-based on the last source commit `f5a82640`, and the final series (2026-12-02)

Brief: `DOC/BRIEF-6.md`. Started 22:47:08 UTC, finished about 22:55 UTC (`date -u`). Files changed, all under
`~/projects/nice/scratchpad/2026-11-midout-design/`: `DESIGN.md`, `interactive/midout-map.html`, `README.md`,
`tools/check_refs.py`, `tools/print_inline_refs.py`; the renderer rewrote `screenshots/` (10 files). Code only read
(`git show/diff/log/branch/ls-remote`); no build, no code change, no push, nothing on another machine. A copy of the
folder as it was at the start is in my session scratchpad (not kept).

**Checker, last lines:** `documented commit f5a82640 | origin/main 4c4432fa` … **`125 refs, 0 bad`** (9 bad at the
start). **Renderer, last line:** `errors []` (before it: `nodes 45 bad panels []`, five spotlights, phone width
`[390, 390]`), 22:52:49–22:52:57 UTC. I looked at `screenshots/map-top-dark@2x.png`: the sub-title names
`f5a82640`, `K9`, `--n-range-paths`, `prs3/midout-01…20`; the panel's code header reads "dev/mo-server f5a82640".

## What changed

- **Refs.** `DOC_HEAD = 'f5a82640'` in both tools. Map: 9 refs moved (`coord.rs` 296→297, 116→118; migration
  134/156/183/213/217 → 147/169/196/226/230; `mod.rs` 68→67 `OPERATOR_NOTES`; `insert_midout_field_rows` re-labelled
  `fn …` (now private, same line 390)). DESIGN: 8 inline refs moved by a line map caec0a8a→f5a82640 (`coord.rs`
  ×5, `mod.rs` ×3) plus "migration line 134" → 147; all 120 printed targets read against their sentences; 0 out of
  range. No ref dropped (nothing referenced was removed).
- **Prose.** §2: "the older one"/"the first coordinate" → `K9` with the code's reason; §10 item "older field
  definition" → "Both field definitions"; §8 tier (c) "CI never builds" → compiles in `just lint`, never runs; map
  `--legacy-path` → `--n-range-paths`; four "final head `02b1916a`" labels (DESIGN 3, map 2) → plain `02b1916a`.
  The staged tests and the profile appeared nowhere in either document.
- **Heads.** Preamble, §1 one clause, §11 branch paragraph (three cleanup commits; 51 files, 27,970/101), map
  sub-title, how-to-read note, data comment, `repoNote`; §9 size line extended; README.
- **§8:** CI at `caec0a8a` and `f5a82640`; workspace 365/0/52 at `f5a82640`; new block "At `f5a82640`, and on the
  series" (RTX 3060 device tests, CPU checks, M4 at branch 07: 47/0, 234 s; branches 01–08 and device 03–04 green).
  §10: CI item, "nothing pushed or opened", Metal item one clause, 64-lane item head. §11: the 20-row table (no ids,
  no line counts), the cut paragraph, file table re-counted (11 rows), test commands as the new operator notes give.
  DESIGN 1,303 → 1,338 lines.

## Left out, or possibly wrong

- **Superseded M4 results not quoted:** Metal tests at 20 (52/0), whole fields at 13 and 18 (242/235 s, 312 s).
  STATE2's 22:26 entry marks them superseded by id (trees unchanged); the brief's example expected them. DESIGN says
  they ran and are being redone. p3db09–15 likewise omitted.
- The ten map refs still ignored by the checker's format (inline `<code>file.rs:N</code>`): checked by line map, none moved.
- README's regenerate command still shows the older `docker run` form, not the brief's `podman` line.
- §7 still says "as built at `02b1916a`" (behaviour unchanged; left).
- Tooling: nothing was denied.
