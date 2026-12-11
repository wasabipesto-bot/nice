# nice research program: operating notes

Design: `PROPOSAL.md` (approved 2026-10-28). State of record is this directory; the
director session can be replaced from it at any time.

## Files

- `LEDGER.md` leads, status, kill criteria, closed list
- `JOURNAL.md` dated entries, newest first
- `EXPERIMENTS.md` numbers, commands, data paths
- `REPORTS/YYYY-MM-DD.md` the daily report, also sent as the session reply
- `vast.py` budget-guarded Vast rentals; `vast-ledger.csv` its ledger
- `sync.sh` snapshot this directory into the `research-program` branch on the fork
- `ROUTINE.md` the scheduled task's prompt and id

## Daily cycle (the routine fires 00:41 America/Indiana/Indianapolis)

1. `python3 vast.py reconcile`; `gh pr list --repo wasabipesto/nice`; read the user's
   replies since the last report.
2. Read the journal head (the current plan) and the Tracks table at the top of the ledger.
   Since the director change on 2026-11-09 the day is organised by tracks (T1 the join's
   macro shape, T2 integrity, T3 theory, T4 delivery), not by three kernel leads; every lead is
   priced as $/base at the frontier (the PR bar is in "Working without the user" below). The
   operation model is `../2026-11-fresh-eyes/NOTES.md`.
3. Execute: few, fully briefed subagents on Opus (implementation, review) or Sonnet (surveys),
   a reviewer agent on every PR branch, no nested agents. Vast only via `vast.py create`. CPU work on ivory under
   `nice -n 19`; `df -h /` first (ivory has filled before; `/tmp` is a 3.8 GB tmpfs).
   Code in worktrees under `.worktrees/`; beware shared target-dir collisions between
   same-version worktrees (`cargo clean -p nice_common -p nice_client` before compared
   builds).
4. Record: journal, ledger, experiments; `./sync.sh "<summary>"`.
5. Report, then end the turn. Long waits: a one-shot reminder into this session.

## What the program is for (the user, 2026-11-16)

"My main goal with a long-running persistent research agent is to delve deep into novel
high-impact ideas." Optimisations are useful but secondary. Rote calculations (cost and odds
tables, bookkeeping) go to a cheap subagent or a script and get one line in the report. Spend
the director's own attention and the strongest agents on a few deep lines that could change the
search by an order of magnitude or change what is reachable; prototypes and honest negative
results count. Structural changes still need a proposal and the user's yes.

