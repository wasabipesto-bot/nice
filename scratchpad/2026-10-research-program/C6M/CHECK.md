# C6M: independent check of PROOF.md

Checker: independent agent, 2026-12-14, 13:20–13:36 UTC. Working files: `C6M/check2/` (code, outputs); experiments
on eventeo under `~/research/c6mcheck/` (outputs copied back into `check2/`). I wrote every program from the
definitions in PROOF §1 and my own derivations; I did not import or run the author's `c6m_lib.py`, `check.py`,
`killtests.py` or `bitmap31.c`.

## Verdict

**The proof is correct as far as I can check it. No ERROR. No GAP that affects the theorem. Three SLIPs (cosmetic).**

Every lemma re-derived line by line agrees with the text (digit formulas including the middle-string carry rule
y + z ≥ p − 1, vertex form, injectivity, the counting identity, Wiener-norm bounds, the 13-piece decomposition and
T(ι), the conic Weil bound with constant 4, the exact main term, the final inequality). Every computation that is
part of the result was reproduced by independent code: D(n_k) = 6152, 98670, 394647 at k = 13, 17, 19 (exact big
integers), and |S₀ ∪ C₀| = 1,616,808,717 at k = 31 from a program that uses **only Lemma 2.1** (true digit =
⌊bW/p^m⌋ with W = G_l b^r mod p^m computed in 128-bit arithmetic: no carry rule, no quadratic digit formula), so
it confirms the author's count by a different route. The analytic range needs k₀ = 57 (ratio 1.269); the only
Mersenne exponent the analytic part must cover first is k = 61, where the ratio is 4.15, so the theorem has a
factor-4 cushion against any slip in the constants at the exponents it actually concerns.

## The theorem as I would sign it

Let k ≥ 13 with p = 2ᵏ − 1 prime, b = 2ᵏ (so k is an odd prime, k ∈ {13, 17, 19, 31, 61, 89, 107, 127, …}). Put
L = ⌊(b + 3)/5⌋, E = L − 3, h = ⌈7p/30⌉ + 4, d = ⌊p/10⌋ − 4, M = E − 3h + 3d, and in 𝔽_p
A = −(3/2)h² + (3/2)h − 1/8, B = −(3/2)d² − (3/2)d − 1/8, C = 6hd + 3hE + E(E − 1)/2 + (M + 1)²/4,
J = (C + B − 2A − 2)/9, T = (B − A − 1)/3 − J, with J, T ∈ [0, p) their least residues; U = ⌊b^{1/5}⌋ if
k ≡ 1 (mod 4), U = ⌊b^{2/5}⌋ if k ≡ 3 (mod 4); H = h + pJ + p²U, τ = d + pT and

  n_k = H·b^E + (b^E − 1)/p + τ  (= H·b^E + (1 + b + … + b^{E−1}) + τ).

**Theorem.** n_k ∈ I_b (n_k < b^L and ℓ_b(n_k²) + ℓ_b(n_k³) = b) and 4·D(n_k) ≥ 3b, where D(n) is the number of
distinct values in the base-b digit lists (no leading zeros) of n² and n³, i.e. `distinctLetters b n` of the
conjectures repository. n_k is computable from k in poly(b) bit operations. Proof: analytic for k ≥ k₀ = 57 (Weil's
bound for additive characters of rational functions on P¹ is the only citation); for k = 13, 17, 19, 31 by exact
computation (k = 31 using the proved Lemma 2.1 on the clean positions only).

I confirm k₀ = 57 (margin/error = 1.2692 at k = 57; < 1 at k = 56); since no 2ᵏ − 1 is prime for 32 ≤ k ≤ 60, the
analytic part is used from k = 61 on (ratio 4.154).

**What it says about the conjecture.** `conj6constructive` asks for one program that works for **every**
b ∈ ℬ = {2ᵏ : k ≥ 3, 4 ∤ k}. This theorem gives such roots only at the Mersenne-prime exponents k ≥ 13, which are
not known to be infinite, and the same root provably cannot work in general at composite 2ᵏ − 1 (the injectivity
Lemma 3.2 needs p prime; the author measures D = 0.570 b at k = 15). It also does not cover k = 3, 5, 7. It is
therefore **not** a proof of the constructive form, nor of the non-constructive form (which needs every large
admissible b). It is a new, complete result on an infinite-if-Mersenne-primes-are subfamily of ℬ.

