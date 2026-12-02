# Notes: DESIGN.md and the map brought to `dev/mo-server` `09f1c641`, with the server side (2026-12-02)

Brief: `DOC/BRIEF-4.md`. Started 07:47:56 UTC, finished about 08:05 UTC (`date -u`). Files changed, all under
`~/projects/nice/scratchpad/2026-11-midout-design/`: `DESIGN.md`, `interactive/midout-map.html`, `README.md`,
`tools/check_refs.py`, `tools/print_inline_refs.py`. Code only read (`git show 09f1c641:…`, `git diff`, `git log`,
`git rev-list`, `wc -l`); one `git fetch fork dev/mo-e2e` (remote-tracking ref only) to check whether the card run's
fix is on the documented head; `gh run view/list` (read-only) for CI. No build, no code change, no push, no worktree
touched. A copy of the folder as it was at the start is in my session scratchpad (not kept).

**Reference checker, last line:** `python3 tools/check_refs.py interactive/midout-map.html` → `documented commit
09f1c641 | origin/main 4c4432fa` … **`124 refs, 0 bad`**. At the start, with `DOC_HEAD = '09f1c641'`: 1 bad of 92
(`coord.rs:283` → `:296`). 32 refs added for the server band. Inline refs in `DESIGN.md` (116 printed by
`print_inline_refs.py`, which now also resolves paths such as `db_util/midout.rs:729`): 0 `OUT OF RANGE`; I read
every new or moved target line. Fixed: `coord.rs:283/105/181/307` → `296/106/186/334`, `mod.rs:34–60` → `36–62`; one
ambiguous `:494` given its file. Both script blocks of the map pass `node --check`, and run without error under a
small DOM stub of mine (all 45 panels build, every spotlight applies, no node overlaps, every edge drawn).
**The map was not rendered** (no browser image on ivory today, as the brief says); the screenshots are those of
2026-11-30, and the README says so.

## 1. What changed, section by section

**DESIGN.md** (885 → 1,166 lines; 13,328 → about 17,400 words)
- Header: `dev/mo-server` `09f1c641`; the server built after the user's 2026-12-02 approval; nothing deployed, no PR.
- §1 "Where it stands": one sentence on the server end to end and the card run with every check agreeing.
- §4: new subsection "The server's half (§7)": what the server checks and that it adds no evidence of its own (2,620
  zero-counter bodies accepted; any fitting shape; sampled-check report unread); two results for one field; where a
  found number goes; what is loud and where (log lines only, no alert).
- §6.11: retitled; the proposal now built (§7); `SearchMode::Midout` not added (by reading); `CLIENT_BASES`;
  development-server and review bullets compressed.
- **New §7 "The server side"** (135 lines): the six tables in one table; the claim; the submit table as built with
  the three differences (JSON error bodies on every 4xx; three extra 422s; NUL → 400 and missing canon → 409 from the
  fix round); the jobs, and what they deliberately do not do; insertion and the cover [proven by the soundness pass's
  computation]; cost at base 64; rollout with each undo; the operator-step hazards and what changed.
- Sections renumbered: old §7 → §8 (tests), §8 → §9 (measured), §9 → §10 (not done), §10 → §11 (files). Every
  internal cross-reference was renumbered; references to the proposal's own §7/§9 were left. Older briefs and the
  journal cite the old numbers; they are historical.
- §8 (tests): the 12-01 test tightenings (`7f210a01`, 19/19 on the RTX 3060); CI on `09f1c641` (status below); the
  server's tests by what they show; end to end without a card (35 fields, 69 at base 10, 74 refusal/race cases, two
  API kills, old paths, site); **the card run (`NOTES-S3B.md`, which appeared at 07:55 while I was writing)**: 22
  canons, 31 agreeing checks, 77777, interruptions, jobs, times, the defect `ffcf859c`.
- §9: "earlier ratios" history compressed to one paragraph (dropped the "prefilter adds 2.6 ms" item); branch size
  extended to `09f1c641`.
