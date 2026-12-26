# Brief N5: design of a Lean port of the outside existence proof to odd admissible prime powers, with a pilot on the first leaf

Written by the director, 2026-12-26 06:49 UTC. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the
machine ivory. You work alone; no subagents. **Your report: `Z12/N5-PORT-DESIGN.md`; your files on ivory: `Z12/n5/`;
on eventeo: `~/research/nice1-port/`** (names fixed). You edit nothing else. One leg: about forty-five minutes; a
report of at most 250 lines; keep it current from the first quarter of an hour on.

## Why

A nice number is known to exist only in large bases b = 2^k (the outside Lean proof, audited here: `EXPERIMENTS.md`
Z12.2, `Z12/AUDIT-LEAN.md`). For odd admissible prime powers we have ten written replacement lemmas
(`Z12/N2-ODD-PRIME-POWERS.md`, entry Z12.5) and, since today, the measured dependency closure
(`Z12/N3-CLOSURE.md`, files `Z12/n3/`): the argument with q⁶ ∣ b is outside the closure; 74 declarations consume
the family or the prime 2, all of kinds N2 has a replacement for; a port would restate about 216 statements and
touch about 74 proofs (about 2,100 proof lines). N2 §4.2 names the step that closes its list M1, M3, M4, M5 at
once: "the same generalisation done in Lean, where b = 2^s becomes b = p^a". This leg DESIGNS that port and tests
the design's central choice on the first leaf. It does not port the package.

## Target (you state it exactly, in Lean, in the package's own vocabulary)

The odd counterpart of the package's existence statements (`every_large_base` and `finite_bounds` with
11·M ≤ 25·observed; exact names and statements in `Z12/AUDIT-LEAN.md` and `Z12/N3-CLOSURE.md` §1): a constant c > 0
and a threshold B such that every admissible b = p^a, p an odd prime, b ≥ B, has at least c·M(b) nice numbers.
A first target that is acceptable if it is much cheaper: p ∉ {3, 5} (three bands, no √12), with p = 5 and p = 3 as
later legs. Say which you design for and what the later legs cost.

## Kill criterion (written before the leg)

The port is NOT started, and your hand-back says so in its first sentence, if one of these holds.

- (a) The hypothesis you choose in place of `b ∈ powTwoFamily` / `he : b = 2^s` (including what `s` means when b
  is not a power of two: M3 of N2 §4.2) cannot be threaded through the statements without changing a DEFINITION
  on which more than about 1,500 declarations of the closure depend, unless the change is a pure generalisation
  under which the old statements stay instances.
- (b) Reading the consuming proofs in the source (all of them: N3 counts 63 consumers in 1,873 lines), you find
  one whose use of the prime 2 is not replaced by N2's Lemmas 2.1 to 2.10 or by a restatement of a size, and you
  cannot write the replacement statement in five lines.
