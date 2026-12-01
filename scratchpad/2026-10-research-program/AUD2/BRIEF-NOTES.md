# Brief: the review's small test notes and one comment (2026-12-01; one engineer, about 90 minutes)

You are an engineer on the middle-out join of the nice-number search. Work alone: do NOT spawn subagents. Read
first, in `~/projects/nice/scratchpad/2026-10-research-program/` on ivory: `AUD2/REVIEW.md` (notes N5 and S1),
`AUD2/FIXES-NOTES.md` (how the device tests were built and run on eventeo: follow the same scripts and paths),
`AUD2/BRIEF-FIXES.md` (the rules for machines and pushes; they all apply).

## The change (fork `wasabipesto-bot/nice` = git remote `fork`; base: branch `dev/mo-mode` at `90d58d81`)

New branch **`dev/mo-review-notes`** cut from `dev/mo-mode`, one commit per item, tests and comments only:

1. **The wrap tests assert the wrap** (REVIEW N5a). `counter_wrap_is_loud_for_survivors_only` and its wide twin
   print the −2³² deltas of the telemetry words; make them assert that at least one telemetry word really
   wrapped in the `j < 4` cases (so that "a wrap of telemetry is harmless" is tested, not assumed).
2. **A clean rerun after the fault** (REVIEW N5c) in the wide fault tests and in base 64's `field_only` test, as
   `check_input_defect_is_loud` and the transpose tests already do: after the fault is seen loud, the same
   device runs the same input clean and equals the CPU reference.
3. **`MIDOUT_RUNS = 2`** in tests where the second run repeats a deterministic run with the sampled check off
   (REVIEW N5b): drop the repeat there, or turn the sampled check on for the second run, whichever keeps more
   coverage; say which in the commit message.
4. **One sentence of record** in the doc comment of the transpose-count test: before the per-round bit count
   existed, a wrong transposed bit was caught only by the sampled rerun (one slice in the sample).
   Plain technical wording: no mention of audits, reviews, agents, briefs or dates.
5. **`common/src/midout/route.rs`, the comment on `const GROUP`:** it says the largest count is "within a factor
   3.5 of wrapping" at 256 slices and "128 keeps a factor 7". Measured: the largest per-unit counter (`flat`)
   reaches 507.7 million in a real base-64 group of 128, a factor 8.5 below 2³², and about 1.02 thousand
   million at 256, a factor 4.2. Correct the two numbers; change nothing else in the comment or the code.

No functional change to any kernel or driver. If an item turns out to need one, do not make it: describe it in
the hand-back.

## Rules

- **Compile before every push** (the last engineer pushed five commits that did not build). Never force-push,
  never amend a pushed commit, never delete a branch, never push to `dev/mo-mode` or to `origin`; open no
  pull request. Commit trailer exactly `Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>`.
- **eventeo is on now** (I woke it at 05:48 UTC; `nvidia-smi` shows both cards; driver 550.163.01).
  `ssh claude@eventeo`; no sudo; only `/home/claude`; research root `~/research`. First thing:
  `nvidia-smi` (if it fails, stop and report; do not try to repair), then `touch ~/research/keep-up.notes` and
  `rm -f ~/research/keep-up-director-1201` (my hold). Every script sources `~/research/scripts/env.sh` (it points
  the API address at a closed local port: never contact the production API). The RTX 3060 is `nvidia-smi` index
  1 (set `CUDA_DEVICE_ORDER=PCI_BUS_ID`); Vulkan through wgpu needs `. ~/research/scripts/env_vulkan.sh`.
  Kill only by recorded PID; never `pkill -f` or `pgrep -f`.
- **Run:** every test you touched, through CUDA and through Vulkan on the RTX 3060, plus the rest of the
  `midout-box-tests` set once through each backend to show nothing else moved; `just lint` (on eventeo, not on
  ivory); then both fork workflows on the final head:
  `gh workflow run "GPU Device Parity" -R wasabipesto-bot/nice --ref dev/mo-review-notes` and
  `gh workflow run "Rust Cross-Platform Build, Test, and Release" -R wasabipesto-bot/nice --ref dev/mo-review-notes`.
  Do not wait more than 40 minutes for CI: report the run ids if it is still going.
- **Before the box goes off:** copy every log to `AUD2/runs-notes/` on ivory; append one changelog line to
  eventeo's `~/SYSTEM_STATE.md` for your session, and this line for mine: "2026-12-01: Research director
  (05:48 UTC): `nvidia-smi` shows both cards on kernel 6.12.118 with the DKMS module built 2026-11-25
  (`nvidia-current.ko.xz` passes `xz -t`; sha256 c84cbfd8c27e…f9c1d8); `research/scripts/off_if_idle.sh` replaced by
  the version that also stays up while dpkg, apt, unattended-upgrades or DKMS run." Then
  `rm ~/research/keep-up.notes` and `bash -l ~/research/scripts/off_if_idle.sh`.
- Write `AUD2/NOTES-NOTES.md` on ivory: the commits (hash, item), what each test now asserts, the test results
  per backend, lint, CI run ids and state, and anything that did not go as briefed.

## Hand back (under 250 words)

The branch head, the commit list, pass/fail per backend with counts, lint, CI state, whether eventeo is off and
its logs are on ivory, and anything you did not do.
