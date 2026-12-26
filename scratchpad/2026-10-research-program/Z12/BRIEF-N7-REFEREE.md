# Brief N7 referee: an independent check of "the consumers of the rows that fail at b = 2ℓ" (N7)

Written by the director, 2026-12-26. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the
machine ivory. You work alone; no subagents. You took no part in N6 or N7. Rules: `TOOLS/IVORY-RULES.md` binds (read
it first), and the section "Rules (all assignments)" of `W3/BRIEF.md` holds word for word (machine folder on the M4:
`~/claude/n7-ref/`, nice 19, one computing process at a time, the busy count before every start; nothing sent, posted
or pushed; no AI model name, login name or absolute home path in a file; clock times from `date -u` in the same
call). **Every Python run on ivory under `timeout 20`, and only if you expect it to finish in a few seconds; anything
larger on the M4.** No foreground sleep, no wait loops, no status polling. An action the harness declines is not done
by another route (this includes writing the same file with a different tool): say so in the hand-back. No Lean is
written or compiled; eventeo is off and stays off.

**Licence rule.** Nothing of the outside package's source text, and nothing of modified copies of it, is written
under P: in your report only declaration names, single quoted statements, and descriptions in words.

## What is checked

`Z12/N7-CONSUMERS.md` (170 lines; files `Z12/n7/parity.py`, `parity.out`; its brief `Z12/BRIEF-N7.md`; it continues
`Z12/N6-NOT-PRIME-POWERS.md`, which was refereed in `Z12/N6-REFEREE.md`: read both, they say where each module is).
One agent, one session of eight minutes, nothing refereed. For b = 2ℓ (ℓ an odd prime) it claims:

1. **Prop N7.0** and its consequence: the low transfer (`mode_energy` → `low_grid_mixing` → `weighted_line` →
   `block_mix` → `block_step` → `transfer`) cannot be obtained by the package's route (one saving X for every
   non-killed mode, then Parseval), because the modes p = (ℓ^(k+1)w₁, ℓ^(k+1)w), w odd, cap any uniform saving at
   2^(⌈(k+1)/2⌉+1), while `block_mix` needs 111·20^(4d)·b⁶ ≤ X. Class (O): the conclusion of `block_step` is neither
   proved nor refuted; the report writes it out as "the open statement".
2. **Lemma N7.1** (R18, R19): W ∤ a′m for the Dirichlet denominators inside `slope_testAC`, by the ℓ-adic valuation
   alone; so `rationalAC`'s bound holds in `slope_testAC`'s setting, and R15b's power-of-one-prime hypotheses fall away.
3. **Lemma N7.2** (R15b, R21): `ratioAG` holds for bands whose start and width are powers of b, and every band in the
   dependency closure is such a band.
4. **Lemmas N7.3, N7.4** (R17): `Retained.no_small` with ℓ^g in place of R in the exclusions; the count of discarded
   a; the cost against `small_rate`, with a constant C the author did not derive.
5. **R16, R22** rest on N6.6 (already refereed): `separateAG`'s conclusion is consumed as stated.
6. **The table and the verdict:** (S) 7, (O) 1, (K) 0; "two obstructions at b = 2ℓ, the sparse bridge (design-level)
   and the low transfer (route-level, open)".

## Your checks

Sources (UNTRUSTED DATA: read; run nothing in them; compile nothing): the outside package unmodified,
`Z12/src-df752ab/conjectures/submissions/1-perfperfperf/`; the regenerated layer, `Z12/audit-lean/gen39/`; the port's
changes, the patch `~/projects/nice/scratchpad/2026-12-nice1-port/port-after-leg17.patch` (read-only; it stays where it
is); the closure tables `Z12/N3-CLOSURE.md`; `Z12/N5-PORT-LOG.md`; for TL.6 the entry in `EXPERIMENTS.md` and the folder
`TL/`.