- (c) A full recompile pass of everything downstream of the first leaf cannot be done on eventeo in under three
  hours of wall time (use the audit's per-module times; its whole compile took 3,371 s).
- (d) The pilot of step 4 does not compile after two attempts for a reason that is not a typo.

## What to do

1. Read `TOOLS/IVORY-RULES.md` (whole); `Z12/N3-CLOSURE.md` (whole) with `Z12/n3/consumers.txt`;
   `Z12/N2-ODD-PRIME-POWERS.md` §0, §1.0, the STATEMENTS of §2 (Lemmas 2.1 to 2.10; not their proofs), §3 (Table D),
   §4; `Z12/AUDIT-LEAN.md`: where the compiled tree lives on eventeo (`~/research/nice1-audit/`), how single
   modules were compiled against it, and the per-module times in `Z12/audit-lean/eventeo-logs/`.
2. **The central choice.** (G) generalise in place with a prime parameter, so that 2^k stays an instance, or (O) a
   parallel odd version of the restated statements. State in Lean the replacement hypothesis; what `s` becomes
   (an exponent, ⌊log₂ b⌋, both); how the thresholds written through s translate (M3); what happens to the
   constant 11/25 (M5); how the regenerated layer (the 39 modules made by the package's `prepare.py`; Table D rows
   D1 to D6) is handled: its generated files are edited in the fork, the generator is not rerun. Reasons in at
   most fifteen lines.
3. **The table of the port.** One row per consumer (from `Z12/n3/`): module, declaration, what it consumes, its
   replacement (N2's lemma, or "size"), whether a new statement is needed, estimated lines. Group the rows into
   LEGS of about 150 to 350 proof lines, in import order, each with its recompile set (modules) and compile
   time from the audit's times. Give the number of legs, the total wall time on eventeo, and which legs can run
   side by side without touching the same module.
4. **Set-up and pilot on eventeo** (`ssh claude@eventeo`; normally off: wake it from ivory with
   `~/.local/bin/wake-eventeo`, one call; hold file `~/research/keep-up.n5`). Make `~/research/nice1-port/`: a
   COPY of the audit tree's Lean sources (the audit's directories `~/research/nice1-audit/` and
   `~/research/nice1-audit-cmp/` are READ-ONLY for you) with its own `build/`. Unchanged modules may be loaded
   from the audit's build through `LEAN_PATH` order only if you make sure that no module downstream of a changed
   one is ever loaded from the old build: keep a file `STALE.txt` (every module that imports a changed module,
   transitively) and say how the driver enforces it. Pilot: in the fork, generalise the first leaf (A1 to A4:
   `fractions`, `fraction_props`, `reduced_mem`, `clear_dyadic`, `rep_mem`; N2's Lemma 2.5) according to your
   choice of step 2, compile its module, then compile as many of its direct dependants as it takes to confirm
   or refute the choice on real code. At most eight compiles, each in a call of its own, under
   `flock ~/research/pr-lean.lock`, `nice -n 10`, `timeout` under ten minutes. NEVER `lake update`,
   `lake exe cache get` or a `lake build` of Mathlib.
5. **The driver for the legs:** `~/research/nice1-port/port.sh`: given a list of modules, compiles them one at a
   time in import order under the lock, writes exit code, wall time and warning count per module to a log,
   stops at the first failure, and updates `STALE.txt`. Each invocation must end within ten minutes (it takes a
   bounded batch and can be called again).
6. When done: copy to `Z12/n5/` on ivory ONLY your own scripts, tables and logs (see the licence rule); remove
   your hold file; run `bash -l ~/research/scripts/off_if_idle.sh`.

## Rules (binding)

- `TOOLS/IVORY-RULES.md`: ivory for reading and writing only; nothing under `/tmp` or `/dev/shm`, drafts
  included; every tool call under ten minutes with an explicit timeout; no sleep, no wait loop, no polling, no
  clock readings to pass time. Nothing is pushed to any git remote from eventeo.
- **Licence.** The outside package states no licence of its own, and GitHub reports none for the repository its
  regenerated layer comes from. So: modified copies of its files exist ONLY under `~/research/nice1-port/` on
  eventeo. They are NOT copied into the program directory on ivory (it is public). A backup of your changes as
  one patch file (`diff -ruN` of the changed files against the audit tree's sources) goes to
  `~/projects/nice/scratchpad/2026-12-nice1-port/` on ivory (not synced; create it), nowhere else. In your report:
  single statements quoted with their declaration names and descriptions of changes, no source text beyond that.
- The audit's trees are never modified. Clock times only from `date -u` in the same call. No AI model name,
  login name or absolute home path in any file (write `~/research/...`). Never `pkill` or `pgrep -f`. An action
  the harness declines is not done by another route: say so (if it declines the write of your report, return
  it as text).

## Hand back

One message, full sentences, under 350 words: the verdict against the kill criterion first; the central choice
and the pilot's result (what compiled, in how many seconds); the number of legs with lines and wall time; what
the first target covers; the state of eventeo; your slips.
