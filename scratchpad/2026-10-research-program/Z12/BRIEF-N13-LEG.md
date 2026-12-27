# Brief N13 legs: the machine check of the candidate for bases with large prime-power components, one leg per agent

From the research coordinator. This brief is not public. Program directory P =
`~/projects/nice/scratchpad/2026-10-research-program` on the machine ivory. You work alone; no subagents. **Your leg
(A1, A2, B1, …) is in your prompt.** You append one section to `Z12/N13-LOG.md` (at most 40 lines; create the file
with a one-line title if it does not exist) and keep the first line of your section, its state, current from the
first quarter of an hour on; your own scripts and logs go to `Z12/n13/`. You edit nothing else in P. One leg: 45 to
75 minutes.

## What this is

A design exists and is binding: `Z12/N13-DESIGN.md` (250 lines; read it whole), with the coordinator's decisions
below. The generalised existence proof (the port, entries Z12.7 and Z12.8) gets its family of bases as a parameter
`BaseFamily`, and the four places where it used "b is a power of one prime" become the fields of a structure
`Sites`; the target theorems are proved from `Sites Φ`; `primePow_sites` re-derives the prime-power theorems (the
regression test after every leg); then the fields are proved for the families F3 (b = p·q) and F16 (two to nine large
prime-power components) from the paper lemmas of Z12.15 and the contributed Lean files of Z12.16 and Z12.17. The
working tree is on the build machine: `~/research/nice1-fam/` on eventeo (`tree/` with its local git repository,
`base/` a read-only snapshot of the port, `build/`, the driver `fam.sh`, `check.sh`, `stale.py`, `STALE.txt`,
`fam.log`, `order.txt`; design §5). The pilot is on the branch `pilot` (not merged; leg A1 starts from `main` and
may take the pilot's changes over). Your leg's rows: `Z12/n13/work-table.tsv` and the leg table of design §4.

## The coordinator's decisions on the design's §6 (binding)

1. Leg A1 recompiles `AuditR3` and `AuditR3Cor` with everything else downstream of `Joint`. If they do not compile
   against the port's sources, say so in the first sentence of the hand-back, record the error, and go on: they are
   leaves.
2. The transfer's rate becomes a parameter from leg B4 on; the family with q ≤ p³⁹ is leg D2 (stage R3).
3. The weaker `bridge` field that makes the reduction at b = 2ℓ non-empty is a leg of its own (A3), placed after
   leg E1. Legs A1 and A2 state `bridge` as the design's §1 does.
4. Leg B0 (a reading of `LowFourier` against Lemma N12.3) reports before leg B3b starts.
5. Place 4 is served by the contributed joint retention rule already in stage R2 (leg C3 as designed). The
   prime-power theorems must still follow under the changed rule (`primePow_sites` compiles): if they do not, the
   rule becomes a parameter.
6. `Lumen.Band.band_separate` is wired in leg C2 at once; Lemma N12.5 is not formalised; leg D1 falls away.
7. The reading leg B0 is in (`Z12/N13-B0-READING.md`; read it whole if your leg is B2, B3a, B3b, B4, D2, G1 or G2):
   the prime enters the transfer chain only through the moduli, the active count and the divisor bound; no use
   without a replacement on paper. Binding from it: legs B3b and B4 take the hypotheses of its section "What legs
   B3b and B4 should assume" (top modulus, fibre modulus, a saving S separate from the scale X, the count
   hypothesis; the predicate (T1) to (T3) on b); `mixCost`, `cost_square`, `rate_step` (B3b) and `exterior_bound`
   (B4) join the restated set; `inventory_low` may stay prime-power; the size hypothesis `8192 ≤ s` of the chain is
   replaced by the rate condition (T3) itself. `comp_active_count` is the per-component reduction to
   `pp_active_count` (which holds for every prime, 2 and 3 included, with constant 2).
8. A side leg (B3a and other stand-alone `Fam.*` lemmas, when the prompt says "side leg") works in a directory of
   its own, `~/research/nice1-fam/side/<leg>/`, compiles only its own files against the read-only snapshot `base/`
   (never the working tree), makes no commit and no patch, and leaves its finished Lean files there for the wiring
   leg to copy in; steps 2 to 5 above apply to it only as far as they do not touch `tree/`.

## Stop rules (written before the legs)

Hand back at once, with the tree restored to the last compiling commit and the reason in your first sentence, if:

- (i) a use of "b is a power of one prime" appears that is none of the four places, is not base-general, and is
  not served by a field of `BaseFamily` or `Sites`: write the declaration and the exact statement that is missing
  (this is the line's kill criterion (K1): the coordinator decides);
- (ii) a lemma of Z12.15, Z12.16 or Z12.17 that your leg formalises is false or cannot be proved as written: write
  the exact statement, what fails, and the smallest correct statement you can prove instead, if any (kill
  criterion (K2));
- (iii) seventy-five minutes into your leg the tree does not compile: restore the last commit, record what failed
  and why;
- (iv) a change would alter the pinned statement files (the definitions of a nice number, of the counts, of the
  conjecture), or the statements of the prime-power targets of Z12.7 and Z12.8 (they stay word for word), or a
  definition in a way that is neither a pure generalisation nor decision 5 above.

## What to do

1. Read `TOOLS/IVORY-RULES.md` (whole), the design, `Z12/N13-LOG.md` (what earlier legs did and what later legs must
   know), your rows of the tables, and for each new lemma its statement AND proof at its source (design §3, column
   "source": `Z12/N12-LARGE-COMPONENTS.md`; the contributed notes and Lean files under
   `~/projects/niceness-conjectures/contrib/lumen/joint-retention/` and `band-ratio/`, read only; the check reports
   `contrib-checks/pr198/`, `contrib-checks/pr200/`).
2. eventeo (`ssh claude@eventeo`; normally off: wake it from ivory with `~/.local/bin/wake-eventeo`, one call): create
   your hold file `~/research/keep-up.n13leg<K>`. Check first that `STALE.txt` is empty and the working tree is
   clean on `main`; if not, stop and say so.
3. Do your leg as the design says. Sources are read and edited on eventeo. You may keep working copies of the files
   you edit under `~/projects/nice/scratchpad/2026-12-nice1-port/work/` on ivory (not synced): fetch each fresh from
   eventeo before editing and compare sha256 after copying it back. Never under P.
   - No `sorry`, no new `axiom`, no `native_decide`, no `unsafe`, no `implemented_by`; no proof replaced by a weaker
     statement; no theorem that others use deleted. A raised `maxHeartbeats` only where the package already raises
     it, or with a line in your section saying where and why.
   - New lemmas from paper go into modules of their own (`Fam.*`), added to `order.txt`. The contributed Lean files
     are copied in unmodified under their own module names; an adapter is a new lemma of ours.
   - After your leg `primePow_sites` (from leg A2 on) and the prime-power targets still compile, word for word.
4. Compile with the driver only: `bash fam.sh <your modules>`, then `bash fam.sh --stale` again and again until
   `STALE.txt` is empty. EACH driver call is a tool call of its own, in the FOREGROUND, with an explicit timeout of
   600000 ms (the driver ends within ten minutes by itself). Never in the background, never in a loop, no sleep, no
   polling. A failing module downstream is a call site: fix it and go on. NEVER `lake update`, `lake exe cache get`,
   `lake build`.
5. Close: `git add -A && git commit -m "after leg <K>"` in the tree (local; no remote; nothing pushed). The
   cumulative patch (`diff -ruN` of the tree's sources against the snapshot `base/`) goes to
   `~/projects/nice/scratchpad/2026-12-nice1-port/fam-after-leg<K>.patch` on ivory; keep the earlier ones. Copy
   `fam.log` to `Z12/n13/fam.log`. Write your section of `Z12/N13-LOG.md`: declarations restated (by name, the new
   hypothesis in words), new lemmas (statement quoted, its source), deviations from the design and why, modules
   compiled / seconds / failures, the commit's short hash, the axioms of the leg's main statements, and what the
   next legs must know. Remove your hold file; run `bash -l ~/research/scripts/off_if_idle.sh`.

## Rules (binding)

- `TOOLS/IVORY-RULES.md`: ivory for reading and writing only; no lake, lean, cargo or npm on ivory; Python on ivory
  only under `timeout 20` and only if it ends in a few seconds; nothing under `/tmp` or `/dev/shm`, drafts included;
  every tool call under ten minutes with an explicit timeout; no sleep, no wait loop, no polling, no clock readings
  to pass time.
- On eventeo only inside `~/research/nice1-fam/` (and your hold file). READ-ONLY there: `~/research/nice1-fam/base/`,
  `~/research/nice1-port/`, `~/research/nice1-audit*/`, `~/research/nice1-port-audit*/`, `~/research/cmp/`, every
  `~/research/compile*/`. Another leg may be at work in the same tree only if the design's leg table says the two can
  run side by side AND the coordinator's prompt says so; otherwise you are alone in it.
- **Licence.** The outside package states no licence. Modified copies of its files exist ONLY on eventeo and on ivory
  under `~/projects/nice/scratchpad/2026-12-nice1-port/` (not synced). NEVER under P: in `Z12/N13-LOG.md` and
  `Z12/n13/` only declaration names, single statements quoted with their names, descriptions of changes, your own
  scripts and new lemmas of ours, and the driver's log.
- Nothing is pushed to any git remote from eventeo. Clock times only from `date -u` in the same call. No AI model
  name, login name or absolute home path in any file (write `~/research/...`). Never `pkill` or `pgrep -f`. An action
  the harness declines is not done by another route: say so (if it declines a write of your log section, return the
  section as text).
- What compiled is what is done: claim nothing beyond it. The candidate is not a theorem before the stage's target
  compiles and is audited.

## Hand back

One message, full sentences, under 220 words: whether the tree compiles with `STALE.txt` empty (first); what was
restated and which new lemmas were proved; modules compiled, seconds, failures; deviations from the design;
anything the next leg must know; the state of eventeo; your slips.
