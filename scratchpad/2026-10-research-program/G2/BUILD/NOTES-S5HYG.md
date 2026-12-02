# Notes S5-hyg: wording and changelog on `dev/mo-server` (2026-12-02)

Times UTC (`date -u`). Start 14:23, hand-back about 14:42.

## Result

- New head of fork `dev/mo-server`: **`8fa1b88d`**, one commit on `02b1916a`, fast-forwarded at 14:40:23 (`02b1916a..8fa1b88d`, not forced).
- Also on the fork: `dev/mo-hyg` = `092a08ff` (first cut, which failed `cargo fmt --check`: the shorter constant name let rustfmt fold an `assert_eq!` onto one line; never on `dev/mo-server`) and `dev/mo-hyg-b` = `8fa1b88d` (the amended commit, the one I tested). I did not force-push, so `dev/mo-hyg` still holds the failed cut and can be deleted.
- Commit `8fa1b88d`: 8 files, +30/−40. No behaviour, test logic, schema or file location changed. Test identifiers were renamed, because the brief lists test names.

## CHANGELOG: 13 lines replaced by 6

```
- Add the client mode `nice_client midout`, which searches base 64 in middle-out fields on a GPU (#NNN).
- Add `GET /claim/midout` and `POST /submit/midout` to the API, and the database tables behind them (#NNN).
- Make the scheduled jobs leave middle-out bases out of the per-base pass and count their progress and credit from those tables (#NNN).
- Add `scripts/insert_midout_fields.rs`, which adds a base's middle-out fields and chunks (#NNN).
- Show middle-out progress and credit on the site (#NNN).
- Search base 65 in the `midout` mode (#NNN).
```

They follow the order of branches 11, 13, 14, 15, 16 and 18. Branch 12 gets none: its tables are named in the API line.

## Reworded places (before → after)

- `common/src/midout/wire.rs` (tests):
  - "The proposal's claim example, verbatim." `PROPOSAL_CLAIM` → "A claim of a base-64 field, as the API answers it." `EXAMPLE_CLAIM`
  - "The proposal's submission example, verbatim." `PROPOSAL_SUBMIT` → "A submission of that field, as the client sends it." `EXAMPLE_SUBMIT`
  - `the_proposal_examples_read` → `example_claim_and_submission_read`
  - All 5 uses of the two constants were renamed. One `assert_eq!` was refolded by rustfmt.
- `common/src/midout/validate.rs:444–446`: "The proposal's submission example, verbatim, reads." `the_proposal_example_parses` → "A submission of a base-64 field, as the client sends it, parses." `example_submission_parses`
- `common/src/midout/gpu.rs:697–698`: "(this barrier guarded a pass over the slices that the shuffle transpose made unnecessary; kept so that the generated code stays byte-identical to the audited kernel's)" → "(no pass over the slices needs this barrier; it is kept because removing it changes the generated code, on which the device tests and timings were run)"
- `common/src/midout/gpu_wide.rs:77`: "(`pf_w`: the earlier form)" → "(`pf_w`: digit by digit, for A/B timing)"
- `common/src/midout/gpu_wide.rs:3275`: "(`pf_w`, the earlier form, kept for A/B timing)" → "(`pf_w`, kept for A/B timing)"
- `common/examples/midout_wide_bench.rs`:
  - `--pf-digits` help: "(pf_w, the earlier form)" → "(pf_w)"
  - line 212 comment: "(the earlier form)" → "(pf_w)"
- `scripts/midout_coordinator.py` docstring, which is also its `--help` text:
  - line 4: "it serves the two endpoints the server proposal for the middle-out mode gives the API (… names them)" → "it serves the API's two middle-out endpoints (… names them)"
  - line 23: "these checks in order (the proposal's eight; the first failing one answers)" → "these eight checks in order (the first failing one answers)"
- `scripts/midout_audit.py` ("the earlier wire" / "an older record" → the fact, a record without `status`):
  - docstring lines 11 and 14
  - `numbers()` docstring
  - notes at :67 ("an older record without its field's value" → "a record without its field's value")
  - notes at :184 ("accepted records of the earlier wire (POST /submit, no status)" → "accepted records without a status (POST /submit)")
  - No test asserts these strings (checked with `git grep`).

## Left alone, on purpose

- `msd_prefix_filter.rs` / `residue_filter.rs` ("2026-08 theory review", "§2"), `overlap_join.rs:8` ("prototype") and `client/src/main.rs:626` ("review runs"): all of these were already on `origin/main`, so they are not part of this work.
- The test module `gpu::audit`, its "CUDA audits" and `AUDIT_*`: these name a test kind, and renaming them would move a file.
- The coordinate name "older `(4, 9, 6)`" / `OLDER`: an identifier.
- The tests that read "a staged reference from an independent implementation" (`cpu.rs:1611`, `gpu_wide.rs:6247`): this describes their test data, not how the work was produced.
- The audit script's handling of records without `status`: the review wants it removed, but removing it changes behaviour (brief item 3). Only its wording changed.
- `client/src/main.rs:238` "Once the server stores middle-out work, this type and `SearchMode` can become one": stale (the server now stores it) but not a process reference. Not changed.

## Tests on eventeo (`8fa1b88d`, worktree `.worktrees/prs`, target `~/research/t/prs`, LTO off)

Logs are in `~/research/prs/runs/hyg` and `runs/hygdb`. The first attempt is kept as `runs/hyg-a-fmtfail`.

- 14:27:33 `just lint`: rc 0 (21 s).
- 14:32:46 `cargo test --release -p nice_common --features gpu --lib`: 314 passed, 0 failed, 77 ignored. This equals branch 18/19's count of 314.
- `db.sh` against `e2e-pg` (127.0.0.1:55432; started 14:25:47, stopped 14:40), databases `prs_hygdb` and `prs_hygdb_mig`:
  - Built `prs_hygdb` from the head's `schema/schema.sql`: 0 errors.
  - Base schema plus the migration: rc 0.
  - `pg_dump -s` diff of the two databases: 0 lines.
  - 14:38:57 `cargo test --release --workspace` with `NICE_TEST_DATABASE_URL`: 365 passed, 0 failed, 52 ignored, in 12 binaries, with 0 "skipping" lines. Both renamed tests ran ok.
  - 14:39:33 `-p nice_common --features database --test '*'`: 5 passed.
- Both databases were dropped and `e2e-pg` was stopped. `keep-up.hyg` was removed. eventeo is still on (`keep-up.director` remains).

## CI (dispatched on `dev/mo-server` at 14:40, not awaited)

- GPU Device Parity **46905334680**.
- Rust Cross-Platform **46905340886**.
- The Rust run on `02b1916a` dispatched at 08:52 (46845345828) was still listed as queued.

No pull request was opened.
