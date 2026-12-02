# Building the server side of `midout` (option B): plan, definition of done, status

**Authority (the user, 2026-12-02, verbatim in `DECIDED.md`):** "Assume the proposal is OK as is and build it.
Confirm everything works end to end and then let me know when the full thing is production-quality and ready to
release for review." The specification is `G2/PROPOSAL-B.md` as written; where it offers options, the stated
default is the decision (§7 items 1–5; §9 items 1–7 "as written"/"as built").

**Pace (the user, 2026-12-02, later the same day):** "Have agents work on the conjecture 7 lean proof and the full
midout server+production branch continuously until complete, not just in the daily research cycles. At the end
I'll grant you some time on demoux to test before wrapping." So each stage's hand-back starts the next at once;
the scheduled task "Continuous work check: midout build and Lean proof" (every two hours, in the director's
session) restarts anything that has stopped; the 64-lane run of item 7 happens in the window granted at the end.

**What does not change:** nothing is deployed; the production database, API and fleet are never touched or
contacted; upstream `main` is never pushed to; **no pull request is opened from this work** (the hold of
2026-11-19 stands: the user asked to be told when it is ready for review, not to have it opened). Work lives on
the fork: `dev/mo-server` (cut from `dev/mo-mode` after merging `origin/main`).

## Definition of done ("production-quality, ready to release for review")

1. **Everything in the proposal's summary exists:** the six tables with indexes and grants in one additive
   migration; `GET /claim/midout`, `POST /submit/midout` (typed body, the §3 table of answers); the jobs' skip of
   midout bases and the midout pass; `scripts/insert_midout_fields.rs`; the site's extra fetch and mode filter;
   the client mode against the real endpoints. Every deviation from the proposal is listed with its reason.
2. **Tests of the proposal's §6, all passing against a real PostgreSQL** built from the repository's schema:
   claim order; 8 threads × 100 claims never sharing a field; aged claims freed; bounded scan; refused overlaps;
   one test per row of the submit table; a midout id sent to `/submit`; jobs incremental equal to `--full`;
   credit kept across `--full`. Existing tests of the old paths unchanged and passing.
3. **End to end, on a local stack only** (PostgreSQL, the API binary, the jobs, the insertion script, the real
   client binary): (a) a whole small base through the real path with the CPU reference, including **base 10,
   where the run must put 69 into the database**; (b) real base-64 fields on the RTX 3060 through CUDA and
   through Vulkan, on the M4 through Metal, and on lavapipe: counts equal to the CPU reference and to the
   development coordinator's; (c) every refusal of the submit table provoked through the real client or a
   crafted request; (d) late and duplicate submissions; a restart of the API mid-run; an aged claim re-issued;
   (e) all of base 64's rows inserted locally and the claim's plan and timing measured at that size.
4. **The old paths are untouched:** detailed and nice-only claims and submits behave as before on the same
   local stack (the existing client against the new API binary).
5. **Hygiene:** `just lint` clean; both fork workflows green; changelog lines (one short sentence each);
   `--help` and README text; the design document current; the pull-request series of `G2/PR-PLAN-2.md` cut
   into branches with bodies drafted, unopened.
6. **Independent review:** a fresh reviewer on the server code (correctness, SQL, concurrency, migration
   safety) and one soundness pass on the whole path (can a searched field be recorded wrongly, or an unsearched
   one as searched); every finding fixed or answered.
7. **Stated exceptions,** which only the maintainer can lift: nothing has run at 64 lanes since 2026-11-25
   (needs about two hours of the RX 9070 XT, `G2/WINDOW4-PLAN.md`); what the proposal's §6 says can only be
   seen on the real database (the migration's lock under load, plans beside the large tables, PostgREST's
   reload).

## Stages

