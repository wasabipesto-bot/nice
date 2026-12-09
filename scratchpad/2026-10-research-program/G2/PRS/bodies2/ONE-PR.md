<!-- The description for ONE pull request carrying the whole series (head: the twenty-commit branch,
     same tree as the development branch). Drafted 2026-12-09; not opened. Title:
     Add the middle-out (`midout`) search mode for bases 64 and 65 -->

## Summary

A new search mode beside `detailed` and `niceonly`. A middle-out field fixes a few middle digits of n (digits
5–7 at base 64) instead of being a range of n. The device search pairs a top and a bottom of each n, so it stays
inside a field; a base-64 field (2^57 numbers) takes about a minute on an RTX 3060 and 17.6 s on an RX 9070 XT.

- **Client:** `nice_client midout` for bases 64 and 65.
- **API:** `GET /claim/midout` and `POST /submit/midout`.
- **Database:** six tables in one additive migration (`schema/migrations/2026-12-02_midout.sql`).
- **Jobs and site:** a pass for middle-out bases; progress and credit on the site.
- **Operator:** `scripts/insert_midout_fields.rs` and notes.

The existing modes are unchanged: `niceonly` and `detailed` produce the same HTTP transcript against this API.

## How to read it

51 files, 28,000 lines added. That is more than GitHub renders in one "Files changed" view, so read it by commit
(each of the twenty commits is one piece and displays in full) or in a local checkout.

| # | commit | what it is |
|---|---|---|
| 1 | midout: the field coordinate | what a field is |
| 2 | midout: the exact CPU reference of the join | the reference every device result is compared with |
| 3–5 | base 64 on the device: tops, one slice, whole fields | the base-64 kernels, smallest piece first |
| 6–7 | WGSL lint in CI; the base-64 bench | |
| 8 | the wire of the mode's endpoints | request and response types |
| 9–11 | tables and queries; the two endpoints; the jobs' pass | the server |
| 12–13 | a development server; the client mode (base 64) | the client against the endpoints |
| 14 | the insertion script and the operator's notes | |
| 15 | progress and credit on the site | |
| 16–19 | the wide device path, its lint, wide fields and base 65, its bench | base 65 |
| 20 | the long audits, compiled in `just lint` | card-only audits and memory tests; can be dropped |

Commit 8 needs only 1; 9–11 need only 1, 2 and 8; 15 needs only 9 and 11. Each device piece builds on the one
before. The largest is 16 (4,300 lines).

## What ran where

Linux x86_64 with an RTX 3060 unless named. Every commit: lint, default-member tests, GPU-library tests, both
client builds. Device tests through CUDA and Vulkan: 3–7, 16–20. Database tests (`--workspace`, PostgreSQL; CI has
none): 9–15. Real client, API and fields: 13, 14, 18. Apple M4 (macOS 27.2, WGSL): the parity workflow's macOS
tests at 7 and 20; real fields at 13 and 18, equal to the RTX 3060's. AMD RX 9070 XT (Mesa RADV, Vulkan through
wgpu, 64 lanes), final tree: the device tests of 4, 5, 16 and 18, both benches, and the real client exchanging
checks with an RTX 3060 through one API, 20 of 20 fields agreeing.

The parity workflow (lavapipe on Linux, Metal on macOS) passed in both jobs on nine of the ten device commits, the
last among them; on 19 its Metal job never got a runner.

**Not run anywhere:** CubeCL's MSL compiler (`cubecl-metal`); execution on Windows; the migration against a
database of production's size.

**Known:** after a normal end NVIDIA's Vulkan driver may crash at exit (status 139), as with `main`'s client;
nothing is lost. On RADV a normal end gives 0.

## A merge must not

- apply `schema/migrations/2026-12-02_midout.sql` to production before the schema has been reviewed;
- insert fields (`scripts/insert_midout_fields.rs`) before the field definition is agreed (bases 64 and 65 also
  accept the (4, 9, 6) coordinate `K9` because that choice is still open).

## Changelog

Six lines, each ending in `(#NNN)`; a follow-up commit on this branch replaces the placeholder with this pull
request's number.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