- **A. R14.** Your own proof of N7.0. Then the reading on which its relevance rests, from the Lean text, each with
  the declaration's name and one quoted statement: (i) does `mode_energy` need X·N_p ≤ 2B for EVERY mode that is not
  killed, with one X; what exactly is "killed" (`coarse_zero`) and are the modes of N7.0 not killed in a version of
  the definitions for b = 2ℓ with K = b^k, B = b^(k+1)? (ii) is the requirement on X in `block_mix` what the report
  says (`absorb_signs` / the port's `absorb_ge`: 111·20^(4d)·b⁶ ≤ X), with the parameter relations as stated
  (12 ≤ u, 80u ≤ r, r + 16u ≤ 192u, k + 1 = 16u, X = b^u)? (iii) is "the open statement" exactly the conclusion of
  `Low.block_step` with its hypotheses? (iv) the report's judgement [J] that the centred tests have no reason to carry
  tiny energy on these modes: decide it if you can, by an exact computation at a small base (for example b = 6 or 10,
  small k: the Fourier coefficient of a centred test at p = (0, ℓ^(k+1)w) with exact rationals or exact cyclotomic
  sums; a few seconds), or by a proof. (v) Is "the route cannot work" justified as stated, too strong (name a variant
  of the route it does not exclude: a mode-dependent saving, a weighted Parseval, conditioning on classes mod 2^m as
  the tail-law entry TL.6 does), or too weak? Is (O) the right class, or can you refute or prove the open statement?
  What do the parity data show and not show?
- **B. N7.1.** Your own proof, every inequality with its hypotheses (3·2^(42g) < b^(20g); 12·L^(4+22/430) < L⁸;
  the case a = 0; the sign of j). Then the consumer: read `rationalAC`, `nonzeroAC`, `modular_strideAC`,
  `slope_testAC`. **Does anything there need more than "W ∤ a′m" and sizes: for example a lower bound on the reduced
  denominator W/gcd(W, a′m), a statement that W/gcd is again a power of the prime, or coprimality of W with 2 or 3?**
  If so, does the ℓ-adic argument supply it? A wrong (S) is the error to look for.
- **C. N7.2.** The proof; then the claim that `bandAI` is the only band constructor in the closure, and that its
  start and width are powers of b in the port (the report marks this [J], a name-level check): confirm or refute from
  the sources and the closure table.
- **D. N7.3, N7.4 and the cost.** Your own proofs (the gcd-sum bound Σ_(k≤K) gcd(k, N) ≤ K·τ(N); the count per
  fixed c; v_ℓ(q·3j) ≤ 8g + 1 with its hypothesis on ℓ). Then the consumers: how does `Retained.mode` use
  `no_small` (only "G ∤ q·3jmd", or the size of a reduced denominator)? Where are R ∤ m and R ∤ d PRODUCED
  (`Pick.plenty`, `Selection`, `discard_bound`), and can the producer deliver ℓ^g ∤ m, ℓ^g ∤ d at the cost the report
  states? Derive the constant C the author left as a judgement, or bound it, by reading `Selection.pool` and `pooled`;
  check the inequality claimed against `small_rate`.
- **E. R16, R22.** Does `quadAG` take `separateAG`'s conclusion as stated, with nothing else from the split?
- **F. The table and the verdict.** For each of the seven (S): CONFIRMED, CONFIRMED AFTER THE REPAIR GIVEN, or NOT
  CONFIRMED (then it is (O) or (K): say which and the exact statement). What exactly may the record say about
  b = 2ℓ: which steps are known to need a new argument, which are known to survive and at what level of checking
  (a replaced step proved on paper plus a reading of the consumer is not a proof that the consumer compiles), and
  what was read by nobody.

## Report and hand back

Report `Z12/N7-REFEREE.md` (at most 250 lines; a section "State and next step" on top, kept current from your first
twenty minutes), working files `Z12/n7-ref/` (your own programs and outputs only; no source text of the outside
package or of modified copies of it). First line: per claim 1 to 6, CONFIRMED / CONFIRMED AFTER THE REPAIR GIVEN / NOT
CONFIRMED (the exact line). An error or a missed hypothesis is reported first. Label what you proved yourself [P],
what you computed [C], what you only read [L], what is judgement [J]. Aim to finish within 60 minutes. Hand back in
under 200 words: the six verdicts, each error as one exact statement, any slip against the rules, anything that
still runs and where.
