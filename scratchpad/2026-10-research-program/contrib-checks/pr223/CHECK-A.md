# Pull request 223 (`line-energy`), referee A: the statement audit against C4.36 §3.1, §3.2 and readings R1, R2, R4

Referee A, alone. Started 12:39 UTC, report written from 12:45 UTC on 2026-12-28 (both by `date -u`). Files in
`contrib-checks/pr223/A/`: `FIRST.md` (12:39 UTC, before any proof or Lean body of the contribution was opened),
`arith.py` and `arith.out` (exact integer checks, one run on the M4, under a second). Read: `NOTES.md` whole, the
thirteen Lean modules whole, `check.py`, `reproduce.sh`; O = `offset-words/NOTES.md` §2 to §3.4 and the statement
of `Lumen.Offset.lines`; R1, R2, R4; the uses of O §3 in `paired-heads`, `own-window`, `cube-lifts`, `markers`,
`low-sampler`. Contributed scripts not run. **Lean not compiled by me.** The compile report
(`contrib-checks/compile-2026-12-28c/REPORT.md`) did not exist when my verdicts were written; not compared.
Not read: `CHECK-B.md`, `B/`.

## Verdict

**No error, no gap, no counterexample, no difference between a named Lean statement and the recorded text it is to
replace.** Every named statement, read hypothesis by hypothesis, is O §3.2 (1) with the same root law, the same lower
variable, the same two words, the same refresh, independent in the two coordinates, for arbitrary unit-bounded G, f,
on the three recorded ranges with the recorded exponents. Two points of wording (not errors), below under (b) and (c):
the depth cutoffs are explicit numbers that the record's "i ≥ d, p large" meets only for p ≥ 10,384,446,717,987
(rate400); and O's §3.1 exponent 1/20 is in Lean only for the shorter blocks m ≤ i/(100(A+1)), not for O's own m.

## (a) Statement audit (each statement in ordinary mathematics, beside O)

Notation of the Lean files: b = pR; `Words p R m` = (ℤ/b^m)²; `RingP p m` = ℤ/p^m; i = r + m.

- **`rep p R i c e y`** = R^i·((c·y^e) mod p^i). **`words p R r m c y`** = (⌊rep(i,2,y)/b^r⌋, ⌊rep(i,3,y)/b^r⌋)
  read in (ℤ/b^m)². O §2: V_{e,i} = R^i(R^(−i)y^e mod p^i), W_e = ⌊V_{e,i}/b^r⌋. Since R^i c ≡ 1 mod p^i,
  c·y^e ≡ R^(−i)y^e mod p^i, so rep = V exactly (the CRT representative ≡ 0 mod R^i, ≡ y^e mod p^i, in [0, b^i));
  V < b^i gives W < b^m, so the cast to ℤ/b^m loses nothing. Same object; digit order irrelevant (whole words);
  the factor R^i is present. `spec` proves rep ≡ y^e mod p^i; `exact_label` proves W_e = ⌊b^m·(c y^e mod p^i)/p^i⌋.
- **`redraw p R m k f w`** = E_{j₂, j₃ < p^(m−k)} f(w + (b^k R^(m−k) j₂, b^k R^(m−k) j₃)) in (ℤ/b^m)², two
  independent indices. With k = m − l: j < p^l, shift b^k R^l j. O §3.2: T = b^(m−l)R^l ℤ mod b^m, which has
  b^m/(b^k R^l) = p^l elements, and Π_l averages over T², one coordinate at a time. Same. Writing w = w₀ + b^k w₁,
  the shift changes only w₁ ↦ w₁ + R^l j mod b^l, which runs once over the class of w₁ mod R^l: O's "refresh the
  last l digits in their two independent classes modulo R^l". The top l digits of the m-digit word = the depth
  positions j..i−1, the pairs §3.4 draws. **`refresh_exact`**: the average over (ℤ/p^m)² of f(w + (R^m p^k t₁,
  R^m p^k t₂)) equals `redraw` (each element of the subgroup is hit p^k times). Checked by hand: embed(p^k j) =
  R^m p^k j = b^k R^(m−k) j in ℤ/b^m; period p^(m−k). Sound.