**The conjecture's definitions, checked** (`conjectures/lean/NicenessConjectures/Basic.lean`, `Statements.lean`
l.149–155): `I b = lengthRoots b 2 3` = {n < b^{rootBound b 2 3} : len(n²) + len(n³) = b} with
rootBound = (b − 2)/5 + 1 = ⌊(b + 3)/5⌋ = L; `distinctLetters b n` = card of the toFinset of
`Nat.digits b (n²) ++ Nat.digits b (n³)` (no leading zeros). The proof counts only digits at positions < mE, which
are below ℓ(n^m) (Lemma 1.1), so its count is a lower bound for `distinctLetters`, and at k = 13, 17, 19 I computed
`distinctLetters` itself. n_k < b^L: case A n < b^{L−2/3}, case B n < b^{L−1/2} (Lemma 1.1). Lengths verified by big
integers at k = 13, 17, 19 and, at k = 31, certified from the top window (ℓ(n²) = 858,993,459 = 2L − 1,
ℓ(n³) = 1,288,490,189 = 3L − 1, sum = 2³¹).

## Findings

### ERROR

None.

### GAP

None that affects the theorem. Two places where the text relies on a check rather than a written argument, both
of which I re-did and found sound:

- **G1 (minor), Lemmas 2.3, 3.2, 7.2: the range conditions "linear in q, checked by `check.py` §A".** The text lists
  the endpoints but not each inequality. I re-derived each by hand in case A (e.g. 6h − 1 = 42q + 29 > p,
  6h + 2E − 25 = 54q + 1 < 2p; 3h + 3d + 12 = 30q + 15 > p; −2E − 6d − 1 = −30q + 27 > −p;
  p + M − 2(E − 12) − 1 = 12q − 1 ≥ 2; ζ₃ "below" end at the left of W₁ is q − 24 ≥ −1) and checked Lemma 7.2 by
  brute force (`budget.py`: for q = 24…32, 60, both cases, every v ∉ S*, the sets {r : ζ_i(r) > v}, {s : ζ_j(s) < v}
  equal the stated intervals, no clamping, one end fixed, outside W₁ ∪ W₂ no (above, below) pair; 13 pieces).
  Writing the ~20 inequalities into the text would close this.
- **G2 (minor), Lemma 8.1: "a cubic in q".** The argument in the text is complete (on W₂ no floors occur; on W₁ the
  window ends have fixed parity and ⌊(v − 12q − ·)/2⌋ depends only on the parity of v) and I re-derived the cubic
  from my own direct sums (interpolation at q = 30…33, agreement at q = 24…89, 151, 200, both cases; the same
  coefficients as the text).

### SLIP

- **S1, §8 last line:** "the constant comes from the 2·7 + 3·11 positions removed by the clean windows" – these
  are 47 positions, while the limit constant is −32.65 / −33.06; the constant also contains the lower-order terms of
  3|R||S₀′|/p and of Σ|Ω|. Cosmetic.
- **S2, Lemma 3.2:** "i = j = 2 … ⊂ (0, p)" is stated for X₂(r) + X₂(r′); the cross case 2 vs {1, 3} needs also
  X_o = 0, which follows (X_o² = −2·0) – implicit, fine.
- **S3, Lemma 5.4(ii) citation:** the hypothesis that makes the bound (m − 2 + Σdᵢ)√p valid is that every pole order
  dᵢ is prime to p (Swan conductor = dᵢ); the text derives "not of the form g^p − g + c" from 1 ≤ dᵢ < p, which is
  the same hypothesis in the form used here. Correct; just say "dᵢ prime to p" as the hypothesis of the cited form.

## Line-by-line re-derivation (summary)

