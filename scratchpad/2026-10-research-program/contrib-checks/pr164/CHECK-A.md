# PR 164 (`early-loss`, issue 163, problem P1): referee A

*Working copy at `37991140`, directory `contrib/lumen/early-loss/` (read only: `NOTES.md` and `Overlap.lean` in full;
`check.py`, `reproduce.sh` read, not run). PR 162's `NOTES.md` read for the junction only. Own code in `pr164/A/`
(`loss.c`, `hits1.c`, `lemmas.py`), run on the M4 in its own directory, one process at a time at `nice -n 19`;
outputs in `pr164/A/out/`. First reading before the proof: `pr164/A/FIRST.md`. Report written 2026-12-26 02:19 UTC
(`date -u`). Lean not compiled by me.*

## Verdict

**PROVED AS STATED**, as a non-effective asymptotic statement. I found no gap and no slip that changes a line. Every
explicit exponent and constant checks in exact arithmetic. Every elementary lemma with small cases checks on exact
data. The notes' own table of controls matches my independent counts exactly.

**Recordable statement.** Let T_i(b) = #{r mod b^i : the i low digits of r² and of r³, zero padded, are 2i distinct
values}, and D = ⌈ln b⌉. There is a function ε(b) → 0 as b → ∞ through all integers, with no condition on the shape of
b, such that b·T_i − T_(i+1) ≥ (4i − ε(b))·b^i for every 1 ≤ i ≤ D. Hence there is an unspecified b₀ such that
Conjecture T, T_(i+1) ≤ (b − 2i)·T_i, holds at every level 1 ≤ i ≤ D in every base b ≥ b₀. No threshold is given. Along
the proof's route b₀ is astronomically large: G = ⌊b^0.001⌋ ≥ 2 needs b ≥ 2^1000, and the τ(b) = b^(o(1)) absorptions
need far more for bases with many prime factors. The statement says nothing about the existence of a nice number,
and no sentence of the notes says it does.

Lean (read, not compiled): four lemmas, all algebra. They are the elimination congruence (4), two ring identities
for the carry expansions, and injectivity of j ↦ kj mod m for coprime k, m. No estimate, no count and no part of
the theorem is in Lean.

## 1. The objects

They are the same as in our entries. Live parent, children r + z·b^i, loss as in `W2/P1-CONJECTURE-T.md` §1;
b·T_i − T_(i+1) = Σ_live L(r). The new digits are X = A + 2uz and Y = B + 3u²z (mod b), with A and B the carries. My
`loss.c` computes X and Y from the child itself and asserts the affine formula at every child it counts: no failure.
The claim normalises by b^i, not by T_i. That is stronger than Conjecture T (T_i ≤ b^i) and makes the claim weak at
small b, where the dead fraction ≈ 2i²/b is large (§4 below).

## 2. Line-by-line reading (hostile)

**Structure (§6).** For a live parent, the X-hit sets {z : X = d} over the 2i old letters d are pairwise disjoint,
since the letters are distinct; so are the Y-hit sets. So |loss set| ≥ Σ|X-sets| + Σ|Y-sets| − Σ_(d,e)|X_d ∩ Y_e|. A
truncated count (X counted only when g_X ≤ G) is at most the true count, which is the right direction. The overlap
is subtracted only when both truncations admit it, and there it is bounded above by g_X·[Z ≡ 0] ≤ G·[Z ≡ 0]. Losses
are counted at live parents only. Dead parents enter only through an upper bound on what they would contribute
(per parent ≤ G). Each lost child is counted once, after the overlap subtraction. The X = Y loss is dropped, so the
bound is 4i rather than the model's 4i + 1. **No upper bound is used as if it were exact.**

**§2, gcd tails.** Pr(g > G) ≤ τ(b)·√(3/G). For e | b, [e | 3u²] = [m | u] with m ≥ √(e/3), and for 2u with
m ≥ e/2; then a union over divisors. Correct.