- **`original p R r m k c a₀ G f`** = E_{h < p^(r+m−1)} G(y mod p^r)·(f(W(y)) − redraw f (W(y))), y = a₀ + p·h.
  Root law: for a₀ < p, y runs once over every residue mod p^i that is ≡ a₀ mod p: the uniform law on that class,
  O's law with a₀ = 2 (2 < p and 2 coprime to p for p ≥ 5). Lower variable: x = y mod p^r, the whole lower root,
  so any test of the lower string is a function G(x). G : ℕ → ℂ and f : (ℤ/b^m)² → ℂ arbitrary with ‖·‖ ≤ 1 (no
  measurability, positivity or product restriction; finite types throughout).
- **`rate400`**. Hypotheses: p prime, p ≥ 5; a₀ coprime to p, a₀ < p; p coprime to R; R² ≤ p^15; 1 ≤ l ≤ 801;
  i ≥ 160,900; R^i c ≡ 1 mod p^i; ‖G‖, ‖f‖ ≤ 1; instances NeZero p, NeZero R (R ≥ 1; supplied by p prime and
  R positive; restrict nothing). Conclusion: |original at m = ⌊i/100⌋, r = i − m, k = m − l|^400 ≤ p^(−i), i.e.
  |(1)| ≤ p^(−i/400) for every G, f. O (1): the same quantity and the same bound p^(−i/400), at m = ⌊i/100⌋,
  1 ≤ l ≤ h = 801. R² ≤ p^15 ⟺ R ≤ p^(15/2) for integers: R1's range; O's p⁶ ≤ R ≤ p⁷ is inside.
- **`rate4000`**. Same with R ≤ p⁹, m = ⌊i/1000⌋, 1 ≤ l ≤ 1130, i ≥ 2,267,000, exponent 4000: C4.37 §2.1 at A = 9
  (m₀ = ⌊i/1000⌋, h = 1130, (1) ≤ p^(−i/4000)), as R2 re-derived it.
- **`rateA`**. A natural; R ≤ p^A; m = ⌊i/(100(A+1))⌋; l ≥ 1, 2l + 7 ≤ m; exponent 400(A+1). Conclusion
  |(1)| ≤ p^(−i/(400(A+1))): exactly the exponent of C4.37 §2.1 and of C4.44 §3.1 as R4 derived it.
- **`word_error`** (a natural coprime to p, any c coprime to p, p prime > 3, 0 < m ≤ r, b^m p^k ≤ p^d with
  d = ⌊(⌊i/2⌋ − m)/5⌋): Δ_a := Σ over all b^(2m) pairs w of |P(W = w | y ≡ a mod p^m) − b^(−2m)| ≤ 22/p^k. The
  root is a + p^m t + p^r z (t < p^(r−m), z < p^m): every residue ≡ a mod p^m, mod p^i, once (a of any size).
  This is twice the conditional total variation, per root class mod p^m, unweighted, no survival.
- **`wide_error`** (R ≤ p^A, 0 < m, 100(A+1)m ≤ i, c coprime to p): Δ_a^20 ≤ p^(−i), so Δ_a ≤ p^(−i/20) for every
  unit a: O §3.1's exponent, per class and in L¹ (stronger than O's joint TV, since the law of a is exactly
  uniform), but only for m ≤ i/(100(A+1)).
- **`projection_bound`** (k < m ≤ r, p prime > 3, a₀ and R coprime to p, R^i c ≡ 1, b^m p^k ≤ p^d):
  |correl|² ≤ 89/p^k; via **`projected`**: |correl|² ≤ p^(−k) + 4·E_{v,u} Δ_{a(v,u)}, a(v,u) = a₀ + p(u + p^k v),
  v < p^(m−k−1), u < p^k (every residue mod p^m in the class a₀ mod p, once, as a₀ < p). **`alignment`**:
  original = correl (the reindexing **`reorder`** y = a + p^m t + p^r z, and a + p^m t = y mod p^r).
