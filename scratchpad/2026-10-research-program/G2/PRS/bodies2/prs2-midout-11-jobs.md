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

**PENDING — the ⟨…⟩ values come from `runs/v3b11`, `runs/v3db11` on eventeo (commit `a64dd08c`'s tree, ref
`wip/prs2v3-11`).**

On one Linux x86_64 machine (Rust 1.100.0), PostgreSQL 17 in a local container on 127.0.0.1 (a database made for
this run from this branch's `schema.sql`).

- `jobs/tests/midout_pass.rs` runs the jobs binary itself, incrementally and with `--full`, on base 64 with 20,000
  one-quantum fields in five chunks, 12,000 canons and 1,000 checks (every 97th disqualified), then 3,000 more
  (more than the 10,000-id margin), and compares the tables it writes with each other and with queries over the
  middle-out tables: passes. With the other database tests,
  `NICE_TEST_DATABASE_URL=postgres://…/<scratch db> cargo test --release --workspace` passes ⟨v3db11⟩ tests;
  `cargo test --release -p nice_common --features database --test '*'` with the same variable passes ⟨v3db11⟩.
- CI has no database and its test job runs only the default members, so it never runs the jobs' tests (this
  one runs the jobs binary against PostgreSQL) or the API's. They ran by hand with the commands above.
- `just lint` is clean; `cargo test --release` (default members: `nice_client`, `nice_common`) passes ⟨v3b11⟩
  tests; `cargo test --release -p nice_common --features gpu --lib` passes ⟨v3b11⟩; `nice_client` builds with
  `gpu` and with `gpu,cubecl-spirv`. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow has not run on this branch yet; the branch adds no device test.

### Not in this PR

The insertion script and the operator's notes, and the site. The n-range part of the jobs is unchanged except
for the skip and the two lines above. A jobs binary from before this pass must not run `--full` once middle-out
rows exist: it would rewrite middle-out bases as unsearched.