- §10: the first item rewritten (the server has met one machine's clients for about two hours, at `ad3dbac6`; what was
  not tried); new items: only-on-the-real-database list; the four choices of `DECISIONS.md` item 7; the PR series not
  cut; "No 64-lane hardware has run any code added after 2026-11-25" → "Nothing has run at 64 lanes since 2026-11-25".
- §11: branch paragraph (no commit count; see disagreement 1); file table with every server file and re-read line
  counts; server run commands and test commands; terms *canon*, *check*; long-version list adds `G2/BUILD-B.md`,
  `G2/BUILD/`.
- Prose re-wrapped to 116 columns (word sequence checked identical before and after each re-wrap; the indented
  formula in §3 restored by hand).

**Map**
- Sub-title, "How to read" (colour, badges, line-number note), data comment, `repoNote`, `LAYER.old`: `dev/mo-server`
  `09f1c641`, `origin/main` `4c4432fa` (the overlap join's files are unchanged since `974d7194`; `git diff --stat`
  empty).
- Node `coord` retitled "the server (below), or the development server", texts rewritten (it said no server exists).
- **New band "Server · dev/mo-server"** (canvas 2210 → 2540 px high): `sclaim` → `ssearch` → `ssubmit` → `sjobs` →
  `ssite` in a row, `sins` and `sdb` (the tables, a store) below; edges claim/canon/check/rows/read, and a dotted
  "POST /submit/midout" edge from the client's submit. New badges BASE and JOBS (`FQ`, `FQL`). `ssearch` excluded from
  the wide spotlight. Each node has why/con/cost/chk and refs in the map's own format.
- `group` node: the margin text now gives the measured 8.5 / about 4.2 (the route's comment changed to these in
  `7f210a01`). `fend` wide note: the API, too, refuses `[69, 69]` (ascending-and-distinct 422). Frame "Development
  server and client mode" → "Endpoints and client mode".

**README / tools:** head, worktree, "124 refs, 0 bad", screenshots dated; `DOC_HEAD = '09f1c641'` in both tools;
`check_refs.py` docstring names `4c4432fa`; `print_inline_refs.py` resolves paths and knows the server files.

## 2. Numbers added, with sources

(`…/` = `~/projects/nice/scratchpad/2026-10-research-program/`)

| number | where | source |
|---|---|---|
| 262,144 fields, 100 chunks, 8.7 s; 55 MB (29 heap + 26 idx); 85 MB half searched | §7, map | `G2/BUILD/NOTES-S2.md` §6 |
| claim 0.67/0.28, 7.6/6.6, 40 → 1.0, 0.42/0.13 ms | §7, §10, map | NOTES-S2 §6 (A), (B), (C1), (C2) |
| 8 × 1,000: 5.767 s (1,387/s, p99 12.5), 11.519 s (p99 22.2), 5.659 s | §7, map | NOTES-S2 §6 table |
| jobs 0.7 / 0.1 / 0.3 s; 63 ms window; 633 ms re-add | §7, map | NOTES-S2 §6; `REVIEW-S4A.md` note 3 |
| 2,620 zero-counter bodies; 4,225 / 65 slices at b65; 200,000 n and bases 5–24 niceness | §4, map | `SOUNDNESS-S4B.md` ways 2–3 |
| cover 262,144 / 274,625 | §7, map | SOUNDNESS-S4B "Cover"; `G2/BUILD/s4b/cover.py` |
| 74 of 74; 35 fields; 69; two kills; 363 passed / 52 ignored | §8 | `NOTES-S3A.md` §3–§8; `NOTES-S4FIX.md` final checks; `s3a/refusals-s4fix.out` |
| 22 canons, 31 checks (21/5/5), 77777 counts, 144 claims / 134 submissions, 41 s DB stop, 5 s pool vs 5 s client | §8, map | `NOTES-S3B.md` §1–§4 |
| 60.00 / 58.39 s vs bench 60.63–60.89 / 59.18–59.32; 184.45; 234.24; 5 / 8 ms | §8, map | NOTES-S3B §6 |
| 1.1 kB a row (1,103 avg); 0.29–0.34 GB per base | §7, map | NOTES-S3B §6 |
| 3.5 days at 30 s, 7 at 60 s | §7 | `REVIEW-S4A.md` S3; NOTES-S3B §5 |
| 19 of 19 runs at `7f210a01` | §8 | `AUD2/NOTES-NOTES.md` "Results" |
| CI runs 46835406518, 46835411542 | §8 | `G2/BUILD-B.md` S5 row; `gh run view` at 08:03 UTC |
| 50 files, 26,964 / 101 vs `4c4432fa`; 14 commits after the merge; file line counts | §9, §11 | my `git diff --shortstat/--numstat 4c4432fa 09f1c641`, `git rev-list --count 5cdb1746..09f1c641`, `wc -l` of `git show` |

