# Independent check of `CLT/PROOF.md` (check 2)

Checker: an Opus agent that did not write the proof, working alone. Started 2026-12-12 05:29 UTC, report written
05:41 UTC. Own scripts and outputs: `CLT/check2/` (`c1_params.py` … `c5_lemma3.py`, `*_out.txt`; all standard
library, `nice -n 19 timeout 300 python3 -I`).

## Verdict

| Statement | Verdict |
|---|---|
| Theorem A (six hypotheses) | **sound with one GAP** (Esseen is cited with a hypothesis the text does not check; repaired below at negligible cost) |
| Corollary A (180 (ln b)^(2/3) b^(−1/6), b ≥ 2^100) | **sound with the same GAP**, plus a numerical SLIP (0.0325 should be 0.0292) |
| Corollary A′ (stated constants, + 1.3/√b; \|σ_b² − c₀b\| ≤ 0.7) | **sound** (inherits the GAP through Corollary A) |
| Theorem B (all fixed moments converge) | **sound** (inherits the GAP only through "W ⇒ G") |

**No ERROR found.** Every inference I re-derived holds; the Lean statements are used exactly as stated.

## The statements as I would sign them

Notation as in PROOF.md: b mod 5 ≠ 1, b ≥ 2^100, ℒ = ln b, ℓ = ⌊log₂ b⌋, L = ⌊(b+3)/5⌋.

- **Theorem A.** Let Ω ≥ 1, q ≥ 2 even, ρ, j ≥ 1, λ = (161j + 53ρ + 4)(ℓ + 1), κ = 26(3j + ρ) + 1, η = 6λ + 2κ + 13,
  and assume (A1) q ≥ 4e²Ω²; (A2) j ≥ e²q, j ≥ ρℒ; (A3) b^ρ ≥ 5e(q+1)²(49.28Ω√b)^q; (A4) 3λ + κ + 2 ≤ L;
  (A5) η ≤ 0.001b; (A6) Ω ≤ 0.15√b, q ≤ 0.24b. Then for some integer g ∈ [b − η, b] with σ_g ≥ 0.3√b,
  sup_x |P_{I_b}(D ≤ μ_b + xσ_b) − Φ(x)| ≤ 3/b + (6.34·2^(−q) + 0.66/σ_g)/π + 3.048/Ω + 2η/(σ_g√(2π)) + 2.42η/σ_g²
  **+ (2Ω/π + 1/√(2π))·10e·b^(1−ρ)/σ_g** (the last term from the centring repair of the GAP; it is below 2^(−10^5)
  at the parameters of §4 and can be absorbed — the stated bound is then true up to that term, and Corollary A
  is unaffected because 178.2 < 180 leaves room).
- **Corollary A.** For every b ≥ 2^100 with b mod 5 ≠ 1 (the base 2^100 itself is ≡ 1 mod 5 and excluded):
  sup_x |P_{I_b}(D ≤ μ_b + xσ_b) − Φ(x)| ≤ 180 ℒ^(2/3) b^(−1/6). **It has content on its whole range**: the right
  side is 0.0292 at b = 2^100 + 1 and the expression 180 ℒ^(2/3) b^(−1/6) already drops below 1 at log₂ b ≈ 67.1.
- **Corollary A′.** As stated (extra 1.3/√b; |μ_b − (1 − e⁻¹)b| ≤ 1; |σ_b² − c₀b| ≤ 0.7 for b ≥ 10, true value
  ≤ 0.0207 on 10 ≤ b < 400 exactly and → 0.0191).
- **Theorem B.** As stated (qualitative, b → ∞ through b mod 5 ≠ 1).

## Findings, by seriousness

