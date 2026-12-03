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

There is no build, lint or test for the site in the repository (a static page). This file is byte-identical to
the one checked below, which was written in one commit and not changed since.

- `prettier@3.3.3 --tab-width 4 --check` passes on it and on `main`'s file; `node --check` (Node 24) passes on its
  module script.
- Earlier, on the same file: the page's module under Node 24 with a recording `Plot` stub and local data (no
  network): the completion fills for bases 35 and 64, the caption, the nice-only rows summed across `niceonly`
  and `midout`, and with the middle-out fetch rejected the chart alone with the n-range chunks.
- Earlier, on the same file, in Chromium (Playwright container) against PostgREST v12.2.3 and PostgreSQL on
  127.0.0.1 with simulated data: the completion chart with base 64 (4 chunks double-checked, 37 searched, 59
  unsearched) and the caption; the nice-only charts with middle-out credit; with no middle-out rows, and with no
  middle-out tables at all, screenshots byte-identical to `main`'s page on the same data; no console errors.
- The Rust tree is that of the previous pull request (this one changes only `web/index.html` and the changelog),
  so its Rust checks are that pull request's. The fork's GPU Device Parity workflow has not run on this branch
  yet.

### Not in this PR

Base 65. `detailed` and `niceonly` are untouched.