**§2, dead parents.** Pr(dead) ≤ b^(−1/2+o(1)), by a union over O(D²) letter pairs:
- A letter at position j ≥ 1 against any lower letter, conditioned on r mod b^j, has probability g/b.
- A same-position pair has probability gcd(u(2 − 3u), b)/b. I checked the split e = fg, the compatibility
  gcd(f, g) | 2 and the bound 3/lcm ≤ 6/e. The mean of this gcd is in fact ≤ 6τ², sharper than the 6τ²√b stated.
- At position zero, b | u²(u − 1) is bounded through coprime splits, with 1/(g√f) ≤ 1/√b.

All correct, and all checked exactly (§3).

**§3, Weyl (2).** This is standard Weyl differencing (|S|^(2^(k−1)) ≤ (2b)^(2^(k−1)−k)·Σ min(b, 1/‖k!αh₁⋯h_(k−1)‖)),
with:
- zero products contributing O(1/b);
- multiplicity at most 2^(k−1)·τ_(k−1)(m) ≤ 8τ(m)²;
- the standard (N/Q′ + 1)(b + Q′ log Q′) bound.

Expanded correctly, it gives b^(−0.95+o(1)) for the 2^(k−1)-th power, so the exponent is 0.95/2^(k−1) ≥ 0.95/8 =
19/160 > 0.11. Proved here, not cited, and with no dependence on i.

**§3, Fejér (3).** ν({0}) ≤ 1/H + 2W follows from H·ν({0}) ≤ ∫K_H dν. The arc lower bound comes from shrinking the
arc by H^(−1/2) at each end and convolving with K_H: the tail ∫ 1/(4Ht²) gives O(H^(−1/2)) outside the arc, and the
nonzero coefficients total ≤ 2HW. Correct, for any sub-probability ν.

**§4, single hits at i ≥ 2.**
- With r = R + b^(i−1)t, the carry is ⌊U + Lt/b⌋ + P(t), with L = 2R or 3R² and P an integer polynomial. The t² and
  t³ terms are integers because i ≥ 2.
- The old labels mod g are constant on t ≡ t₀ (mod g). The labels at position i − 1 are affine with slope 2u or 3u²,
  both ≡ 0 mod g after a step of g. P(t) mod g is constant there too.
- (U + Lt/b)/g runs over a full translated grid of spacing g/b, because gcd(L/g, b/g) = 1. Hence |Σ_t count − b| ≤ g²
  for every R and every old letter: exact on my data (§3).

**§4, single hits at i = 1.**
- The measure is restricted by Möbius inclusion–exclusion on gcd = g (τ(b) terms, each [m | u] with m | b) and by the
  old letter mod g (Fourier mass ≤ g).
- The leading coefficient h/(bg) has reduced denominator in [b/H, bG] = [b^0.98, b^1.001]. That lies inside Weyl's
  window [b^0.95, b^(k−0.95)] for k = 2 and k = 3.
- The error is τG²(H^(−1/2) + HτG·b^(−0.11)). Its exponents are −1/125 and −87/1000, both o(1/log b).

My exact data agree with this equidistribution. At cutoffs G = 30 and 210, at b up to 9,699,690 (primorial),
3·10⁶, 2^20, 3^12 and 2·(2^20 − 1), the truncated per-hit average equals Pr(g ≤ G) to within 0.006 everywhere except
one case. That case is X at the primorial with G = 210, where the average exceeds Pr(g ≤ G) (0.966 against 0.939),
which is the harmless direction (`out/hits1_b.txt`).

**§5, overlaps.** The congruence (4) Z = 2B − 3uA + 3ud − 2e ≡ 0 follows from eliminating z (3u × first − 2 ×
second). It is proved in Lean, and exact on every joint hit in my data. Both expansions of Z/b mod 1 hold, and I
checked them on 203,936 exact rational cases (§3).

