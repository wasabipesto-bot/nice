# S4b: soundness pass over the whole `midout` path, client to database (2026-12-02)

Auditor: one agent, alone, 06:31–06:52 UTC. Code at fork branch `dev/mo-server` **`dbddf87c`**, detached worktree
`~/projects/nice/.worktrees/s4b` (unmodified; `git status` clean). Every `file:line` is at that head. Labels:
**[repro]** reproduced on the local stack (PostgreSQL `midout-dev-pg` on 127.0.0.1:55432, my own copies named
`s4b_*`; my API/jobs debug binaries built from the worktree with `CARGO_TARGET_DIR=/home/claude/braize/s4b-target`
because `/` was at 7.9 GB free when another agent's build was running; APIs on 127.0.0.1:18540–18542, killed by
recorded PID); **[comp]** computation; **[read]** reading only. No production API or database was contacted.
Scripts: `/tmp/claude-1000/-home-claude/324735b8-5439-5545-8cc9-5971228cc742/scratchpad/s4b/` (`cover.py`,
`drive.py`, `probe/`: a crate outside the branch that calls the branch's library read-only plus
`insert_midout_base_rows`, the insertion script's core).

## The answer

**With correct client builds and no operator step, no way was found for the server side to record a field as
searched that the device path did not search in full, or to drop a nice number the device reported.** The identity of
the field travels by value from the claim to the row and is compared exactly (`validate.rs:160–192`); the cover of
bases 64 and 65 by their inserted fields is exact (proved below by an independent computation against the rows); every
write is one transaction; a failed or partial search never reaches a submission. **But the server adds no evidence
of its own:** any body naming the right field with the right `slices` count, zero counters and no numbers is a canon
(2,620 such bodies accepted at base 64, [repro]), so whatever the client's accounts and sampled slice miss is recorded
as searched with every check passing. And four paths end with **nobody told**: a check that disagrees with its canon
(including one holding the only copy of a nice number) changes nothing visible; nice numbers reach no page, job or log;
operator steps the proposal itself names (undo, reset, merge/split, disqualify, rolling back the jobs) can leave
fields recorded as searched, or chunks shown as searched, with no row or check catching it.

## Ways found, ranked by what they would cost the search

### 1. A canon that missed a number stays canon; the check that found it is invisible [repro]

Field 10 of base 10 (holds 69): claim A, claim aged, claim B; B submits `[]` → `canon`; A submits `["69"]` → `check`
(`s4b_e3`). Stored: submission 2 `numbers ["69"]`, `matches_canon false`; the field stays at level 1 with the empty
canon (`midout.rs:906–912`); the jobs mark its chunk `minimum_cl 1`, "Searched (Nice Only)". The client's reply is the
same `{"status":"check"}` as an agreeing check (submission 4) (`api/src/midout.rs:97–100`, `wire.rs:137–141`); the
client logs "recorded as a check" either way (`midout_route.rs:459–462`). The only trace is the API's INFO line
`matches_canon=Some(false)` (`api/src/midout.rs:88–96`) and the partial index `idx_midout_submissions_disagree`, which
no job, page or alert reads. Nothing re-queues the field. Policy (a) means checks happen only by accident (a late
submission after expiry), so this is also the only way a faulty canon is ever caught. **Cost: a nice number found
and then lost from every view; a faulty client's fields kept as searched.**

### 2. Found nice numbers are stored and shown nowhere [read, repro]

`midout_submissions.numbers` is written (`midout.rs:883`) and nothing else: the jobs never read it
(`midout_jobs.rs`), the site fetches only `midout_chunks` (`web/index.html:72–76`), the API's success log omits the
numbers (`api/src/midout.rs:88–96`), and a refused body is logged as status only (`Request Completed … status=422`,
[repro]). A device that reports a number the server refuses (a niceness or membership disagreement) gets 422, the
client stops (`wire.rs:191–194`), the field returns after an hour and stops the next client in turn; the number is
only in each client's own log (`midout_route.rs:570–577`). I checked the one disagreement that could cause this:
the device's niceness (`arith::unique_digits`) and the server's (`client_process::get_num_unique_digits`) agree on
200,000 random n at each of bases 64 and 65 and on every n of bases 5–24 (69 at base 10 found by both) [comp], and
both use `Coord::v_of_n` for membership (`gpu.rs:4655–4660`, `coord.rs` `field_contains`).

### 3. The server cannot tell a full search from none [repro]

`check_against_field` (`validate.rs:209–225`) checks that the counters are present, that `slices` equals the
formula for the submitted shape, and `checked ≤ survivors`; zeros pass, and **any** shape that fits is accepted
(`slice_count`, `validate.rs:143–153`; §9.3 default). At base 65 the field has 4,225 slices under `4,10` and 65 under
`4,9`; both are accepted forms [repro]. `slices` is the device's done-kernel count compared with the queued list on
the client (`gpu.rs:4664`, `gpu_wide.rs:4688`), so a run that skipped whole slices cannot pass; one that skipped part
of each slice is the device audit's domain. The sampled check's report rides only in telemetry, which is optional
(`validate.rs:53–54`) and never read. **Consequence:** a client build with the sampled check off, or a device fault
outside the accounts, records whole fields as searched, and only an accidental check could show it (way 1).
`survivors`/`checked` are deterministic in (shape, field), so a server-side rule "compare with any earlier
submission of the same shape" already exists as `agrees` (`validate.rs:276–281`) but is only reached by accidents.

### 4. A missing field reads as searched [repro]

Delete one unclaimed field (operator merge/split gone wrong; nothing in the schema or jobs checks cover), submit
the other 2,620 fields of base 64's chunk 1, run the jobs (`s4b_gap`): chunk 1 `minimum_cl 1`,
`checked_niceonly` short of `range_size` by exactly 2^57; the site colours by `minimum_cl` only, so the chunk shows
searched and no field remains to claim. Cause: progress is `MIN(check_level)` over the fields that exist
(`midout_jobs.rs:173–188`, `bases` from chunks at `:192–204`), never `checked_niceonly = range_size`. A chunk whose
fields are all deleted is never recomputed (the `GROUP BY` has no row). The insertion script cannot make a gap (below);
only a manual edit can.

### 5. Operator steps leave fields or chunks recorded as searched [repro]

- **Submissions deleted without resetting the field** (§5 step 5 undo done in the wrong order or half): field stays
  level 1 with a dangling `canon_submission_id` (no foreign key, migration line 49); the jobs count it as searched; a
  late submission for it answers **503** "Record not found; retry" (the missing canon is a diesel NotFound mapped to
  `Database`, `midout.rs:870`, `:775–778`), which the client retries for an hour and then exits (`s4b_fk`,
  `s4b_gap` field 7).
- **A field reset to level 0** (the undo done right): the chunk is recomputed only if one of its fields has a
  submission above the credit cursor (`jobs/src/main.rs:418–425`), so with the cursor where production keeps it the
  chunk stays `minimum_cl 1` while the field is being handed out again (`s4b_gap`, field 6) until a `--full`.
- **Disqualifying a faulty version's submissions** removes credit only (`midout_jobs.rs:35`); levels are set at
  submit time and never re-derived, so its fields stay searched. No tool re-queues fields by canon version.
- **Rolling the jobs back** (§5 step 3 undo, "redeploy, then run `--full`") after insertion: origin/main's jobs
  (`4c4432fa`, S3a's binary at `.worktrees/s3a-main/target/debug/nice_jobs`) rewrite base 64's row to
  `checked_niceonly 0, minimum_cl 255` (`chunks.rs:204`) on a copy of `site_mo` (`s4b_oldjobs`). 255 reads as
  "beyond double-checked" to anyone reading `bases`; it also deletes the midout credit. A new jobs run repairs the
  row the next time a submission falls in its window.

### 6. Liveness traps that are loud [read]

The insertion script accepts bases 68–70 without `--any-coordinate` (`coord.rs` `coord_digits`, `is_known`), but
the client refuses every base but 64 and 65 (`midout_route.rs:688–693`): such rows would stop each client that draws
one. The device nice buffer is never reset during a client's life (`gpu.rs:4062–4066`, `gpu_wide.rs:4366–4370`); past
4,096 numbers reported (the sampled slice reports its numbers twice) every field errors. Neither loses work silently.

## Seams examined and found sound

- **Failed or partial search → submission:** every error of `search`, a panic on the loop thread
  (`catch_unwind`, `midout_route.rs:548–559`) or any thread (hook, `:653–675`, checked after each search and before
  each submit, `:559`, `:581`), a refused claim guard (`field_of`, `:683–726`) all return before `submission()` is
  built; a refused submission stops the loop before more work (`:530–532`). The partial-slice entry points are
  `cfg(test)`/bench only; `search_field` requires `stop == 6` (`gpu.rs:4371–4376`). [read]
- **Number path:** device buffer → `nice()` (sorted, overflow is an error) → `nice_before` difference taken before the
  sampled rerun on both paths (`gpu.rs:4524, 4643`; `gpu_wide.rs:4575` and the B1 fix) → niceness and membership
  checked on the client → decimal strings both ways (`wire.rs:201–243`) → JSONB strings (`midout.rs:271–292`). No
  2^64 limit anywhere; base-64/65 n are below 2^79. Telemetry is trimmed by the client before the 16 KiB limit and
  the counters and numbers never ride in it (`midout_route.rs:399–421`). A truncated body cannot parse (400, client
  stops, field returns after an hour). [read, repro for strings]
- **Field searched = field recorded:** the client searches `field_of(claim)` and submits `FieldId::of_claim(claim)`
  (`midout_route.rs:526–527`); the server compares base, coordinate, v_start, v_size and n_count with the claim's row
  under a row lock (`midout.rs:818–825`). A client with another base range for the base fails its own `n_count`
  check; an unknown coordinate is refused by the client. Base-64 and base-65 claims from the API parse in the client's
  code with values above 2^64 and give the same field id back ([repro], `probe claim`).
- **Base inserted twice / coordinate changed / n-range base:** a second insert is refused (overlap), another
  coordinate is refused, an existing n-range base is refused, all with nothing written [repro, `s4b_b64`,
  `s4b_nrange`]; `UPDATE` of the coordinate on either table and `DELETE` of a claimed field are refused by the foreign
  keys [repro, `s4b_fk`].
- **Cover (bases 64 and 65) [comp + repro]:** independently of the code, the n range from the definition (64:
  [2^75, 2^76); 65: [91953694755747944887348, 65^13)), the count of n with digits 5–7 = t for every t, and, from the
  coordinate formula, that every n lands in the quantum of its own t (algebra: `v − start − t·q = d4·H·b^4 +
  (h−h0)·b^4 + low < q`; checked on 200,006 n per base incl. both ends and the clipped h). Then against the rows:
  base 64 from `nice_full` (inserted by S2 with the script) and base 65 inserted by me with the script's core: **262,144
  and 274,625 fields, every (v_start, v_size, n_count) equal to the independent value, contiguous, no gap, sums equal
  to the range; chunks contiguous, every field inside its chunk, each chunk's size the sum of its fields.** Base 65's
  `bases` row equals the independent range; 224,497 of its fields are padded, none empty.
- **Races:** two submits of one claim or one field are serialised by the field lock and `UNIQUE(claim_id)`; a late
  submission after a re-issue becomes canon or check, never a second canon ([repro] above and S3a); the claim's
  `SKIP LOCKED` never hands out a field whose submit is in flight. Lost replies: claim → field held one hour; submit →
  `already_recorded` (S3a's kill test). [read + repro]
- **Jobs vs fields:** chunks are recomputed from current levels, never from submissions, so without operator edits
  they can lag but not lead (way 4/5 are the exceptions). The 10,000-id margin keeps a late-committing submission in
  a later window unless 10,000 ids are taken during one 30 s-bounded transaction. `--full` recomputes every chunk and
  re-adds credit up to the cursor. A base inserted between the jobs' read of `midout_bases` and of `bases` is touched
  only under `--full` and repaired by the midout pass in the same run. [read]
- **Restarts:** API, jobs, insertion and migration each commit or roll back whole; client SIGTERM finishes the
  submission in flight; SIGKILL loses at most one field to expiry. [read; API kill is S3a's repro]
- **Old/new mixes:** old n-range clients never call the new paths and refuse a claim carrying `coordinate`
  (`wire.rs:296–305`); a new client against an old API stops on 404 (claim or submit) and the field expires; a new API
  on an unmigrated schema answers 503. An old jobs binary is way 5. [read]

## Not examined

The device join itself (taken as audited 2026-11-29); any card or GPU run; the client binary as a process (the loop
was read, not run: S3a ran it with the CPU reference); PostgREST and the site in a browser; plans and cost at
production size (S4a's); a restore of the database from backup (reasoned only: claim ids could repeat, and the
by-value field check turns a stale claim into a 422); the CHANGELOG/README text.

State left: databases `s4b_fk`, `s4b_oldjobs`, `s4b_nrange`, `s4b_e1`, `s4b_e2`, `s4b_e3`, `s4b_gap`, `s4b_b64`,
`s4b_b65` in `midout-dev-pg` (drop at will); build dir `/home/claude/braize/s4b-target`; worktree
`.worktrees/s4b` clean; no process left running.