**GAP 1 — Esseen's inequality is cited without its mean-zero hypothesis (PROOF §6 [E], used in Lemma 9).**
Feller II §XVI.3 Lemma 2, as I recall its text, begins "Let F be a probability distribution *with vanishing
expectation* and characteristic function φ …" and requires γ (the transform of G′) to have γ′(0) = 0. PROOF §6
quotes the second condition but omits the first. In Lemma 9, F is the law of Z = (N − μ_N(g))/σ_g under P_R,
and E_R Z ≠ 0 in general (Lemma 7 with i = 1 only gives |E_R Z| ≤ 5e·B₂·b^(1−ρ)/σ_g = 10e·b^(1−ρ)/σ_g). So the
lemma is applied outside its stated hypotheses. (I could not consult Feller offline; if the edition used really
has no mean condition, this GAP disappears.) **Repair (I supply it):** put ε = E_R Z and Z′ = Z − ε. Feller applies
to Z′ against Φ. |ψ_{Z′}(u) − ψ_R(u)| = |e^(−iuε) − 1| ≤ |u||ε|, which adds ≤ 2Ω|ε|/π to the integral; and
sup_x|P(Z ≤ x) − Φ(x)| ≤ sup_x|P(Z′ ≤ x) − Φ(x)| + |ε|/√(2π). Total extra ≤ (2Ω/π + 0.4)·10e·b^(1−ρ)/σ_g, which
at ρ ≥ 5.9·10⁵ (b ≥ 2^100, §4) is < 2^(−10⁵). Alternatively cite the general Esseen inequality without a mean
condition (e.g. Petrov, *Sums of Independent Random Variables*, Ch. V §1, which needs ∫|F − G| < ∞, true for
bounded Z), but then its constant must be quoted from that source. The model's ψ (Lemma 5) has mean 0 exactly.

**SLIP 1 (PROOF line 38–39).** "At b = 2^100 the right side is 0.0325": it is **0.0292** (180·ℒ^(2/3)·b^(−1/6) at
b = 2^100 + 1: ℒ^(2/3) = 16.87, b^(−1/6) = 9.63·10⁻⁶). The computed left bound 0.0289 (= 178.18 ℒ^(2/3)b^(−1/6))
is right; the margin is 1 %, not 11 %. Also 2^100 ≡ 1 (mod 5), so "at b = 2^100" means the first admissible base.

**SLIP 2 (PROOF line 218).** The Lemma 12 term is (4.03/0.955)/√(2πe)·η/σ_g² = 1.02η/σ_g²; the text writes 2.42.
Conservative, harmless.

**SLIP 3 (NOTES.md line 35).** "Kolmogorov distance … (≈ 0.64/σ)": the measured values are 0.202/σ (0.0829·2.419
etc.; my c3 agrees to 4 digits). `check.py` itself says "≤ 0.56/σ", which is a pass threshold, not the value.

**SLIP 4 (check_out §1 Lemma 3).** The derivative bound is tested only on t ∈ [0.99b, b], while Lemma 3(b) claims
0 ≤ t ≤ b; my c5 tests the full range: max |f′| = 0.140 (at t ≈ 0.35b) for b = 10³, 10⁴, 10⁶ (claim 4.03).

**REMARK.** The audit's axiom printouts (`E/edge/audit/`, `logs/`) do not list four of the nine names used
(`card_I_ge`, `card_partial_le`, `block_mod`, `card_midE`); they are in the built modules, the sources contain no
`sorry`/`admit`/`axiom`, and `audit/build.log` has 0 occurrences of "sorry", so they are proved.

### Points the author asked me to attack first

- **Lemma 8 and (A3).** Re-derived: Taylor remainder |e^(iy) − Σ_{i<q}(iy)^i/i!| ≤ |y|^q/q!; the i = q term counted
  once; B_{i+1} ≤ (i+1)^(i+1), (i+1)^(i+1)/i! ≤ (i+1)e^(i+1); e²/0.3 = 24.63; Σ_{i≤q}(i+1)x^i ≤ (q+1)²x^q for x ≥ 1;
  the factor 2^q gives 49.28; Lemma 4 with 2k = q, q! ≥ √(2πq)(q/e)^q, eΩ/√q ≤ 1/2 by (A1); 1 + 2e/√(2π) = 3.169 ≤
  3.17; integral 2·3.17 = 6.34. Correct. (A3) at b = 2^100 + 1 with the exact ceilings: Ω = 157.2, q = 730,494,
  ρ = 591,702, j = 4.10·10⁷; ρℒ − ln RHS = 9.2·10⁶ > 0.
- **§4 arithmetic.** Every size bound re-derived by hand (each needs ℒ ≳ 61–69, true from 2^100, and is monotone in
  ℒ; B₁ increasing for ℒ > 4), and all six hypotheses evaluated numerically (Decimal, exact ceilings) at
  b = 2^k + {0,1,2} admissible, k ∈ {100, 101, 150, 200, 300, 1000, 3000}: all true; Theorem-A bound /
  (ℒ^(2/3)b^(−1/6)) = 178.18 (2^100), 177.70 (2^200), 177.33 (2^1000), 177.26 (2^3000). η/σ_b = 0.0115 at 2^100,
  1.7·10⁻⁷ at 2^200, 3.7·10⁻⁴⁷ at 2^1000: η = o(√b) and the single global centring μ_b is legitimate (Lemma 11 is
  deterministic for every root; the shift is paid once as η/(σ_g√(2π)) per side).
