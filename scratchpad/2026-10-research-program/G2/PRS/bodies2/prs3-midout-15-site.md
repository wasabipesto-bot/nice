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

⟨FILL from this round's runs only (logs on eventeo `~/research/prs3/runs/<tag>/`), commit `1ab92c21`. Then delete this line.⟩

- The page (`web/index.html`, blob `7ba059a9`, the same blob at every later branch of the series): `prettier@3.3.3
  --tab-width 4 --check` passes, and `node --check` of its module script passes (Node 24, on a second Linux
  machine).

The Rust side, on one Linux x86_64 machine (Rust 1.100.0) with an RTX 3060:

- Database: CI has no database and never runs `nice_api`'s or `nice_jobs`' tests. Run by hand (run `p3db15`): PostgreSQL 17, a database built from this branch's `schema/schema.sql`, then `NICE_TEST_DATABASE_URL=postgres://…/db cargo test --release --workspace` ⟨…⟩ and `cargo test --release -p nice_common --features database --test '*'` ⟨…⟩; the migration applied to main's schema ⟨rc⟩, and the schema dumps of the two ⟨equal or not⟩.
- CPU and lint (run `p3b15`): `just lint` ⟨…⟩; `cargo test --release` (default members: `nice_client`, `nice_common`) ⟨…⟩; `cargo test --release -p nice_common --features gpu --lib` ⟨…⟩; `nice_client` builds with `gpu` and with `gpu,cubecl-spirv` ⟨…⟩. The test builds ran with LTO off.
- The fork's GPU Device Parity workflow runs the ignored device tests on lavapipe and on Metal; it has not run on this branch yet (it runs when the branch is pushed).

### Not in this PR

Base 65. `detailed` and `niceonly` are untouched.
