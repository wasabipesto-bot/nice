## jobs: the middle-out pass

Eleventh of the middle-out series (stacked on the endpoints). This pull request makes the scheduled jobs keep
the progress and the credit of middle-out bases from the middle-out tables, and keeps the per-base pass off them.

### What it changes

- **The per-base pass skips middle-out bases** (those with a `midout_bases` row): they have no `chunks`, and the
  pass would rewrite their `bases` row as unsearched (`minimum_cl` 255). It prints the bases it skipped.
- **The middle-out pass** (`db_util::midout_jobs`) reads only new middle-out submissions:
  - progress: it recomputes the middle-out chunks that hold their fields (every middle-out chunk under `--full`,
    and every chunk without fields on every run) and those bases' `checked_niceonly` and `minimum_cl` in
    `bases`; a chunk's statistics are a function of its fields' current levels, so recomputing one again costs
    a read and changes nothing;
  - credit: each qualified submission earns its field's `n_count` in `cache_search_daily_totals` under the mode
    `midout`, counted once through the exact cursor `midout_job_state.last_submission_id`, behind the same
    margin of 10,000 submission ids as the n-range totals (`WATERMARK_SAFETY_MARGIN`, moved to
    `db_util::job_state` and shared). `rebuild_search_totals` (`--full`) re-adds the middle-out totals in the
    transaction that deletes the daily totals.
  - reports: one "Middle-out totals" line per run; once, at ERROR and WARN, the disagreeing checks and the
    submissions with nice numbers since the last run that reported (a run that fails before its end leaves them
    to the next); on every run, at ERROR until fixed, searched fields without their canon row and chunks whose
    fields do not hold their range (counted as not searched).
  - with no middle-out rows it reads and writes nothing; without the middle-out tables (migration not applied)
    it is skipped with one warning.
- `nice_jobs` gains `diesel` as a dev-dependency (its test).
- Changes an operator of the n-range jobs sees on every run: the final line becomes "Done in …: … chunks updated,
  N middle-out chunks updated."; and until the migration is applied, every run prints one line
  "WARN: the middle-out tables are missing (…) the middle-out pass is skipped.".
- An ERROR line for searched fields without their canon row names the count and asks to reset them.
- Changelog: "Make the scheduled jobs leave middle-out bases out of the per-base pass and count their progress
  and credit from those tables (#NNN)."

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060.

- Database: CI has no database and never runs `nice_api`'s or `nice_jobs`' tests. Run by hand (run `p5db11`): PostgreSQL 17, a database built from this branch's `schema/schema.sql` (no error), then `NICE_TEST_DATABASE_URL=postgres://…/db cargo test --release --workspace`: 335 passed, 0 failed, 47 ignored in 11 binaries, no test skipped for want of a database; `cargo test --release -p nice_common --features database --test '*'`: 4 passed, 0 failed; the migration applies to main's schema without error, and the schema dumps of the two are equal.
- CPU and lint (run `p5b11`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 278 passed, 0 failed, 9 ignored in 7 binaries; `cargo test --release -p nice_common --features gpu --lib`: 311 passed, 0 failed, 72 ignored; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it was not dispatched on this branch, which changes no device code; it passed on the device branches of this series (run ids in their descriptions).

### Not in this PR

The insertion script and the operator's notes, and the site. The n-range part of the jobs is unchanged except
for the skip and the two lines above. A jobs binary from before this pass must not run `--full` once middle-out
rows exist: it would rewrite middle-out bases as unsearched.