- **`actual`**: W(a + p^m t + p^r z) = W(a + p^m t) + R^m·c·(2a z, 3a² z) in (ℤ/b^m)², from `Lumen.Offset.lines`
  (hypotheses: p, R > 0, coprime, m ≤ r, R^i c ≡ 1, the four CRT properties, all supplied by `spec`). O §3.2's line.

Hypotheses in Lean that the notes omit: none (NeZero only). Hypotheses absent from the notes' table but needed:
none. a₀ < p is in the notes. A hypothesis nothing satisfies: none (each rate is met on its recorded range, below).

## (b) The three ranges against the record (re-derived; `arith.out`)

- **rate400 against O and R1.** O §3 and R1: m = ⌊i/100⌋, r = i − m, 1 ≤ l ≤ h = 801 (n = 800 is l = 800 in
  the second projection of §3.3/§5), R ≤ p^(15/2); C4.41 (`cube-lifts`) uses h₀ = 801 at Q ≤ p^(15/2): all covered.
  Cutoff, proved for every i, not only the first N: write i = 100m + s, 0 ≤ s ≤ 99. i ≤ 200(m − l − 3) ⟺
  100m ≥ s + 200l + 600; worst s = 99, l = 801 gives m ≥ 1609 ⟺ i ≥ 160,900; i = 160,899 fails (sharp). Script:
  no failure in 10⁶ depths from the cutoff. The record uses (1) at d ≤ i ≤ s, d = ⌈p^(2/5)⌉ (O line 111; the second
  projection at depth i − 1 > d), never at a bounded depth; d ≥ 160,900 ⟺ p² > 160,899⁵ ⟺ p ≥ 10,384,446,717,987.
  R1's p₀ (about exp(0.4·e^1800)) is far above; so "large p" now has to mean also p ≥ 1.04·10¹³, which it already
  does. **Note:** PR 204 A records (1) "for i ≥ 160,600"; rate400 starts at 160,900; depths 160,600..160,899 are not
  in Lean. No recorded sentence uses them (the recorded range is i ≥ d with p large); the record must not carry
  "160,600" at Lean level.
- **rate4000 against C4.37 §2.1 and R2.** n = 1129, h = 1130, m₀ = ⌊i/1000⌋, R ≤ p⁹, exponent 1/4000: identical.
  Cutoff: i = 1000m + s, s ≤ 999: 1000m ≥ s + 2000l + 6000, worst 2,266,999, m ≥ 2267 ⟺ i ≥ 2,267,000 (2,266,999
  fails). R2's threshold d₀ ≥ 1000(A+1)(h+1) = 11,310,000 (p ≥ 430,186,142,381,221,262) is stronger. Users: C4.40
  (`own-window` §3, any unit class a: a₀ arbitrary covers it), C4.42 (`markers`, l = 1, via R3), C4.38 via (2).
- **rateA against C4.44 §3.1 and R4.** C4.44 takes A ≥ 7 integral (its (1)), R ≤ p^A, m₀ = ⌊i/(100(A+1))⌋,
  l′ ≤ h = n + 1, n = (A+1)³ + (A+1)(A+2) + A + 10, i ≥ d₀ = ⌈p^(2/5)⌉. rateA needs m ≥ 2l + 7, i.e. (for l = h)
  i ≥ 100(A+1)(2h+7); R4's condition i ≥ 200(A+1)(h+4) gives m ≥ 2h + 8 (checked exactly, A = 7..39), and
  i ≥ d₀ ≫ (A+1)h gives it for large p. Exponent: rateA gives |(1)| ≤ p^(−i/(400(A+1))), the exponent R4 derived
  (R4 B3 and S1) — not weaker. No A-dependent threshold beyond m ≥ 2l + 7.
