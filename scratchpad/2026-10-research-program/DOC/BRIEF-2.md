# Bring the design document and its map to the branch head of 2026-11-28 (brief, 2026-11-29 05:58 UTC)

You are a technical writer who reads Rust. Work alone (do not start subagents), on this machine (ivory),
**reading code and editing documents only: no builds, no code changes, no pushes.** **Hard stop 10:30 UTC.**

## The documents and their reader

`~/projects/nice/scratchpad/2026-11-midout-design/`: `DESIGN.md` (about 830 lines) and
`interactive/midout-map.html` (one file; every stage of the pipeline with its cost, its check and `file:line`
references), `static/midout-overview.{svg,png}`, `tools/check_refs.py`. They describe the "middle-out join", a
redesigned GPU search join for the "nice" project (a distributed exhaustive search), **for the project's
maintainer, who will decide from them whether and how the work is merged**. The maintainer knows the project
and today's production join, has seen none of this work's history, reads carefully, has little time, and
dislikes padding, jargon and overselling. Every claim in the document carries a label: **[measured]** (with
date and where the raw data is), **[proven]**, **[judged]**. Keep that discipline exactly; a number you cannot
trace to a file gets no place.

The earlier brief and notes for the same job two days ago are `DOC/BRIEF.md` and `DOC/NOTES.md` under
`~/projects/nice/scratchpad/2026-10-research-program/` (all `…/` paths below are under that directory): read
the notes first, they say how the document and the reference checker are organised.

## What changed

The text and every `file:line` describe the fork branch `dev/mo-mode` at **`0b6e22e1`**. The branch is now at
**`23823929`** (worktree `~/projects/nice/.worktrees/mo-group`, read-only for you; `git log --oneline
0b6e22e1..23823929` in `~/projects/nice`). A paragraph near the top of `DESIGN.md` ("Since the commit this text
describes, the branch has moved to `f503a13c` …") lists part of it; that paragraph goes away when you are
done. In those commits, with the record of each in `…/EXPERIMENTS.md`:

- **LINT.1** (`…/LINT/NOTES.md`): the middle-out kernels are under the project's WGSL lint in CI.
- **B65.4** (`…/B65/LEVERS-RESULTS.md`, `…/B65/LEVERS-REVIEW.md`): on the wide path, the bottom side's parent lists
  are shared across a slice digit as on the narrow path (`wanc_kernel`), and the tops stage keeps a compact list.
- **B65.5** (`…/B65/FIXES-NOTES.md`): every list that a kernel appends by a subgroup ballot or plane scan, on
  both paths, has a second count kept lane by lane that the host compares with the list's own; five new fault
  tests; the review's fixes.
- **B65.6** (`…/B65/HOOKS-NOTES.md`): the emulation those fault tests need is a comptime value of the kernels,
  off in every production path; what the fault tests prove now is stated there.
- **B65.8 and B65.10** (`…/B65/AHEAD-DESIGN.md`): the card idles once per group of slices while the host reads
  results; the route's group went from 16 to 128 slices (`common/src/midout/route.rs`), with the measurements
  under a busy host.
- **YIELD.2**: the odds per base, corrected. Base 64 holds about 73 % of the odds within reach, base 65 about
  27 % (and 73 % of the machine time). Two paragraphs of `DESIGN.md` (in §1 "What the two paths are worth" and
  in §8 "What the numbers mean for the choice of base") were corrected by hand on 2026-11-28/29: keep their
  content, fix their wording or placement if they sit awkwardly, and **search the whole document and the map
  for any remaining statement that base 65 is the larger share of the odds, or that it should run first, or
  that the wide path is where a gain is worth most**: correct each (the source is `…/YIELD/yield2.txt` and
  entry YIELD.2).
- **B65.7 and B65.9** (`…/B65/ACO-RESULTS.md`): a memory layout that an offline compiler study favoured is exact
  and 4–14 % slower on an RTX 3060 and is parked; at most two sentences, where the document lists what was
  tried and closed.
- Measurements on the RTX 3060 at the newer heads are in B65.4, B65.5, B65.6, B65.8, B65.10 (use the latest
  for each quantity and say which head it is).

## The job

1. **Re-base the document on `23823929`:** the header (remove the "since the commit" paragraph by folding its
   content into the sections where it belongs), every statement about which head the text describes, the
   stage descriptions of §2 where the wide path or the lists changed, §4 ("How the code knows the work ran":
   the per-lane counts and what a fault test proves now, in a few sentences and a pointer), §5 if a buffer
   changed, §7 (tests: the new fault tests, the lint step, what CI runs), §8 (the measured table: new rows
   for the newer heads; the group-size measurement), §10 (file table with line counts; commands).
2. **§9 ("What is not done, or not known"):** make it true as of today. Add: no 64-lane hardware has run any
   code added after 2026-11-25 (the RX 9070 XT last ran `66305ada`); whether that card wants 128 or 256 slices
   per group is unmeasured; a base-64 field does not fit a 3 GB card through Vulkan (it does through CUDA;
   B65.10). Remove items that are done.
3. **The map** (`interactive/midout-map.html`): set `DOC_HEAD` in `tools/check_refs.py` to `23823929` and fix
   every reference it reports until it prints 0 bad (run it the way `DOC/NOTES.md` says); update the map's
   sub-title, any panel whose stage changed (wide parents, tops list, the counts), and any cost superseded by
   the entries above (date and device with each number, as elsewhere). Do not restyle anything. Do not
   regenerate images.
4. Keep the document's length about where it is: for everything added, look for what it replaces.

## Rules

- You change only files under `~/projects/nice/scratchpad/2026-11-midout-design/`, plus your notes file.
  Read the code with `git show 23823929:<path>` or in the `mo-group` worktree; do not touch the worktree.
  Another agent is reading the same code today; nobody else edits these documents.
- No reference to assistants, agents or "the research program" inside `DESIGN.md` or the map (they are
  written as the work's own documentation); paths into the notes directory are fine.
- If two sources disagree about a number, do not pick one silently: list it in your notes.
- If a tool or permission is denied, do not work around it: say so in the hand-back.

## Deliverable (by 10:30 UTC)

The updated `DESIGN.md` and map; `check_refs.py` printing 0 bad against `23823929`; and `…/DOC/NOTES-2.md`: what
you changed section by section, every number you added with its source, disagreements found, what you were
unsure about and left. A final report to me of at most 12 lines.
