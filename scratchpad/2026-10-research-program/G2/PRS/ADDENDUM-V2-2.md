# Addendum 2 to BRIEF-V2: the final fix round (director, 2026-12-02 17:44 UTC)

Read after `BRIEF-V2.md`, `ADDENDUM-V2-1.md`, `STATE2.md` and the second review `REVIEW2.md` (its item ids A1…,
B1…, C1… are used below). Where this file differs from the earlier ones, this file wins. It is meant to be the
last round: one source commit, one recut under new names, one pass of checks, descriptions filled from that pass
only. Copy what you act on into `STATE2.md` (and repair it: the review found that it points to a "Current table"
that does not exist and that its notes "(same tree)" are stale).

## 0. Decisions on the review's open points

- **Names (D1).** No force-push, ever. The final series is cut under **new names `prs3/midout-NN-…`**, all of it,
  01 included. `prs/…` and `prs2/…` stay where they are (the two `prs2` branches on the fork are simply
  superseded). Work locally in a new worktree (`.worktrees/prs3`); leave `.worktrees/prs2` alone.
- **Still nothing is pushed** from the series and no workflow is dispatched on it. You hand back with the final
  local series; I verify it and push.
- **Evidence.** After this round every branch has a new tree (A3/A4 change 01). Therefore **every check quoted in
  a description must come from this round's runs on the final commits.** No carried evidence, no "differs only
  by" sentences, except the two named in §4.
- **Staged-reference tests (A7): remove them** and every mention (the data is in no repository).
- **Branch 16's size:** it stays one branch; do B3 (its WGSL lint hunk becomes its own small branch after it, as
  06 is for base 64) and give 16's description the reading map by line range from the review's answer 7. B2: do
  not move kernel code between branches; 16's description says which items have no caller until 17 and 18.
