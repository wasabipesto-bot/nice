## Summary

A new search mode, `midout`, beside `detailed` and `niceonly`, for bases 64 and 65 on a GPU.

A middle-out field fixes a few middle digits of n (digits 5–7 at base 64) instead of being a range of n. The
device search pairs a top and a bottom of each n, so it stays inside a field. A base-64 field (2^57 numbers) takes
17.6 s on an RX 9070 XT and about a minute on an RTX 3060.

- **Client:** `nice_client midout` for bases 64 and 65.
- **API:** `GET /claim/midout` and `POST /submit/midout`.
- **Database:** six tables in one additive migration (`schema/migrations/2026-12-02_midout.sql`).
- **Jobs and site:** a pass for middle-out bases; progress and credit on the site.
- **Operator:** `scripts/insert_midout_fields.rs` and notes.

`detailed` and `niceonly` are unchanged: both produce the same HTTP transcript against this API as against
`main`'s.

## Why

At base 64 the join is about four times as fast as `main`'s nice-only join. Measured in the same binary and
session on an RX 9070 XT on 2026-11-25: ×4.5 on the median (range ×4.3–4.8). On an RTX 3080 on 2026-11-19: ×3.9.
An RTX 3060 and an Apple M4 gave ×4.1 and ×3.9 by a coarser comparison (`main`'s time there scaled from two
bracket fields). All four were measured on earlier commits of this work; the times of this tree are under
"What ran where".

## How a field is known to have been searched

- Every device result is compared in tests with an exact CPU reference of the join (commit 2), slice by slice.
- The client checks each field's accounts (counters the device must return consistently) and, by default,
  re-searches one sampled slice of the field on the CPU. A failed account or a differing check stops the client;
  nothing more is submitted.
- The kernels read a fault word (zero in production) through which the device tests inject failures; every
  injected fault is reported (`cubecl_midout_faults_are_loud`). A test build of the client can inject a failed
  account or a differing sample (`NICE_MIDOUT_FAULT`).
- On the server the first result of a field is its canon; later results are recorded as checks and compared
  with it, and a check that disagrees is logged at ERROR with both results.

## How to read it

51 files, 28,000 lines added, in twenty commits. Each commit is one piece, in reading order:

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
before. The largest is 16 (4,300 lines). The whole diff is larger than GitHub renders in one view; each commit
displays in full.

## What ran where

Linux x86_64 with an RTX 3060 unless named.

- **Every commit:** `just lint`, default-member tests, GPU-library tests, both client builds.
- **Device tests** through CUDA and Vulkan: commits 3–7 and 16–20.
- **Database tests** (`--workspace`, PostgreSQL; CI has none): commits 9–15. On the final tree 365 pass.
- **Real client, API and fields:** commits 13, 14 and 18. Bases 10, 12 and 13 through the API, the database and
  the jobs: 35 of 35 fields searched, and 69 is recorded as the canon of its field.
- **Apple M4** (macOS 27.2, WGSL through Metal): the device tests at commits 7 and 20; real fields at 13 and 18,
  equal to the RTX 3060's.
- **AMD RX 9070 XT** (Mesa RADV, Vulkan through wgpu, 64 lanes), final tree: the device tests of commits 4, 5, 16
  and 18, both benches, and the real client exchanging checks with an RTX 3060 through one API. 20 of 20 fields
  agree. A base-64 field took 17.6 s (median of 20) and a base-65 field 32.1 s.
- **Device parity workflow** (lavapipe on Linux, Metal on macOS), run on the fork: both jobs pass on nine of the
  ten device commits, the last among them; on commit 19 the Metal job never got a runner.

**Not run anywhere:** CubeCL's MSL compiler (`cubecl-metal`); execution on Windows; the migration against a
database of production's size.

**Known:** after a normal end NVIDIA's Vulkan driver may crash in its exit handler (status 139), as with `main`'s
client; nothing is lost. On RADV a normal end gives 0.

## Not in this PR

- No field is inserted and nothing is searched by merging: the operator runs the insertion script.
- `--validate` and `--benchmark*` are refused in the `midout` mode.

## A merge must not

- apply `schema/migrations/2026-12-02_midout.sql` to production before the schema has been reviewed;
- insert fields (`scripts/insert_midout_fields.rs`) before the field definition is agreed. Bases 64 and 65 also
  accept the (4, 9, 6) coordinate `K9` because that choice is still open.

## Changelog

Six lines under "Unreleased". A last commit on this branch puts this pull request's number in them.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
