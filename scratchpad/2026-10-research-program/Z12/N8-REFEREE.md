Verdicts: 1 reading CONFIRMED · 2 N8.1 CONFIRMED, its remark CONFIRMED AFTER THE REPAIR GIVEN · 3 N8.2 CONFIRMED AFTER THE REPAIR GIVEN (statement too narrow for its use) · 4 N8.3 and sizes CONFIRMED AFTER THE REPAIR GIVEN (two harmless slips) · 5 Theorem N8 CONFIRMED (given TV, N6.3, `HighLaw`) · 6 §5–§6 CONFIRMED AFTER THE REPAIR GIVEN (one numerical slip; §6 is judgement).

# N8 referee: independent check of `Z12/N8-LOW-TRANSFER.md`

One referee, alone; no part in N6–N8. Labels: [P] proved here, [C] computed here (program, range), [L] read, not
re-proved, [J] judgement. Working files `Z12/n8-ref/`: `sizes.py` → `sizes.out`, `exact.py` → `exact123.out`,
`exact4.out`. No source text of the outside package or of the port is reproduced.

## State and next step

- 22:48 UTC (date -u): brief, rules, report read; this file created.
- 22:56 UTC (date -u): `sizes.py` and `exact.py` (T1–T4) run on ivory, each under `timeout 20` with nice/ionice/ulimit,
  one at a time, load ≤ 0.42; all finished in seconds. Report written (final edit 22:58 UTC, date -u). **Nothing of mine runs anywhere**; the M4 and
  eventeo were not used. Next step: none of mine. For the director: the repairs below are wording/statement-level;
  none changes the result.

## 0. Errors and missed hypotheses (first)

No error that invalidates a claim was found. Five defects, each repaired here; none changes a conclusion.

1. **N8.2 is stated for n = n(i) only, but N8.3 applies it at (i − 1, n(i) − 1)** [P, C]. n(i) − n(i − 1) takes
   the values −1, 0, 1 for i ≥ 1153 (`sizes.out`), so n(i) − 1 ≠ n(i − 1) at some i and the lemma as stated does
   not cover that use, and "E₁(i − 1)" in N8.3 is not the quantity the proof produces. **Repair:** state N8.2 for
   every i ≥ 1152 and every 1 ≤ n ≤ m = ⌊i/6⌋, with k = m − n and E₁(i, k) := 16^i(32ℓ^(−(k+1)/4) + 64b^(−m/32));
   the proof uses nothing about n beyond n ≤ m [P]. At (i − 1, n(i) − 1): k′ = m′ − n(i) + 1 ≥ m − n(i) = k ≥
   ⌈i/100⌉ + 1, so E₁(i − 1, k′) obeys the same bound 2^(5 − 16.4(i−1)) + 2^(262 − 38.6(i−1)) and the sum < 2^(−18000)
   stands.
2. **Residue count denominator** (N8.3): the X letters sit among 2n sampled positions, so up to 2n − 1 tokens may
   precede a letter; the denominator is F − 2n + 1, not F − n + 1. Harmless: F = size μ − 2j ≥ b/2 + 2n [P].
