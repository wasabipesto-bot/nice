# Brief S3a: end to end without a card: small bases through the real path, refusals, restarts, the old paths, the site (2026-12-02)

You are an engineer on the `midout` mode of the nice-number search, third stage, the part that needs no graphics
card. Work alone: do NOT spawn subagents. Read first, in `~/projects/nice/scratchpad/2026-10-research-program/`:
`G2/BUILD-B.md` (plan; **definition of done, item 3 and item 4 are yours**), `G2/PROPOSAL-B.md` (the
specification, built as written), `G2/BUILD/NOTES-S1.md` and **`G2/BUILD/NOTES-S2.md`** (what exists, how to start
the database, the API and the jobs locally; §9 "For stage 3"), `G2/MODE-NOTES.md` (the client mode). Code:
worktree `~/projects/nice/.worktrees/mo-server`, branch `dev/mo-server` (fork only), head `ad3dbac6`. Database:
podman container `midout-dev-pg` on `127.0.0.1:55432` (databases `nice_full`: base 64 unsearched; `nice_small`:
bases 10, 12, 13 unsearched; `nice`: scratch for tests). Another engineer works in parallel on the cards
(eventeo and the M4) from the same head and commits fixes to another branch (`dev/mo-e2e`): you own
`dev/mo-server`.

## What to do

1. **Small bases through the client's own path.** Today the client refuses every base but 64 and 65, so base 10
   cannot run end to end. Add the smallest seam that lets the client's real claim → search → submit code run a
   field with the exact CPU reference join when no device path searches the field's coordinate, and drive it
   from an integration test of the client crate (skipped unless an environment variable names the local API).
   No new user-facing flag or mode. Then, against a running local API binary and `nice_small`: search **every
   field of bases 10, 12 and 13**, run the jobs, and assert: every field at level 1 or more; **base 10's
   submissions contain the nice number 69 and it appears wherever the proposal says a found number is
   recorded**; base 12 finds nothing; every field's counts equal a brute-force enumeration written in the test
   (plain integers, nothing shared with the join); the base rows and chunk statistics after the jobs equal what
   the proposal's §4 defines.
2. **Every refusal of §3's submit table, over real HTTP** against the running binary (a script or test that
   sends crafted requests to 127.0.0.1 and checks status and body), plus: the same submission twice; a second,
   different submission for a searched field (recorded as a check: §7 item 3 default (a)); a submission for an
   aged claim that was re-issued to someone else; a midout claim id sent to the old `/submit`.
3. **Interruptions:** the API killed (by recorded PID) and restarted while the client loop of item 1 runs with
   `--repeat` semantics: the client's retry ladder behaves as the other modes' does and no field is lost or
   recorded twice as canon; a claim left to age is handed out again and both outcomes of the race (the first
   client submits late; it never submits) leave the tables consistent.
4. **The old paths are untouched (definition of done, item 4).** Build the API from `origin/main` (`4c4432fa`)
   and from your head. Give both the same fresh local database with an ordinary small base inserted by the
   existing script; run the existing client in detailed and in nice-only mode on the CPU against each; show the
   same HTTP answers and the same database contents (ids and times aside), and that the jobs give the same
   `bases`, chunk and cache rows. Then with midout rows present in the same database: still the same.
5. **The site in a browser.** Start a PostgREST container on 127.0.0.1 against a local database that holds base
   64 partly searched (use `nice_full`'s copy or make one; simulated submissions are fine here) and ordinary
   data for an old base; serve `web/` locally; render it with the Playwright container
   (`mcr.microsoft.com/playwright:v1.62.0-noble`, the way
   `~/projects/nice/scratchpad/2026-11-midout-design/README.md` runs it; the image must be pulled again, 2.5 GB:
   check `df -h /` first) and save screenshots under `G2/BUILD/site/`: the completion chart with the midout
   base, the nice-only charts with midout credit, and the page with no midout rows at all (it must look as it
   does today). Report any console error.
6. Whatever defect any of this finds: fix it on `dev/mo-server` with a test that fails before the fix, and list
   it. Re-run the whole workspace suite and `just lint` at your final head, then dispatch both fork workflows
   (`gh workflow run "GPU Device Parity" -R wasabipesto-bot/nice --ref dev/mo-server` and
   `gh workflow run "Rust Cross-Platform Build, Test, and Release" -R wasabipesto-bot/nice --ref dev/mo-server`)
   and report their run ids (do not wait more than 30 minutes).

## Rules

- **Never contact the production API or database:** every address is 127.0.0.1; no production credentials. The
  client's default API address must never be used: pass the local one explicitly in every run.
- ivory: `nice -n 19`, one cargo build at a time, `-j 2`, `CARGO_TARGET_DIR=<worktree>/target`; `df -h /`
  before and during (stop and report below 8 GB free; you may delete `<worktree>/target/debug/incremental`).
  Containers: bound to 127.0.0.1, memory limit 1 GB each; name them `midout-dev-*`; say what you leave running.
- **Compile before every push;** never force-push, amend a pushed commit or delete a branch; open no pull
  request; push only to `fork`'s `dev/mo-server`; commit trailer naming the model you are.
- Code comments and commit messages: plain technical wording, no mention of plans, briefs, agents, reviews or
  this directory. Changelog: one short sentence per change.
- Kill only processes whose PID you recorded; never `pkill -f` or `pgrep -f`.

## Notes and hand-back

Write `G2/BUILD/NOTES-S3A.md`: head and commits; items 1–6 each with commands, outputs (trimmed) and verdict; the
seam you added and why it is the smallest; defects found and fixed; anything in the definition of done's items
3 and 4 that is still not shown. Hand back in under 300 words: head, what passed, what failed, defects, what is
running, what is left. Record times with `date -u`.
