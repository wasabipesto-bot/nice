# Brief S5-CI: the Metal job of the fork's device-parity workflow no longer finishes (2026-12-02)

You are an engineer. Work alone: do NOT spawn subagents. On the fork `wasabipesto-bot/nice` (git remote `fork`;
checkout `~/projects/nice` on this host, ivory; worktree `~/projects/nice/.worktrees/mo-server` on branch
`dev/mo-server`, head `dbddf87c`), the workflow "GPU Device Parity" has two jobs. The job on lavapipe passes.
**The job "cubecl (Metal) on macOS" was cancelled at its 30-minute limit in the last three runs** (46587384955
first attempt on `7f210a01`, then passed on a rerun; 46809335638 on `23a032d8`; 46820838515 on `dbddf87c`, "in
the MSL step"). The definition of done of this work needs both fork workflows green on the final head.

1. Find out why: `gh run view <id> -R wasabipesto-bot/nice --log` (and `--job`), step timings of the passing
   rerun against the cancelled ones, what `origin/main`'s merge (`4c4432fa`: #278 changed
   `.github/workflows/gpu-parity.yml`) added to that job, how long each step takes, whether the time is in
   compiling, in the MSL translation check, or in the device tests, and whether it varies with the runner.
2. Fix it in the smallest honest way: if the job simply needs more than 30 minutes now, say what grew and
   either cut repeated work (caching, building once, running a step once instead of twice) or raise the limit
   with a margin taken from measured times; do not drop a test to make the job pass. If a step hangs, find the
   hang.
3. Commit to `dev/mo-server` (compile-check anything that is code; plain technical commit message; trailer
   naming the model you are; never force-push; no pull request), dispatch
   `gh workflow run "GPU Device Parity" -R wasabipesto-bot/nice --ref dev/mo-server`, and follow the run to its
   end (it may take 40 minutes; if it fails again, iterate once more, then report).
4. Also report the state of the other workflow on the same head
   (`gh run list -R wasabipesto-bot/nice --branch dev/mo-server --limit 6`).

Another engineer may push fixes to a different branch (`dev/mo-e2e`); nobody else pushes to `dev/mo-server`
while you work. Do not touch `origin`. Write `G2/BUILD/NOTES-S5CI.md` (cause, evidence with step times, the
change, the run ids and results) and hand back in under 200 words. Record times with `date -u`.