- **Design note (answer 10.1):** none is added to the repository in this round. Write
  `bodies2/00-series-overview.md` instead: at most 400 words, for a maintainer who reads the series cold: what
  the mode is in three sentences, the order of the branches in groups (coordinate and reference; base 64 on the
  device; wire; server; client; operator's side; site; base 65; long audits), what can be read independently,
  what was run where and what was not (64 lanes; MSL; Windows execution), and the two things a merge must not do
  (apply the migration to production before the review of the schema; insert fields before the field definition
  is agreed). Same exclusions as every description.

## 1. The source commit on `dev/mo-server` (one commit; plain fast-forward push after its checks)

**Must:** A1, A2, A3, A4, A5, A6, A7 exactly as the review lists them. For A4: name the (4, 9, 6) coordinate by
what it is (the review suggests `K9`; choose one name and use it for the constant, the tests and the prose), say
in one sentence why bases 64 and 65 accept two coordinates, and make `coord.rs`'s sentence about base 65 true for
the final tree (base 65 is searched from the branch that adds it). In the series that sentence must also be true
at every branch: at 01–16 no mention of a wide device path and no claim about base 65 beyond what that branch
does; the final wording arrives with the branch that adds base 65.

**Also do** (the review's nice-to-haves that cost little and remove what a maintainer would trip on):
- A8, A14, A15, A17: the comments and attribute order as listed.
- A9: keep the code; make its comments say what it is for (the wide bench's `--pf-digits` comparison) instead of
  "kept for A/B timing".
- A10: remove `expansion_bits_profile` (a test without an assertion).
- A11: make `insert_midout_field_rows` private to its module if nothing outside calls it;
  `get_midout_field_by_id` stays (the integration tests read state through it).
- A12: rename the development server's `--legacy-path` to a name that says what it does (the review suggests
  `--also-ordinary-paths`; `--n-range-paths` is as good); update every caller, test and document.
- A13: remove the `unreachable!` in `ClientMode::search()` if it takes less than about 30 changed lines without
  restructuring the client; otherwise leave it and say why in `STATE2.md`.
- Answer 10.2: add to the operator's notes (the file branch 14 adds) a short section "Running the tests that need
  a database": the variables (`NICE_TEST_DATABASE_URL`, `NICE_TEST_MIDOUT_*`), the command with `--workspace`, and
  that CI's test job runs the default members only.
- Answer 10.3: if `cargo check -p nice_common --features midout-box-tests --tests` (with the feature set CI's lint
  job uses, no device) compiles on eventeo, add that compile-only step to the workflow next to the existing lint
  of this code and place it in the last branch; if it needs a device feature CI cannot build, do not add it and
  say so in the last branch's description.

**Leave:** A16 (the module-wide clippy allows): compare with the lists at the top of main's existing kernel
modules; if main's modules carry the same style of list, change nothing and say so in `STATE2.md`.

**Do not** change kernel arithmetic, the wire format, the schema, an endpoint's behaviour or a test's assertion
in this commit. Renames (A4, A12) and removals (A7, A10) are the largest things in it. If an item turns out to
need more than that, stop that item and record why.

**Checks before pushing the source commit** (eventeo; database built from this commit's `schema.sql`): `just
lint`; the workspace tests with the database tests (`--workspace`); the GPU-library tests; both client builds;
clippy on both device feature sets; the device tests on the RTX 3060 through CUDA and through Vulkan (the renames
touch files the kernels' hosts compile). Commit message without process wording, lines at most 72 columns, your
model's `Co-Authored-By` trailer. Record the new head in `STATE2.md`: it is the series' source of truth.

## 2. The recut, `prs3/midout-01…20`

Start from the `prs2` local branches' trees and apply, branch by branch, what the source commit changed in the
files that branch contains, plus:
- **B1 (must):** `route.rs` and its `mod.rs` lines move from 08 to the client-mode branch; 08 becomes "the wire";
  titles, messages and descriptions follow.
- **B3:** the wide WGSL lint hunk becomes branch 17 ("lint the wide kernels' WGSL in CI"); the later branches
  become 18 (wide fields, base 65 in the client), 19 (wide bench), 20 (long audits). Twenty branches.
- **B5:** at the branch where `CLIENT_BASES = [64]`, the `client_bases` test also asserts that base 65 is refused;
  the branch that adds base 65 replaces that assertion.
- B4 stays as decided (03 keeps its tops-only glue; its description keeps the argument).
- C6: commit messages wrapped at 72 columns.
One commit per branch on the one before, the first on `origin/main` `4c4432fa`; the tree of 20 equals the new
head of `dev/mo-server` (`git diff --quiet`); every branch compiles and passes its own checks; no doubled or
orphaned attribute in any branch (the review scanned for them: scan again after cutting).

## 3. One pass of checks on the final commits

Queue behind whatever still runs on eventeo. **The chains queued by the earlier runners are now all superseded;
a kill of them was declined by the harness to the first runner, and that stands: do not kill them, do not edit
their inputs, do not work around it. Wait for the card when it is held; never two device jobs on one card.**
While waiting, do the work that needs no machine (the cut, the descriptions, `STATE2.md`).

For every branch: lint; the default-member tests; the GPU-library tests; both client builds. In addition:
- 03–07 and 16–20: clippy on both device feature sets; that branch's device tests on the RTX 3060 through CUDA
  and through Vulkan.
- 09–15: the database tests with `--workspace` against a database built from that branch's `schema.sql`.
- 14 and 18: the insertion script against a scratch local database, base 64 at 14, base 65 at 18 (the review
  found base 65 insertion had never been run against a database).
- The client-mode branch and 18: the real client binary against the local API (127.0.0.1 only) on two real fields
  each on the RTX 3060 (base 64; base 65 at 18), with the server recording them; `--narrow` once if it exists at
  that branch (the review found it had never been run; say what it does in the description).
- **Metal, on the Apple M4** (`ssh justin@mayalaran`; write only inside `~/claude`; no services; every script
  sources the `env.sh` there, which points the API address at a closed local port): GitHub's macOS runners have
  cancelled every Metal job today, so the M4 is the Metal evidence. At the last base-64 device branch and at the
  last branch: build with the wgpu feature and run the same ignored device tests the fork's parity workflow runs
  on macOS. If the client-mode evidence on Metal is wanted in a description (C8: the code says the join was
  checked on an M4), run two real base-64 fields with the real client there against the local API through an ssh
  forward bound to loopback; otherwise change the code's sentence to what this round actually ran.
Record each run's id, commit, device, command and result in `STATE2.md`. A run on a commit that later changes
does not count.

## 4. Descriptions (`bodies2/`, renumbered for 20 branches, plus the overview)

- C1–C5: every value from this round's runs; no placeholder left; commit ids of the final series.
- C2: 16's device lines from this round only.
- C7, C9, C10 as listed. C8: per §3.
- Answer 10.5: the client-mode description cites this round's real-client runs on real fields.
- What has not run anywhere is said once, in the overview and in the branch it concerns: 64 lanes (requested from
  the maintainer's card), the parity workflow on the series (it runs when the branches are pushed), MSL, Windows
  execution.
- The only earlier evidence that may be cited: (i) the fork's parity run on lavapipe at `caec0a8a`
  (run 46924834356, if its Linux job succeeded: check before citing) as "the final code before the last
  wording-and-cleanup commit", naming that commit's files; (ii) measurements whose description already says
  which commit and device they were made on (05's sharing numbers on a rented RTX 3080).

## 5. Hand-back

When everything above is done: `STATE2.md` current (a real current table: branch, commit, title, lines added,
each check with its run id), `keep-up.prs` left in place, and a summary: the new head of `dev/mo-server`, the 20
commits, what each check pass covered, anything not done with the reason, anything you want decided. If you run
low on context, hand back early with `STATE2.md` current and a list "next, in order"; a successor continues.
