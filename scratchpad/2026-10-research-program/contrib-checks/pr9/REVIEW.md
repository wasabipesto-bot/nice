# PR 9 (Lumen, `c12-revisions`): review of the revised conjecture 12 proof texts

Reviewer, 2026-12-14, 22:57–23:08 UTC. I worked alone and spawned no subagents. Nothing of the contribution was run. That includes `replay.sh` and the repaired `audit.py`: its comparison routine was transcribed by hand and exercised in my own script. All computation ran on ivory, light and under the IVORY-RULES wrapper, about 1 s of CPU.

Files compared (sha256):

| file | sha256 |
|---|---|
| revised `continuity/PROOF.md` | `dad984f0…` |
| original `c12-continuity/PROOF.md` (PR 2) | `2abdc0d4…` |
| revised `effective/PROOF.md` | `062e9ffc…` |
| original `c12-effective/PROOF.md` (PR 4) | `8d905a4d…` |
| repaired `effective/audit.py` | `deddc0a2…` |

The outputs are next to this file:
- the diffs: `continuity.diff`, `effective.diff`, `audit.diff`;
- my ledger and comparison tests: `ledger.py` and `ledger.out`.

## Verdicts

- **Continuity text: a faithful incorporation.** All four of referee A's gaps and all three of referee B's mathematical gaps are written in correctly. Every slip is fixed except B-S1 (letter reuse), which is not addressed and is cosmetic. Nothing in the statement, hypotheses or constants changed. The one new mathematical sentence is correct.
- **Effective text: a faithful incorporation.** Every gap from A, B and C is written in, and each added argument agrees with the one the referee supplied. Most slips are fixed. A few minor ones are left as they were (listed below); none is mathematical. No theorem, hypothesis, threshold, exponent or constant changed: every T- and H-exponent in the diff is identical to the original. The new sentences are correct.
- **Repaired `audit.py`: sound.**
  - Its comparison is exact for gaps ≤ 1 and conservative above 1.
  - It accepts 10²⁵ and rejects 10²⁵+1 at a quarter power of 10¹⁰⁰.
  - All 25 of its ledger comparisons hold under my own exact comparator.
  - My independent 61-check ledger of the revised text passes, and its exponent table equals referee A's in every entry.
- **Which text a formaliser should use.** Use the revised texts. They are strictly more complete, and the mathematics is unchanged: `c12-revisions/effective/PROOF.md` for the explicit bound, `c12-revisions/continuity/PROOF.md` for the qualitative deficit. Keep the three PR 4 reports beside them for the few residual terse points listed below.

## Part A: `continuity/PROOF.md` against `c12-continuity/PROOF.md`

### (a) The diff: statement, hypotheses, constants

There are 17 changed hunks. The theorem's statement is word for word the same except the label: "Proposed theorem" became "Theorem". The same holds for the word set, the condition L = ⌈b/5⌉, the sequence form and the "no estimate for B or δ" sentence.

No hypothesis or constant changed. Every hunk either adds justification or changes status wording:
- "Proposed theorem" became "Theorem";
- "would leave" became "leaves only finitely many possible exceptions";
- "finishes the proposed proof" became "finishes the proof";
- a new header says the revision incorporates the reports.

The status wording is the contributor's claim. NOTES itself says "the two revised texts have been checked by me only". I flag the relabelling only as a status change; it is not a mathematical change.

### (b) Referee points, one by one

