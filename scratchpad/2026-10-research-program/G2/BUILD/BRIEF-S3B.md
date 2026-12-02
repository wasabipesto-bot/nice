# Brief S3b: end to end on the cards: the real client against the real server, base 64 (2026-12-02)

You are an engineer on the `midout` mode of the nice-number search, third stage, the part on graphics cards.
Work alone: do NOT spawn subagents. Read first, on ivory, in
`~/projects/nice/scratchpad/2026-10-research-program/`: `G2/BUILD-B.md` (plan; **definition of done, item 3 (b),
(d)**), `G2/PROPOSAL-B.md` (the specification), `G2/BUILD/NOTES-S1.md` and `G2/BUILD/NOTES-S2.md` (how to build
the database, start the API and the jobs, insert a base), `G2/MODE-NOTES.md` (the client mode and how it was
run against the development coordinator), `AUD2/FIXES-NOTES.md` and `AUD2/NOTES-NOTES.md` (how device builds and
tests are run on eventeo: follow those scripts and paths). Code: fork branch `dev/mo-server`, head `ad3dbac6`
(remote `fork` = `wasabipesto-bot/nice`). Another engineer works in parallel on ivory and owns `dev/mo-server`:
**you commit fixes, if any, to a new branch `dev/mo-e2e` cut from that head** and report them.

## The stack, all on eventeo, all on 127.0.0.1

eventeo: `ssh -o BatchMode=yes claude@eventeo` (on; FX-6300, 15 GB; RTX 3060 = `nvidia-smi` index 1, GTX 1060 3 GB
= index 0; no sudo; write only under `/home/claude`, research root `~/research`). First: `nvidia-smi` (if it
fails: stop and report; do not repair), `touch ~/research/keep-up.e2e`. A Lean job of another agent may be
using some cores: leave `~/research/lean7` and `~/research/keep-up.lean7` alone. Every script sources
`~/research/scripts/env.sh`, which points the API address at a closed port; **for this job the client is given
the local API explicitly (127.0.0.1 and the port you choose): never the default address, never the production
API.**
- PostgreSQL in a rootless podman container on eventeo (`AUD2`/EVENTEO notes say what works there), bound to
  127.0.0.1, database built from the repository's schema; base 64 inserted with
  `scripts/insert_midout_fields.rs`.
- The API and the jobs built on eventeo from the head; the client built there with the CUDA runtime and with
  SPIR-V (Vulkan), as the device tests are.
- The M4 (`ssh -o BatchMode=yes justin@mayalaran`, the owner's own account: write ONLY under `~/claude`, no
  services, nothing installed): build the client there for Metal from a git bundle; it reaches the API through
  an ssh remote forward that you open from eventeo or ivory to the M4's loopback for the duration of the run
  and close afterwards (if no such tunnel can be made from where you are, say so and skip the M4 part: do not
  expose the API on any non-loopback address).

## What to run

1. **Real fields through the real path:** `nice_client midout` on the RTX 3060 through CUDA, at least 20
   consecutive fields under `--repeat`; every submission accepted as canon with `slices` equal to the field's
   slice count; the client's sampled CPU check on; counters and survivors recorded by the server equal the
   client's own log for each field.
2. **A second backend as the check of the first:** the same fields again through Vulkan on the RTX 3060 (reset
   nothing: let them arrive as second submissions, or re-issue by the means the proposal provides), and at
   least 5 of them through Metal on the M4 and 5 through CUDA on the GTX 1060: the server must record each as a
   check that agrees with its canon, counter for counter. Any disagreement is a finding of the first order:
   capture both submissions and stop that backend.
3. **A known field:** field 77777 of base 64 has known counts from earlier runs
   (`G2/WINDOW4-PLAN.md`, step 3: 48,216,914,309 / 1,384,731,444) if the coordinate is still the one those runs
   used; say whether it is, run it through the real path, and compare.
4. **Interruptions on a card:** kill the client (by recorded PID) in the middle of a field: the claim ages and
   the field is handed out again; restart the API in the middle of a field under `--repeat`: the client
   retries and submits; a 503 on claim; two clients on two cards at once never get the same field.
5. **The jobs during the run:** after the fields above, one incremental run and one `--full`: chunk statistics,
   the base row and (where the 10,000-submission margin allows) credit as the proposal defines; say what the
   margin hides at this scale.
6. **Numbers:** seconds per field per backend through the real path against the bench at the same head
   (`midout_bench`/`midout_fields`); bytes per submission row with the real client's telemetry against §4's
   1.7 kB; the claim's and the submit's response times as the client sees them.

## Rules

- Compile before every push; never force-push; push only `dev/mo-e2e` to `fork`; open no pull request; commit
  trailer naming the model you are; plain technical wording in code and commits.
- Kill only processes whose PID you recorded; never `pkill -f` or `pgrep -f`.
- Before you finish: copy every log and the database's relevant rows (as CSV) to `G2/BUILD/e2e-cards/` on
  ivory; stop the API; leave the PostgreSQL container on eventeo stopped but not removed (say its name); close
  any tunnel; remove what you put under `~/claude` on the M4 except the built client (say where it is);
  append one changelog line to eventeo's `~/SYSTEM_STATE.md`; `rm ~/research/keep-up.e2e`; do NOT power the
  machine off (other holds exist; `bash -l ~/research/scripts/off_if_idle.sh --dry-run` should say it stays up).

## Notes and hand-back

Write `G2/BUILD/NOTES-S3B.md` on ivory: for items 1–6 the commands, trimmed outputs, tables and verdicts; every
defect with its fix commit on `dev/mo-e2e` or its description; what could not be run and why. Hand back in under
300 words: fields run per backend, agreements and disagreements, the known field, interruptions, numbers,
defects, what is left running or stored. Record times with `date -u`.