3. **Capped range, size** (§3 last bullet): the exact value of 2^(2N+1)·4^N(3^N/N!)^(1/2) at N = 4096 is
   2^(−1994.0), not ≤ 2^(−2000) (the report's closed form drops the Stirling term) [C]. Harmless (≪ 10^(−10)).
   The same slip is in §5.1: "below 2^(−2000)/b at the cap" fails at N = 4096 (κ = 2^(−10187.0) against
   2^(−10192)); it holds from N = 6000 on, and with the true constant 2 (point 4 of §C) everywhere.
4. **Remark after N8.1** (§2): "Prime-power bases have no such effect" is false as a literal statement. N8.1 holds
   for every even b, b = 2^s included: at b = 2^s the parity of the next square digit is forced by the lower root
   exactly as at 2ℓ [P, the lemma's own proof]. Parity forcing alone does not separate 2ℓ from 2^s. **Repair:**
   delete the sentence or keep it as [J] about the 16^d-lossy route only (that is what N7's §A.3 shows, with the
   ℓ-adic wave, not parity).
5. **§5.1 "exact missing statement"** is not exact: "κ-free savings at depths 1152 ≤ i ≤ i₁(b)" is undefined.
   **Repair:** record §5.1 as "per-ν, per-step b^(−3) at b = 2ℓ: open; not needed by the exterior path".

## A. The reading (claim 1) [L, read in `src-df752ab/.../Niceness-1-Lean-494/` and the port's patch]

- `weight`, `mass`, `mean`, `normalized`, `size`, `D`: as the report states (read in N8 §1 and the statements of
  `high`, `mixed`, `expose_*`). `high ν g` is "(Σ over n ∈ A b of weight ν (heads b g n)) / mass (size ν) b (2g)";
  `mixed ν g d` is "independent ν g d / mass (size ν) b (2g + 2d)".
- `expose_high`: "mixed ν g d = Σ over n ∈ A b of (weight ν (heads b g n) / mass (size ν) b (2g)) · normalized
  (ν − counts b (heads b g n)) d". Weights are ratios of nonnegative quantities (`high_first`'s proof uses exactly
  this nonnegativity), and their sum is `high ν g` by definition. **Yes.**
- `expose_low`: mixed ν g d = b^(−d)·Σ_x (weight ν (lowWord b d x)/mass (size ν) b (2d))·high(ν − counts …, g). **Yes**,
  as used in Theorem N8.
- `high_first` gives "|mixed ν g g − mixed ν g T| ≤ high ν g · (1/b²)" through `transfer` per head. Its only
  consumer is h₁ of `independent_bound`.
- `independent_bound`: h₁ ≤ 2a/1000, h₂ ≤ (11/10)(a/20), h₃ ≤ a/100, closed by `linarith` against a/10. Any
  h₁ ≤ 0.035a suffices [P: 0.035 + 0.055 + 0.01 = 0.1]. **Yes.**
- `HighLaw g T t`: "∀ μ ≤ Joint.inventory b t, b ≤ size μ + 2T → |high μ g − |A b|| ≤ |A b|/20". With T = 1152 it
  covers every ν − counts(lowWord j x) (≤ ν, size b − 2j) for j ≤ 1152, so high ≤ (21/20)a there. **Yes.**
- `inventory_start`: stated at every depth T with 1000(2T + 10)² ≤ 2^(s/3) (unchanged by the port apart from the
  family hypothesis, the factor 2000 and `t = none ∨ Even b`). With s ≥ 8192 every T ≤ 1152 qualifies. At b = 2ℓ
  it rests on `low_failures` via `mean_start`; N6 row R6 replaces that by Lemma N6.3 for every depth k, and N6's
  referee confirmed N6.3 [L]. **Theorem N8 uses it at every depth 974 ≤ j ≤ 1152, the Lean proof only at 1152:**
  a new use of the same lemma, covered.
- **Users of `transfer`, `adjacent`, `block_step` (decisive)** [L text search over the package, the regenerated
  layer `gen39`, and the patch; R closure table]: `block_step` ← `adjacent` ← `transfer` ← {`high_first`,
  `inventory_low`}. Nothing else names them. `inventory_low` is **not in the closure** of any of the five roots
  (`every_large_base`, `many_nice`, `eventual_bounds`, `finite_bounds`, `conjecture_one`): `Z12/n3/n3-direct.tsv`
  lists exactly the union of those closures (read off the compiled audit environment by N3's Lean program), contains
  the other LowInit declarations, and does not contain `inventory_low`. The port's patch changes `inventory_low`'s
  hypotheses only and adds no caller.
- **The two false lemmas** (Z12.10) have no other consumer either [L, same search]: `low_grid_mixing` →
  `uniform_energy` → `actual_mixing` → `weighted_mixing` → `reduced_low_mixing` → `dyadic_transfer_bound` →
  `low_pair_bound` → `weighted_line` → `block_mix` → `block_step` is a single chain (the copies in `AuxNice3` are absent from the
  closure table). So bypassing `high_first` removes every use of them on the path.
- The port: `exterior_bound` calls `exterior` with `high_law` supplying `HighLaw`; `exterior` calls
  `independent_bound` once [L]. **Claim 1: CONFIRMED.**

## B. Lemma N8.2 [P, given TV]

- (a) n = x + Pz, x < P = b^r, z < B = b^m, B | P (r ≥ 5m): ⌊n²/P⌋ ≡ ⌊x²/P⌋ + 2xz + Pz², ⌊n³/P⌋ ≡ ⌊x³/P⌋ + 3x²z +
  3xPz² + P²z³ mod B, so W = C(x) + (2a, 3a²)z mod B with a = x mod B. The low r pairs depend on x only.
- (b) Σ_P weight_P(u)·weight_{Pᶜ}(v) = 2^(size − 2d)·weight(u ++ v): each injection of u ++ v is counted by the
  2^(size − 2d) subsets P containing u's image and avoiding v's. Hence weight(low ++ W) = 4^i·E_P[G_P φ_P], and
  0 ≤ weight_P ≤ D(portion) ≤ D μ ≤ 4. p_i ≥ 4^(−i) since each of the 2i factors is ≥ (size μ − 2i)/b ≥ ½.
- (c) L = (b^k 2^n ℤ/B)², b^k 2^n = 2^m ℓ^k; p annihilates L iff ℓ^(m−k) | p₁, p₂. φ̃ = E[φ | W mod L] has f̂ = φ̂
  off ann(L) and 0 on it, so every mode of f has min v_ℓ(p_i) < m − k, i.e. v_ℓ(Q_p) ≥ k + 1. |f| ≤ 4.
- (d) Cauchy–Schwarz with E G² ≤ 16. **Proposition TV as recorded** (W3/TL-2Q-PE-REFEREE §3, confirmed by
  W3/TL-2Q-TV-READER): b ≥ 3, m ≥ 1, 5m ≤ r ≤ 5m + 5, B = b^m, P = b^r, x uniform in [0, P), a = x mod B,
  C(x) = (⌊x²/P⌋, ⌊x³/P⌋) mod B; if τ(P) ≤ b^(m/16) then TV(law(a, C(x)), uniform on (ℤ/B)³) ≤ 16b^(−m/16); TV is
  the normalisation in which a [0, 1]-valued test moves by at most TV [L]. **This use satisfies it:** r = i − ⌊i/6⌋
  ∈ [5m, 5m + 5] (also at i − 1), τ((2ℓ)^r) = (r + 1)² ≤ b^(m/16) trivially for b ≥ 2^8192, m ≥ 192; Ψ is a
  function of (a, C) with values in [0, 16], so the cost is ≤ 16·16b^(−m/16). Parseval in C: E_C Ψ =
  Σ_p |f̂(p)|²·1[B | a(2p₁ + 3ap₂)]. Writing p/B = (u, v′)/Q reduced, ℓ^β | Q with β ≥ k + 1 and ℓ ∤ gcd(u, v′);
  with g = ⌈β/2⌉ either ℓ^g | a (prob. ℓ^(−g)) or ℓ^g | 2u + 3v′a (at most one class mod ℓ^g if ℓ ∤ v′, using
  ℓ ≠ 3; none if ℓ | v′, using ℓ ≠ 2), else the valuation is ≤ 2g − 2 < β. So E_unif Ψ ≤ 32ℓ^(−(k+1)/2) and
  |E G f| ≤ 4(√32·ℓ^(−(k+1)/4) + 16b^(−m/32)). With 4^i·4^i: E₁. Correct.
- (e) The φ̃ part: undoing the signs for each W′ gives the average of weight μ(low_r(x) ++ W′) over W′ ≡ W mod L,
  i.e. W′ agreeing in the low k digits and with top n-digit words in W's classes mod 2^n (ℓ^n words each). That
  average is weight μ(lowWord j n)·mass(size μ_v, b, 2n)·D_n(μ_v; c) with c = (⌊n²/b^j⌋, ⌊n³/b^j⌋) mod 2^n
  (Σ over all words of weight μ′ = (size μ′)_(2n); restricting to a class multiplies by Pr). With
  `mass_add` this is the displayed sum; t mod H is uniform because 2^n | b^n. Correct.
- [C, `exact4.out`] (e) computed two ways (direct average over W′ ≡ W mod L, against the D_n formula with D_n by
  enumerating ordered samples) at b = 6 (m = 2, n = 1 and 2), b = 10 (m = 2, n = 1), r = 2: equal as exact
  rationals; c depends on t mod H only in every case. [C, `exact123.out` T1] the sign identity exact in two cases.
- **Claim 3: CONFIRMED AFTER THE REPAIR GIVEN** (§0 item 1: the lemma must be stated for every 1 ≤ n ≤ m).

## C. Lemma N8.3 and the sizes

1. [P] Fourier: D_n(c) = Σ_{(u,v) mod H} e_H(−uc₂ − vc₃)·E e_H(uX + vY) (4^n/H² = 1). Both even: u = 2u′ gives
   e_{H/2}(u′X) and X ≡ X_(n−1) mod 2^(n−1) (b^(n−1) ≡ 0), so these terms are 4^(n−1)Pr(low words ≡ c mod 2^(n−1))
   = D_(n−1) exactly (the first 2n − 2 positions of the sample are a sample). [C, T3] exact for b = 6, 10, 14,
   n ≤ 3, every c: the both-even part equals D_(n−1) computed by its own enumeration.
2. [P] Conditioning on Y and on the set of X's tokens leaves the order uniform; P_u is symmetric in z, so
   |E e_H(uX + vY)| ≤ E|P_u(z)|. Orthogonality: for σ(r) = a ≠ a′ = τ(r), v₂(u(b^a − b^(a′))) = min(a, a′) < n
   (u odd, v₂(b) = 1, b^|a−a′| − 1 odd), so E|P_u|² = 1/n! under uniform z. [C, T2] exact (floating, 10^(−9)) for
   b = 6, 10, 14, n ≤ 4, u = 1, 3.
3. [P] Domination: Pr(z ≡ ζ mod H) ≤ Π_r (tokens in class ζ_r)/(tokens left) ≤ ((b/H + 3)/(F − 2n + 1))^n, and
   E|P_u|² ≤ max_ζ(H^n Pr(ζ))·E_unif|P_u|².
4. **The constant** [P]: F ≥ b/2 + 2n gives (b/H + 3)/(b/2 + 1) ≤ (2/H)(1 + 3H/b) ≤ (2/H)(1 + 3b^(−1/2)). **The
   best constant is 2 + o(1); 3 holds with room.** [C, `sizes.out`] Σ_(1153≤i<cap) κ_i: c = 2: 1.4·10^(−28);
   c = 3: 1.011·10^(−12); c = 3.5: 1.1·10^(−6); c = 4: 0.19 (too large: the step needs about 0.033); c = 5: 1.1·10^8
   (κ < 1 only from i = 1374). κ_1153 < 1 up to c ≈ 4.19. So the room is c between 3.5 and 4; the proof's 2 + o(1)
   has ample room, and the report's "5 fails" is right.
5. [C] κ_i < 1 from i = 828 (c = 3, n = 128); log₂ κ_1153 = −43.36; Σ_(i>1152) κ_i = 1.011·10^(−12) for both
   N = 4096 and N = 6000 (cap starts at i = 26154 resp. 38310); j = i − n(i) ≥ 974 ≥ 968 for 1153 ≤ i < 130000 (the
   minimum at i = 1153; capping only raises j). E₁ terms: max log₂ over i ≥ 1152 is −23864 (ℓ part) and −44518 (b
   part), well below 2^(−18000).
6. Capped range: exact total 2^(−1994.0) at N = 4096 (§0 item 3), decreasing in N [C at N = 4096, 6000; the
   exponent 2.79N − ½log₂ N! + 2N + 1 is decreasing for N ≥ 4096, P].
7. [C, T3] at tiny sizes (where the hypotheses fail) |D_n − D_(n−1)| ≤ 0.17·(4^n − 4^(n−1))(c_act^n/n!)^(1/2), with
   c_act the actual density ratio: the bound is not tight but not contradicted.
- **Claim 4: CONFIRMED AFTER THE REPAIR GIVEN** (§0 items 1–3).

## D. Theorem N8 [P, given N8.2 (repaired), N8.3, TV, N6.3, `HighLaw g 1152 t`]

- Φ(j) = mixed ν g j = Σ_n w_n ρ_j(μ_n) (`expose_high`), w_n ≥ 0, W = Σ w_n = high ν g ≤ (21/20)a (`HighLaw` at μ = ν).
- 974 ≤ j ≤ 1152: `expose_low` with high(ν − low_x, g) ≤ (21/20)a (`HighLaw`, §A) and ρ_j(ν) ≤ 1.01
  (`inventory_start` at T = j, N6.3) gives Φ(j) ≤ 1.0605a.
- Room: size μ_n = b − 2g, so size μ_n − 2i ≥ b − 4g ≥ b/2 for i ≤ g (8g ≤ b); D μ_n ≤ 4 (`D_mono`). N8.3 applies
  to every μ_n with w_n > 0 at every 1153 ≤ i ≤ g; the tokens of μ_v number ≥ b/2 + 2n.
- Induction: j(i) = i − n(i) ∈ [974, i − 1], so Φ(j(i)) ≤ M(i − 1); weighting N8.3 by w_n and using
  Σ_v weight μ(low_j v)/(b^j p_j(μ)) = ρ_j(μ): Φ(i) ≤ Φ(i − 1) + W(E₁ + E₁′) + κ_i M(i − 1), hence M(i) ≤
  M(i − 1)(1 + κ_i) + 2W·E and M ≤ 1.0605a·(1 + 10^(−11)) + 2^(−17000)a ≤ 1.062a.
- Final: |mixed ν g g − mixed ν g 1152| ≤ Σ_n w_n Σ_(i=1153..g)|ρ_i(μ_n) − ρ_(i−1)(μ_n)| ≤ 1.062a(1.011·10^(−12) +
  2^(−1994)) + 2^(−17000)a < 1.1·10^(−12)a ≤ 10^(−10)a. Correct.
- **Claim 5: CONFIRMED.**

## E. Exact tests (summary) [C]

All in `exact.py` (exact rationals unless stated): T1 sign identity (2 cases) exact; T2 E|P_u|² = 1/n! (b = 6, 10,
14; n ≤ 4); T3 both-even part = D_(n−1) (six cases, every c) and the pointwise bound not contradicted; T4 Lemma
N8.2 (e) two ways equal (three parameter sets). No identity failed.

## F. Verdicts and what the record may say

1. Reading: **CONFIRMED** [L text, R closure table]. 2. N8.1: **CONFIRMED** [P]; remark **CONFIRMED AFTER THE REPAIR
GIVEN** (§0.4). 3. N8.2: **CONFIRMED AFTER THE REPAIR GIVEN** (§0.1) [P given TV; C at tiny sizes]. 4. N8.3 and
sizes: **CONFIRMED AFTER THE REPAIR GIVEN** (§0.1–0.3) [P, C]. 5. Theorem N8: **CONFIRMED** [P given the inputs].
6. §5–§6: **CONFIRMED AFTER THE REPAIR GIVEN** (§0.3, §0.5); §6 (Route F) is [J] by the author, not checked.

**What the record may say.** For b = 2ℓ, ℓ an odd prime, b ≥ 2^8192: for the inventory ν of a target, every
1152 ≤ g with 8g ≤ b, under `HighLaw g 1152 t` (a hypothesis of `exterior` in the package) and the start estimate
|normalized ν j − 1| ≤ 1/100 at 974 ≤ j ≤ 1152 (the package's `inventory_start` with N6.3 in place of
`low_failures`), |mixed ν g g − mixed ν g 1152| ≤ 10^(−10)·|A_b|. Proved on paper by the author and re-derived by
one referee, given Proposition TV (proved, twice read) [L] and N6.3 (refereed once) [L]. Consequently, on paper,
h₁ of `independent_bound` holds at b = 2ℓ without `transfer`, `adjacent`, `block_step`, `block_mix` or the two false
lemmas, and these have no other user in the closure of the existence theorem.

**The sentence "`exterior` no longer depends on `transfer`/`block_step` at b = 2ℓ" is justified** with three
qualifiers: (i) on paper; the replacement of `high_first` is not written in Lean, nothing compiled; (ii)
`exterior` still depends at b = 2ℓ on `HighLaw` (supplied by `high_law`, the high side, not examined) and on
`decouple_relative` with its family hypothesis (not examined here); (iii) `block_step` itself (per ν, per step,
b^(−3)) stays open at b = 2ℓ. Nothing about the existence of nice numbers at b = 2ℓ follows.

**Read by nobody (in N8 or here):** TL.6's notes and checks (`CHECK-A/B`): I did not read them, since I re-derived
the permutation bound independently; the proofs of TV and N6.3 beyond their recorded referee verdicts; `high_law`
and `decouple_relative` at b = 2ℓ; the §5.2 threshold remark beyond its N part; the bodies of the LowFourier chain
(only names and call sites were read).

## Slips

None known. Three Python runs on ivory (sizes, T1–T3 in one shell loop run one after another, T4), each under
`timeout 20` with nice/ionice/ulimit, load ≤ 0.42 before each; nothing under /tmp; no Lean, no subagents; the public
working copy not touched; the patch only read with grep/sed; nothing sent.