1. **Lemma 1.1** — both cases re-derived; also n < b^L. Correct.
2. **Lemma 2.1** — n = (αb^E + β)/p since b ≡ 1 (mod p); X_lo ≤ b^{lE}(α + β)^m, α + β < p³(U + 2) ≤ b^{3+1/3}
   (A) or b^{3+1/2} (B), so (α + β)² < b⁷, (α + β)³ < b^{11}; the floor argument is right (δ < 1/p^m ⟺ X_lo < b^j).
   G₀ ≡ −β^m b^{−E} because p^m | X. Correct.
3. **Lemma 2.2** — (ii): bW = p³y + p²(y + z) + p(z + u) + u, remainder ≤ 2p³ − p − 1 < 2p³; the three cases are right.
   (iii) checked for negative t ((1 + p)^{−1} ≡ 1 − p + p², binom(−1, 2) = 1).
4. **Lemma 2.3** — all five strings re-derived by me:
   square top 2h + r (u = 1, z = 2h + r ≤ p − 2); square bottom −1 + (2d + E − r)p = (p − 1) + (2d + E − r − 1)p,
   u = p − 1, z ≥ 1, digit z + 1 = 2d + E − r; cube top α³b^r ≡ 1 + (3h + r)p + (3J + 3h² + 3hr + binom(r,2))p²;
   cube middle G₁ ≡ −2 + Mp + Np² (α³b^E ≡ 1 + (3h + E)p + (3J + 3h² + 3hE + binom(E,2))p²,
   3α²β ≡ −3 + (3d − 6h)p + (3T + 6hd − 6J − 3h²)p²), G₁b^r ≡ −2 + (M − 2r)p + (N + Mr − r(r − 1))p², so
   u = p − 2, z = p + M − 2r − 1 ≥ 12q − 1, y = y₂ and, at y + z = p − 1, c = [p(z − 1) ≥ 2] = 1: **the middle rule
   is y + z ≥ p − 1, as the author says**; cube bottom −β³b^s ≡ 1 + (s − 3d)p + (3d² − 3T − 3ds + binom(s,2))p²,
   z = p + s − 3d ∈ [15q + 15, p − 2]. All five agree with the text.
5. **Lemma 2.4** — the three completions of the square and the two linear equations for J, T re-derived. Correct.
6. **Lemma 3.2** — p ≡ 7 (mod 8) for k ≥ 3, so (−1/p) = (−2/p) = −1; every sum/difference range re-derived in case A
   (above) and B. Correct.
7. **Lemma 4.1** — the two-preimage argument and the identity are right; the integer condition y ≤ p − 2 is handled
   in Ω (Lemma 7.1). Measured exactly at k = 13, 17, 19, 31 (below).
8. **Lemmas 5.1–5.3** — csc x ≤ 1/x + x/(6 − x²) from sin x ≥ x − x³/6; Σ over a ≤ m; H_m ≤ ln m + γ + 1/(2m).
   Interval/progression: |1̂_P(ξ)| ≤ 1/(p sin(πξ/p)), so Σ_{ξ≠0} ≤ λ_p with **no additive constant** (the
   constant c of the classical (4/π²)ln p + c form does not enter; λ_p is used as defined and bounded by λ̄_p,
   valid for every odd p). Correct.