A PR the user marks as a draft is parked by them: not ready to merge, kept for reference. Do
not list it for merging. Gains shown on one base and one card are suspect to them (#255).

## PRs

Open immediately once the 5 % protocol and exactness pass and the independent review is in.
**No cap on open PRs** (the user removed the cap of 5 on 2026-11-14). **Every report names the top
3 open, mergeable PRs by urgency or expected value**, one line each on why, plus any merge-order
hazard among them. Branches under the gain bar stay unopened whatever the count. After another PR
merges, bring a branch up to date with a merge commit and a plain push: the harness refuses
force-pushes, lease or not (2026-11-12). Bodies:
what, why, soundness, measurements, exactness, short "Not in this PR"; no mention of the
program, the scratchpad or fork-only write-ups; no reference re-pinning (ops does it).

## Device tests on CI's Mesa without a box (2026-11-17)

`podman run --rm --cgroups=disabled -v <dir>:<dir> -e VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/lvp_icd.json localhost/lvp26:latest <test binary> …`
runs a host-built test binary on lavapipe from Mesa 26.0.8 (Ubuntu 26.04), the driver CI uses.
Slow (CPU), but it is the check that would have caught #263's first-run failure. Rebuild the
image with `apt-get install mesa-vulkan-drivers vulkan-tools` in `ubuntu:26.04` if it is gone.

## Rails (PROPOSAL §6)

Never without asking: live fleet (config, crontab, `~/fleet-run`), server, schema,
data corrections, deploys, merges, upstream `main`, destructive git, spend above the
cap, rentals below the credit floor, the user's machines.

## Machines the program may use (the user, 2026-11-26)

"You now have primary lease on mayalaran and eventeo." Details and gotchas: memory entries
`reference_eventeo_host.md`, `reference_user_test_machines.md`; on eventeo itself `~/SYSTEM_STATE.md` (keep it
current: a section edit and a dated changelog line after any change of state).

| machine | what | access | rules |
|---|---|---|---|
| **eventeo** | FX-6300 (6 old cores, no AVX2), 16 GB, **RTX 3060 12 GB (nvidia-smi index 1) + GTX 1060 3 GB (index 0)**, CUDA 12.4 on driver 550; Vulkan (wgpu) on the NVIDIA cards only after `. ~/research/scripts/env_vulkan.sh` (without it wgpu lands on llvmpipe); wgpu adapters `DiscreteGpu(0)` = GTX 1060, `DiscreteGpu(1)` = RTX 3060 | `ssh claude@eventeo` (our own user, no sudo); **off by default**: `~/.local/bin/wake-eventeo` on ivory (about 45 s), `systemctl poweroff` when done | primary lease: boot and shut down whenever needed; everything under `/home/claude` (research root `~/research`: `scripts/env.sh`, `build_mo.sh`, `run_mo.sh`; binaries by tag in `bin/`, runs in `runs/`); always `CUDA_DEVICE_ORDER=PCI_BUS_ID` and pick the card with `CUDA_VISIBLE_DEVICES`; wall power from the smart plug in Prometheus (`hassio_sensor_power_w{entity="sensor.0x282c02bfffec51b1_power"}`); **power it off after every job unless the owner is logged in**; after an AC power cut WoL does not work (tell the user) |
| **mayalaran** | Apple M4, 10 cores, 16 GB, macOS 27.2, Metal through wgpu; Rust 1.100.0 present | `ssh justin@mayalaran` (the owner's account) | primary lease since it no longer runs a client: use whenever needed; **write only inside `~/claude`** (created 2026-11-26 with a README; `scripts/env.sh` redirects cargo's registry there); no services, launch agents or cron |
| **demoux** | RX 9070 XT (RADV), the production client's machine | `ssh justin@demoux` | **unchanged: ask for a window each time**; used only for what was asked; once the cleanup is done the lease is over |
| ivory | this machine: 4 cores, the state of record | local | builds at `nice -n 19 -j 2`; prefer eventeo or mayalaran for builds and device tests now |
| Vast | rented cards | `vast.py create` only; **cap $10 a month since 2026-11-26** (was $30) | for what the owned machines cannot do: a card with more than 12 GB, a fast card for absolute numbers, several boxes at once |

Never contact the production API from any of them in tests: every script sources an `env.sh` that sets
`NICE_API_BASE` to a closed local port, and passes `--api-base` explicitly as well.

## Where the search runs (2026-11-11, EXPERIMENTS T2.1)

demoux (the user's RX 9070 XT, wgpu on Vulkan, built from main) does ≈ 81 % of the nice-only
fields, the NVIDIA fleet ≈ 13 % (on the last release), the M4 ≈ 6 %. Price a lead by what it does
on that mix: a CUDA-only gain reaches 13 % of the search. Gains measured on NVIDIA do not carry
over reliably (the 11-09 batch: ×1.37 on CUDA, ×1.17 on demoux). After every deploy, measure the
realized gain on demoux from telemetry (`../2026-11-fresh-eyes/demoux_history.py`). The wgpu
path cannot be measured on Vast; it needs a demoux window (ask) or the after-the-fact telemetry.
Measured there on 2026-11-11 (EXPERIMENTS N13.1): #250 ×1.04, #251 ×1.13, #254 ×1.09 at b64;
workspace recipe and rules in `N13/BRIEF.md`. **That card's clock follows its load** (N13.2): a run
with work removed (ablation modes, light kernels) drops to half clock and a third of the power, so
compare only runs whose `.gpu` samples show ≈ 3.15 GHz and ≈ 300 W, and measure a part's cost by
adding work at full load, not by removing it. Its corrected profile is NVIDIA's with a dearer
check and prefilter (the "base is a third of a field" claim of 11-11 was an artefact). The harness for
that card is fork `exp/n16-join-base` with `N16/WINDOW-PLAN.md` (doubling modes, clock check).

## The middle-out pull request (2026-12-09)

- **Draft #286** on `wasabipesto/nice`, head `wasabipesto-bot:prs3/midout-20-audit-extras`, opened on the user's
  word ("One PR sounds fine, go ahead with that … Open as a draft please"). The hold of 2026-11-19 is lifted
  for this one pull request only: open nothing else from the middle-out work. It stays a draft until the user
  changes that. On its branch: only what the user asks for in review, fixes for red CI (reported), and merge-ups
  by merge commit when `main` moves; never force-push. Worktree: `~/projects/nice/.worktrees/midout-pr286`.

## The public repository on the niceness conjectures

By the user's order of 2026-12-11 (`DECIDED.md`): https://github.com/wasabipesto-bot/niceness-conjectures, a
public repository "with your relevant notes, lean formalizations, tests and experiment reports around the
niceness conjectures", with "a readme with high-level status for each conjecture and any other relevant side
work", not addressed to Dan ("frame this as work on a set of open problems you've made progress on with
high-level notes for anyone working on them"), kept current ("Update this repo as you work on the conjectures,
and include the current lean work when complete as well as any other future progress on this front"), with
"summaries of non-trivial work you've done which didn't pan out".

- **It is generated.** `python3 PUBLIC/publish.py` builds the tree into the working copy
  `~/projects/niceness-conjectures` from: the directories listed in its `COPY` table (`DAN12/C*`, `CUBE`,
  `LEAN7`, `LEANC`, and selected files of `BX`, `CX`, `N5`, `REP`, `L7`, `L8`, `ADVISOR`); `DAN12/FOR-DAN.md`
  (published as `FINDINGS.md` under the header `PUBLIC/FINDINGS-HEAD.md`); the entries of `EXPERIMENTS.md` whose
  identifiers are listed or start with a listed prefix; and the hand-written `PUBLIC/README.md` (status table,
  side results, open leads, layout, vocabulary) and `PUBLIC/DEAD-ENDS.md`. `--push "message"` commits and pushes.
  Never edit the working copy.
- **What it changes on the way:** the prefix `DAN12/` is dropped; account names in ssh strings and home paths are
  removed; "the user" becomes "the project owner"; the names of the Anthropic models that ran sub-agents are
  dropped; mentions of the Claude doc are dropped. Lean sources are copied byte for byte. The build stops, and
  nothing is written, if a forbidden pattern (a name, a key, a model name, Manifold) survives.
- **When to run it:** at the end of any cycle in which a published source changed, after `./sync.sh`. When a
  result changes a conjecture's row, edit `DAN12/FOR-DAN.md` (in neutral voice: no "you") **and**
  `PUBLIC/README.md`; when an attempt is closed as a negative, add it to `PUBLIC/DEAD-ENDS.md`; a new directory
  goes into `COPY`. When a Lean package is done it is published by the same run (`LEANC/` is in `COPY`).
- **Not in it:** the Manifold folder, the note on the middle-out join (`DAN12/FOR-DAN-JOIN.md`), the decision and
  journal files, anything of the search's code. Nobody is told about the repository from the program.

## The Lean formalisation program (the user, 2026-12-11)

**Complete since 2026-12-11 20:50 UTC** (all three packages done and audited; `LEANC/README.md` has the table and the log; EXPERIMENTS LEANC.A, LEANC.C, LEANC.X). The two-hourly task is disabled, eventeo is off. What follows describes how it ran, for the next formalisation.


- `LEANC/README.md` is its state of record (three packages; definition of done; milestones; log). It runs
  continually: each hand-back starts the next runner; the scheduled task "Continuous work check: Lean
  formalisation (LEANC)" (`trig_01NHBmLwh2RQn4hMS6euJe27`, every two hours) restarts what has stopped.
  eventeo stays on while `~/research/keep-up.leanc` exists. Subagents: Opus by default, **Fable allowed for this
  program** where it helps; no nesting. Opportunities the runners see go to `LEANC/IDEAS.md`.
- **Outside models: $20 a month from 2026-12-11** (the user); about $2 a consultation as before.
- **Manifold** (the user, 2026-12-11): the nice-numbers markets are read through the public API, read-only;
  data and digests in `../2026-12-manifold/` (not synced). Re-read with each weekly sweep. Nothing is posted or bet.

## Standing re-checks

- **C1, the base-32 count on the M4** (launched 2026-12-10 06:17 UTC, expected to finish about 2026-12-15
  05:00 UTC): each day one look at `~/claude/runs/pairs32-1210/logs/progress.txt` on mayalaran (pieces done, any
  rc ≠ 0, six counters alive); when it says `all done`, run `bash DAN12/C1/src/collect32.sh` on ivory and apply
  the verdict rules of `DAN12/C1/SKETCH.md`. If the launcher died, rerunning `src/run_m4_32.sh` there resumes.
- **google/anneal** (the user, 2026-12-09): re-read on 2027-01-09, then monthly; criteria and log in
  `TOOLS/ANNEAL.md`; tell the user when they are met. No pilot before the user's yes.

## Working without the user (2026-11-10)

The user checks in when they can and may miss several days. Decide inside the rails without
asking; keep questions rare and never blocking; reports short enough to skim after a gap.
Standing order: keep looking at high-level strategies; if none pan out, continue with
optimisations. A server rearchitecture is not wanted (N1 parked).
**PR bar (the user, 2026-11-10, correcting my reading of the ×1.5 question, which only gauged
urgency):** one discrete change per PR, never several combined into one (separate stacked PRs
are fine); ≥ ×1.05 for a simple change up to ≥ ×1.10 for a very large one, measured by
PROPOSAL §5, or a defect fix. Write-ups and
outreach belong to other agents: note such items in the report only.

## Channels

- Daily report: this session's reply.
- Urgent / blocking only: `curl -s -H "Title: nice research" -d "<what and what is needed>" https://ntfy.sh/wasabipesto-claude`
  (public topic, no secrets). Never routine progress.
- Questions: numbered in the report; the user answers in the session.

## Rotation

When context passes ~60 % or after 4 weeks: write a handover entry in the journal, start a
new session, create a new scheduled task from it (`update_trigger` cannot repoint a task at
another session) and disable the old one. Record both ids in `ROUTINE.md`. Done once, on
2026-11-09, at the user's request.

## Outside models as advisors (the user, 2026-11-30)

The user's words are in `DECIDED.md` (2026-11-30): an OpenRouter key may be used by this program "to query other
dissimilar frontier models … which may be able to come up with new research threads"; "Any time you go to use it
check the latest relevant benchmarks for the best non-anthropic model to consult as an advisor"; "Think of them as
an external research partner for when you need a fresh set of eyes."

How I use it:
- **Key:** `~/.config/nice-research/openrouter.env` (mode 600, outside every repository; never printed, never
  written into this directory, which is synced). Limit $50, $9.41 left on 2026-11-30: check
  `https://openrouter.ai/api/v1/key` before each use and report the spend in the daily report.
- **Before every consultation:** look up the current benchmarks (mathematics and reasoning first: research-level
  mathematics sets, then general reasoning leaderboards) and OpenRouter's model list, and pick the best
  non-Anthropic model available; write down which and why. Do not reuse last time's choice without looking.
- **When:** a deep line is stuck or closed and needs fresh eyes; a result of mine needs an adversarial read; a
  literature question outside my reach. Not for routine engineering, and not as a substitute for measuring.
- **What goes out:** the mathematics and the algorithmic state, self-contained. Nothing that identifies the
  user, their machines, accounts, or anything not already public; no code that is under the pull-request hold.
- **What comes back is a lead, not a result.** Every idea is checked against the ledger (most first ideas are
  ones already closed) and gets a kill criterion before any work; claims are verified before they are repeated.
- **Log:** `ADVISOR/YYYY-MM-DD-<topic>.md`: model and why, the prompt, the answer, the cost, and my reading.
- **A lab whose models returned nothing twice (2026-11-30, 2026-12-03):** Google's Gemini 4 models at effort high spent the whole token allowance on reasoning and returned no text ($1.42 and $0.86). Do not send them a long refereeing job at effort high; one attempt at most, effort medium, or choose another model.
- **Budget (mine, confirmed by the user on 2026-11-30: "Your budget is appropriate"):** at most about $2 per
  consultation and $10 a month.
- **A consultation is a conversation** (the user, 2026-11-30: "feel free to respond to the advisor model"): answer
  it with what was checked, the facts it lacked and sharper questions; continue while the turns stay useful.