- **Lemma 2, case d = b.** Correct: deg G ≤ b − 1 because the x^b coefficients −b c_b + b c_b cancel; G(0) =
  A_g′(0) = b ≠ 0, so G ≢ 0; its b − 1 Rolle zeros (F′ = (1 − x)^(−b−1)G) exhaust it, so deg G = b − 1 exactly and
  A_{g+1} = xG has b simple non-positive zeros. Case d < b: F → 0 at −∞ gives the extra zero; leading coefficient
  (b − d)c_d ≠ 0. The recurrence A_{g+1} = x[(1 − x)A_g′ + bA_g] is right.

## Lean dependence

Sources read: `E/edge/Edge/{Defs,Occupancy,ResonanceK,Roots,Arith}.lean`; definitions of `Niceness.I`
(= `lengthRoots b 2 3`: n < b^rootBound with len(n²) + len(n³) = b) and `distinctLetters` (card of the toFinset of
the digits of n² ++ digits of n³) read in the conjectures' `Basic.lean`.

| Lean statement | What it says (all hypotheses) | Use in PROOF | Match |
|---|---|---|---|
| `binom_moment` (Occ:206) | b ≥ 2^100, ρ ≥ 1, `GoodFibre b j ρ σ s T n₀ G`, any K ≤ j, **any q**: \|Σ_{x<b^T} C(missing(n₀ + x b^s), q) − b^T C(b,q)(1 − q/b)^{#G}\| ≤ b^T C(b,q)[2b^(−ρ)(1 + q/b)^{#G} + 3C(#G, K)(q/b)^K] | Lemma 6 with K = j, s = λ, T = m − λ, n₀ = H b^m + a | yes. Confirmed "stronger than E2": no relation between q and j is required, only K ≤ j. Every GoodFibre clause checked under (P): p.1 ∈ {2,3}; λ + 2λ ≤ p.2; p.2 + κ + 2 ≤ 2m (resp. 3m); p.2 + 1 ≤ 3m − κ − 1 ≤ 3L − 6 ≤ b; 2λ + κ ≤ T ⟺ (P); residue via `block_mod` |
| `card_excE_le` (Res:155) | b ≥ 2^100, any j ρ σ: #excE·b^σ ≤ b^{lamE} | Lemma 10, σ_E = 1 (Thm A), 2k (Thm B) | yes |
| `card_I_ge` (Roots:84) | b ≥ 2^100, b mod 5 ≠ 1: b^(L−1) ≤ #I_b | Lemma 10 | yes |
| `card_partial_le` (Roots:100) | b ≥ 2, any m: #{n ∈ I_b : its b^m-block ⊄ I_b} ≤ 2b^m | Lemma 10 with m = L − 2 − h | yes |
| `card_block_fibres` (Roots:149) | block [H b^(s+T), (H+1)b^(s+T)) = ⊔_{a<b^s} {H b^(s+T) + a + x b^s : x < b^T} (counting form, any predicate) | Lemma 10, Lemma 7 (equal fibres) | yes |
| `block_mod` (Arith:165) | λ ≤ s: (H b^(s+T) + a) mod b^λ = a mod b^λ | Lemma 6, s = λ | yes |
| `card_midE` (Arith:171) | #midE λ κ s m = (2m − κ − 2 + 1 − (s + 2λ)) + (3m − κ − 2 + 1 − (s + 2λ)) (ℕ-subtraction) | g = 5m − 2κ − 2 − 6λ | yes; both brackets are non-negative under (P) |
| `distinct_vs_missing` (Roots:227) | b ≥ 2, n ∈ I_b, every p ∈ G is (2,t), t < 2L − 1 or (3,t), t < 3L − 2: b − missing ≤ D and D + #G ≤ (b − missing) + b | Lemma 11 | yes; hypothesis holds since 2m − κ − 2 ≤ 2L − 6 − κ |
| `mu_near` (Roots:294) | b ≥ 2, g ≤ b: −1 ≤ b(1 − 1/b)^g − b/e ≤ b − g | Lemma 3(d), g = b | yes |

Nothing is used that Lean does not give: no independence between blocks or fibres (only averages of equal-size
fibres), moments of every order are allowed by `binom_moment`, and the passage from middle digits to all digits is
exactly `distinct_vs_missing` (the same `missing`: values v < b at no position of G; zero-padded digits, which
are irrelevant here since all positions of G are below the true lengths).

## Probability, re-derived

- Lemma 1, 3(a): correct. Lemma 3(c),(d),(e): correct (c5: max |f(b) − c₀b| = 0.0207 at b = 10, exact rationals
  for 10 ≤ b < 400; 0.0191 for 400 ≤ b ≤ 10⁵).
- Lemma 4 (Bennett-type mgf bound, t² = 2k/e ≤ σ_g²): correct.
- Lemma 5: constants 7/12, 7/192, 0.519, 49/576·0.519 = 0.0442, 1/6 + 0.0221 ≤ 0.19, 0.405, 0.6533: correct.
- Lemmas 6, 7, 9, 10, 12 and the proof of Theorem A: correct (the "<" form, the complement 1 − Φ(w) = Φ(−w), the
  sandwich costing η/(σ_g√(2π)), |P_{I_b}(A) − P_R(A)| ≤ #(I_b∖R)/#I_b, R ≠ ∅).
- Theorem B: off-R contribution 3·3.3^(2k)b^(−k), on-R W = −(σ_g/σ_b)Z + δ with |δ| ≤ 2η/σ_b, Lemma 7 at i = 2k
  with ρ = k + 1 gives O_k(1/b): correct; [B] applies along any sequence b → ∞.

## Experiments (mine)

1. **Real zeros / Bernoulli law (c2).** Sign changes of A_g(−y) (exact integer evaluation on a log grid) =
   deg − 1 for (b, g) ∈ {10,20,30,60} × {b/2, b−1, b, b+1, 2b} and (100,100), (100,60), (120,120): all zeros real,
   simple, ≤ 0, deg = min(g, b). For b ≤ 60 roots bisected, p_i = 1/(1 + r_i): the Bernoulli convolution 1 + Σξ_i
   equals the exact law S(g,m)(b)_m/b^g to ≤ 1.4·10⁻¹⁶; Σp_i = E O − 1 to 6 decimals. (200,200) timed
   out at the 300 s limit (`check2/c2_big_out.txt`, EXIT=124): not checked numerically beyond b = 120.
2. **Model Kolmogorov distance (c3), (b, b) model, exact law:** b = 60, 120, 200, 500, 10³, 2·10³, 5·10³, 10⁴:
   0.0829, 0.0590, 0.0458, 0.0289, 0.0205, 0.0145, 0.0092, 0.0065 — i.e. **0.202/σ_b** throughout (half the largest
   atom, a lattice effect). The model bound the text's method gives (Lemma 5 + Esseen at Ω = σ/2) is ≈ 6.3/σ, 31×
   the truth; Corollary A's expression is 170–233 at these b (no content there, and none claimed).
3. **D(n) on I_b (c4),** 10⁵ uniform roots per base, every admissible b = 20…80 (49 bases; I_b empty for
   b ≡ 1 mod 5 confirmed): the sample mean is **below μ_b at every base**, by 0.02–0.26 (z from −2 to −51); the gap
   is larger at even b (b = 24: −0.26, z = −51) and shrinks with b; variance ratio 1.11 (b = 20) → 1.00 (b = 80).
   KS(empirical, model law) 0.048 (b = 20), 0.015 (60), 0.009 (80) vs sampling level 0.0043; KS(empirical, Φ) =
   0.175 → 0.075, tracking the model's own 0.145 → 0.072. Consistent with an O(1) edge shift, i.e. with the theorem
   (which allows η ≈ 10¹² at 2^100); nothing at these b can test the rate.
4. **Author's `check.py` re-run:** exit 0, output byte-identical to `check_out.txt`.

## Not checked

- Feller's exact wording (no library offline): GAP 1 is from memory of the text; the repair makes it moot.
- Billingsley Thm 25.12 wording (standard; used only qualitatively).
- The Lean proofs themselves (taken from `AUDIT.md`; I read statements and definitions, not proofs, and did not
  rebuild).
- Real-rootedness numerically beyond b = 120 (proof verified by hand for all b, g).
- Lemma 3(b)'s algebraic derivation of f′ line by line (the bound is checked numerically with a 30× margin).