At level 1:
- With a = 2, the leading coefficient h(Lb − 1)/b² has gcd(Lb − 1, b) = 1, so its denominator is ≥ b²/H.
- With a = 3, the leading coefficient 3h/b has denominator ≥ b/(3H).
- The λ-varying coefficients C_m(3hu/b) are handled by partial summation, with Σ|C_m| and Σ|C′_m| ≪ log b
  uniformly in λ. That uses (2) on subintervals, which (2) allows.

At i = 2, the quadratic coefficient 3hu/b has denominator ≥ b/(3HG) on g_X ≤ G, since gcd(3hu, b) ≤ 3h·gcd(2u, b).

At i ≥ 3, the t-sum vanishes unless 6huw + h(3uL − 2M) + 2mu ≡ 0 mod b. Here w is uniform mod b because i ≥ 3, so
the fraction of w satisfying it is ≤ gcd(6hu, b)/b ≤ 3hG/b. The modulus-one phases depending on w are bounded
absolutely after the t-sum is done, which is legitimate.

So W ≪ b^(−0.09+o(1)), giving ν({0}) ≪ b^(−0.02), and (5) holds with room to spare.

**Uniformity.** No error term depends on i except the counts of pairs: 4i single-hit types, each with error
b^(−0.0005+o(1)), and (2i)² overlap pairs, each ≤ G·b^(−0.019). The total is i²·b^(−0.018+o(1)) = o(1) for
i ≤ D, and would stay o(1) for i up to b^0.009. The only dependence on the shape of b is τ(b) = b^(o(1)), the
standard divisor bound, which holds uniformly. "Bounded" never hides a dependence on b.

**Assignment points.**
1. The o(1) is uniform in i ≤ D and in the shape of b. Losses are counted at survivors only, each once (above).
2. Levels 1 and 2 are bounds, not exact formulas (§3 below). This agrees with TB.2/TB.3: the text avoids per-node
   and per-gcd-class claims and averages over all parents. Its level-1 statement is an average over all u, so the
   b = 10, 16 and b = 12 facts do not touch it.
3. The singular classes g > G are discarded only from lower bounds (above).
4. The carry congruence is proved in the text and in Lean. The exponential-sum estimate is proved in §3, not cited.
   Its saving b^(−0.11) is fixed and independent of i, against D levels and 16i² pairs: enough.
5. Junction: PR 162's Corollary covers i ≥ D and this PR covers 1 ≤ i ≤ D, with the same D = ⌈ln b⌉. Both are
   "sufficiently large b", ineffective, with separate thresholds; together they hold for b ≥ the larger of the
   two. The highest level asserted here is D. "Every level" holds only if 162 holds.

## 3. What I recomputed and tested (own code, exact integers and fractions)

- `lemmas.py` (`out/lemmas.out`, 0 failures):
  - (a) Pr(g > G) ≤ τ√(3/G), squared exactly, for both gcds, every G and every 3 ≤ b ≤ 600 (worst ratio² 1/6).
  - (b) Mean of gcd(2u, b), gcd(3u², b) and gcd(u(2 − 3u), b) ≤ 6τ²√b (worst ratio 0.005); the sharper ≤ 6τ² for the
    third; Pr(b | u²(u − 1)) ≤ τ/√b (worst ratio² 1/3); all for b ≤ 600.
  - (c) |Σ_t g[carry ≡ d mod g] − b| ≤ g² for every R and old letter at i = 2 (b ≤ 30) and i = 3 (b ≤ 12); worst
    deviation 0.97·g².
  - (d) Congruence (4) on every joint hit there.
  - (e) Both Z expansions of §5, exact rationals, levels 1 to 3.
  - (f) Every exponent of the notes, as fractions:
    - Weyl, k = 4: 19/160 ≥ 0.11.
    - −1/2000 (Pr(g > G)).
    - −1/125 and −87/1000 (level-1 single-hit errors).
    - Weyl windows: 49/50 to 1001/1000; 99/50; 49/50; 979/1000.
    - −9/100 (level-1 W).
    - −9/500 (overlaps).
    - −499/1000 (dead parents).
