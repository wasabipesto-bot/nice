**VERDICT: PROVED AS STATED** (with an explicit constant: R ≤ 4·16^N + 4^N, N = number of tested cube positions; the source's argument gives 4·64^N + 8^N). Theorem 4: **PROVED** (read; elementary reduction checked line by line).

# Theorem 3 (no long progressions with affine cube digits): referee report

Written 2026-12-22 06:39 UTC by an independent referee (no subagents). Source: `ADVISOR/2026-12-22-wall.astra63-2.txt`
§1.1 (Theorem 3), §1.2–1.3 (corollaries), §2.2 (Theorem 4). Definitions: `DAN12/README.md` (I_b, L). Code and
outputs: `WALL/nogo/t3.py`, `WALL/nogo/t3.out` (run on the M4, `~/claude/wall-b/`). The files
`ADVISOR/2026-12-22-wall.md` and `ADVISOR/2026-12-22-wall-tests/` were not read before this report was written.

## 1. The statement

Notation. b ≥ 2; d_j(x) = ⌊x/b^j⌋ mod b; ℓ(x) = number of base-b digits; I_b = {n : ℓ(n²) + ℓ(n³) = b}. On I_b
both ℓ(n²) and ℓ(n³) are constant (their sum is fixed and each is nondecreasing in n), every root has L digits,
ℓ₃ := ℓ(n³) ≤ 3L. H = b^L.

**Affine digit sequence.** A finite sequence f(0), …, f(R−1) in {0, …, b−1} is *affine* if there are real A, C with
f(v) = ⌊A + Cv⌋ mod b for every v. (This contains: constant digits; digits of an integer progression c + ev at a
fixed position, with all carries, A = c/b^j, C = e/b^j; integer-affine residues (c + ev) mod b.)

**Theorem 3 (as proved here).** Let b ≥ 2, p ≥ 0 an integer, and n_v = a + tv (0 ≤ v < R) with integers a ≥ 1,
t ≥ 1 and a ≥ b^p/3. Let N = ℓ(n_{R−1}³) − p. Suppose that for every j ≥ p the sequence v ↦ d_j(n_v³) is affine
(each j with its own A_j, C_j). Then

  R ≤ 4K² + K, K = 4^N.

**For roots.** If every n_v ∈ I_b and p ≤ L − 1, then a ≥ b^{L−1} ≥ b^p > b^p/3, N = ℓ₃ − p ≤ 3L − p, so
R ≤ 4·16^{3L−p} + 4^{3L−p} = 2^{O(b)}. With p = ⌊αL⌋ and L = ⌊(b+3)/5⌋ this is 2^{(4(3−α)/5)b + O(1)}, and since
log H = L ln b ~ (b/5) ln b, 2^{O(b)} = H^{O(1/ln b)} = H^{o(1)}. Covering I_b (|I_b| ≥ c·b^{L−1/2} in each of the four
residue classes b mod 5 ∈ {0, 2, 3, 4}; I_b = ∅ when b ≡ 1) by such progressions needs |I_b|/R = H^{1−o(1)} of them.

**Range where it is not vacuous.** R ≤ |I_b| < H always; the bound beats it only when 4·16^N < H, i.e. (with
N ≈ (3−α)b/5) when log₂ b > 4(3 − α): b > 2^{12−4α} (b > 4096 for α → 0, b > 256 for α → 1). With the source's
eight colours per digit the threshold is log₂ b > 6(3 − α), b > 2^{18−6α}. At every base where roots can be
enumerated the statement is vacuous; numerically only its mechanism can be tested (§3).

**Strongest vs weakest reading.** The source fixes α < 1 and says "large b"; the proof needs neither: it holds for
every b ≥ 2 and every p ≤ L − 1 (and beyond, for any a ≥ b^p/3). The weakest reading the source could mean (integer
affine residues (c + ev) mod b per digit) is a special case. A stronger hypothesis-weakening is also proved (§2,
Remark): the digit may be ≡ c_j + e_j v + ε_j(v) (mod b) with integer c_j, e_j and an *arbitrary* "carry" pattern
ε_j taking at most w values; then R ≤ 4K² + K with K = (2w)^N.

## 2. The proof, checked and made self-contained

**Lemma A (affine digits on additive quadruples).** Let f(v) = ⌊x(v)⌋ mod b, x(v) = A + Cv. Colour v by the pair
(χ₁, χ₂) = ([2f(v) ≥ b], [2{x(v)} ≥ 1]) (which half of the alphabet, which half of [0,1) holds the fractional
part). If v₁ + v₂ = v₃ + v₄ and the four indices have the same colour, then f(v₁) + f(v₂) = f(v₃) + f(v₄).

*Proof.* x(v₁) + x(v₂) = x(v₃) + x(v₄), so Φ := ⌊x₁⌋ + ⌊x₂⌋ − ⌊x₃⌋ − ⌊x₄⌋ = −({x₁} + {x₂} − {x₃} − {x₄}). The
four fractional parts lie in one half-interval of length ½, so |Φ| < 1, and Φ is an integer: Φ = 0. Hence
f₁ + f₂ − f₃ − f₄ ≡ 0 (mod b). The four values lie in one half of {0, …, b−1}, of size ≤ ⌈b/2⌉, so
|f₁ + f₂ − f₃ − f₄| ≤ 2(⌈b/2⌉ − 1) ≤ b − 1 < b, hence it is 0. ∎

*Against the source.* The source uses four quarters of the alphabet and two halves of [0,1) (8 colours): first
|f-sum| ≤ 2(⌈b/4⌉ − 1) with the congruence to {−1, 0, 1} forces the integer value into {−1, 0, 1}, then the
fractional colour removes the ±1. Correct, but the quarter split is not needed once the fractional colour is
applied first (4 colours suffice). **Filled gap (minor):** the source's sentence "the discrepancy … is an integer
strictly between −2 and 2" is right (each fractional part is in [0,1)); the order of the two colour steps is
immaterial for the 8-colour version. No error.

*Remark (carries as arbitrary patterns, proved).* If instead f(v) ≡ c + ev + ε(v) (mod b), c, e integers, ε taking at
most w values, colour by (ε(v), [2f(v) ≥ b]): on a monochromatic quadruple the ε-terms cancel and (c + ev) cancels,
so f₁ + f₂ − f₃ − f₄ ≡ 0 (mod b) and the half colour gives 0. So 2w colours per digit.

**Lemma B (pigeonhole into a non-Sidon colour class).** Colour v ∈ [0, R) by the vector of its colours at the N
positions p, …, p + N − 1 (positions ≥ p + N are 0 for every n_v³, hence constant, uncoloured): at most K = 4^N
classes. If R > 4K² + K, some class Q has |Q| = m ≥ R/K > 4K + 1, and m(m−1)/2 > 2R − 3 ≥ the number of possible
sums v₁ + v₂ (v₁ < v₂ in [0, R): sums in [1, 2R − 3]). So two distinct pairs {v₁ < v₂} ≠ {v₃ < v₄} in Q have the
same sum. They have four distinct elements (v₁ = v₃ forces v₂ = v₄; v₁ = v₄ forces v₂ = v₃ < v₄ = v₁ < v₂).
*Checked:* m ≥ R/K and m(m−1) ≤ 4R − 6 give (R/K)(R/K − 1) < 4R, i.e. R < 4K² + K. The source's "R = O(K²)" is this.

**Lemma C (equal digit pair-sums give a small cube difference).** If for every j ≥ p, d_j(N₁) + d_j(N₂) =
d_j(N₃) + d_j(N₄) (N_i = n_{v_i}³), then ⌊N₁/b^p⌋ + ⌊N₂/b^p⌋ = ⌊N₃/b^p⌋ + ⌊N₄/b^p⌋ (multiply the digit identities by
b^{j−p} and sum over p ≤ j < p + N), so |N₁ + N₂ − N₃ − N₄| < 2b^p (the four remainders lie in [0, b^p)). ✓

**Lemma D (the cubic identity).** With S = v₁ + v₂ = v₃ + v₄, P₁₂ = v₁v₂, P₃₄ = v₃v₄:
N₁ + N₂ − N₃ − N₄ = −3t²(2a + tS)(P₁₂ − P₃₄). *Re-derived:* (a + tv)³ = a³ + 3a²tv + 3at²v² + t³v³; the constant and
linear terms cancel; v₁² + v₂² − v₃² − v₄² = −2(P₁₂ − P₃₄); v₁³ + v₂³ − v₃³ − v₄³ = (S³ − 3SP₁₂) − (S³ − 3SP₃₄) =
−3S(P₁₂ − P₃₄); total −6at²(P₁₂ − P₃₄) − 3t³S(P₁₂ − P₃₄). ✓ Distinct pairs with one sum have distinct products
(they are the root pairs of X² − SX + P), so |P₁₂ − P₃₄| ≥ 1 and |N₁ + N₂ − N₃ − N₄| ≥ 3t²(2a + tS) ≥ 6a ≥ 2b^p,
contradicting Lemma C. ∎ (Theorem 3: Lemma A at each position on the class Q, then Lemmas B–D.)

*Against the source.* "|·| ≥ 6at² ≥ 6H/b" uses a ≥ b^{L−1} (a root has L digits) ✓; "for fixed α < 1 and large
b, 6H/b > 2b^p" holds for every b as soon as p ≤ L − 1 (3b^{L−1} > b^p). No gap.

**Corollary §1.2 (the band [p, p + L) alone, with diameter D = t(R−1) under 6HD² + 2b^p < b^{p+L}).** Checked:
monochromatic quadruples give equal pair sums of ⌊N/b^p⌋ mod b^L, so N₁ + N₂ − N₃ − N₄ = Mb^{p+L} + r, |r| < 2b^p;
|N₁ + N₂ − N₃ − N₄| = 3t²(2a + tS)|P₁₂ − P₃₄| ≤ 3t²·2H·(R−1)²/4 = 1.5·HD² ≤ 6HD² (|P₁₂ − P₃₄| =
|(v₃−v₄)² − (v₁−v₂)²|/4 ≤ (R−1)²/4; 2a + tS ≤ 2·max n < 2H), so M = 0 and Lemma D gives the contradiction. Proved,
with K = 4^L: R ≤ 4·16^L + 4^L. Note D < b^{p/2}/√6 is forced by (2) itself, so this corollary says something only
when 4·16^L < b^{p/2}, i.e. roughly log₂ b > 8/α.
**Corollary §1.3 (k bands as single letters of alphabet b^{h_i})**: the same proof with alphabet size b^{h_i}
(Lemma A's half colour still gives |f-sum| ≤ b^{h_i} − 1): R ≤ 4·16^k + 4^k. Proved.

**Where the Sidon step could miss a family (task item 2), each examined:**
- *Common difference a high power of b:* the proof uses only t ≥ 1 (Lemma D's lower bound 3t²(2a + tS) ≥ 6a);
  large t only makes the difference larger. Covered. (The source's §1.2 large-step escape concerns the band alone
  without the localisation (2); there |N-difference| can be a nonzero multiple of b^{p+L}; confirmed numerically,
  §3 C.)
- *Digits affine modulo b with carries:* ⌊A + Cv⌋ mod b already is "affine with carries" (C non-integer); an
  arbitrary bounded carry pattern is covered by the Remark (2w colours).
- *Not covered (not claimed):* progressions on which only some positions ≥ p are affine; piecewise-affine digits
  with a growing number of pieces; non-arithmetic families (e.g. quadratic progressions of roots); positions
  p ≥ L with a ≈ b^{L−1} (there 6a < 2b^p is possible; §3 A finds monochromatic-type coincidences at p = L).
- *Is the hypothesis ever nearly met?* At small bases the longest all-affine progressions have length 3–4 (§3 B),
  so the statement is far from tight there; this neither supports nor threatens it (it is vacuous there).

## 3. Numerical checks (own code, `WALL/nogo/t3.py`, seed 1, M4, standard-library Python)

Bases b ∈ {10, 12, 13, 14, 15, 17, 18, 19, 20, 22, 23, 24, 25}; I_b by bisection on ℓ(n²) + ℓ(n³).

- **A. The core coincidence (Lemmas C–D) on random progressions of roots** (40 progressions of length 12 per base
  and per p, t drawn from {1, 2, 3, b, b^{⌊L/2⌋}, random}; 3,800 additive quadruples each): for every base and every
  p ≤ L − 1, **0** quadruples with equal digit pair sums at all positions ≥ p, and 0 with equal ⌊N/b^p⌋ pair sums
  (60 rows, all zero). At p = L (outside the theorem) coincidences occur: b = 12: 5 digitwise / 6 floor; b = 17:
  2 / 18; b = 22: 1 / 14. So the threshold p ≤ L − 1 is not an artefact. (This is the source's Test D, extended.)
- **B. Longest all-affine progressions** (exact rational feasibility test for ⌊A + Cv⌋ mod b: the lift is forced
  once ⌊C⌋ mod b is chosen from the first difference, then an open interval for C is checked; every found form
  verified digit by digit; 150 random starts × 13–15 steps t ∈ {1, 2, 3, 7, b−1, b, b+1, b², …, b^{L−1}, 4 random}
  per base, p ∈ {0, ⌊L/2⌋, L − 1}, extension capped at 60): maximum length **4** (b = 12, 13, 18, 23), otherwise 2–3.
  For every family of length ≥ 4 (13 families) the colour classes of Lemma A were computed from the found (A_j, C_j)
  and all were Sidon sets (0 failures). The bound 4·16^N + 4^N is 4.2·10⁶ at b = 10 and grows from there: vacuous,
  as stated in §1.
- **C. The large-step escape for the band alone** (t = b^{⌈(p+L)/2⌉}): where I_b is long enough (b = 15, 20, 22, 23,
  24, 25) the band [p, p + L) is affine along the whole progression in 20/20 random starts, lengths up to R = 411
  (b = 25, p = 1), i.e. the full length of I_b at that step; consistent with the source (the corollary needs the
  localisation (2), which these progressions violate).

## 4. What is not checked

- Nothing about "the coarse blocks of Theorem 1" (Theorem 1 is in `.astra63-1.txt`, not refereed here): the
  claim D = O(H^{α/3}) for those blocks, used to say they satisfy (2), was not checked.
- §1.4 (the low-residue scale change) is a heuristic discussion, not a theorem; not refereed.
- Theorems 5 and 6 (nearly linear reduction, realisation by square slopes) were not checked.

## 5. Theorem 4 (#P-hardness of the one-form product sum): read, verdict PROVED

Statement read: for an integer C and Boolean tables h_j, computing S = Σ_{0≤u<T} Π_j h_j(d_j(Cu)) is #P-complete,
already with zero intercept, with base and number of positions polynomial in the formula; also with Θ(b) positions.

Checked: u = Σ x_i b^i (i < n), T = b^n; C = 1 + Σ_ℓ (b^{D_ℓ−i₁} + 2b^{D_ℓ−i₂} + 4b^{D_ℓ−i₃}), D₁ > 2n, D_{ℓ+1} − D_ℓ > 2n.
Then Cu = u + Σ_ℓ (shifted copies of u, 2u, 4u). The low copy occupies positions [0, n) and no shifted copy reaches
below D₁ − n > n, so d_i(Cu) = x_i for i < n for **every** u < b^n (no carry into the low block from above);
weights 1[x ∈ {0,1}] there kill non-Boolean u. For Boolean u, the three copies for clause ℓ occupy
[D_ℓ − n, D_ℓ + n), disjoint from other clauses' windows; each position there carries x_{i₁+δ} + 2x_{i₂+δ} + 4x_{i₃+δ} ≤ 7,
so with b ≥ 8 no carry occurs and d_{D_ℓ}(Cu) = x_{i₁} + 2x_{i₂} + 4x_{i₃} exactly. The weight at D_ℓ rejects the one
falsifying triple; all other weights 1. So S = #SAT. Parsimonious, no witnesses. Positions used O(nM); padding with
trivial weights to Θ(b) positions with b = Θ(nM) is fine; tables have b entries, poly size. Membership in #P (as a
counting problem over u < T with polynomial-time checkable products) is immediate. **No gap.** (Remark: hardness is
for arbitrary weight tables and engineered multipliers; it says nothing about the weights arising from niceness.)
Theorems 5–6 (the 2^{Ω(b/log log b)} conditional bound and the square-slope realisation): **not checked**.

## 6. Comparison with the consultation log (read after §§1–5 and the tests were written)

`ADVISOR/2026-12-22-wall.md` and `ADVISOR/2026-12-22-wall-tests/t3.out` read at 06:43 UTC. Agreement: Theorem 3's
proof correct; Theorem 4 correct; Theorem 6's test E verified there. Disagreements, both minor:
(1) the log says the theorem "bites only for p < L − 1"; the proof covers p = L − 1 as well (6a ≥ 6b^{L−1} > 2b^{L−1}),
and the first failures of the underlying coincidence appear at p = L (§3 A). (2) The log calls the source's test D
"verified, but powerless" because its control also gave 0; the control here (p = L, outside the hypothesis) does
produce coincidences at b = 12, 17, 22, so the zero counts at p ≤ L − 1 are informative, not automatic.