- In all three, no upper bound on i (O's "i ≤ p⁸" is not needed), and every prime p ≥ 5 is allowed: at Lean level
  (1) is effective in p, with only the depth cutoff.

## (c) What the formal statements replace, and what they do not

Every use of O §3.1 I found in C4.36 to C4.44 goes through (1) (and then (2)): O §3.2 line 191 (inside (1));
C4.37 §2.1 "Projection" (box error → (1)); C4.40 §3 "for clarity on the inputs to (2)" (box p^(−i/20) and
projection p^(−i/4000)); C4.41 `cube-lifts` audit (box error → (1) at Q ≤ p^(15/2)); C4.42 (R3: "unweighted
projection error p^(−i/4000)"); C4.44 §3.1 (box and line → (1)); C4.38 §5 only through (2). No place uses the
joint TV estimate of §3.1 on its own (searched for "§3.1", "i/20", "total variation" in all contributed notes).
So in each place rate400/rate4000/rateA suffices where (1) is used; nothing rests on §3.1's own sentence except
§3.1 itself. Where §3.1 is stated as a result: wide_error gives it (per class, L¹) at C4.37's m₀ = ⌊i/1000⌋
(A = 9) and C4.44's m₀; at O's own m = ⌊i/100⌋ Lean gives only Δ_a ≤ 22p^(−g) with b^m p^g ≤ p^d, i.e. about
p^(−9i/500) at R ≤ p⁷ and p^(−13i/1000) at R ≤ p^(15/2) (g ≈ i(49 − 5(ρ+1))/500): **O's "within p^(−i/20)" at
m = ⌊i/100⌋ stays written** (read twice, PR 204; the Fourier L¹ bound only read), harmlessly, as (1) no longer
needs it.

## (d) The proof guide in exact arithmetic (re-derived by hand; integers checked by `arith.py`)

- numeric: J = ⌊M/B⌋ + D + 2 ≤ M/B + 2D (D ≥ 2), so X = BJ/M ≤ 1 + 2BD/(DQ) = 1 + 2Y; √((M²/D²)μ/S) =
  J/(D√S) ≤ J/(DQ²); B²(μ + J/(DQ²)) = X² + (BJ/M)·(BM/(DQ²)) = X² + XY (M = DQ). (1 + 2Y)² + (1 + 2Y)Y
  = 1 + 5Y + 6Y² ≤ 1 + 11Y ⟺ Y ≤ 1. `l1`: |x − 1/|W|| ≤ (C − x) + (C − 1/|W|) for x, 1/|W| ≤ C, summed: ≤ 2(|W|C − 1)
  (the factor 2 from the positive excess); hence Δ ≤ 22Y ≤ 22/p^k when B p^k ≤ p^d.
- `affordable`'s side conditions from d = ⌊(H−m)/5⌋, K = H − d: K ≥ m, 4d ≤ K − m, S = p^(K−m) ≥ p^(4d) = Q⁴,
  M = p^H = DQ, B ≤ p^d (from b^m ≥ p^m and b^m p^k ≤ p^d): all hold (by hand; scan m < 400, r up to m + 3000).
- |C|² ≤ p^(−k) + 4E_aΔ_a: Jensen over v, then per v `compare`: Jensen over u, `one_line` (|G| ≤ 1; the line average
  of (1 − P_T)f is translation-invariant along the line, so its value at W(x) equals its mean over W(y), bounded by
  4 = 2²; `transfer` costs 4Δ_a); `block` (= `localized` with E|f|² ≤ 1) gives Σ_u ≤ 1, divided by the p^k
  directions of the block. Then 1 + 4·22 = 89.
- 89 ≤ 5³ = 125, 22 ≤ 5² = 25. `decay`: x² ≤ 89p^(−k) ≤ p^(−(k−3)), x^(4N) ≤ p^(−2N(k−3)) ≤ p^(−i) if i ≤ 2N(k−3).
- `short_budget`: (pR)² ≤ p^17, need 17m + 2k ≤ 2d: with i ≥ 100m, ⌊i/2⌋ − m ≥ 49m, 2d ≥ (98m − 8)/5, and
  17m + 2k ≤ 19m − 2 ≤ (98m − 8)/5 ⟺ 3m ≥ −2. `wide_budget`: M′ = (A+1)m, i ≥ 100M′, d ≥ (49M′ − 4)/5 ≥ 2M′ − 1 ≥
  M′ + k. wide_error's q + 2 + (A+1)m ≤ d (q = ⌈i/20⌉): d ≥ (i − 2M′ − 9)/10 and the need is i ≥ 24M′ + 77, true
  for i ≥ 100M′ except possibly M′ = 1, i = 100, checked exactly (d = 9 ≥ 8). Script: no failure (A < 60, m ≤ 3000
  for the budgets; A < 12, m < 200, 4000 depths each for wide_error).
- The cutoffs (every i from the cutoff on, with the sharp first failure): under (b). E = 4N with N = 100, 1000,
  100(A+1) from `decay`; rateA's i ≤ 2N(m − l − 3) from i < N(m + 1) and m ≥ 2l + 7, exactly.

## (e) The orthogonality (re-derived; the example recomputed in `arith.out`)

det[[2ca, 2ca′], [3ca², 3ca′²]] = 6c²aa′(a′ − a). For a = a₀ + p(u + p^k v), v fixed, u ≠ u′ < p^k: a′ − a =
p(u′ − u), v_p ≤ 1 + (k − 1) = k, so (a′ − a) | p^k in ℤ/p^m (`gap` by Bézout); 6, c, a, a′ units (p > 3), so the
adjugate puts p^k·(ℤ/p^m)² in the sum of the two images (`rawSpan`, explicit preimages). p^k directions per block
(u < p^k), all ≡ a₀ mod p. Embedding by R^m: R^m p^k (ℤ/p^m) = b^k R^l ℤ mod b^m = T (`span`). Obstruction:
p = 5, m = 3, k = 1, R = c = 1: (60a − 30a²) ≡ 0 mod 125 at a = 2 and 27 (both 0); the grid shift (5, 0) changes
the phase by 25 ≢ 0; 27 − 2 = 25 does not divide 5 in ℤ/125; det ≡ 100. The two lines span the grid for every
pair inside the block v = 0 (u < 5), and not for (2, 27). 2 and 27 are in different blocks (v = 0, 1); the Lean
proof applies `directions` only to two indices of one block (`projected` calls `compare` for each fixed v, after
Jensen in v), so the cross-block pair never needs orthogonality.

## (f) Arbitrary starting points (issue 222)

`both_splits`: (t, z) ↦ a + p^m t + p^r z equals (v, j, z′) ↦ a + p^m(j + p^(K−m)v) + p^L z′, j < S = p^(K−m),
v < p^(L−K), z′ < p^H = M (count p^(r) both sides). `high_line` (L ≥ H): ⌊c y^e/p^L⌋ mod p^H moves on the line of
direction c(2x_j, 3x_j²) with start top(x_j), which depends on j: `spread` takes an arbitrary start w : I → W.
`larger_span`: differences p^m(j′ − j) divide p^K. `enlarge`: from the exact floors of `cell` (both roundings:
⌊uM/B⌋ ≤ q < ⌊uM/B⌋ + ⌊M/B⌋ + 2), after any translation by [0, D)² the point lies in the cyclic band of length J;
`band` is an image in ℤ/M (wrap allowed), `area` uses card of image ≤ J (overlaps allowed). `restriction` charges
|W|/|J| = M²/D² for the injection of [0, D)² (`transversal`: injective and a set of coset representatives of the
grid; `flat` needs exactly that). `joint` bounds the mass of every word pair w (∀ w) by U, then `l1` sums over all
B² pairs: every pair of boxes charged. Nothing is assumed about the intercept. Sound.

## (g) Issue 221's kill rules

Unweighted error explicit (word_error, 22/p^g); lower test a function of all of y mod p^r; saving p^(−k) = p^(l−m)
in the squared bound from the uniform comparison law; both power directions (2a, 3a²) with the refresh subgroup
T², conditioning mod p kept (a ≡ a₀ mod p in every block); no survival indicator anywhere. All met.

## (i) The contributed `check.py` (read, not run)

`check_words`: three cases, every unit y mod p^i (not one class mod p; harmless), the CRT word built from a lift
independent of c, the line identity, the refresh set against the direct class description: not vacuous (asserts),
but R = 1 in the first case makes the words trivial in R. `energy`: mod 25, the five directions a ≡ 2 mod 5 (one
block, k = 1, m = 2), pairwise orthogonality of the centred projections and Bessel on one test: not vacuous.
Obstruction: three congruences only. `endpoints`: only the first N depths from each cutoff and only l = lmax
(my proof above covers every depth). `reproduce.sh` writes into `mktemp -d` and offers `lake exe cache get` under
GET_CACHE (not run; relevant to the compile agent only).

## (j) Level and wording

**The record may state (given a clean compile with the three standard axioms):** "O §3.2 (1) is proved in Lean,
for the uniform root on any unit class a₀ mod p (O's a₀ = 2 included), the whole lower root x = y mod p^r as the
lower test, the two CRT words and the independent refresh of their top l digits in their classes mod R^l, every
complex G, f bounded by one, every prime p ≥ 5 and every R ≥ 1 prime to p, on three ranges: R ≤ p^(15/2),
m = ⌊i/100⌋, 1 ≤ l ≤ 801, i ≥ 160,900, |(1)| ≤ p^(−i/400) (`rate400`: O's and R1's range); R ≤ p⁹, m = ⌊i/1000⌋,
1 ≤ l ≤ 1130, i ≥ 2,267,000, p^(−i/4000) (`rate4000`: C4.37 §2.1 at A = 9, R2); any natural A, R ≤ p^A,
m = ⌊i/(100(A+1))⌋, 1 ≤ l, 2l + 7 ≤ m, p^(−i/(400(A+1))) (`rateA`: C4.44 §3.1, R4). The depth cutoffs are met
on the record's range i ≥ ⌈p^(2/5)⌉ once p ≥ 1.04·10¹³ (rate400) and under R2's and R4's own thresholds. O §3.1's
exponent 1/20 is proved in Lean per root class (L¹) for blocks m ≤ i/(100(A+1)) with R ≤ p^A (`wide_error`:
C4.37, C4.40, C4.42, C4.44), not at O's own m = ⌊i/100⌋, where it stays written and is no longer needed for (1)."
C4.36, C4.37 and C4.44 may say their (1) is in Lean on those ranges; their (2), §3.3, §3.4 and onward rest in
writing as before (PR 225 is a separate question).

**It must not state:** that §3.3 (the weights, the sign and moment separation), §3.4 and (2), §4 to §7 (patterns,
drift, potential, mass), C4.36's theorem, C4.37's transfer, the chain C4.36 to C4.44, or any pinned statement or
conjecture 4 are in Lean; that (1) is in Lean at every depth (only from the cutoffs; not from 160,600); that O's
§3.1 at m = ⌊i/100⌋ with exponent 1/20 is in Lean; that "checked by the author" is a check here.

**Target B after this:** (1) is done on the three ranges; next in order: §3.3 in Lean (PR 225's question), then §3.4's
class and draw identity (2) as a statement about the weighted measure, then §5 (drift (4)) and §6 to §7.

## What I re-derived and what I only read

Re-derived: every statement of (a) against O (definitions unfolded by hand); every inequality and constant of (d)
and the cutoffs of (b) (by hand, integer scans as a check); (e) and the obstruction; the logic of `compare`,
`one_line`, `transfer`, `spread`, `flat`, `centered`, `restriction`, `enlarge`, `l1`, `numeric`. Only read: the
Lean tactic proofs as Lean text (whether each `omega`, `field_simp`, `nlinarith` closes its goal is the compile's
question); `Lumen.Offset.lines` (statement read; proof checked by PR 204's compile); the Fourier L¹ bound of O §3.1.

## Rule slips of my own

The memory bound inside `arith.py` was refused by the M4 (setrlimit raised ValueError for both limits, printed in
`arith.out`); the script ran on without a bound instead of stopping (small integer loops, under a second). Busy
count read (0) in its own call before the run. Nothing written under /tmp or /dev/shm; nothing computed on ivory;
nothing of mine left running on ivory or the M4.