- `loss.c`: exact b·T_i − T_(i+1) split into SX, SY, J (both), E (X = Y fresh), with the identity L = SX + SY − J + E
  asserted. Ranges: i = 1 for b ≤ 1000; i = 2 for b ≤ 300 plus 330, 343, 361, 420, 512; i = 3 for b ≤ 60 plus 64, 81,
  90, 100; i = 4 for b ≤ 30; i = 5 for 11 ≤ b ≤ 20. Totals over the notes' ranges are 6612/33483, 17925/149940,
  11869/124608 and 612/6215, **equal to the notes' table**.
- **From which side 4i is approached** (normalised by b^i, as in (1)):
  - Level 1: L/b < 4 occurs last at b = 180 (3.80) up to 1000. Above 200 the minimum is 4.14 (b = 570), and values
    near 1000 are about 5.
  - Level 2: L/b² − 8 is still negative at b ≈ 100 to 200 (−1.20 at 100) and ≈ +0.3 to +0.6 at b = 330 to 512.
  - Levels 3 to 5: well below 4i at every reachable b (L/b³ = 8.95 at b = 100; level 5 nearly all dead).
  - Overlaps J/b^i fall (level 2: 0.12 at b = 100, 0.03 at b = 512). E/b^i → 1.

  The slow approach is the dead fraction (≈ 2i²/b), as the notes' route predicts. This is no counterexample: the claim
  is asymptotic. It does show that (1) carries no information at any base we can count for i ≥ 3. Conjecture T itself,
  measured against T_i, is in our record for i ≤ 3, b ≤ 200.
- Bases with many small primes (210, 2310, 30030, 510510, 9699690, 420, 630): no persistent deficit in the single-hit
  averages beyond the predicted truncation loss. The low values at b = 570 (SY/b = 1.47) are a small-b effect: the
  Y averages at 3·570, 9·570 and so on climb back to Pr(g_Y ≤ G).

**Not checked:** the asymptotic ≪-constants in (2), (3) and (6) were checked as proofs, not numerically (no finite
test can reach G ≥ 2). Level-1 Fourier coefficients were not computed. The Lean file was not compiled. The module
`Mathlib.Basic.Real.Basic` imported by `Overlap.lean` was not looked up: no Mathlib tree on ivory. I know of
`Mathlib.Data.Real.Basic`, not this name, and the compile report will settle it.

## 4. Lean (`Overlap.lean`, 50 lines, read in full)

Scan: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom` declaration or `opaque`. The only hits are four `#print axioms` lines
(46–49).

Statements:
- `necessary`: over ℕ, A + 2uz ≡ D and B + 3u²z ≡ E (mod b) imply 2B + 3uD ≡ 3uA + 2E (mod b). This is (4).
- `first`: a real ring identity, the level-1 expansion multiplied by b². fx and fy are free reals, so it says nothing
  about floors.
- `higher`: a real ring identity, the i ≥ 2 expansion with r = b^(i−2) and s = b^(2i−3) as free reals.
- `grid`: for coprime m, k, j ↦ kj mod m is injective on Fin m.

None states a count, a floor identification, an estimate or the theorem. The floor identifications are the parts I
checked by hand and on exact data (§3 (e)).

## 5. For the record (P1)

This settles, non-effectively, the early levels 1 ≤ i ≤ ⌈ln b⌉ of Conjecture T in every sufficiently large base. With
PR 162's corollary (i ≥ ⌈ln b⌉), if that holds, it gives Conjecture T at every level, and hence
T_k ≤ T_1·∏_(1≤i<k)(b − 2i), for b ≥ an unspecified b₀. It does not change:
- the finite range (TB entries; b ≤ 200 at i ≤ 3 by computation);
- TB.8 for b = 2q (explicit there);
- any existence question.

## 6. Rule breaches

One. I took my single look at the detached M4 run about ten minutes before the due time I had set (it had already
finished). Nothing else: all computation was on the M4, one process at a time with the busy count read first
(0, 2, 4, 3); nothing was written under /tmp on ivory; I did not read referee B's files.
