# Bring the design document to the server side: the `midout` mode end to end (brief, 2026-12-02)

You are a technical writer who reads Rust and SQL. Work alone (do not start subagents), on this machine (ivory),
**reading code and editing documents only: no builds, no code changes, no pushes.**

Read first `DOC/BRIEF-2.md`, `DOC/NOTES-2.md` and `DOC/BRIEF-3.md` under
`~/projects/nice/scratchpad/2026-10-research-program/` (all `…/` paths below are under that directory): they say
what the documents are (`~/projects/nice/scratchpad/2026-11-midout-design/`: `DESIGN.md`,
`interactive/midout-map.html`, `tools/check_refs.py`), who reads them (the project's maintainer, who decides from
them whether the work is merged: careful, short of time, allergic to padding and overselling; he has said he will
not have time to read the server proposal, so **this document is where he will meet the server side**), the labels
every claim carries ([measured], [proven], [judged]) and how the reference checker works. The same rules apply.

## What changed

The documents describe the fork branch `dev/mo-mode` at `90d58d81` (with a note that it moved to `7f210a01`). The
work is now on the fork branch **`dev/mo-server` at `09f1c641`** (it may move again today by a few commits: write
for `09f1c641`, read code with `git -C ~/projects/nice show 09f1c641:<path>`, touch no worktree). New since the
document: `main` merged again; the whole server side of the mode. Sources, in the order to read them:
`…/G2/PROPOSAL-B.md` (the specification that was built, every sub-decision at its stated default),
`…/G2/BUILD-B.md` (the plan, the definition of done, the stage table and log with deviations),
`…/G2/BUILD/NOTES-S1.md`, `NOTES-S2.md`, `NOTES-S3A.md` (what was built and measured, with commands),
`…/G2/BUILD/REVIEW-S4A.md` and `SOUNDNESS-S4B.md` (the independent review and the soundness pass),
`…/G2/BUILD/NOTES-S4FIX.md` (what the fix round changed), `…/G2/BUILD/NOTES-S5CI.md`, `…/DECISIONS.md` item 7 (four
choices left to the maintainer). `…/G2/BUILD/NOTES-S3B.md` (the real client on the cards against the real server)
may not exist yet: if it does when you reach §8, use it; if not, say in one line that the card runs are in
progress and where their notes will be.

## The job

1. **Re-base** the header and every `file:line` on `09f1c641`; §10's file table gains the server's files.
2. **A new section, "The server side"** (place it where the reader needs it: after the client mode's section):
   the six tables and what each row means, in one table; the two endpoints with the claim's order and the
   submit's answers (§3's table, as built, with the three places where the build differs from the proposal's
   defaults or adds refusals); what the scheduled jobs do and what they deliberately do not; how a base is
   inserted and why the fields cover it exactly [proven by computation: say whose]; the cost at base 64's size
   [measured]: rows, megabytes, the claim's time in three states, 8 threads × 1,000 claims, the jobs' run times;
   the rollout order and each undo, in a short numbered list, with the hazards the soundness pass found in
   operator steps.
3. **"How the code knows the work ran" (§4) gains the server's half:** what the server checks of a submission
   and what it cannot know (it adds no evidence of its own: say so plainly); what happens when two results for
   one field differ; where a found nice number goes and who is told; which failures are now loud and where they
   are logged. This is the part a maintainer must not misread: no reassurance beyond what was shown.
4. **Tests (§7):** the new database, API, jobs and insertion tests by what they show; the end-to-end runs
   without a card (35 fields of three small bases through the real API with the CPU reference, 69 recorded at
   base 10; 74 refusal and race cases over HTTP; two kills of the API; the old paths against main's API; the
   site in a browser); what the client binary itself was shown to do and what was shown only through the
   mode's loop with a test searcher.
5. **Not done, not known (§9):** true as of today: nothing has run at 64 lanes since 2026-11-25; what can only
   be seen on the real database; the four open choices of `DECISIONS.md` item 7; the pull-request series is not
   yet cut.
6. **The map** (`interactive/midout-map.html`): add the server's lane (claim → search → submit → jobs → site)
   with file:line references in the map's own format, and set `DOC_HEAD` in `tools/check_refs.py` to `09f1c641`;
   run `python3 tools/check_refs.py interactive/midout-map.html` until it reports 0 bad. Do not render the map
   (the browser image is not on this machine today); say so in the notes.

Keep the document's length honest: the server section should be two to three pages; cut anything in the old
text that the new state makes stale. Write `DOC/NOTES-4.md` (what changed where, the reference checker's last
line, what you could not verify and left out). Hand back in under 200 words. Record times with `date -u`.
