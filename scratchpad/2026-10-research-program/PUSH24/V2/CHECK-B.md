# CHECK-B — referee B on `PUSH24/V2/PROOF.md`: building the construction

Referee B, alone, 2026-12-12 09:07–10:29 UTC (times from `date -u`). No subagents, no Lean, no network. My own
code in `PUSH24/V2/checkB/`, written from PROOF.md's definitions (`cb.py` library; `x1`–`x12` scripts; outputs
`*_out.txt`/`x4_*.txt`). `lib.py`/`check.py` were read but not imported; the advisor test scripts were not read.
Assignment: break the construction by building it.

## Verdict

**No ERROR found. No GAP found in any stage I could build.** Every exact claim of PROOF.md that I could
instantiate held on real integers (cubes up to 1.06·10⁸ digits) or, where real integers are out of reach, in the
count formula of Lemma 1.2, which I validated on real integers first. **No k-nice number was produced, and none
can be produced by this method at any computable size** (measured below: in base 6 the §9 switch budget alone is
n_s ≈ 3.6·10⁵ switches, so log₁₀ T > 1.3·10⁶). The quantitative heart of the proof — Lemmas 7.4–7.6 and the
assembly of §9 at their real scale (m ≳ 3·10²³ at b = 20) — could only be checked in its ingredients and in a
scaled model; there it behaves exactly as the proof says it must for small m (the solution lies far outside the
chamber), which neither confirms nor refutes the large-m argument. Verdict on the claim: *survives construction;
the large-parameter stage rests on the written argument alone* (that is referee A's ground).

## What was built

1. **The count formula** (Lemma 1.2), my own implementation (`cb.Formula`): windows Ω, period vectors π, upper
   fractions, signs; with its hypotheses (S1)–(S4) asserted.
2. **The root** of Definitions 3.0 + 4.2 literally (`x2_root.build`): strings by the block construction of
   Lemma 4.1 from given marginals, lifts L, D_ij and C_i by Definition 4.2, H_c from a chosen residue r,
   H⁺ = A_top·b^T; offsets by a greedy B₃ set (all sums of ≤ 3 offsets distinct and Θ apart, x_q < 2x_1,
   V − 3x_q ≥ Θ); w from (S2). The integer n, n², n³ computed exactly; digit counts by brute force.
3. **The high part** of Definition 6.1 literally (`x5_switch.high_part`): L₀, X, h, a_c, r_c of Definition 2.8,
   𝒜₀, A_max, 𝒜, w, Z_ν = Z₀4^{ν−1}, G, radix-16 codes, T = Gθ, H⁺ with its 5n_s + 1 terms, every setting η.
4. **The limiting map** F(t) = α + Σ t_j β_j by (7.1) from the macro root (`x4_fmap.Macro`), in the exact chamber of
   the nominal point t⁰ of Definition 5.1, with the marginals of Definition 5.2 (b = 20) and the ideal map F^id.
5. Lattice, collision integers, cosets, the averaged law u from Definition 2.3, IC(b), lengths, residues.

## Stages

| stage (PROOF) | status | where / sizes |
|---|---|---|
| Lemma 1.2 count formula = real digits | **verified, real integers** | 234 random site expansions, b ∈ {6,7,8,9,10,11,12,13,16,20}, D = d², d³ (`x1`); and every structured root below |
| Lemma 2.1, P, orders | verified | all runs |
| Lemma 2.4(e) E_Λ π = ω, every coset element | **verified exactly** | 23 composite b in 7..37 (`x8` i) |
| Lemma 2.4(f), 2.5 (law, bound 6/(p(p−1)), symmetry, prime closed form) | verified exactly | u from Definition 2.3 for 20 ≤ b ≤ 120 (`x6`) |
| Lemma 2.7 Λ = ⟨d_1..d_p⟩ (index p), decomposition, bound | verified | |det| = p for b = 7,8,9,10,12,16,20,22,26,28,33,36,50,64,70; 450 random v (`x6`) |
| Lemma 2.9 collision vector = d_c | **verified, real digits** | every c, b = 7..40 (P = d³ for b ≤ 13) (`x6`) |
| Def 3.0/4.2 root; Lemma 4.3 states; Lemma 6.5(d) lengths; Lemma 8.2 residue | **verified, real integers** | b = 6 (q = p+1 = 6, P = d³ = 125, cube 2.5·10⁷ digits), b = 8 (q = 8, P = 49; cube 4.3·10⁷ digits), b = 8 (q = 3, P = d³ = 343), b = 7 (d = 2p), 9 (d = 2p = 16), 10, 16 (composite, random lifts), 12, 20 (`x2_out*.txt`) |
| Lemma 3.6 signs (bulk square columns, macro and high part) | verified | all roots above; plus extreme lifts (all 4p−1, alternating) in b = 7..26 (`x11`) |
| Cor 3.7(a): every digit of n² in every bulk-column gap | **verified, real integers** | 3,579 gaps over 9 roots, 639 of them with residue 0 (digit 0/p rule) |
| Lemma 3.5(b) coset of ξ; Cor 3.7(b) cube counts; orbit identity p²(1 − e_{p−a}) for P = p³ | **verified, real integers** | 13,851 cube bulk gaps; orbit identity checked digit-count-exactly in b = 6, 8 (P = p³) |
| Lemma 3.8 lift shift of ξ; E_L[π(ξ)/P] = ω per column | verified exactly | actual macro roots b = 10, 7, 16, 13, 22, 26, m up to 256 (`x8` ii) |
| Cor 1.3 / Lemma 7.2 exact affineness | **verified, real integers** | b = 8, q = 3, P = 343, m = 12: second differences 0 in x_1, x_2, x_3, V; a mixed move (x₁+3P, x₂−2P, x₃+4P, V+5P) predicted exactly (10 roots, 3.7·10⁶-digit n) (`x3a_out.txt`) |
| chamber walls | **verified, real integers** | b = 8, q = 2: wall x_2 = 2x_1 — slope changes by 490(e_0 − e_p) (digit p ↔ 0 on (x_q, 2x_1)), non-affine only within ±3P (< Θ = 5P); wall V = 3x_q — same slope on both sides, non-affine only within ±3P (`x3w_out.txt`) |
| (7.1) slopes from the macro root = count-formula differences | verified | b = 8, q = 3, m = 12 (`x4 validate`) |
| Lemma 6.3 pattern separation; Lemma 6.5 merging; Lemma 6.6 one switch = d_c, additivity, lengths fixed | **verified in the count formula, with Definition 6.1 literally** | every setting of 1–4 switches (16 settings for 4): b = 8 (types incl. c = p; q = 1, 2), 10, 7 (d = 2p), 12, 16, 9 (d = 16); T up to 5.5·10²⁰ (`x5_out.txt`, `x5_b9_out.txt`; b = 20 did not finish in 600 s). Real integers impossible (T = G·16^{3n_s+1}); check.py T6b covers one switch on real integers with smaller codes |
| Lemma 6.6 one switch on **real integers** (own reduced design: Definition 6.1's labels, guard, L₀, a_c, X, h; small searched codes (16, 1, 7, 40, 44), G from Lemma 6.3's condition with the actual (S2) w = 245) | **verified, real integers** | b = 8, type c = 5, q = 1, m = 12: n has 3.5·10⁷ digits, cube 1.06·10⁸; real == count formula in both settings; N(aligned) − N(separated) = d_5; lengths equal (`x12_out.txt`) |
| Prop. IC; the failing list | verified exactly | IC fails exactly for {21, 22, 23, 25, 27, 28, 29, 31, 33, 34, 35, 37, 40, 43, 46, 52, 58, 64, 70} in [20, 400] = PROOF's list; holds for 216..700 and b = 800, 1001, 1500, 2048, 3001; hand-proof constants consistent (`x6`, `x7`) |
| Lemma 5.4(b) F^id(t⁰) = 5m/b; Σ F = 5(m+1) | verified exactly | b = 20 |
| Lemma 7.3 ‖F − F^id‖₁ ≤ 2p² + 5p + 25 at t⁰ | verified at small m | b = 20: 180.5 at m = 144, 277.2 at m = 288 (bound 842; total mass 725, 1445) |
| Lemma 7.5: 𝔅 invertible, t* ∈ 𝒦_{ρ/2} | **only modelled; not reached** | b = 20: rank 1 (singular) at m = 36, 72 (the Lemma 4.1 strings of all middle states coincide for M₀ ≤ 2); invertible at m = 144 but |t* − t⁰|_∞ = 2.69 = 8.8·10¹⁶ ρ, 961 of 1770 adjacent-sum order inversions (t* far outside the chamber); rank 18 again at m = 288 (two middle states coincide). The proof needs m ≥ 24ιp²/ρ = 3.2·10²³ |
| Lemma 7.4 second moment | ingredients verified; the bound only modelled | max |X − X̄|/m decays like m^{−1/2}; also for L = 0 |
| Lemma 7.6 rounding, B_* | modelled | B_* computed from real slopes: 850 (b = 6), 8,575 (b = 8), 24,321 (b = 12) |
| §9: v ∈ Λ, decomposition into d_c | **verified, real integers** | b = 8 root with l(n²)+l(n³) = kb (k = 319,329) and r from the feasibility residue: v = k1 − N ∈ Λ, decomposed by Lemma 2.7 (`x9`) |
| §9 lengths: every kb ≢ 1 (mod 5) reachable | verified | shape 5(m+1)V + 5T + 5j + λ (`x9b`); Lemma 8.1 for b = 20..60, j = 3..6; every closed-form-feasible k has a residue r, b = 20..80, k ≤ 200 (`x6`) |
| A k-nice number | **not produced** | see below |

## Findings

**ERROR:** none.

**GAP:** none found by construction. Two points a reader of §7 should know, neither a defect:

1. *The small-m regime is degenerate in a way the proof never meets.* At b = 20 with the design of §5 and the
   strings of Lemma 4.1, M₀ ≤ 2 (m ≤ 72) gives identical block counts for all p middle states, so β_2 = … = β_q = 0
   and 𝔅 has rank 1; M₀ = 4 separates the states and 𝔅 is invertible; at M₀ = 8 (m = 288) two middle states coincide
   again, β_3 = 0 and 𝔅 has rank 18 (`x4_b20_m36.txt`, `x4_b20_m288.txt`; for M₀ = 16…128 all middle states differ).
   The proof's M₀ is ~10²¹, so this is harmless, but it shows that "the count map is solvable" is purely an
   asymptotic statement here.
2. *The measured defect stays inside the proved bound but is not yet flat in m.* At b = 20, ‖F(t⁰) − F^id(t⁰)‖₁ =
   180.5 (m = 144) and 277.2 (m = 288), max_j ‖γ_j‖₁ (slope of F − F^id) = 219.9 and 307.4. Lemma 7.3 bounds the
   first by 2p² + 5p + 25 = 842 for every m (the bound comes from Lemma 4.1's per-symbol rounding error < p − 2,
   which does not depend on m), so two points are consistent with it; they cannot confirm boundedness. The proof
   controls γ only through the box (2c₂/ρ ≈ 5.5·10¹⁹), about 10¹⁷ times the measured value, which is where the
   factor 1/ρ in m ≥ 24ιp²/ρ comes from.

**SLIP:** none in the statements I tested (the numeric constants of Prop. IC: min (p − 1)(A_l)_c = 0.5888 at b = 20
for prime p, claim 0.5773; p(A_l)_0 ≥ 6.853 (claim 6.83); p(A_*)_0 ≥ 1.029 (claim 1.02); for b ≥ 216 min
(p − 1)(A_l)_c = 0.80 at b = 220 (claim ≥ 0.5201); ι = 1127.4 ≤ 120p at b = 20).

My own false alarm, recorded so nobody repeats it: the first affineness run "failed" (`x3a`, 09:38) because my test
moved x_3 by 2P past the wall V − 3x_q = Θ (my V was minimal); with slack (and an assertion that every test point is
Θ-separated) it passes. The wall experiment shows exactly that behaviour.

## Why no witness (option (a) is impossible; measured)

- The rounding error of Lemma 7.6 is Σθ_jβ_j with |θ_j| ≤ P/2, so the switch budget is J = (p+1)(p+2)·B_*. With B_*
  computed from the actual slopes of real macro data: b = 6 (q = 6, m = 8, P = 125): B_* = 850, J = 35,700,
  n_s = 2pJ = 357,000, log₁₀ T > 1.29·10⁶; b = 8: n_s = 8.6·10⁶; b = 12: n_s = 8.3·10⁷ (`x10`). The root has more
  than T digits.
- (Estimate, not computed.) Without switches an exact solution needs the 2-dimensional integer kernel of an 8 × 10 system whose entries are
  ~P·m: its vectors are of the size of the denominators of t* (~(Pm)⁷), so V ~ 10¹⁸ even in base 8.
- At b = 20 the equal-count solution is outside the chamber of t⁰ for every m I could compute (m = 144: 961 order
  inversions); the proof needs m ≈ 3·10²³.
- So the largest honest end-to-end object is the assembly on a real root in base 8 (`x9`): lengths = kb, residue r
  from feasibility, v ∈ Λ and its d_c-decomposition (coefficients ~10⁵), with the switch step only modelled by the
  verified additivity of Lemma 6.6.

## `check.py`

Re-run 09:16 UTC: 13/13 PASS, output identical to `check_out.txt` up to timings (`checkB/rerun_check_out.txt`).
What it tests: T1–T3, T8–T11 arithmetic/IC/strings/lengths; T4/T5 structured roots with **random** square residues
(not the Lemma 4.1 strings) and K₀ = 3 coefficients; T6a switches with Definition 6.1 in the count formula; T6b one
switch on real integers with *searched small codes* and macro separation 2T + 3P + w (not Θ = 3T + 2w); T7 a base-8
analogue (IC fails there); T12 F vs an ideal map in base 8 with random marginals. What it does not test: the §5
design in a base where IC holds against the actual F (done here: b = 20, m = 144, 288); Lemmas 7.4–7.6 and §9 at
scale (nobody can); the composite comparison in aggregate (done here in the model: `x8`); Definition 4.2 from
Lemma 4.1 strings on real integers (done here: `x2`).

## What I did not check

- Lemmas 7.4–7.6 and §9 at their real scale (m ≈ 10²³, n_s ≈ 10⁶–10⁸); only ingredients and models.
- Real-integer runs of Definition 6.1 itself (T ≥ 10⁸); multi-switch additivity only in the count formula.
- Definition 6.1 in the count formula at b = 20 (did not finish in 600 s); at b ≤ 16 only.
- Lemma 1.1 position by position outside the bulk columns (only counts, and bulk positions).
- A line-by-line reading of the proofs (referee A's assignment); I read the statements and the proofs of §§6–7.
- Note: a process listing (`ps`) I ran at about 09:39 to find my own jobs displayed the command lines of
  referee A's jobs (part of a script computing IC). I did not open `checkA/` or `CHECK-A.md`; my IC code (`x6`)
  was written at 09:33, before that listing, and nothing from it was used.