| Point | Addressed? | Where | Correct and complete? |
|---|---|---|---|
| A-G1 = B-G1: joint law in the fixed case; w is a function of κ | yes | §3, new paragraph "For precision in the fixed case" (l. 133) | Yes. Matches A's closure and B's: freeze (κ, w) on mesh-η subintervals, with error dist(C_{m,s}, C_s) + \|τ\|η/q; apply (6) and Weyl per class and subinterval; m → ∞ first, then η → 0. It says explicitly that the circle variables are independent of the dependent pair (κ, w). |
| B-S2: −(τ/q)(k+1)/m | yes | l. 122 | The shift −X/m is absorbed in the class constant. Re-derived: −(k+1)X/m = −kP_m/q − (τ/q)k/m − X/m, and the last term is constant. Correct. |
| A-G2: moving finite-m constants and cuts | yes | §3 end, "More explicitly…" (l. 135); §4, new paragraph "limiting justification for the moving tests" (l. 179) | Yes. Exclude closed ε-neighbourhoods of the limiting cut set (multiples of 1/R, lines w+Y ∈ ℤ, arc endpoints, fixed-inverse preimages, seams, lift cut). The portmanteau limsup bound ("continuous majorization") gives O(ε) mass, and off those sets the tests agree eventually. This is A's closure. |
| A-G3: t/m → θ in (5) | yes | l. 135 | "\|Y − {w+Y}\| ≤ 1", so the shift is at most \|t/m − θ\|. Correct. |
| A-G4: `cubicClosure` implications on one sequence | yes | §5 last paragraph (l. 230) | Yes. Stabilise each mixed gcd as constant or → ∞, then apply §4 to each constant one in turn. `SmallGcd` (I read `Offsets.lean`: "∃ D, ∀ i, gcd ≤ D") is false for a divergent gcd, so the implication is vacuous there. That is A's closure. |
| A-S1: NOTES "(4) proved in Address.lean" | yes | l. 89, and NOTES ("`Address.carry` proves the first identity of (4) only") | The two added derivations are correct: reduce mod R, and use d = (m+1)Y − {(m+1)Y}, giving \|d/m − Y\| < 1/m. |
| A-S2: b ≡ 1 mod 5 | yes | l. 23 | 5L−3 ≤ b ≤ 5L excludes b ≡ 1 (mod 5). Correct. |
| A-S3: `obstruction` assumes the analytic content | yes | l. 250, and NOTES ("`Density.obstruction` assumes `LocalLaw` and `Bounds`") | Correct. `obstruction` is in namespace `Lumen.Density`. |
| A-S4: D for the period and for D_b | yes | l. 104 | — |
| B-G2: (9) must cover the linear blocks from τ = 0 cube segments; R divisible by every g and j | yes | §4 (l. 177) and §6 (l. 234: "including those from the cube"; m mod R and class constants re-extracted for the final R) | Complete. |
| B-G3: list of what is discarded in Q + ρ\|J₀\| = \|J₀\| | yes | §6 (l. 248) | Lists ≤ 3 padded zeros (1 + 2: correct), O(1) margins, o(m) zero phases, o(m)-length intervals, period trimming, every long cube interval classified, and every split progression. Matches B's list. |
| B-G4: non-effective | not applicable | — | The text already said so; unchanged. |
| B-S1: letter reuse (P, P_m, P = 3qr; T as class modulus and T = qK + 2rV; q; B) | **no** | §5 (l. 224) still uses P = 3qr and T = qK + 2rV | Cosmetic. The "m in mℓ" remark (l. 146) was already in the original. |
| B-S3: freeness of t, defined mod m/g but tested mod m | yes | l. 166 | Re-derived. With t′ = t + m/g, gj·t′ ≡ gj·t (mod m), so a bounded distance for one representative bounds g× that multiple for the other. The address changes by (d−e−B)/g, an integer when the first test passes. The change jT²X/g of the second difference is an integer because g \| R \| T. Correct. |
| B-S4: β = {X/m} | yes | l. 67 | F₂ = (W − (k+1)X + ⌊X/m⌋) + {X/m}. Correct. |

### (c) Anything new that no report asked for

- **l. 197: "Thus x = 0, m are already impossible on a long end."** New, and correct: x ≡ 0 (mod m) makes the square step 0, so the period is 1, against the bound on gcd(x², m). Referee A had noted this case in passing.
- **Header.** It links the referee reports at `../../../../contrib-checks/pr2/`, a path in the public repository that I cannot check from here. It also points the reader to NOTES for the Lean scope. Neither is a mathematical change.
- No lemma was reworded with changed content, and no constant was restated.

