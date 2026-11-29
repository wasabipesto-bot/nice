# The middle-out join: the plan of pull requests, brought to the head of 2026-11-28

Written 2026-11-29 for the fork branch `dev/mo-mode` at `23823929`. **A plan only: nothing is opened while your
hold stands** ("do not open PRs for this work until I have gone through the design", 2026-11-25). It replaces
`G2/PR-PLAN.md` (2026-11-19), which predates your decisions of 2026-11-25, the client mode and the base-65 work.
Paths are relative to `~/projects/nice/scratchpad/2026-10-research-program/`.

## What changed since the first plan

| then (2026-11-19) | now |
|---|---|
| 13,300 lines over main | **19,100 lines in 32 files**; the branch is three merged pull requests behind main (#269–#271) and merges cleanly |
| a hidden development flag and a local coordinator | **a client mode `nice_client midout`** beside `detailed` and `niceonly` (your decision), speaking the endpoints of `G2/PROPOSAL-B.md`; the coordinator is a development server for tests |
| a guard in the ordinary claim path | not needed (your answer: nice-only is not dispensed past base 62) |
| "an example binary, or ignored tests only?" | the bench examples are part of the package (your answer) |
| the wide path (bases 65–70) "after base 64 has run" | built, hardened and measured; still a second series, because **base 64 holds 73 % of the odds within reach and runs first** (`EXPERIMENTS.md` YIELD.2) |
| seven questions for you | five answered (`DECIDED.md`); two left, at the end |

## The dependency that orders everything

A merged client mode does nothing until the server has the endpoints, and no server code is written before
your yes to `G2/PROPOSAL-B.md`. So there are three steps that need you, in this order: (1) the design
(`../2026-11-midout-design/DESIGN.md`) and the lift of the hold; (2) the server proposal; (3) the merges.
Base 62 ends in late December [judged from its rate]. For base 64 to start on the new join and not on the old
one (about 56 days of your card against about 266), steps 1 and 2 would have to happen by about mid-December:
cutting, reviewing and card-testing series A is four to five working days on my side before your review of
each pull request, and the server work is its own piece.

## Series A: everything base 64 needs

Stacked; each built as fresh commits from `main`; each with its tests on lavapipe in CI, `just lint`, an
independent review before it is opened, and card runs named in its description.

| # | one discrete change | files (lines at `23823929`) | what CI shows alone | card evidence in the description |
|---|---|---|---|---|
| A1 | the field coordinate (a parameter, not a commitment: no row, no wire) | `midout/mod.rs` 75, `coord.rs` 636, `lib.rs` | bijection, padding, field digits (CPU, seconds) | none needed |
| A2 | the exact CPU reference of the join, checked against brute force | `arith.rs` 138, `mask.rs` 75, `cpu.rs` 1,654 | every field of eleven small bases equals brute force | none needed |
| A3 | base 64 on the device: tops | part of `gpu.rs` (5,077 with 650 of tests) | device tops equal the CPU's on lavapipe | RTX 3060 (CUDA, Vulkan), M4 |
| A4 | base 64 on the device: one slice (parents, main kernel, expansion, check, accounts, per-lane counts, fault tests) | `gpu.rs`, the fault test of `audit.rs` | part of a slice equals the CPU n for n; every fault loud | the same, **and the RX 9070 XT at 64 lanes** |
| A5 | base 64 on the device: a whole field (groups of 128 slices, the sampled CPU check) | `gpu.rs` | field path equals per-slice sums and the CPU | whole fields on each card |
| A6 | parents shared across a digit | `gpu.rs` | shared equals unshared | timing on two cards |
| A7 | the lint and CI steps for the new kernels | `gpu-parity.yml`, `wgsl-lint.py` | the lint step itself | none |
| A8 | the bench examples | `examples/midout_bench.rs` 314, `midout_fields.rs` 88, `support/args.rs` 146 | builds | none |
| A9 | route and wire (library side of the mode) | `route.rs` 180, `wire.rs` 490 | unit tests | none |
| A10 | the client mode | `client/src/midout_route.rs` 948, its tests 1,217, `main.rs`, `client_api_async.rs` | end to end against the development server, CPU reference on small bases | real base-64 fields through the real client on each card |
| A11 | the development server and its audit (tests only) | `scripts/midout_coordinator.py` 591, `midout_audit.py` 225 | used by A10's tests | none |
| A12 | the server: tables, claim and submit endpoints | per `G2/PROPOSAL-B.md` §5 | per its §6 | a real field through a staging server |

- A3–A6 share one file. The first plan built them by subtraction from the final file (each intermediate state
  is new code that has never run and needs its own test round): about two engineer-days. The alternative is one
  pull request of about 4,400 lines of device code with the design document as its guide. That is the first
  open question below.
- **A4 is the one that needs your card.** Nothing added after 2026-11-25 has run at 64 lanes; the list of what a
  test run there must cover comes out of today's audit (`AUD2/AUDIT.md`).
- Kept on the archive branch and out of the series: the audit harness beyond the fault test (sweeps, the
  memory-hog test), the tests against the staged prototype, the offline 64-lane tooling.

## Series B: base 65 (after base 64 is running)

| # | one discrete change | files | note |
|---|---|---|---|
| B1 | the wide device path, one slice, with its own check kernel | part of `gpu_wide.rs` (5,668 with 1,150 of tests) | deserves its own independent audit, as the narrow path had |
| B2 | wide fields: accounts, sampled check, shared parents, compact tops list | `gpu_wide.rs`, `route.rs` | base 65 on the RTX 3060: 6.0 fs per admissible n (CUDA), 5.8 (Vulkan); on your card not measured since 2026-11-25 |
| B3 | the wide bench | `examples/midout_wide_bench.rs` 300 | |

## What each pull request must not contain

No reference to this notes directory or to how the work was produced; no claim of a time on a device it was
not measured on; a changelog line of one short sentence only where a user sees a change; nothing that changes
`detailed` or `niceonly`.

## Questions left for you (the others are answered in `DECIDED.md`)

1. **The device path for base 64 (A3–A6): four stacked pull requests built by subtraction, or one large one
   with the design document as guide?** Recommendation: four, as the first plan said; they cost me two days
   and give you pieces of 300–2,600 lines. *If you do not answer: four.*
2. **Base 65 (series B): in the first release with base 64, or after base 64 has started?** Recommendation:
   after. Base 64 runs first on every card and is 73 % of the odds; base 65 needs about 150 days of your card
   and nothing waits on it for two months. *If you do not answer: after.*
