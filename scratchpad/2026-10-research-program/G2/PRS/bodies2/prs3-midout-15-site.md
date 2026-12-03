## web: middle-out progress and credit on the site

Fifteenth of the middle-out series (stacked on the insertion script), and the last piece for base 64. This pull
request shows middle-out bases on the site. With no middle-out rows the page is the page before it.

### What it changes

- The completion chart also reads `/midout_chunks` (granted to `web_anon` with the tables) and draws middle-out
  bases beside the n-range ones, sorted by base. A middle-out chunk at `minimum_cl` 2 is "Searched
  (Double-Checked)", 1 "Searched (Nice Only)", 0 "Unsearched": it has no detailed level. With any middle-out chunk
  the chart gets a caption naming the bases ("Base 64 is searched middle-out, by slices of the middle digits, not
  in n order."). If that fetch fails, the chart shows the n-range chunks alone.
- The nice-only rate and leaderboard charts count the credit of mode `midout` with `niceonly` (both are nice-only
  searches; a user's two modes add up per user and day); the detailed charts are unchanged.
- Changelog: "Show middle-out progress and credit on the site (#NNN)."

### How it was tested

- The page (`web/index.html`, blob `7ba059a9`, the same blob at every later branch of the series): `prettier@3.3.3
  --tab-width 4 --check` passes, and `node --check` of its module script passes (Node 24, on a second Linux
  machine).

The Rust side, on one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060:

- Database: CI has no database and never runs `nice_api`'s or `nice_jobs`' tests. Run by hand (run `p3db15b`, on the same `api/`, `jobs/`, `common/` and `schema/` as this branch): PostgreSQL 17, a database built from this branch's `schema/schema.sql` (no error), then `NICE_TEST_DATABASE_URL=postgres://…/db cargo test --release --workspace`: 364 passed, 0 failed, 47 ignored in 12 binaries, no test skipped for want of a database; `cargo test --release -p nice_common --features database --test '*'`: 5 passed, 0 failed; the migration applies to main's schema without error, and the schema dumps of the two are equal.
- CPU and lint (run `p6b15`, on this branch): `just lint` passes; `cargo test --release` (default members: `nice_client`, `nice_common`): 306 passed, 0 failed, 9 ignored in 8 binaries; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv`. On the same `common/` as this branch (run `p3b15`): `cargo test --release -p nice_common --features gpu --lib`: 313 passed, 0 failed, 72 ignored. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it was not dispatched on this branch, which changes no device code; it passed on the device branches of this series (run ids in their descriptions).

### Not in this PR

Base 65. `detailed` and `niceonly` are untouched.