## Part B: `effective/PROOF.md` against `c12-effective/PROOF.md`

### (a) The diff: statement, hypotheses, thresholds, constants

There are 21 changed hunks.
- **Theorem.** The text is unchanged ("no nice two-run word in a base with b − 1 ≥ 10^(1 000 000 000)"). The label changed from "Proposed written theorem, submitted for independent checking" to "Written theorem", and "finishes the proposed proof" became "finishes the proof". This is status wording, flagged as for Part A.
- **§1.** The definitions of t and T, and t ≥ 100, are unchanged.
- **Hypotheses and constants.** All of these are unchanged:
  - §3's hypotheses A ≥ T and m ≥ G²A¹⁶ (reworded as "fix A, assume m", per C-S6);
  - §4's H ≥ T and m ≥ H⁸⁵⁰, and its three conditions;
  - §5's T⁴³, T⁴⁴, T⁸⁷, 615, 307, 1230, 922, 2767, 3295, 2987, 4526, 4218, 9974, 8744, 9666, 9667 and H = T¹⁰⁰⁰⁰.
- **Two citation links** were retargeted:
  - the reference to "the earlier submission" now points to the revised `continuity/PROOF.md`;
  - the Lean links now point to the original directory (`../../c12-effective/…`).
- **Lean files.** NOTES says they are unchanged. The revision directory contains no Lean, so the links point to the PR 4 files the referees compiled.

### (b) Referee points, one by one

