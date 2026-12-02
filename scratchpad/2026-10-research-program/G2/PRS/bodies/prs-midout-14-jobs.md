## jobs: the middle-out pass

Fourteenth of the middle-out series (stacked on the endpoints). This pull request makes the scheduled jobs keep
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
- Changelog (`#NNN` to fill):
  - Make the scheduled jobs skip middle-out bases in the per-base pass, and keep their progress and credit (each
    submission's count of n, as mode `midout`) from the middle-out tables.
  - Make the scheduled jobs end each middle-out pass with a line of totals, report each new disagreeing check
    (ERROR) and new submission with nice numbers (WARN) once, and report searched fields without their canon at
    ERROR until they are reset.
  - Make the scheduled jobs report a middle-out chunk whose fields do not add up to its range, or that has none,
    as not searched, with an ERROR line.
  - Let the scheduled jobs run without the middle-out tables, skipping the middle-out pass with a warning,
    instead of stopping.

### How it was tested

On one Linux x86_64 machine (Rust 1.100.0), PostgreSQL 17 in a local container on 127.0.0.1 (a database made for
this run from this branch's `schema.sql`).

- `jobs/tests/midout_pass.rs` runs the jobs binary itself, incrementally and with `--full`, on base 64 with 20,000
  one-quantum fields in five chunks, 12,000 canons and 1,000 checks (every 97th disqualified), then 3,000 more
  (more than the 10,000-id margin), and compares the tables it writes with each other and with queries over the
  middle-out tables: passes. With the other database tests, `cargo test --release --workspace` with
  `NICE_TEST_DATABASE_URL` passes 358 tests (47 ignored).
- `just lint` is clean; `cargo test --release -p nice_common --features gpu --lib` passes 311 tests (72 ignored);
  `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. The test builds ran with LTO off.

### Not in this PR

The insertion script and the operator's notes (next), and the site. The n-range part of the jobs is unchanged
except for the skip; a jobs binary from before this pass must not run `--full` once middle-out rows exist (the
operator's notes, next pull request, say so).
