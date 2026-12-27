# Brief N13: design of a machine check of the candidate for bases with large prime-power components, with a pilot

From the research coordinator. This brief is not public. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program` on the machine ivory. You work alone; no subagents. **Your report:
`Z12/N13-DESIGN.md`; your files on ivory: `Z12/n13/`; on eventeo: `~/research/nice1-fam/`** (names fixed). You edit
nothing else. One leg: about an hour; a report of at most 250 lines; keep it current from the first quarter of an
hour on.

## Why

A nice number is proved to exist (Lean, audited twice) in every sufficiently large admissible prime-power base
(entries Z12.7, Z12.8 of `EXPERIMENTS.md`; the port of the outside proof: `Z12/N5-PORT-DESIGN.md`,
`Z12/N5-PORT-LOG.md`, legs 1 to 17, tree `~/research/nice1-port/` on eventeo at commit `4b7358e`, family
`primePowFamily`). For bases that are not prime powers the record has only a candidate ON PAPER:

- **Z12.15** (`Z12/N12-LARGE-COMPONENTS.md`; referees `Z12/N12-REFEREE-A.md`, `-B.md`, second readings
  `Z12/N12-CROSS-A.md`, `-B.md`): for b = p·q, p < q primes, q < p⁹, pq ≡ 1 mod 4, pq ≢ 1 mod 5, each of the four
  places where the proof uses "b is a power of one prime" is replaced by Lemmas N12.1 to N12.5; the rest is claimed
  base-general by a census of 25 steps (`Z12/N10-ASSEMBLY.md`, referee `Z12/N10-REFEREE.md`, whose §5 gives a recipe
  for a compile with the family replaced), with one known gap G1 (`PairedLayout.Scale.locate`).
- **Z12.17** (contributed; `~/projects/niceness-conjectures/contrib/lumen/band-ratio/`: NOTES.md, `Separate.lean`,
  `Band.lean`, `Slack.lean`; checks `contrib-checks/pr200/CHECK-A.md`, which writes out the list of declarations the
  rewiring changes, and `CHECK-B.md`): `band_separate` replaces the single comparison of N12.5 and extends the
  candidate to q ≤ p³⁹.
- **Z12.16** (contributed; `contrib/lumen/joint-retention/`: NOTES.md, `Retention.lean`, `Selection.lean`,
  `Pool.lean`, `Low.lean`; checks `contrib-checks/pr198/CHECK-A.md`, `CHECK-B.md`): a joint retention rule, a low
  start and a transfer from one whole component extend it to b ≥ 2^120000, b mod 4 ≠ 3, b mod 5 ≠ 1 with two to
  nine whole prime-power components each above b^(1/10), even bases included.

The contributed Lean files compile unmodified against our Lean 4.36.0 and Mathlib `fc4f59e5`
(`contrib-checks/compile-2026-12-27c/REPORT.md`). Nothing of the candidate is compiled as part of the proof. This
line turns the candidate into Lean, in stages that are each a result:

- **R1** the generalised proof compiled with the family abstracted to explicit hypotheses at the four places (the
  machine-checked census: it settles G1, and it is also the machine check of the reduction at b = 2ℓ, where one of
  the four hypotheses stays open: Z12.12, Z12.13);
- **R2** those hypotheses proved for b = p·q, q < p⁹ (Lemmas N12.1 to N12.5);
- **R3** q ≤ p³⁹ (the rewiring with `band_separate`);
- **R4** the family of Z12.16.

This leg DESIGNS that work and tests the design's central choice on real code. It does not do the port.

## Kill criterion (written before the leg)

The line is NOT started, and your hand-back says so in its first sentence, if one of these holds.

- (a) Reading the consumers of the family in the port (all of them; the port's log names them leg by leg, and the
  census of `Z12/N10-ASSEMBLY.md` lists the 25 steps), you find a use of "b is a power of one prime" that is none
  of the four places, is not base-general, and has no replacement in Z12.15 to Z12.17: name it. (One such finding
  ends R1 as designed; say whether a fifth hypothesis would repair it.)
- (b) The abstraction you choose cannot be threaded through without changing a definition on which more than
  about 1,500 declarations depend, unless the change is a pure generalisation under which the prime-power
  statements stay instances.
- (c) A full recompile of everything downstream of the first changed module cannot be done on eventeo in under
  three hours of wall time (use the port's per-module times).
- (d) The pilot of step 4 does not compile after two attempts for a reason that is not a typo.

## What to do

1. Read `TOOLS/IVORY-RULES.md` (whole); `Z12/N5-PORT-DESIGN.md` and `Z12/N5-PORT-LOG.md` (the legs 14 and 17, the
   family switch, in full; the others for how a leg was run, the driver `port.sh`, `STALE.txt`);
   `Z12/N12-LARGE-COMPONENTS.md` §§0 to 4 with its corrections; `Z12/N10-ASSEMBLY.md` (the 25 steps) and
   `Z12/N10-REFEREE.md` §5; the two NOTES.md and the four check reports named above (for the wirings: what each
   referee says is described in words only and must be carried through which declarations).
2. **The central choice.** How the family enters after the change. One option: a structure of explicit hypotheses
   (one field per place, stated in the package's own vocabulary), the main theorems proved from it, and
   `primePowFamily` shown to provide it (so that the theorems of Z12.7 and Z12.8 stay derivable: a regression
   test). Another: a second concrete family beside `primePowFamily`. State your choice in Lean (the structure or
   predicate, the restated target theorems), what happens to the thresholds and to the constant 11/25, and why, in
   at most twenty lines. State the target theorems of R1 to R4 exactly.
3. **The table of the work.** One row per declaration that changes (module, declaration, which place or wiring it
   belongs to, restated or re-proved, estimated lines), and one row per NEW lemma to be formalised from paper
   (N12.1 to N12.5; the retention wiring; the low start and the transfer of Z12.16; the rewiring of Z12.17) with
   its source section and estimated lines. Group the rows into LEGS of about 150 to 350 proof lines in import
   order, each with its recompile set and compile time; mark which legs belong to R1, R2, R3, R4, and which can
   run side by side. Give the number of legs and the wall time per stage. Where a contributed Lean file can be
   imported unmodified, say so; where its statement must be adapted (naturals against integers, the cast adapter
   of `contrib-checks/pr198/CHECK-A.md`), list the adapter.
4. **Set-up and pilot on eventeo** (`ssh claude@eventeo`; it is off: wake it from ivory with
   `~/.local/bin/wake-eventeo`, one call; hold file `~/research/keep-up.n13`). Make `~/research/nice1-fam/` from the
   port's tree (`~/research/nice1-port/` is READ-ONLY for you, as are `~/research/nice1-audit*/`,
   `~/research/nice1-port-audit*/`, `~/research/cmp/` and every `~/research/compile*/`): its sources under its own
   local git repository (no remote; never pushed), with its own `build/` (copy the port's compiled outputs if that
   is sound, and say how staleness is enforced: the port's `STALE.txt` discipline). Pilot: abstract ONE of the four
   places according to your choice (take the one with the fewest consumers), compile its module and as many direct
   dependants as it takes to confirm or refute the choice. At most eight compiles, each in a call of its own, under
   `flock ~/research/pr-lean.lock`, `nice -n 10`, `timeout` under ten minutes. NEVER `lake update`,
   `lake exe cache get` or a `lake build` of Mathlib.
5. **The driver for the legs**: reuse or adapt the port's `port.sh` inside `~/research/nice1-fam/` (bounded batches,
   one module at a time under the lock, a log per module, stop at the first failure, `STALE.txt` updated).
6. When done: copy to `Z12/n13/` on ivory ONLY your own scripts, tables and logs (see the licence rule); remove
   your hold file; run `bash -l ~/research/scripts/off_if_idle.sh`.

## Rules (binding)

- `TOOLS/IVORY-RULES.md`: ivory for reading and writing only; no lake, lean, cargo or npm on ivory; Python on ivory
  only under `timeout 20` and only if it ends in a few seconds; nothing under `/tmp` or `/dev/shm`, drafts included;
  every tool call under ten minutes with an explicit timeout; no sleep, no wait loop, no polling. Nothing is pushed
  to any git remote from eventeo. On eventeo only inside `~/research/nice1-fam/` (and your hold file).
- **Licence.** The outside package states no licence. Modified copies of its files exist ONLY on eventeo (now also
  under `~/research/nice1-fam/`). They are NOT copied into the program directory on ivory. A backup of your changes
  as one patch file against the port's sources goes to `~/projects/nice/scratchpad/2026-12-nice1-port/` on ivory
  (it exists; not synced; name it `fam-pilot.patch`), nowhere else. In your report: declaration names, single
  statements quoted with their names, and descriptions of changes; no source text beyond that.
- The read-only trees are never modified. Clock times only from `date -u` in the same call. No AI model name, login
  name or absolute home path in any file (write `~/research/...`). Never `pkill` or `pgrep -f`. An action the
  harness declines is not done by another route: say so (if it declines the write of your report, return the
  report as text).
- This is a design: do not claim that the candidate is proved or that any stage is done beyond what compiled.

## Hand back

One message, full sentences, under 350 words: the verdict against the kill criterion first; the central choice and
the pilot's result (what compiled, in how many seconds); the number of legs with lines and wall time per stage R1 to
R4; anything in the candidate or in the contributed results that the reading put in doubt; the state of eventeo;
your slips.