| Point | Addressed? | Where | Correct and complete? |
|---|---|---|---|
| A-G1: linear estimate W(A) ≤ 100L₀² | yes | §2 (l. 83–88) | Yes, and matches A's closure: variation π+4, per-j bound m(3 + ln M), envelope 1 + 12(1 + ln m) ≤ 50L₀, product 100L₀². I re-derived each step: pairing l ↔ M−l, at most one extra h costing N, and N ≤ M. The interchange is also justified, since the envelope does not depend on h. |
| B-S1 = C-S2: variation π+4, not 2π+4 | yes | l. 83 | Drift ≤ 2π\|h\|/b ≤ π, and the cut and the seam cost ≤ 2 each. Correct. |
| A-G2 = B-G2 = C-G2: shift bound needs the polynomial extension and N ≤ m | yes | §3.1 (l. 130, 132) | The extension uses Δ² of C(x−k−1, 2), with C(x−2,2) − 2C(x−1,2) + C(x,2) = 1 (checked). N ≤ m is used to enlarge the sum to a full period. Cross terms vanish because H = A³ ≤ d_j; this is implicit but immediate. Complete. |
| C-S3: boundary error H(H−1) | yes | l. 132 | — |
| A-G3: sign of the tail and zero phase | yes | §2 (l. 64) | A nonnegative tail gives label 0, a negative tail gives label m, and a nonzero phase is protected for either sign. Re-derived; matches A. |
| A-G4: §5.1 mean bound cross-reference | yes | §5 (l. 227) and §5.1 (l. 233: "for v = w the uppermost gap has length L − v = u; for u = w the lowest gap has length v") | Re-derived: the groups by i give the top gap [2L+v, 3L); the groups by i+j give the bottom gap [0, v). Correct. |
| A-S4: §5.1 no cube block is split | yes | l. 233 | — |
| B-G3: §5.1 "disjoint in order" needs 3v < L, resp. 2u < v | yes | l. 233 | The group of weight h occupies [hv, hv+hu] (re-derived from iL + jv = (i+j)v + iu), so 2u < v is the right condition. Both follow from w < m/T⁴³ and L ≥ b/5 (in my ledger). Correct. |
| B-G4: c = 0 and other degenerate digits in §5.2 | yes | §5.2 (l. 237) | "neither end digit can be 0 mod m, since its square would have period 1", which excludes c = 0, c = m and a = m. Correct (a = m ≡ 0 too). a = c is covered by the formal junctions. |
| B-G5 = C-G9: block selection includes the error | yes | §4 (l. 177) | (1 − H⁻²)/16 ≥ 1/20 and H⁻⁴⁰/20 ≥ H⁻⁴¹. Both are in my ledger. |
| B-G1: r invertible mod b / p ≠ 0 | yes | §3.2 (l. 148) | Both routes are given: ν = h + jb ≠ 0 gives p ≠ 0 (C's route), and r \| m gives gcd(r, b) = 1 (B's). |
| B-S2 = C-S4: \|e₀\| ≤ 2GA⁴, 2\|p\| ≤ 4GA¹¹ | yes | l. 157 | — |
| B-S3: why the two right sides cannot both vanish | yes | l. 268 | (27² − 8²)U = 0 with U ≠ 0. Correct. |
| C-G1: Σ\|c_j\| ≤ 20L₀ | yes | l. 128 | 1 + 4(1 + ln M). Re-derived from \|c_j\| ≤ 1/(2\|j\|−1) ≤ 2/(1+\|j\|). |
| C-G3: A⁶ classes; per-class tail 4/A⁸ + 12L₀/n_* | yes | l. 138 | Σ_{d<A³} d < A⁶, and the per-side first term 2/A⁸ plus harmonic spacing l·n_*. Correct. **Residual:** the reason d_j is the denominator of (h+j)/n_* is still not written. It uses b ≡ 1 (mod n_*) and gcd(X/g, n_*) = 1; B listed this under "least secure", not as a numbered gap. One line would close it. |
| C-G4: r ≤ g·d_j | yes | l. 144 | n_* \| d_jν because gcd(X/g, n_*) = 1, so m \| g·d_j·ν. Correct; this also half-covers the residual above. |
| C-G5: binomial identity | yes | l. 150 | C(x−2r, 2) − C(x, 2) = r(2r+1−2x). Checked. |
| C-G6: \|c_j\| ≤ 1 | yes | l. 128, l. 157 | — |
| C-G7: 0 ∈ S | yes | l. 177 ("the mean hypothesis gives 0 ∈ S"); z₀ = 0 was already there | — |
| C-G8: the two cutoffs give the same z_{h₀} | yes | l. 189 | (\|z\| + \|z′\|)·r·r′ ≤ (2H³²⁸ + 2H¹⁶)·H¹³¹ ≤ 4H⁴⁵⁹ < b, and p r′ − p′ r ≡ 0 (mod b). Correct; in my ledger, and it is a new line in the audit. |
| C-S1: M, H, K, r reused | **partly** | l. 92 declares M and H local to §3.1 | K (the remainder in §5.2 against K = H¹³ in §4) and r (multiplier) are still reused. A new reuse also appears in §5.1: h = i+j as a group weight, while h is the frequency elsewhere. Cosmetic. |
| C-S5: (3) holds under \|Ĉ(h)\| ≥ 1/A | yes | l. 105, "still under the coefficient lower bound" | — |
| C-S6: "Take integers A ≥ T and m ≥ …" | yes | l. 92 | — |
| A-S1: §4 asks m ≥ H⁸⁵⁰ where 8H⁸²⁴ < b is used | **no** (unchanged) | — | Harmless; the threshold is deliberately unchanged. |
| A-S2: `audit.py`'s `le` unsound | yes | new `audit.py` | See Part C. |
| A-S3: U, V collide with U in (1) | already flagged in the original (l. 250 is not in the diff) | — | — |
| A-S5: §4 uses r_h ≤ H¹²⁴ for z₀ too; terse | **no** (unchanged) | — | Harmless: z₀ has denominator 1. |

### (c) Anything new that no report asked for

- **l. 233: the exact gap lengths in §5.1.** New and checked (see A-G4 above).
- **l. 237: "Equal nondegenerate digits still permit the formal junctions of §2."** True; §2 keeps zero-coefficient junctions.
- **Status relabels and link retargets.** Listed under (a).
- No lemma was reworded with changed content. No constant was restated with a different value: I compared every number in the diff.

## Part C: the repaired `audit.py`

I read it in full. It is standard library only (`fractions`), with no I/O beyond `print`, and I did not run it.