## 3. Disagreements and things to know (listed, not resolved)

1. **Commit counts.** DESIGN said "76 commits not on `main` (four merges)" at `90d58d81`; `git rev-list --count
   origin/main..90d58d81` gives 158 and `66305ada..90d58d81` 86 (7 merges). I could not reproduce 76, so §11 now
   describes the branch by its parts (`7f210a01` + merge of `4c4432fa` + 14 server commits) without a total.
2. **The card run tested `ad3dbac6`, not `09f1c641`.** The fix round (refusals, log lines, jobs) has not met the
   client binary; the client fix `ffcf859c` (and `b7a06c72`, help text) is on `dev/mo-e2e`, not on `09f1c641`.
   DESIGN says both. "The fix round changed nothing in how a claim is made or a valid result recorded" is my reading
   of NOTES-S4FIX, labelled [by reading].
3. **Insertion time:** 8.7 s on ivory (S2) against 16.8 / 17.2 s on eventeo (S3b, another machine, builds beside it).
   DESIGN quotes 8.7 s with its source.
4. **Submission size:** 216 B a row (S2, small synthetic telemetry) against 1,103 B (S3b, real telemetry). DESIGN
   quotes the real one; the proposal's 1.7 kB is now "assumed", not "unconfirmed".
5. **Credit lag:** the review and `DECISIONS.md` say about 3.5 days (30 s a field); S3b says about 7 days (60 s on an
   RTX 3060). DESIGN gives both with their field times.
6. **Not listed as a deviation by the build:** the proposal's §3 says `SearchMode` gains `Midout`; the build keeps the
   client-only `ClientMode::Midout`, and the server writes the credit under the string `midout`. Stated in §6.11 [by
   reading].
7. **CI at `09f1c641`:** at 08:03 UTC both runs were in progress and the Metal job of 46835406518 had ended
   **cancelled after 15 minutes** (07:46:24 → 08:01:25), well under its new 45-minute limit; cause unknown to me (a
   superseding dispatch would cancel the whole run, which it did not). DESIGN says this as it stood.
8. **S3b finding left open:** the API's 5 s pool timeout equals the client's 5 s request timeout, so a client sees a
   timeout, not 503, when the database is down. In DESIGN §8 as measured; not in `DECISIONS.md`.

## 4. Not verified, or left out

- **The map is not rendered**; text widths in the 210-px server nodes were judged from the font size (subtitles cut
  to at most 32 characters), not seen. The overview image (`static/`) still says "local coordinator" and shows no
  server; not regenerated.
- I did not re-run any measurement or test; every number is from the notes above. I did not check the raw files
  under `G2/BUILD/e2e-cards/` against NOTES-S3B.
- The 1-MiB body limit and 16,384-byte telemetry limit, the order of the checks, the alert lines and the jobs' summary
  were read in code at `09f1c641`; the tests that show them were not run by me.
- Left out on purpose: the S3a findings outside the branch (`insert_new_fields.rs` underflow, the site's tick
  labels, `/submit`'s unchecked numbers), the scratch databases left on ivory and eventeo, the fillfactor and
  autovacuum suggestions (only the 40 ms first-claim effect is in §10), the review's maintainability notes.
- Length: the server section is 135 lines (about 2.5 pages); the document grew by 281 lines in all (roughly §4 +38, §7 +137,
  §8 +73, §10 +12, §11 +40; cuts in §6.11 and §9). Cutting further would remove measured content the brief asked for.
- **Tooling:** nothing was denied.
