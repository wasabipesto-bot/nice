# XII-2 notes: what is closed, what is open (2026-12-12 04:23 UTC)

Files: `SKETCH.md` (plan, written first), `KILLTEST.md` (step 1), `PROOF.md` (step 2), `check.py` / `check.out`
(exit 0 = all parts pass), `xlib.py` (my J, K, family, from the definitions; `v0_validate.py`: 958 J/K values equal to
the liaison's carry-recurrence library, 0 mismatches), `kt*.py`, `r1_factor.py`, `r2_conic.py`, `count_E.py` with outputs.

## Outcome in three lines

1. Kill test passed: no end-passing word with c = m − 2 low, m/4 = 2P, escapes the mirrored middle-segment collision
   (9,499 family words to base 20,000, min 21 shared values; 3,883 words with every a to base 6,000). Both re-checks
   (factorisation rule, cross-end conic at b = 693) reproduce the liaison's numbers with independent code.
2. **Proved, effective, every base:** a nice two-run root with both digits in the g = 4, τ ∈ {±8, ±16}, 4 | P family
   needs M = m/4 in an explicit exceptional set 𝓔 (Theorem M) — τ = ±16 is dead everywhere, R2 (a + c = m) is dead,
   and outside 𝓔 everything is dead with explicit constants; the computation to 100,000 bridges the small bases.
3. **Open:** 𝓔 itself (infinite; 3.8 % of M in [25,000, 10⁶]); its core M = 2P (P ≡ 1 mod 3 prime) has exactly three
   admissible digits and at most 12 words per base, and needs the dialogue's Lemma 6 / Lemma 4, unproved here.

## The families of the dialogue

"Closed" means: no nice root with both digits in the family, for every base (proof above 100,000, computation below).

| g, τ (both digits) | status after XII-2 | why / what is missing |
|---|---|---|
| g = 4, τ = ±16 (4 \| P), any partner in the family | **closed, every base** | Corollary 1: needs M odd, Lemma 5 needs M even. Exact, no threshold. |
| g = 4, τ = ±8, M ∉ 𝓔 | **closed, every base** | Theorem M (effective walls, M ≥ 25,000; computation below). |
| g = 4, R2: a + c = m | **closed, every base** | one of x, m − x has p even, killed by the D = 2 walls. |
| g = 4, R1: m − 2 with a partner, M ∈ 𝓔, v₂(M) = 1 | **open** | needs dialogue Lemma 6 (high m − 2) or its mirror (low m − 2, the kill-test case); Step 2 (phase strip on middle segments) is an equidistribution claim, unproved. Supported numerically to 20,000. |
| g = 4, the two ω-digits (jointly resonant), M = 2P ∈ 𝓔 | **open** | no lemma of the dialogue covers it (its "R3 closed" is about jointly nonresonant pairs, which do not exist); needs a middle-segment or conic argument for this pair. |
| g = 4, M ∈ 𝓔 with Q composite or 2^e ≍ √M | **open** | the wall lemma with two large coprime factors (dialogue §2.3) needs quadratic equidistribution mod M/d; not done. |
| g = 4 with 4 ∤ P (P ≡ 2 mod 4), τ = ±8 | not in this family | the dialogue's strip (Lemma 2) says their runs are short asymptotically; not proved here, not measured here. |
| g = 9, τ = ±27 (x = λm ± 3) | **open, not attempted** | the analogue needs: the normal form at modulus m/9 (x = 3r, r³ ≡ ±1 mod 3M′?), walls, and a 3-adic digit-sum lemma (the digit sum gives n²(n+1) ≡ m/2 mod m; with 9 \| m and 3 \| a, c the 3-adic part is the analogue of Lemma 5). This is the natural next target: the wall machinery of PROOF.md §3 should transfer verbatim (only the coefficients 4 → 9, 2t/M → ·). |
| g = 3, τ = ±9 | open | dialogue: jointly nonresonant equal-g pairs closed asymptotically by (41); the rest open. |
| g = 8, τ = ±64; g = 16 | open / excluded asymptotically | g = 16 is excluded by the square period (1/16 < 3/40) — a one-line effective argument (square AP period m/16 < L − (max run)) once the other run is bounded; not written. |
| other (g, Q, τ), g = 1, 2 resonant, unequal gcds | open | dialogue Lemma 1 bounds the list only qualitatively; constants make it ineffective (condition (2) alone: m > 8.3·10⁸ at α = 0.1). |

## Proved / measured / guessed

- **Proved here** (PROOF.md, each step written out): Lemma 5, Corollary 1, Lemma N (normal form), Lemmas P, S, C, E, W
  (effective reflection walls), Lemma Q (square factors), Lemmas 7, 8, Theorem M, the M = 2P corollary (3 digits,
  ≤ 12 words per base). Inputs taken as proved: the C12 reduction and the C12 computation to 100,000.
- **Measured** (exact, check.py and the step-1 scripts): every lemma above on the stated ranges; the kill test; the
  conclusion of Theorem M on 1,601–20,001, i.e. below its proved range (92 end-passing pairs passing Lemma 5, all in 𝓔
  with the predicted parity); the actual run lengths are far below the bounds (max (run − σ/2)/√M = 0.17, the lemma
  allows ≈ 1).
- **Guessed:** density 0 of 𝓔 (argument sketched, not written); that Lemma 6 and its mirror hold for all large M ∈ 𝓔
  (supported to 20,000); that the ω-ω pair dies in the middle segments (not tested separately).

## What "every base ≥ B, B explicit" would need, and whether computation could bridge

- For the g = 4 family the threshold is not the problem any more: Theorem M is effective with B = 100,001 and leaves
  only 𝓔. What is missing is a proof on 𝓔, which is infinite, so **no finite computation can replace it**.
- An effective proof on the core M = 2P needs: (1) Lemma 6 (and mirror) with explicit equidistribution — the square
  segments are linear sequences mod P with inverse steps T built from ω (r ≡ ±ω mod P); a small-height relation
  jT ≡ y (mod P) forces P | (small binary quadratic form in y, j), so nonresonance is effective with ‖jT/P‖ ≳ 1/(j√P)…
  at worst; the cube side needs explicit incomplete quadratic Gauss sums (|Σ| ≤ √(2P)(log P + 2)), then an explicit
  2-dimensional Erdős–Turán. All standard; my rough guess is a threshold between 10⁸ and 10¹² (the dialogue: 10⁹–10¹²),
  a guess, not computed. (2) the ω-ω pair: an argument of the same kind (no lemma yet). (3) Q composite / large 2^e:
  the two-large-factor wall lemma, which needs the same Gauss-sum input mod M/d.
- **What would change the computation side:** on 𝓔 the per-base work collapses to at most 12 words (M = 2P) — but J and
  K of 3 digits still cost ≈ M/2 digit steps each, and the bases of 𝓔 up to X number ≈ 0.04·X/4. A dedicated C run on
  just those bases reaches roughly X ≈ 10⁷–10⁸ (Σ over 𝓔 of 3M ≈ 10¹³ steps at 10⁸), not 10⁹–10¹². Bridging needs the
  analytic threshold to come down to ≈ 10⁸, i.e. the explicit Lemma 6 with good constants, or a further exact obstruction
  on 𝓔 (for example the mod-P digit-sum condition, which already pins u to two values per pair, combined with the
  exact class structure of m − 2's square digits).

## Remarks for whoever continues

- The effective wall machinery replaces "fixed-scale equidistribution" by two exactly chosen symmetric pairs around
  the wall (e₀ and E ≈ √M). It should port directly to g = 9 (τ = ±27) and g = 8 families.
- The dialogue's parity rule (14) is a special case; with Lemma 5 the surviving 2-adic shape is v₂(M) = 1 (or 2^e ≍ √M).
- b = 105: the kill-test segments are empty after trimming (L = 21); not a counterexample (and inside the C12 range).

## After the check (2026-12-12 05:09 UTC)

The independent check (`CHECK.md`) found Theorem M sound: no ERROR, no GAP it depends on, five SLIPs. The first
version is kept as `PROOF-v1.md`. Repairs in `PROOF.md`, with no change to any statement:
1. **Proof of Theorem M, first line.** [C12] covers b ≤ 100,000 (not 100,001). b = 100,001 ≡ 1 (mod 5) has no nice
   number.
2. **The inequalities.** Each case now states the inequality it needs. Case 3 needs 0.05M > 2√M + 25.8, which holds
   for M ≥ 2,527 (my computation: √M > 50.27). The check report gave 1,800; that value is too small (at M = 1,800 the
   left side is 90 and the right side 110.7). The other cases hold for M ≥ 400.
3. **Lemma 8.** "All < b" is replaced by the tail bounds actually used: T₂ ≤ 0.242 and T₃ ≤ 0.490 for b > 50, both
   proved (about 12/b and 24/b). There is no carry at the low end.
4. **§5 prose.** "In practice Q prime" is removed. 44 % of 𝓔 in [25,000, 10⁶] has Q equal to a product of two
   primes, and 18 elements have v₂(M) = 5 with composite Q.
5. **check.py.** Part D is relabelled "Lemmas P, S, C, E". The exit-code line in `check.out` is now written by the
   shell from `$?`. Rerun: ALL PASS, exit code 0.