**The new `sufficient(c, e, d, f, unit)`:**
- It sets gap = min((f − e)·unit, 1) and tests (c/d)^den(gap) ≤ T₀^num(gap), with T₀ = 10¹⁰⁰.
- This is exact for c·X^{e·unit} ≤ d·X^{f·unit} for all X ≥ T₀ when the gap is ≤ 1, and conservative when the gap exceeds 1.
- It tests ≤, not <. That matters only at zero gap, and no ledger line has zero gap.

**The four quarter-power lines** (the tails of §3) now carry `unit=1/4`. I checked their encoding against the text:
- 20L₀A^{−3/2} ≤ (1/5)A⁻¹ and 40L₀A³/m ≤ (1/20)A⁻¹, summing to < 1/(4A);
- 4A⁻² ≤ (1/8)A⁻¹ and 12L₀A⁶G/m ≤ (1/8)A⁻¹, summing to < 1/(4A);
- the bound L₀ ≤ A^{1/4}/100 follows from §1, where L₀ ≤ T^{1/6}/1000.

**What else changed:** one new comparison, `le(4, 124+7+328, 1, 850)`, the two-cutoff check of C-G8. The rest of the ledger is unchanged. A full run would therefore print 25 power comparisons; the original printed 24.

**My tests** (`ledger.py`) compare three things on each case: my own exact comparator, a hand transcription of the repaired routine, and a transcription of the original `le`.

| case | truth | own | repaired | original |
|---|---|---|---|---|
| 10²⁵ at a quarter power of 10¹⁰⁰ (the regression) | true | true | true | true |
| **10²⁵ + 1 at a quarter power** | false | false | **false** | **true (unsound)** |
| 10⁵⁰ / 10⁵⁰ + 1 at a half power | T / F | T / F | T / F | T / **T** |
| 10⁵¹·X⁻¹ ≤ X^{−1/2} (the audit's own) | false | false | false | **true** |
| ⌊10^{100/3}⌋ / +1 at a third power | T / F | T / F | T / F | T / **T** |
| 10⁷⁵ / 10⁷⁵ + 1 at 3/4 power | T / F | T / F | T / F | T / **T** |
| 2 against 1 at zero gap | false | false | false | false |
| equality at zero gap | true | true | true | true |
| 10¹⁵⁰ at gap 2 | true | true | false (conservative cap) | false |

The repaired routine agreed with the exact truth in every case except the deliberately conservative cap. All 25 of the audit's comparisons hold under my comparator, and also under the transcribed routine.

**My own ledger.**
- **What it is.** I derived it from the revised text, not from `audit.py`: 61 checks, including §1, §§2–3 constants, every §4 inequality, §5.1 and §5.2.
- **How it is evaluated.** Exact rational arithmetic, evaluated at 10⁹⁶ ≤ 10¹⁰⁰ (stronger); exponent gaps are capped at 60 (sound).
- **Result.** 61/61 pass.
- **Exponent table.** q₀ 615, v₀ 307, q 1230, U/V 922, gcd 2767, r 3295, K 2987, B 4526, C 4218, D 9974, Z 8744, right sides 9666, E 9667. This is identical to referee A's table.
- **Binding condition.** Unchanged: m ≥ H⁸⁵⁰ at H = T¹⁰⁰⁰⁰, i.e. T^{8.5·10⁶} ≤ T^{10⁷}.

**Coverage note on the audit itself.** Two inequalities of the text are not encoded:
- (1 − H⁻²)/16 ≥ 1/20, which carries the factor 20 into (4);
- H⁻⁷(H⁻² − H⁻³) ≥ ½H⁻⁹.

Both are trivial and both are in my ledger. The audit is a diagnostic; the proof does not depend on it.

## What I did not do

- No Lean was compiled for Part 1: the revision contains no Lean, and the PR 4 and PR 2 files are unchanged per NOTES. I did not re-hash them against the referees' copies.
- I did not re-run the referees' numerical experiments.
- The re-derivations above cover every changed passage, not the unchanged text, which the referees already covered.
