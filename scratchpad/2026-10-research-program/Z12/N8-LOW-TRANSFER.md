# N8: the low transfer at b = 2ℓ

Labels [P] proved here, [C] computed (program and range), [L] read, not re-proved, [J] judgement. Files `Z12/n8/`.
No source text of the outside package or of its modified copy is reproduced: declaration names, single quoted
statements, words.

## State and next step

- 22:31 UTC (date -u): brief read; file created.
- by 22:38 UTC (date -u of the next run): step 1 done (LowMix, LowTransfer, LowTokens, LowExterior, LowInit read); TL.6 notes read.
  Route T taken first (it evaluates the 2-adic part exactly, where Route F's sign separation multiplies it by 16^d).
- 22:38 UTC (date -u): `n8/steps.py` (exact low ratios, tiny bases, parity-forcing check; under `timeout 20`, 5 s).
- 22:40 UTC (date -u): `n8/kappa.py` (the per-step coefficient; under a second).
- 22:45 UTC (date -u): report written. Nothing of mine runs anywhere; the M4 and eventeo were not used.
- 22:59 UTC (date -u): referee report `Z12/N8-REFEREE.md` read; its six points repaired in place (§9). Nothing runs.
- **Next step:** none of mine. Theorem N8 is confirmed on paper by the referee, given TV, N6.3 and `HighLaw g 1152 t`.

## 0. Result in brief (limits first)

- **The Lean target (`block_step`'s per-step b^(−3) for every ν) is NOT proved.** At depth d ≈ 1152 the bound
  obtained per step is about 2^(−43)·normalized μ (d − n), not b^(−3); nothing here decides whether b^(−3) per step
  holds.
- **Proved instead [P, given two cited inputs]:** the weaker statement that the existence proof actually takes from
  this part. Theorem N8 (§4): for b = 2ℓ ≥ 2^8192, the inventory ν of a target, every guard g with 1152 ≤ g and
  8g ≤ b, and under the package's own hypothesis `HighLaw g 1152 t` together with the start estimate at depths
  974 ≤ j ≤ 1152 (the Lean proof uses it at 1152 only; this is a new use of the same lemma), the step h₁ of `independent_bound` holds with room to spare:
  |mixed ν g g − mixed ν g 1152| ≤ 10^(−10)·|A_b|, where the package needs ≤ 0.035·|A_b| there (§1).
- **Cited inputs, not re-proved:** Proposition TV, recorded twice-read (`W3/TL-2Q-PE-REFEREE.md` §3,
  `W3/TL-2Q-TV-READER.md`) [L]. The start estimate `inventory_start` at b = 2ℓ (row R6 of N6, Lemma N6.3,
  refereed) [L]. `HighLaw g 1152 t` is a hypothesis of `exterior` in the package itself, so this is not a new
  requirement; at b = 2ℓ it belongs to the high side, which is not this assignment.
- **Method:** TL.6's projection to classes mod 2^m·ℓ^k plus its permutation bound. Three changes, each proved here:
  (i) h = 2, so the only small prime is 2 and the large prime ℓ gives the survival saving; (ii) the number n of
  retained top digits depends on the depth (n ≈ d/6.4, at most ½·log₂ b), not n ≍ ln b, so the argument starts at
  depth 1152 and not at ln b; (iii) tokens with multiplicity ≤ 2 (D ≤ 4) instead of avoidance sets. The missing
  a-priori bound on the ratios at small depth is replaced by the WEIGHTED quantity mixed ν g j, which `HighLaw` and the
  start estimate bound. This is why the result is the weighted form and not `transfer` for each μ.
- **Not done:** Route F's data (energy by level for the signed tests, step 4 of the brief). Route T closed the
  consumer's need first; §6 records why Route F, as the package structures it, is the harder route [J].
- **Qualifiers (the referee's §F):** (i) on paper only; the replacement of `high_first` is not written in Lean and
  nothing is compiled; (ii) `exterior` still depends at b = 2ℓ on `HighLaw` (supplied by `high_law`, not examined) and
  on `decouple_relative` with its family hypothesis (not examined); (iii) `block_step` itself stays open.
- Nothing about the existence of nice numbers at b = 2ℓ follows from this alone (the sparse bridge and the high law
  remain).

## 1. What the consumers take (step 1) [L]

- `weight ν w` is Π_i (ν_i)_(h_i), a product of falling factorials, where h_i is the number of times label i occurs
  in w. It counts the injections of the letters of w into the tokens of ν. `D ν` is Π ν_i!. Under D ν ≤ 4 every
  ν_i ≤ 2, at most two of them equal 2, and 0 ≤ weight ≤ 4 (`weight_bounds`). `size ν` is Σ ν_i.
  `mass s b n` is (s)_n/b^n.
- `mean ν d` is the average over n < b^d of weight ν (lowWord b d n), where lowWord is the 2d low digits of n², n³.
  `normalized ν d` is mean ν d / mass (size ν) b (2d). It is the ratio of the actual weighted count to the model
  with independent uniform digits. Write ρ_d(ν).
- `signedTest ν P w` is weight (portion ν P) w / 4 for a subset P of tokens. `sign_scale` (summing over P):
  Σ_P weight_P(u)·weight_{Pᶜ}(v) = 2^(size)·4^(−d)·weight ν(u ++ v) when u, v have 2d letters in total.
- `error b r k U V n` is U(lowWord r n)·(V(keep ++ free) − refresh V(keep)). The weight U is a function of the r
  low digit pairs of (n², n³) only. V is a function of the k "keep" pairs and the one free pair at position r + k.
  `block_mix` bounds |Σ_n error|/b^(r+k+1) by b^(−3)/(16·16^(r+k+1)) for any bounded U, V. `block_step` sums this
  over all P (signed tests) and divides by `scale` = 2^(#tokens)/(4^d·16).
- `transfer`: for ν with D ν ≤ 4, size ν ≤ b, 1152 ≤ T ≤ d, d − T ≤ b and room b + 4d ≤ 2·size ν,
  |ρ_d(ν) − ρ_T(ν)| ≤ b^(−2), by at most b steps of b^(−3).
- **Its only consumer on the exterior path:** `high_first` gives |mixed ν g g − mixed ν g T| ≤ high ν g·b^(−2), using
  `expose_high` (mixed ν g d = Σ_n w_n·ρ_d(ν − heads_n), with w_n = weight ν(heads_n)/mass(b, b, 2g) ≥ 0 and
  Σ_n w_n = high ν g). `independent_bound` (T = 1152) then needs h₁: |mixed ν g g − mixed ν g 1152| ≤ 2a/1000, where
  a = |A_b|. Its budget is h₁ + (11/10)(a/20) + a/100 ≤ a/10, so any h₁ ≤ 0.035a suffices
  [P, arithmetic: 0.035 + 0.055 + 0.01 = 0.1]. **The weakest statement needed** is therefore the WEIGHTED drift:
  Σ_n w_n·|ρ_g(μ_n) − ρ_1152(μ_n)| ≤ 0.035a, with μ_n = ν − heads_n (D μ_n ≤ 4, size μ_n = b − 2g, 8g ≤ b).
  A uniform per-μ bound ε ≤ 0.0165 would also do (high ≤ 2a). Neither needs b^(−3) per step.
- `inventory_low` (the other user of `transfer`) is outside the closure of the existence theorem (the referee's
  reading of the closure table `Z12/n3/n3-direct.tsv`, N8-REFEREE §A) [L]. Not treated here.

## 2. The parity-forcing lemma (why b = 2ℓ differs) [P, C]

**Lemma N8.1.** Let b be even, d ≥ 1, n = v + b^d t with v < b^d. Then the digit of n² at position d has the parity
of ⌊v²/b^d⌋. The digit of n³ there has the parity of ⌊v³/b^d⌋ + v²t.
*Proof.* ⌊n²/b^d⌋ = ⌊v²/b^d⌋ + 2vt + b^d t², and the last two terms are even. Reducing mod b (even) keeps the
parity. Likewise ⌊n³/b^d⌋ = ⌊v³/b^d⌋ + 3v²t + 3v b^d t² + b^(2d) t³. ∎ [C] asserted for every node of the trees in
`n8/steps.py` (b = 10, 14, d ≤ 4).
So the square digit of every new pair has its parity fixed by the lower root. The new pair is then not uniform on
(ℤ/b)². Its square letter lies in one parity class of ℓ letters, and the next step of the ratio depends on the parity
balance of the remaining tokens. N8.1 holds at every even base, b = 2^s included, so parity forcing alone does not
separate 2ℓ from 2^s. What separates them for the 16^d-lossy route is the ℓ-adic wave of the N7 referee's §A.3, not
parity [J]. The exact tiny-base ratios (`n8/steps.out`: b = 10, 14 with A = ∅ and three-letter avoidance
sets of one parity, d ≤ 4) move by up to 0.8 per step. They violate the room condition and show nothing at scale.

## 3. The adapted projection identity and the one-step bound

Notation: b = 2ℓ, ℓ an odd prime, b ≥ 2^8192 (so ℓ ≥ 2^8191). μ has D μ ≤ 4. Depth i with size μ − 2i ≥ b/2.
ρ_i(μ) = normalized μ i. p_i(μ) = mass(size μ, b, 2i) ≥ 4^(−i) (each factor (size μ − q)/b ≥ 1/2).

**Parameters.** m = ⌊i/6⌋, r = i − m (so 5m ≤ r ≤ 5m + 5), k = m − n, j = r + k = i − n, and
n = n(i) := min(⌊i/6⌋ − ⌈i/100⌉ − 1, ⌊½·log₂ b⌋) ≥ 1. B = b^m, P = b^r, H = 2^n ≤ √b.

**Lemma N8.2 (projection, token form) [P, given TV].** For every i ≥ 1152 and every 1 ≤ n ≤ m = ⌊i/6⌋ (k = m − n,
j = i − n, H = 2^n ≤ √b; the proof uses nothing about n beyond n ≤ m),
|ρ_i(μ) − Σ_{v<b^j} (weight μ(lowWord j v)/(b^j p_j(μ)))·E_{t mod H} D_n(μ_v; c_n(v, t))| ≤ E₁(i),
with E₁(i, k) := 16^i·(32ℓ^(−(k+1)/4) + 64·b^(−m/32)). Here:
- μ_v = μ − counts(lowWord j v).
- c_n(v, t) = ((⌊(v + b^j t)²/b^j⌋, ⌊(v + b^j t)³/b^j⌋) mod H), which depends on t mod H only.
- D_n(μ′, c) := 4^n·Pr((X, Y) ≡ c mod H), where the 2n letters of the two n-digit words X, Y (least significant
  first) are the labels of 2n tokens drawn uniformly without replacement from μ′.
*Proof.*
(a) Root n = x + Pz, x < P, z < B, independent uniform. The low r pairs depend on x only. The next m pairs form
W = C(x) + (2a, 3a²)z mod B, with a = x mod B, C(x) = (⌊x²/P⌋, ⌊x³/P⌋) mod B, since B ∣ P.
(b) Signs on tokens (`sign_scale`): weight μ(low ++ W) = 4^i·E_P[G_P(x)·φ_P(W)], with G_P = weight_P(low r pairs) and
φ_P = weight_{Pᶜ}(W's 2m letters), both in [0, 4].
(c) Let L = (b^k·2^n ℤ/B)² and φ̃ = E[φ | W mod L], f = φ − φ̃, |f| ≤ 4. φ̃'s Fourier support is the annihilator of
L: the modes p with ℓ^(m−k) ∣ p₁, p₂ (as B/(b^k 2^n) = ℓ^(m−k)). So every mode p in f's support has
v_ℓ(Q_p) ≥ k + 1, where Q_p is its reduced denominator.
(d) Cauchy–Schwarz over x: |E G f|² ≤ 16·E_x Ψ(a, C(x)), with Ψ(a, C) = |E_z f(C + (2a, 3a²)z)|² ∈ [0, 16]. By TV
(τ(P) = (r+1)² ≤ b^(m/16) since m ≥ 192 and r < b): E_x Ψ ≤ E_unif Ψ + 16·16b^(−m/16). By Parseval in C, E_unif Ψ =
Σ_p |f̂(p)|²·Pr_a(the character is constant in z). Constancy needs ℓ^β ∣ a(2u + 3v′a), with β = v_ℓ(Q_p) ≥ k + 1 and
one of u, v′ a unit mod ℓ. With g = ⌈β/2⌉: either ℓ^g ∣ a, or ℓ^g ∣ 2u + 3v′a (otherwise the valuation is
≤ 2g − 2 < β). The first has probability ℓ^(−g). The second has at most one solution a mod ℓ^g if v′ is a unit,
and none if only u is (ℓ ≥ 5). So the probability is ≤ 2ℓ^(−g), and E_unif Ψ ≤ 32ℓ^(−(k+1)/2).
Hence |E G f| ≤ 4(6ℓ^(−(k+1)/4) + 16b^(−m/32)). Multiplying by 4^i (signs) and by 1/p_i ≤ 4^i gives E₁(i, k) (rounded up).
(e) The φ̃ part, exactly. φ̃(W) averages φ over the pairs W′ that agree with W in the low k digits of each block and
whose top n-digit words lie in W's classes mod 2^n. Each class holds ℓ^n words, uniformly. Undoing the signs for
each W′ gives E_n E_{W′} weight μ(lowWord j n ++ top′). For a fixed prefix v = n mod b^j (with t = the top n digits
of n): (1/ℓ^(2n))·Σ_{top′ ≡ c} weight μ_v(top′) = (4^n/b^(2n))·(size μ_v)_(2n)·Pr((X,Y) ≡ c) = mass(size μ_v, b, 2n)·D_n(μ_v; c).
Here c = c_n(v, t), since W mod 2^n above the k kept digits is ⌊n²/b^j⌋ mod 2^n, etc. Then
mass(s, b, 2i) = mass(s, b, 2j)·mass(s − 2j, b, 2n) (`mass_add`) gives the displayed sum. ∎

**Lemma N8.3 (the comparison) [P].** For i ≥ 1153, with n = n(i), N8.2 applied at (i, n) and at (i − 1, n − 1) (the
same j = i − n; note n − 1 need not equal n(i − 1)), and size μ − 2i ≥ b/2:
|ρ_i(μ) − ρ_(i−1)(μ)| ≤ E₁(i, k) + E₁(i−1, k′) + κ_i·ρ_j(μ), where κ_i := 4^n·(3^n/n!)^(1/2), k = m − n,
k′ = ⌊(i−1)/6⌋ − n + 1.
*Proof.*
- The pair (i − 1, n − 1) has m′ = ⌊(i−1)/6⌋ ≥ m − 1, so 1 ≤ n − 1 ≤ m′ and k′ = m′ − n + 1 ≥ m − n = k ≥ ⌈i/100⌉ + 1.
  So Lemma N8.2 (stated for every n ≤ m) applies at both depths with the same j.
- Lift the shorter average to t mod H (c_(n−1) = c_n mod 2^(n−1)). D_n(μ′; c) − D_(n−1)(μ′; c mod 2^(n−1)) is the sum,
  over the frequencies (u, v′) mod H not both even, of e_H(−uc₂ − v′c₃)·E e_H(uX + v′Y). The terms with both even
  give D_(n−1) exactly: b^(n−1) ≡ 0 mod 2^(n−1), and dropping the top letters of a without-replacement sample is a
  without-replacement sample. There are at most H² = 4^n terms.
- For u odd (else swap the words): condition on Y and on the multiset of X's tokens; the order of X's letters is
  uniform. So |E e_H(uX + v′Y)| ≤ E|P_u(z)|, where P_u(z) = (1/n!)·Σ_σ e_H(Σ_r u b^(σ(r)) z_r) and z = X's ordered
  letters.
- Orthogonality: for z uniform in (ℤ/H)^n, E|P_u|² = 1/n!. Two permutations σ ≠ τ differ at some r, and
  H ∤ u(b^a − b^(a′)) for a ≠ a′ < n, because v₂(u(b^a − b^(a′))) = min(a, a′) < n (u odd, b^|a−a′| − 1 odd) — the
  distinctness TL.6 states.
- Residue vectors: a class mod H holds ≤ b/H + 1 labels and, with the at most two doubled labels, ≤ b/H + 3 tokens.
  The remaining token count is F = size μ − 2j ≥ b/2 + 2n. X's letters sit among 2n sampled positions, so up to
  2n − 1 tokens precede each. So every residue vector of z has probability ≤ ((b/H + 3)/(F − 2n + 1))^n ≤ (3/H)^n
  (as H ≤ √b, b ≥ 2^8192). The constant is in fact 2 + o(1), so 3 holds with room (the referee's §C.4). Hence E|P_u(z)|² ≤ 3^n/n!, and
  |D_n − D_(n−1)| ≤ κ_i for every v and t.
- Summing against weight μ(lowWord j v)/(b^j p_j(μ)) ≥ 0 gives κ_i·ρ_j(μ). ∎
(TL.6 needs its identity (3) only to reach saturation, F ≈ 2n; here F ≥ b/2, so (3) and its a-priori bound over
enlarged avoidance sets are not used.)

**Sizes [P, C].**
- E₁: k + 1 ≥ i/100 + 2 and ℓ ≥ 2^8191 give 16^i·32·ℓ^(−(k+1)/4) ≤ 2^(5 − 16.4i). And m ≥ i/6 − 1 gives
  16^i·64·b^(−m/32) ≤ 2^(262 − 38.6i). The same bound holds for E₁(i − 1, k′), since k′ ≥ k (N8-REFEREE §0.1). So Σ_(i≥1153)(E₁(i, k) + E₁(i−1, k′)) <
  2^(−18000).
- κ (`n8/kappa.py`, lgamma, d to 60000): κ_i < 1 from i = 828. Σ_(i>1152) κ_i = 1.0·10^(−12), the uncapped values
  dominating; at i = 1152, n = 179 and log₂ κ ≈ −43.
- Capped range (n = ⌊½·log₂ b⌋ =: N ≥ 4096, i ≳ 6.4N): κ ≤ 2^(2.79N − ½·N·log₂(N/e)). At most b/8 ≤ 2^(2N+1) such
  steps. The exact total at N = 4096 is 2^(−1994.0) (the referee's computation; my closed form dropped the Stirling
  term), and it decreases in N [C, P].
- (With 5 in place of 3, a cruder residue count, the sum is infinite before d = 1473: the constant 3 matters. It
  needs H ≤ √b and F ≥ b/2, both checked above.)

## 4. The weighted transfer

**Theorem N8 [P, given Lemmas N8.2–N8.3, i.e. given TV].** Let b = 2ℓ ≥ 2^8192, let t be a target with inventory
ν (D ν ≤ 4, size ν = b), and let 1152 ≤ g, 8g ≤ b. Assume `HighLaw g 1152 t` and the start estimate
|ρ_j(ν) − 1| ≤ 1/100 for 974 ≤ j ≤ 1152 (`inventory_start` at T = j; at b = 2ℓ via N6.3 [L]). Then
|mixed ν g g − mixed ν g 1152| ≤ 10^(−10)·a, with a = |A_b|.
*Proof.*
- Φ(j) := mixed ν g j = Σ_n w_n ρ_j(μ_n) (`expose_high`, w_n ≥ 0). Also Φ(j) = b^(−j)·Σ_x (weight ν(low_x)/p_j(ν))·
  high(ν − low_x, g) (`expose_low`).
- For j ≤ 1152 the inventory ν − low_x has size b − 2j ≥ b − 2·1152, so `HighLaw g 1152 t` gives high ≤ (21/20)a. Hence
  Φ(j) ≤ (21/20)a·ρ_j(ν) ≤ 1.061a for 974 ≤ j ≤ 1152, and W := Σ_n w_n = high ν g ≤ 1.05a.
- Each μ_n has D ≤ 4 (`D_mono`) and size b − 2g. So for i ≤ g, size μ_n − 2i ≥ b − 4g ≥ b/2, and Lemma N8.3
  applies to every μ_n at every 1153 ≤ i ≤ g. Also j = i − n(i) ≥ 974 for every i ≥ 1153 (minimum at i = 1153).
- Let M(i) = max_{974≤j≤i} Φ(j). Weighting Lemma N8.3 by w_n and summing over n:
  Φ(i) ≤ Φ(i−1) + W·(E₁(i, k) + E₁(i−1, k′)) + κ_i·M(i−1). By induction M(i) ≤ (1.061a + 1.05a·ΣE)·Π(1 + κ) ≤ 1.062a.
- Hence Σ_n w_n·|ρ_g(μ_n) − ρ_1152(μ_n)| ≤ Σ_(i=1153..g) [W(E₁(i, k) + E₁(i−1, k′)) + κ_i·M] ≤ 1.062a·(1.0·10^(−12) + 2^(−1994))
  + 2^(−17000)a ≤ 10^(−10)a.
- The left side bounds |mixed ν g g − mixed ν g 1152| (`expose_high` at both depths). ∎
**Consequence [P from the above; the rest of the proof read, L].** In `independent_bound`, h₁ holds at b = 2ℓ with
10^(−10)a in place of 2a/1000. h₂ and h₃ are unchanged (`low_first` needs the same `HighLaw`; `inventory_start` via
N6.3, now at depths 974 ≤ j ≤ 1152). So, on paper, `independent_bound` and with it `exterior` no longer depend on
`transfer`/`block_step` at b = 2ℓ. Three qualifiers: (i) this is on paper only: the Lean restatement replacing
`high_first` by the weighted form is not written, and nothing is compiled; (ii) `exterior` still depends at b = 2ℓ on
`HighLaw` (supplied by `high_law`, not examined) and on `decouple_relative` with its family hypothesis (not examined);
(iii) `block_step` itself stays open (§5).

## 5. What remains open, exactly

1. **The per-ν, per-step bound b^(−3) (`block_step` as stated) at b = 2ℓ is open, and it is not needed by the
   exterior path (§4).** Lemma N8.3 gives b^(−3) per step only where κ_i·ρ_(i−n)(μ) ≤ b^(−3)/2. At depth 1152 that is
   not the case, and per ν an a-priori bound on ρ_j(ν) would also be needed. At the cap κ = 2^(−10187.0) at N = 4096,
   which is not below 2^(−2000)/b there; it is from N = 6000 on (the referee's §0.3).
2. The constant 2^8192 is the package's threshold, kept for comparison. The proof uses it in three places only:
   ℓ^(1/400) ≥ 2^20 (E₁), b^(1/192) ≥ 2^42 (E₁), and N = ⌊½·log₂ b⌋ large enough for the capped range. So it holds from
   b ≈ 2^8000 on; below that, not checked.

## 6. Route F (the actual tests) [J, partly P]

- The sign-separated route of `block_step` bounds each signed test pair (U_P, V_Pᶜ) in absolute value and then pays
  16·16^d. By Lemma N8.1 the free pair's square digit has its parity fixed by the root below it. So each
  error(P) carries a term of size about (parity imbalance of the tokens of Pᶜ)/b times a correlation between that
  forced parity and functions of the low and keep words.
- For this route to give b^(−3), such correlations must be ≤ 16^(−d)·b^(−2.5). Only 2-adic structure is involved
  there (the ℓ-adic part has the large-prime saving), so the natural saving is a power of 2 per digit
  (Gauss sums mod 2^(d+1): about 2^(−d/2)), far from 16^(−d). I did not prove that the per-P correlations are that
  large: this is [J], and it is why Route T, which evaluates the 2-adic part exactly with no sign loss, was taken.
- The director's sketch (sorting modes by v = min v_ℓ(p_i)) is in effect steps (c)–(d) of Lemma N8.2 (v = 0 and
  v ≤ m − k − 1: survival by ℓ) plus step (e) (the rest, handled exactly instead of by energy).
- Step 4's data (energy by level for the signed tests) were not computed.

## 7. Read / not read

- **Read [L]:** LowMix, LowTransfer, LowTokens (definitions and `sign_identity`'s use), LowExterior (`high_first`,
  `expose_high`, `expose_low`, `independent_bound`), LowInit (`inventory_start`, `inventory_low`), TL.6's notes, the
  TL.6 record entry, Proposition TV's statement.
- **Not read:** TV's proof and its second reading beyond the header; TL.6's referee checks (`CHECK-A/B`); the proof
  of `HighLaw` (LowComplete) and its status at b = 2ℓ; N6.3's proof (R6); `exterior`'s remaining fields.
- **Not used:** TL.6's identity (3), its §§4–6, and its ineffective threshold b₀.

## 8. Slips

None known. Three short Python runs on ivory, each under `timeout 20` with nice/ionice/ulimit (load ≤ 0.99). One run
stopped on my own assertion (a wrong index, fixed: the lemma needs d ≥ 1). Nothing under /tmp; no subagents; no
Lean; the public working copy only read (no git command); nothing sent. Nothing of mine is running.

## 9. Corrections after the referee (22:59 UTC, date -u; `Z12/N8-REFEREE.md`)

1. Accepted: N8.2 is now stated for every i ≥ 1152 and every 1 ≤ n ≤ ⌊i/6⌋ with E₁(i, k). N8.3 applies it at (i, n(i))
   and (i − 1, n(i) − 1) with E₁(i − 1, k′), k′ ≥ k. The size paragraph and the proof of Theorem N8 use the new names.
2. Accepted: the residue-count denominator is F − 2n + 1, with F ≥ b/2 + 2n. The constant is 2 + o(1), so 3 holds with
   room (the referee's derivation, credited).
3. Accepted: the capped-range total at N = 4096 is 2^(−1994.0), not ≤ 2^(−2000). The §5.1 claim "below 2^(−2000)/b at
   the cap" is replaced by the referee's values.
4. Accepted: "Prime-power bases have no such effect" is deleted. N8.1 holds at every even base. The separation is now
   stated as [J] about the lossy route and the ℓ-adic wave.
5. Accepted: the undefined "exact missing statement" in §5.1 is replaced by: per-ν, per-step b^(−3) at b = 2ℓ is
   open, and it is not needed by the exterior path.
6. Accepted: §0 and §4's Consequence now carry the three qualifiers (on paper only; `HighLaw` via `high_law` and
   `decouple_relative` with its family hypothesis not examined; `block_step` open). The start-estimate range is now
   974 ≤ j ≤ 1152 (a new use; Lean uses 1152 only). `inventory_low` lies outside the closure (the referee's reading).
- Disputed: none.

## 10. Notes after the second referee (added by the research coordinator on 2027-01-01, 09:42 UTC, from `Z12/N8-REFEREE-2.md`; no statement changed)

The second referee re-derived Theorem N8 independently and found no false step and no gap. Its four corrections, all of
presentation (the text above is left as the author and the first round wrote it):

1. (C1) N8 uses the start estimate only as an upper bound, ρ_j(ν) ≤ 101/100 for 974 ≤ j ≤ 1152, and `HighLaw` only as
   high ≤ (21/20)a, at μ = ν and at μ = ν − counts(lowWord j x) of size b − 2j. The two-sided forms are what the compiled
   lemmas give; N8 needs the upper halves only.
2. (C2) The bootstrap is an induction on the running maximum M(i) = max(M(i−1), Φ(i)) ≤ (1 + κ_i)M(i−1) + W(E₁ + E₁′),
   with base M(1152) ≤ 1.0605a and Π(1 + κ_i) ≤ exp(1.02·10^(−12)). It is not circular: step i uses Φ only at depths
   ≤ i − 1.
3. (C3) In the capped range there are at most b/8 < 2^(2N−1) steps, so the total at N = 4096 is at most 2^(−1996.0). The
   value 2^(−1994.0) in §9 item 3 counts 2^(2N+1) steps: true, and weaker.
4. (C4) The compiled line h₁ of `independent_bound` asks 2a·(1/1000); 0.035a is only the slack of its closing inequality
   (0.1 − 0.055 − 0.01). Where §0 and §1 say the consumer needs 0.035a, read "the Lean line asks 2a/1000; the closing
   arithmetic would tolerate 0.035a". N8's bound (10^(−10)a as stated, about 1.1·10^(−12)a by the referee) meets both.

Since then: the exterior step that takes this theorem's conclusion as a hypothesis is compiled (entry Z12.22 of
`EXPERIMENTS.md`; the hypothesis itself, this theorem, is not in Lean).
