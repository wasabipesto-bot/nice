# Bring the design document and its map to the head of 2026-11-29: the soundness checks (brief, 2026-11-30 05:55 UTC)

You are a technical writer who reads Rust. Work alone (do not start subagents), on this machine (ivory), **reading
code and editing documents only: no builds, no code changes, no pushes.** **Hard stop 09:00 UTC.**

Read first `DOC/BRIEF-2.md` and `DOC/NOTES-2.md` under `~/projects/nice/scratchpad/2026-10-research-program/` (all `…/`
paths below are under that directory): they say what the documents are (`~/projects/nice/scratchpad/2026-11-midout-design/`:
`DESIGN.md`, `interactive/midout-map.html`, `tools/check_refs.py`), who reads them (the project's maintainer, who
decides from them whether the work is merged; careful, short of time, allergic to padding and overselling), the
labels every claim carries ([measured], [proven], [judged]) and how the reference checker works. The same rules
apply today.

## What changed

The documents describe the fork branch `dev/mo-mode` at `23823929`. The branch is now at **`90d58d81`**
(`git log --oneline 23823929..90d58d81` in `~/projects/nice`; read code with `git show 90d58d81:<path>`; touch no
worktree). Two things went in: `main` was merged (no middle-out file changed), and the fixes of a second
independent soundness audit. Sources, in the order to read them: `…/AUD2/AUDIT.md` (the audit: its verdict, findings
B1–B4, C1, C2, the table of hand-overs, what the sampled check proves in numbers, the list of code that has never run
at 64 lanes), `…/AUD2/FIXES-NOTES.md` (what was changed for each, with the "After the review" section), `…/AUD2/REVIEW.md`
(the independent review of the fixes), `…/AUD2/BRUTE.md` (a brute-force comparison at base 64 and base 65 themselves),
and `…/EXPERIMENTS.md` entries AUD.2, AUD.3, AUD.4.

## The job

1. **Re-base on `90d58d81`:** the header (its parenthesis about 2026-11-29 goes away once the text is current),
   every `file:line`, §10's file table.
2. **§4 ("How the code knows the work ran")** is where most of this belongs: the count on the phase-2 transposes
   (what it sees and what it does not: a bit stored at a wrong position); the sampled slice's rerun now compares the
   final check with the host (probe mode on both paths, production's gated mode at base 64) and what that leaves
   uncovered (another compile than the hits variant; the last write of a found number); base 65's nice numbers
   read before the rerun and its in-field comparison now with `checked`; the counters that are telemetry only and
   their margins at 128 slices per group. Short, with pointers; the table of hand-overs in the audit is the long form.
3. **§7 (tests):** the nine new tests by what they show; the brute-force comparison at the real bases (16 intervals,
   1.8·10¹⁰ n; what it covers and what not).
4. **§8 (measured):** the cost of the series on the RTX 3060 (the transpose count +1.15 % through CUDA and nothing
   through Vulkan; the check comparison 0.13–0.26 % of a field); the SPIR-V store that was being dropped in the wide
   kernel and that it was harmless (kept-chunk counts identical).
5. **§9 (not done, not known):** make it true as of today: nothing added since 2026-11-25 has run at 64 lanes (the
   audit's §6 list plus the new tests is what a run on the RX 9070 XT must cover); the residuals named above; the
   clipped ends of base 65's range tested at small bases only. Remove what is done.
6. **The map:** `DOC_HEAD` to `90d58d81`, references to 0 bad, the panels of the stages that gained a check (main
   kernel, sampled check, check kernel, wide field end), the sub-title. Then render it the way the design folder's
   `README.md` says (`tools/shot_map.cjs` in the Playwright container) and confirm: no script error, no bad panel.
7. Keep the length about where it is (855 lines): for everything added, look for what it replaces.

## Rules

- You change only files under `~/projects/nice/scratchpad/2026-11-midout-design/`, plus your notes file.
- No reference to assistants, agents, audits "by an agent" or "the research program" inside `DESIGN.md` or the map:
  write "an independent audit (2026-11-29)", "an independent review". Paths into the notes directory are fine.
- A number you cannot trace to a file gets no place; if two sources disagree, list it in your notes.
- If a tool or permission is denied, do not work around it: say so in the hand-back.

## Deliverable (by 09:00 UTC)

The updated `DESIGN.md` and map; `check_refs.py` printing 0 bad against `90d58d81`; the map rendered clean; and
`…/DOC/NOTES-3.md`: what you changed section by section, every number added with its source, disagreements, what you
left. A final report to me of at most 10 lines.