| stage | content | state |
|---|---|---|
| S0 | merge `origin/main` (`4c4432fa`: diesel 2.4 and other bumps, #276, #278, #279) into the dev branch; lint; CI | **done 2026-12-02** (`5cdb1746`; no conflicts; lint clean; 341 tests pass); fork CI dispatched 04:22 UTC (runs 46809335638, 46809339396) |
| S1 | migration, schema and model code, claim and submit queries, the two endpoints, the validator, §6's query and submit tests on a local PostgreSQL | **done 2026-12-02** (head `23a032d8`; `G2/BUILD/NOTES-S1.md`); I re-ran `midout_queries` and the API tests against the local database: pass |
| S2 | jobs (skip and midout pass), insertion script, site changes, their tests; base 64 inserted at full size with measured plans; a mid-transaction failure test | **done 2026-12-02** (head `ad3dbac6`; `G2/BUILD/NOTES-S2.md`); I re-ran the jobs test and the insertion test (pass) and counted the local rows (262,144 fields, 100 chunks) |
| S3 | end to end. **S3a** (ivory, no card): **done 2026-12-02 06:29 UTC** (head `dbddf87c`, tests only; `G2/BUILD/NOTES-S3A.md`): all 35 fields of bases 10, 12, 13 through the real API, database and jobs with the CPU reference, **69 recorded at base 10** (I read the row myself in the database `nice_s3a`); 68 of 68 refusals over real HTTP; two kills of the API mid-run with every field ending in exactly one canon; the old paths identical to main's; the site rendered (`G2/BUILD/site/`). No defect found on the branch. Shown through the mode's own loop and HTTP code with a test searcher, not through the `nice_client` binary, which searches only bases 64 and 65 on a device. **S3b done 2026-12-02 07:55 UTC** (`G2/BUILD/NOTES-S3B.md`, rows and logs in `G2/BUILD/e2e-cards/`; the real `nice_client midout` binary against the real server at base 64, at `ad3dbac6`): 134 submissions; 22 consecutive fields through CUDA on the RTX 3060 as canons; the same fields again through Vulkan (21), Metal on the M4 (5) and CUDA on the GTX 1060 (5), every one recorded as a check agreeing with its canon (I recomputed agreement from the exported rows: 21 fields with more than one submission, none differing; all `slices` 4096); the known field (77777) through the real path: 48,216,914,309 / 1,384,731,444, equal to the earlier runs; six killed or stopped claims re-issued after the one-hour expiry; an API restart and a database stop survived; two cards never got the same field. Per field: 60.0 s CUDA and 58.4 s Vulkan on the RTX 3060, equal to the bench; 184 s on the GTX 1060; 234 s on the M4. A submission row is about 1.1 kB. Two small client defects fixed on `dev/mo-e2e` (a submission recorded just before a stop was not logged; the bench's help text) |
| S4 | independent review (S4a) and soundness pass (S4b); fixes | **S4a done 06:40 UTC: "ready", no must-fix** (`G2/BUILD/REVIEW-S4A.md`). **S4b done 06:49 UTC** (`G2/BUILD/SOUNDNESS-S4B.md`): with correct client builds and no operator step, no way found to record an unsearched field as searched or to lose a reported number; the cover of base 64 (262,144 rows) and base 65 (274,625) proved by an independent computation (`G2/BUILD/s4b/cover.py`). It found cases where something goes wrong and nobody is told: a check that disagrees with its canon (even one holding a nice number) is invisible; found numbers reach no log; a chunk with a deleted field reads as searched; operator undo steps can leave fields or chunks recorded as searched. **Fix round done 07:45 UTC** (head `09f1c641`, six commits; `G2/BUILD/NOTES-S4FIX.md`): all nine items, each with a test; workspace suite 363 pass; lint clean; 69 still recorded at base 10; 74 of 74 refusal cases. I re-ran the jobs, API and database tests (pass). **S4c**, a second reviewer on the six fix commits, started 07:48 UTC. **S4c done 07:55 UTC: "ready", no must-fix** (`G2/BUILD/REVIEW-S4C.md`); three should-fixes (the jobs' findings line repeats for ever; a megabyte log line from a huge `nice_numbers`; the operator notes' undo order) and one softening (a NUL in telemetry should drop the telemetry, not the search). **Second fix round started 07:57 UTC** (`G2/BUILD/BRIEF-S4FIX2.md`), which also merges `dev/mo-e2e` |
| S5 | hygiene of item 5; the pull-request branches; the readiness report. **S5-CI done 2026-12-02 07:07 UTC** (`G2/BUILD/NOTES-S5CI.md`): the fork's Metal device-parity job was not hanging; macOS runners vary by a factor two and the slowest need about 33 minutes; its limit is now 45 minutes (`eb4df1fc`), no test dropped; run 46825640284 green. Both workflows are dispatched again on the final head after the fix round; both workflows dispatched on `09f1c641` at 07:46 UTC (runs 46835406518, 46835411542). **S5-DOC done 08:04 UTC** (`DOC/NOTES-4.md`): `../2026-11-midout-design/DESIGN.md` describes `dev/mo-server` at `09f1c641` with a new §7 "The server side" (old §7–§10 are now §8–§11) and the server's half of §4; the map has a server band; `check_refs.py`: 124 refs, 0 bad (I re-ran it). The map is not rendered (no browser image on ivory today). Still to do: `--help`/README text check, the pull-request branches (after S3b's fixes are merged) |

Log (newest first):
- 2026-12-02 08:05 UTC: design document done for `09f1c641`; to be re-based once more on the final head. CI on `09f1c641`: both macOS jobs (Metal parity, macOS-aarch64 build) were cancelled at 08:01 UTC after 15 minutes in two different workflows at the same minute, with no newer run on the branch: taken as a runner-side interruption; both workflows are dispatched again by the second fix round at its head.
- 2026-12-02 07:57 UTC: S3b and S4c handed back and checked; second fix round started. eventeo held on by `keep-up.director` for a short device smoke test at the final head. Known and left as is: with the database down the API answers 503 after 5 s, the client's own timeout, so clients see a timeout and retry.
- 2026-12-02 07:48 UTC: fix round handed back and checked. Left in place: nine scratch databases `s4b_*` in the local container (the harness declined their deletion to the engineer, so I do not delete them either; about 230 MB, harmless). S4c and S5-DOC started. S3b (cards) still running since 05:21 UTC.
- 2026-12-02 07:10 UTC: S5-CI handed back and checked (run 46825640284: success on `eb4df1fc`, both jobs).
- 2026-12-02 06:52 UTC: S4b handed back; its scripts copied to `G2/BUILD/s4b/`; fix round started on the main worktree. A fourth open choice for the user (added to `DECISIONS.md` 7): whether a check that disagrees with its canon sends the field back to unsearched.
- 2026-12-02 06:42 UTC: S4a handed back. Kept as the proposal has them and put to the user as an open item (`DECISIONS.md` 7): credit lags by 10,000 submissions (about 3.5 days of one machine); a found nice number is stored and readable but nothing shows it; "double-checked" does not need a second user. Disk on ivory is the constraint (one full build tree is 14 GB): freed 2 GB of old binaries and logs; a second build tree does not fit, so the fix round uses the main worktree after the CI engineer is done.
- 2026-12-02 06:32 UTC: S3a handed back and checked (69 is in `nice_s3a`; screenshot looked at). S4a, S4b and S5-CI started beside the running S3b. Two defects found outside the branch, both on main too, kept for ordinary pull requests later: `insert_new_fields.rs` underflows when a base has 6–9 chunks; the site's tick format repeats axis labels.
- 2026-12-02 05:22 UTC: S2 handed back and checked. Measured at base 64, locally: 262,144 fields inserted in 8.7 s; fields and indexes 55 MB as the proposal estimated (85 MB once half the base is updated); the claim 0.3–0.7 ms at the start, 6.6–7.6 ms behind 10,000 live claims; 8 threads × 1,000 claims in 5.8 s. Findings kept for the review stage: credit lags by 10,000 submissions as written; dead index entries make the first claim after a burst slow once (40 ms); **the client refuses every base but 64 and 65, so S3a adds a seam for the CPU reference on small bases (no user-facing flag).** S3a and S3b started in parallel. Fork CI on the S1 head: device parity cancelled (superseded), cross-platform still running; both are dispatched again at the end of S3a.
- 2026-12-02 04:23 UTC: S0 and S1 handed back and checked; S2 briefed and started. **Deviation 1** (accepted): every 4xx of the new endpoints, the 404 included, carries the API's existing JSON error body, where §9 item 5's default was a plain 404; it is the proposal's own recommendation and what the other endpoints do, and the client stops either way. Choices where the proposal was silent are listed in `NOTES-S1.md` (a missing counter answers 422; nice numbers stored as decimal strings; database errors answer 503).
- 2026-12-02 03:48 UTC: continuous pacing set up (two-hourly check `trig_01FwRYZvZPiThWBzVcfgW8eV`); eventeo held on.
- 2026-12-02 03:30 UTC: plan written; S0 and S1 briefed to one engineer.