9. **Lemma 5.4 (Weil).** The standard statement as I know it (Weil 1948; Bombieri 1966, Thm. 5 in the curve form;
   Perel'muter 1969; e.g. also Moreno–Moreno 1991 for P¹): C smooth projective geometrically irreducible of genus g
   over 𝔽_p, f ∈ 𝔽_p(C) with poles at m geometric points of orders d₁, …, d_m, each prime to p; then
   |Σ_{P∈C(𝔽_p), P not a pole} e(f(P)/p)| ≤ (2g − 2 + m + Σdᵢ)√p (the degree of the Artin–Schreier L-function;
   check: a polynomial of degree d on P¹ gives (d − 1)√p). Non-rational poles count with their geometric points.
   On the conic: Q̄ smooth (diagonal, p odd), has 𝔽_p-points (#Q = p ∓ 1), so Q̄ ≅ P¹ over 𝔽_p, g = 0. W = 0 meets Q̄
   in two distinct geometric points; u = U/W, v = V/W have simple poles there and nowhere else. γ ≠ 0: order 2 at
   both, bound (0 − 2 + 2 + 4)√p = 4√p, sum over Q̄(𝔽_p) minus poles = sum over Q. γ = 0: f = u(α + βV/U); both
   poles order 1 → 2√p; one pole (only if ρ = ∓α/β ∈ 𝔽_p) → f has degree 1, the full sum is 0 and |sum over Q| ≤ 1.
   α = β = 0 ≠ γ: f = γa u², order 2 at both. The phase of Lemma 7.1 is αU + βV + γa_iU² + const with
   r = U − x_i, s = V − x_j (translations), so Lemma 5.4(ii) applies to every ξ ≠ 0. **The constant 4 is right.**
   Measured: exhaustive at p = 23, 31, 47 (all (α, β, γ) ≠ 0, all four (a, a′) types): max |S|/√p = 3.51, 3.50, 3.70;
   γ = 0 alone ≤ 1.93 (consistent with 2√p); at the real conics k = 13, 17, 19 (random and the three unit
   frequencies): 2.53, 2.61, 2.31.
10. **Lemma 6.1** — Fourier completion in r (‖1_R‖_A ≤ |R|/p + λ, |R| ≤ p/5) and two intervals for S₀′ (2λ). Correct.
11. **Lemma 7.1** — the bijection Q_ij → {y_j(s) ≡ y_i(r) + 1} (a_jV² − a_iU² = 1); F = 1 exactly under the N_ij
    conditions (y ≤ p − 2 makes the congruence an integer equality; c_i = 1 ⟺ ζ_i ≥ p − y; c_j = 0 ⟺ ζ_j ≤ p − 2 − y).
    Main term |Ω|#Q/p³ ≤ |Ω|(p + 1)/p³. Correct.
12. **Lemma 7.2** — windows, interval formulas, no clamping, one fixed end, 13 pieces (3 on W₂; on W₁ 2 + 4×2),
    (2,1), (3,1) empty, |P| ≤ p/10: re-derived and brute-forced (G1).
13. **Lemma 7.3** — Ĝ(α, β, γ) = p⁻²(1_P g_α h_β)^(γ); for α ≠ 0, g_α is two characters of y with coefficients of
    modulus 1/(2 sin(πα/p)) — this needs a(y), a′(y) ≡ affine in y mod p on P, which holds also for the slope-½
    ends because e(·/p) of an integer depends only on its residue; Σ_{α≠0} csc(πα/p) = pλ. α = 0: g₀ monotone,
    ≤ |R| ≤ p/5, layer-cake into ≤ |R| sub-progressions. T(ι) = λ²(λ + ι) + (2/5)λ(λ + ι) + (1/25)(λ + ι)² is right.
    Measured with exact separable DFTs at p = 41, 61 (65 random pieces, all end types incl. parity classes and ½-slopes):
    max Σ_{ξ≠0}|Ĝ| / T(ι) = 0.348.
14. **Lemma 7.4** — 13 pieces × 4√p × T(0.1), T increasing in ι and λ. Correct.
15. **Lemmas 8.1, 8.2** — re-derived the closed forms from my own direct sums (G2); 1125p³(M − 847p/1125 + 34) after
    q = 24 + x has coefficients A: 291298531868, 48189699960, 2489382450, 41134500, 0; B: 103002684923,
    25411445880, 1563084675, 28468125, 0 — identical to the text, all ≥ 0. 847/1125 − 3/4 = 13/4500.
16. **Theorem 9.1** — D ≥ M(q) − 6λ(λ + 0.2)√p − 52√p·T(0.1); recomputed below; the k ≥ 1000 tail (λ̄ ≤ 0.45k,
    T ≤ 1.03λ³ and 6λ(λ + 0.2) ≤ 0.31λ³ for λ ≥ 20, margin ≥ 0.0028·2ᵏ) re-derived; 57 ≤ k ≤ 1000 evaluated at
    every k (60-digit Decimal): ratio > 1 and strictly increasing.

## Error budget, recomputed (`check2/budget.py`, Decimal, 60 digits)

λ̄ = (2/π)(ln m + 0.5773 + 1/(2m)) + π/(4(6 − π²/4)), m = (p − 1)/2; Err_P = 6λ̄(λ̄ + 0.2)√p, Err_N = 52√p·T(0.1);
margin = (13/4500)p − 34.75.

| k | λ̄ | T(0.1) | Err_P | Err_N | margin | margin/Err |
|---|---|---|---|---|---|---|
| 55 | 24.4185 | 14883 | 6.846·10¹¹ | 1.4690·10¹⁴ | 1.0408·10¹⁴ | 0.7052 |
| 56 | 24.8598 | 15698.5 | 1.003·10¹² | 2.1913·10¹⁴ | 2.0817·10¹⁴ | 0.9456 |
| **57** | 25.3010 | 16543.2 | 1.4696·10¹² | 3.2657·10¹⁴ | 4.1633·10¹⁴ | **1.2692** |
| **61** | 27.0661 | 20224.9 | 6.7238·10¹² | 1.5970·10¹⁵ | 6.6613·10¹⁵ | **4.1537** |
| 89 | 39.4217 | 62105.3 | 2.3316·10¹⁷ | 8.0346·10¹⁹ | 1.7881·10²⁴ | 2.219·10⁴ |
| 107 | 47.3646 | 107472 | 1.7218·10²⁰ | 7.1187·10²² | 4.6875·10²⁹ | 6.569·10⁶ |
| 127 | 56.1900 | 179117 | 2.4798·10²³ | 1.2149·10²⁶ | 4.9152·10³⁵ | 4.037·10⁹ |

All agree with the text's table. Err_N is 99.55 % of the error at k = 57.

## The computations (audit)

| quantity | author | checker (independent code) |
|---|---|---|
| k = 13: n ∈ I_b, (ℓ(n²), ℓ(n³)) | (3277, 4915) | (3277, 4915), n < b^L |
| k = 13: D(n) exact | 6152 | **6152** (3b/4 = 6144) |
| k = 17: D(n) exact | 98670 | **98670** (98304); lengths (52429, 78643) |
| k = 19: D(n) exact | 394647 | **394647** (393216); lengths (209715, 314573) |
| clean union |S₀ ∪ C₀| at 13, 17, 19 | 6132, 98653, 394627 | 6132, 98653, 394627 (from true big-integer digits, and again from Lemma 2.1 alone) |
| formula mismatches on clean ranges, 13/17/19 | 0 | 0 (my own formulas vs true digits, all positions) |
| k = 31: |S₀ ∪ C₀| | 1,616,808,717 | **1,616,808,717** (3b/4 = 1,610,612,736; 0.752885 b), 0 pre-carry repeats; carries per string 343597374, 257698026, 257698031; 6 min on eventeo |

**k = 31, method.** `check2/cnt.c`: for each string l, W₀ = G_l mod p^m from exact big integers (`gen.py`:
G = α², −β²b^{−E} mod p²; α³, α³b^E + 3α²β, −β³b^{−E} mod p³), then W ← bW mod p^m and digit = ⌊bW/p^m⌋ in
unsigned 128-bit arithmetic (bW < 2¹²⁴). This uses Lemma 2.1 only (which I re-proved); it does not use the residue
formulas, the carry rules or the recurrences of `bitmap31.c`. A bitmap of 2³¹ bits gives the union. The same program
also measures pre-carry repeats (y = ⌊W/p²⌋), P_i, N_ij and the identity of Lemma 4.1. Validated at k = 13, 17, 19
against the big-integer counts (identical).

**k = 31, digit formulas against true digits** (`check2/win.py`, outputs `win.out`):
- (a) low window: n ≡ (1 + b + … + b^{W−1}) + τ (mod b^W); exact low W = 4000 digits of n², n³: square bottom string
  (3993 clean positions) and cube bottom string (3989): 0 mismatches.
- (b) top window: n_t = H·b^G + (1 + … + b^{G−1}) = ⌊n/b^{E−G}⌋, G = 4000; n^m ∈ [n_t^m, (n_t + 1)^m)·b^{m(E−G)};
  all positions where both ends agree are certified: square top string (3997 positions), cube top string (3995):
  0 mismatches; the certified lengths are 2L − 1 and 3L − 1.
- (c) exact digit oracle digit_j(n^m) = ⌊X/(p^m b^j)⌋ mod b from X mod (p^m b) above j and ⌊c_{l*}/b^g⌋ below
  (exact: the lower terms below l* sum to < 1); validated against every digit of n², n³ at k = 13 (8192) and
  k = 17 (131072): 0 mismatches; against windows (a), (b): 0. At k = 31, all five strings, 4000 positions at each end
  plus 20000 random clean positions each (28000 per string, 140000 total): 0 mismatches. Beyond the clean ranges
  the formulas first fail at r = E − 5, E − 4, E − 7, E − 7, E − 6 (square top, bottom, cube 1, 2, 3), i.e. the
  windows w = 7, 11 are sufficient and not tight, as the author says.

## Measured quantities against the bounds of the lemmas

| k | P_i dev / Lemma 6.1 bound | inner Gauss sums / √p(|R|/p + λ) | conic sums / √p (bound 4) | Σ N_ij − main (/√p) | Σ N error bound 52√pT(0.1) |
|---|---|---|---|---|---|
| 13 | ≤ 3.4·10⁻³ (devs +0.25, −13.75, +21.25; bound 6332) | ≤ 0.124 | ≤ 2.53 | 55 − 58.5 (−0.04) | 1.0·10⁶ |
| 17 | ≤ 2.2·10⁻³ (−83, +92, −14; bound 42718) | ≤ 0.098 | ≤ 2.61 | 936 − 932.3 (+0.01) | — |
| 19 | ≤ 1.3·10⁻³ (−49, +134, −28; bound 106199) | ≤ 0.076 | ≤ 2.31 | 3744 − 3728.5 (+0.02) | — |
| 31 | ≤ 6.4·10⁻⁴ (+5281, +11424, −8194; /√p +0.11, +0.25, −0.18; bound 1.80·10⁷) | — | — | 15,270,312 − 15,270,995.0 (−0.015) | 6.6·10⁹ |

Per-pair N_ij at 13, 17, 19 are in `check2/k13.out`, `k17_19.out` (max |N_ij − main|/√p = 0.034, 0.039, 0.048),
identical to the author's. At k = 31: N(1,·) = 1431629, 4531709, 4056419; N(2,·) = 0, 1377916, 1088029; N(3,·) = 0, 1564387, 1220223; predicted M(q) = 1,616,816,543.8 against the count 1,616,808,717 (−0.17√p). Pre-carry repeats: 0 at 13, 17, 19, 31. The identity |C₀ \ S₀| = Σ#{δ ∉ S₀} − ΣN_ij
holds exactly at 13, 17, 19, 31.

## What I did not check

- The Weil bound itself (cited; I checked only its form, hypotheses and the pole count, and numerically at small p).
- Lucas–Lehmer for k ≤ 56 (I used the known list of Mersenne exponents 2, 3, 5, 7, 13, 17, 19, 31, 61, 89, 107, 127).
- The author's own scripts line by line (I wrote my own instead); the other 63 members of the family; the outside
  answer files beyond what the proof uses; composite k (not claimed).
- Lemma 7.3 numerically only at p = 41, 61 (random pieces), not on the actual pieces at p ≥ 8191 (a p³ DFT).
- The RAM cost model of `conj6constructive` in detail (computing n_k is plainly polynomial in b).

## Files

`check2/mine.py` (big integers, D, formulas, lemma quantities; `k13.out`, `k17_19.out`), `gen.py` + `cnt.c` (Lemma
2.1-only count; `cnt17_19.out`, `cnt31.out`), `win.py` (k = 31 windows and oracle; `win.out`), `budget.py`
(main terms, Lemma 7.2 brute force, budget; `budget.out`), `smallp.py` (conic and piece tests; `smallp.out`),
`meas.py` (character sums; `meas13.out`, `meas.out`), `main31.py` (k = 31 main terms; `main31.out`).
