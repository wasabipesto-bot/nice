# Re-base the design document on the final head, and say how the work is cut for review (brief, 2026-12-02)

You are a technical writer who reads Rust and SQL. Work alone (no subagents), on ivory, **reading code and
editing documents only: no builds, no code changes, no pushes.** Read `DOC/BRIEF-4.md` and `DOC/NOTES-4.md` under
`~/projects/nice/scratchpad/2026-10-research-program/` (`…/` below): the same documents
(`~/projects/nice/scratchpad/2026-11-midout-design/`), reader and rules.

The documents describe `dev/mo-server` at `09f1c641`. The final head is **`02b1916a`**
(`git -C ~/projects/nice log --oneline 09f1c641..02b1916a`). What changed since: the second fix round
(`…/G2/BUILD/NOTES-S4FIX2.md`, answering `…/G2/BUILD/REVIEW-S4C.md`): two small client fixes merged; the jobs report
a finding once, with a new column `midout_job_state.last_reported_submission_id`; more than 64 nice numbers
refused; log lines capped; a NUL in telemetry drops the telemetry only; the undo recipes close the base first.
New evidence: `…/G2/BUILD/NOTES-S3B.md` (the real client on the cards, at `ad3dbac6`) and `…/G2/BUILD/NOTES-S3C.md`
(a smoke test at `02b1916a`: the same fields give the same counts). The work is now also cut for review:
`…/G2/PRS/STATE.md` (19 stacked branches `prs/midout-01…19` on the fork, unopened; the last one tree-identical to
`02b1916a`). The runbook for the 64-lane test is `…/G2/WINDOW4-PLAN.md`.

The job:
1. Re-base the header, every `file:line` and the file table on `02b1916a`; set `DOC_HEAD` in
   `tools/check_refs.py` to it; the checker must end at 0 bad.
2. §7 (the server side) and the server's half of §4: bring them to the final behaviour (the list above);
   nothing else rewritten.
3. §8 (tests) and §9 (measured): the card runs as they now stand (134 submissions on four backends, every
   second result agreeing; the known field; the smoke test at the final head; seconds per field per backend),
   each with the head it ran at.
4. §10 (not done, not known): true as of now: the 64-lane run is planned and waits for the maintainer's card
   (one sentence on what it will show, from the runbook); CI's state on the final head as
   `…/G2/BUILD-B.md`'s log gives it; the four open choices of `…/DECISIONS.md` item 7.
5. §11 (where the code is): a short table of the 19 branches (number, name, what it adds, lines, whether it
   touches device code), from `…/G2/PRS/STATE.md`; say that none is opened.
Do not render the map. Write `DOC/NOTES-5.md` and hand back in under 150 words. Record times with `date -u`.
