# BLUEPRINT-E: the edge model in Lean (package `edge`, on top of `conj6`)

Written 2026-12-12 from 03:00 UTC by the designer of line E (PUSH24). The mathematics is `PUSH24/E/PROOF.md`
(cited "PROOF §x") as repaired by `PUSH24/E/CHECK.md` (cited "CHECK"), with the departures of §4 below, each
proved here in full. Checks behind this file: `PUSH24/E/blueprintE_check.py` (output
`blueprintE_check_out.txt`, cited [bc §n]) and the scratch Lake package `~/research/leanc/scratch-e/` on
eventeo (what compiled there: `BLUEPRINT-E-NOTES.md`). Lean 4 v4.36.0, Mathlib v4.36.0 (rev fc4f59e5).
Difficulty: ★ routine, ★★ needs care, ★★★ long or risky.

**State of this file:** see the last section ("What is finished, what is missing"). The file is grown section
by section and is consistent at every save.

## 0. Verdict (first draft; the numbers are confirmed in §2 and by the check script)

1. **E1, the law of large numbers and θ = 0.6405 are all within reach of one package of about 2,000 lines**
   that imports `Conj6` and edits nothing. E3 is a corollary of E1 and of the fibre decomposition that the
   law of large numbers needs anyway (about 80 lines).
2. **Three departures from PROOF shorten the Lean proof** (all proved in §4):
   - **E-D1 (no gcd, no divisor sums).** The middle starts at s + 2λ instead of s + λ, and the low part must
     not be divisible by p^λ for any prime p | b. Then the factor n₀ of PROOF's Res⁺ cancels and the resonance
     has the shape of `Conj6.Res`. PROOF's Lemma C(ii) and Lemma R are not needed.
   - **E-D2 (moments by one product).** Only events "no middle digit takes a value in U" are needed; they are
     products Π_p (1 − 1[d_p ∈ U]) and one Bonferroni inequality for such products replaces PROOF's Lemmas B,
     F, M1, M2 and Proposition M (for the missing-value count, every order q).
   - **E-D3 (roots without the four shapes).** I_b is order-convex and contains a block of length b^(L−1)
     (`Conj6.lead_ok`); that is all the passage from fibres to roots needs. PROOF's Lemma 1.1 (four shapes
     with b^(1/3), b^(1/2), b^(2/3)) is not formalised.

(The sections below are being written; see the last section for the state.)

## What is finished, what is missing (state at the last save)

- 2026-12-12 03:10 UTC: file created; reading done; design decisions in `BLUEPRINT-E-NOTES.md` §2; scratch
  package set up; nothing type-checked yet. Missing: everything from §1 on.
