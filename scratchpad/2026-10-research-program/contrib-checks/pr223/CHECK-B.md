# Pull request 223 (`line-energy`), referee B

Referee B, alone. `B/FIRST.md` written 12:39 UTC (by `date -u`) before any contributed proof or Lean file was opened.
Lean not compiled by me. Contributed `check.py` and `reproduce.sh` read, not run. All computation on the M4 in a folder
of my own, one process at a time; programs, `FIRST.md` and the foreground outputs (`out_ranges.txt`,
`out_localized.txt`) are in `B/` and all outputs of the detached run of (h). Not read: `CHECK-A.md`, `A/`.
Markers: **[D]** re-derived or computed by me, **[R]** only read.

## Verdict

**No error, no gap, no counterexample, and no difference between a named Lean statement and the recorded text it is
to replace.** `original` is O's quantity (1) of §3.2 with O's objects (root law, whole lower root, CRT words with the
factor R^i, quotient by b^r, two independent refreshes of the top l digits within their classes mod R^l); `rate400`,
`rate4000`, `rateA` state (1) with the exponents of O/R1, of C4.37 §2.1/R2 and of C4.44/R4 respectively, on ranges that
contain every recorded use. **What is not replaced:** O's §3.1 as stated (exponent 1/20 at m = ⌊i/100⌋, R ≤ p⁷)
is NOT proved (the notes say so); it is used in the record only inside the proof of (1), so (1) no longer rests on it.
Three remarks, none a defect: (i) the depth cutoffs are exact and lie far below O's d = ⌈p^(2/5)⌉ only for
p ≥ 1.04·10¹³ (rate400) resp. below C4.37's explicit d₀ ≥ 11,310,000; (ii) for C4.44, `rateA` needs
m₀ ≥ 2l + 7, which R4's corrected threshold i ≥ 200(A+1)(h+4) meets and the uncorrected form 200(A+1)(h+2) does not
(both are dominated by i ≥ d₀); (iii) the inequality cannot tell independent refreshes from tied ones (it holds for
every subgroup of the refresh grid), so the identity of the object rests on the definition `redraw`, checked below.

## (a) Statement audit [D: read every statement of the thirteen files; objects rebuilt in `B/words.py`]

Lean, in ordinary mathematics (`Original.lean`, `Projection.lean`, `Directions.lean`):
- `rep p R i c e y = R^i·(c·y^e mod p^i)`; `words p R r m c y = (⌊rep(r+m,2,y)/(pR)^r⌋, ⌊rep(r+m,3,y)/(pR)^r⌋)` cast to
  `ZMod((pR)^m)²` (injective: rep < b^i). With R^i·c ≡ 1 (mod p^i), c·y^e mod p^i = R^(−i)y^e mod p^i, so rep is O's
  V_(e,i) (≡ 0 mod R^i, ≡ y^e mod p^i, in [0, b^i)) and `words` is O's W = (W₂, W₃). [D] My program builds V by CRT
  (extended Euclid, then checks divisibility, residue and range on every root): 0 failures in all four cases (h).
- `redraw f w = E_{a,b < p^(m−k)} f(w + (s(a), s(b)))`, s(j) = (pR)^k·R^(m−k)·j in ZMod(b^m): two INDEPENDENT averages,
  addition mod b^m, j < p^l (l = m − k). O's T = p^(m−l)R^m ℤ mod b^m = b^k R^l ℤ mod b^m, order p^l. Same group.
  `refresh_exact` equates it with the group average of `refresh` (the embedding by R^m of p^k(ℤ/p^m)²). [D] O's
  digit description ("freeze the first m−l digits, refresh the last l within their class mod R^l") built from digits
  and compared, as sets, with the shift set for every word value: 0 mismatches at b^m = 25, 100 (l = 1, 2)
  and 196, 225 (l = 1).
- `original p R r m k c a₀ G f = E_{h < p^(r+m−1)} G(y mod p^r)·(f(W(y)) − redraw f (W(y)))`, y = a₀ + p·h.
  Root law: uniform on the p^(i−1) residues mod p^i that are ≡ a₀ (mod p) — O's law for a₀ = 2 (allowed: 2 < p,
  coprime to p ≥ 5). Lower variable: y mod p^r, the WHOLE lower root (O's x); G : ℕ → ℂ arbitrary with ‖G‖ ≤ 1;
  f : (ℤ/b^m)² → ℂ arbitrary with ‖f‖ ≤ 1. No measurability, positivity or product restriction.
- `rate400`: p prime, p ≥ 5, a₀ coprime to p, a₀ < p, gcd(p, R) = 1, R ≥ 1 (instance `NeZero R`), R² ≤ p¹⁵,
  1 ≤ l ≤ 801, i ≥ 160900, R^i c ≡ 1 (mod p^i), any G, f bounded by 1 ⟹ |original(r = i − ⌊i/100⌋, m = ⌊i/100⌋,
  k = m − l)|^400 ≤ p^(−i). That is (1) of O: |E G(x)(φ − Π_lφ)(W)| ≤ p^(−i/400). `rate4000`: R ≤ p⁹, m = ⌊i/1000⌋,
  1 ≤ l ≤ 1130, i ≥ 2,267,000, exponent 4000. `rateA`: R ≤ p^A, m = ⌊i/(100(A+1))⌋, l ≥ 1, m ≥ 2l + 7, exponent
  400(A+1). No hypothesis beyond these: no `Fact`, no bound on c, no upper bound on i, no decidability or finiteness
  instance that restricts a range (`DecidableEq`/`Fintype` instances are on ZMod and Fin only). r ≥ m is derived.
- `wide_error`: p prime ≥ 5, a coprime to p (any natural), c coprime to p, R ≤ p^A, m > 0, 100(A+1)m ≤ i ⟹
  Δ_a^20 ≤ p^(−i), Δ_a = Σ_w |P(W = w | y ≡ a mod p^m) − b^(−2m)| over all b^(2m) pairs (`error`, twice TV), the
  conditional law being the uniform lift a + p^m t + p^r z, t < p^(r−m), z < p^m (all p^r lifts of the class).
  `word_error`: same objects; 0 < m ≤ r, (pR)^m p^g ≤ p^d, d = ⌊(⌊i/2⌋ − m)/5⌋ ⟹ Δ_a ≤ 22/p^g. Only c coprime to p.
- `projection_bound`: |correl|² ≤ 89/p^k under (pR)^m p^k ≤ p^d; `projected`: |correl|² ≤ p^(−k) + 4·E_{v,u}Δ_{a(v,u)}
  with a(v,u) = a₀ + p(u + p^k v) running once over the p^(m−1) classes mod p^m above a₀; `alignment`:
  original = correl (pure reindexing, `reorder`).
- Imported from PR 204: `Lumen.Offset.lines` (`Lines.lean`), used by `actual` with its hypotheses discharged by the
  CRT properties; it carries no range bound. [D] The line identity W(x + p^r z) = W(x) + R^m·R^(−i)(2a, 3a²)z mod b^m
  (O §3.2, `actual`) holds on every root of all four cases (h), up to 9,765,625 roots; 0 failures.
Against O §3.1 and §3.2 as recorded: (1) is matched exactly; §3.1 is not (see (c)).

## (b) Ranges [D: `B/ranges.py`, exact integers, and the proofs below]

- `rate400` against O and R1: O uses (1) for d ≤ i ≤ s, m = ⌊i/100⌋, 1 ≤ l ≤ h = 801, R ≤ p⁷ (R1: R ≤ p^(15/2), the same
  constants). R² ≤ p¹⁵ ⟺ R ≤ p^(15/2) for integers. Every l of O is covered; there is no upper bound on i.
- `rate4000` against C4.37 §2.1/R2: R ≤ p⁹, m₀ = ⌊i/1000⌋, h = 1130, exponent i/4000: identical; R2's d₀ ≥ 11,310,000
  > 2,267,000, so every depth the record uses is covered.
- `rateA` against C4.44 §3.1/R4: m₀ = ⌊i/(100(A+1))⌋, l′ ≤ h = n+1, n = (A+1)³ + (A+1)(A+2) + A + 10, Q ≤ p^A;
  R4's exponent p^(−i/(400(A+1))) is exactly `rateA`'s (not weaker). m₀ ≥ 2h + 7 holds when i ≥ 100(A+1)(2h+7)
  (A = 7: 968,800; A = 9: 2,267,000); R4's corrected threshold 200(A+1)(h+4) gives m₀ ≥ 2h + 8 (checked A ≤ 199),
  and the record's i ≥ d₀ = ⌈p^(2/5)⌉ ≫ (A+1)h for large p covers it in any case. `rateA` also covers C4.37 §2.1
  at any A (its worked example A = 71; `pr206/CHECK-B.md`: R ≥ p^10 there), with the same m₀ and exponent.
- **The cutoffs are exact.** With q = ⌊i/N⌋ and l ≤ h, the binding condition is i ≤ 2N(k − 3) at l = h:
  i ≤ Nq + N − 1 ≤ 2N(q − h − 3) ⟺ q ≥ 2h + 7 (integers). h = 801, N = 100: q ≥ 1609 ⟺ i ≥ 160,900; h = 1130,
  N = 1000: q ≥ 2267 ⟺ i ≥ 2,267,000. So it holds at EVERY i from the cutoff on (not only the first N values of
  `check.py`), and fails at i = cutoff − 1 with l = h (program: holds on [160900, 162900] and on [2267000, 2287000]
  for l = 1 and l = h, on a window of 3N for every l; fails at 160899 and 2266999).
- Budgets: `short_budget` needs 17m + 2k ≤ 2d: with k ≤ m − 1, 2d ≥ (i − 2m − 9)/5 ≥ (98m − 9)/5 > 19m − 2 from
  100m ≤ i [D]. `wide_budget`: (A+2)m − 1 ≤ (i − 2m − 9)/10 from 100(A+1)m ≤ i [D]. No failure sampled (i < 4·10⁶).
  `wide_error`'s step (A+1)m + ⌈i/20⌉ + 2 ≤ d: no failure on A ≤ 30, m ≤ 300, 300 values of i from 100(A+1)m on.
- **What "large" must now mean in O:** rate400 applies at depth d = ⌈p^(2/5)⌉ only for p ≥ 160900^(5/2) ≈ 1.04·10¹³.
  O's p₀ is ineffective and far larger (R1: of order exp(0.4·e^1800)); no recorded step uses (1) at a bounded depth
  (O §3: d ≤ i ≤ s; C4.37, C4.44: i ≥ d₀). Not a finding.

## (c) What the formal statements replace [D: grep and reading of O, `paired-heads`, `low-sampler`, `own-window`, `full-heads`]

Uses of O §3.1 in C4.36 to C4.44: O §3.2 (lines 191, 198, 200: inside the proof of (1)); `paired-heads` §2.1 lines
107–116 (box error → projection); `low-sampler` §3.1 lines 210–223 (same); `own-window` lines 158–160 (box and
projection errors as inputs to (2), i.e. through (1)); `full-heads` (C4.38): none; O §3.3, §3.4, §4 onward: none (§3.3
uses (1); §3.4 does not use §3.1). **Every use goes through (1)**, which the three rates now state in the respective
ranges. `wide_error` additionally gives §3.1's per-class form (Δ_a ≤ p^(−i/20) for every unit class) at C4.37's
m₀ = ⌊i/1000⌋ (A = 9) and C4.44's m₀; at O's own m = ⌊i/100⌋ only `word_error` applies, giving Δ_a ≤ 22p^(−g),
g ≈ 0.018i (R ≤ p⁷) or 0.013i (R ≤ p^(15/2)), weaker than 1/20 but more than (1) needs (k ≈ 0.01i).
So: O's §3.2 (1) is (given a clean compile) proved in Lean in the three ranges; O's §3.1 at its stated exponent and
block length stays written and is no longer needed by the chain; O's §3.3 (weights), §3.4 (projected law (2)), §4–§7
(patterns, drift, summation, mass), and C4.37's transfer, C4.38, C4.44 §3 beyond the projection, remain written.

## (d) Proof guide [D]
X² + XY ≤ (1+2Y)² + (1+2Y)Y = 1 + 5Y + 6Y² ≤ 1 + 11Y ⟺ Y ≤ 1. Error = 2·Σ(mass − 1/N)⁺ ≤ 2(N·C − 1) when every mass ≤ C
(`l1`); with N·C = B²U ≤ 1 + 11Y: Δ ≤ 22Y ≤ 22/p^g. Then |C|² ≤ p^(−k) + 4·22/p^k = 89/p^k; 89 ≤ 125 = 5³, 22 ≤ 25.
Exponent: (|C|²)^(2N) ≤ p^(−2N(k−3)) ≤ p^(−i), E = 4N. Budgets and cutoffs as in (b). All tested in (h) where not vacuous.

## (e) Orthogonality [D: `B/localized.py`, exact]
det[c(2a,3a²); c(2a′,3a′²)] = c²(6aa′² − 6a²a′) = 6c²aa′(a′ − a). In Fourier terms, (1 − P_T) keeps the characters
(u, v) with p^l ∤ (u, v), and P_{d_a} keeps those with p^m | a(2u + 3av); so `localized` holds for every f iff no
surviving character is constant on two lines of the family. Counted exhaustively over all characters, all blocks:
one block (v fixed, u < p^k, a ≡ 2 mod p): max 1 for p = 5, m ≤ 3, every k < m, and p = 7, m = 2 (holds). Span: grid
⊆ im d_a + im d_a′ for every pair of every block (c = 1, 3): 0 failures of 762 (pair (2, 27) across blocks: fails). Exactly p^k directions per block,
p^(m−k−1) blocks. Obstruction recomputed: p = 5, m = 3, k = 1, a = 2 (v = 0) and 27 (v = 1): 60a − 30a² ≡ 0 mod 125 for
both, grid shift (5, 0) gives phase 25 ≠ 0; union of two blocks: max count 2 at (5, 15) (also (25,75), (7,14) at
p = 5, m = 4 and p = 7, m = 3). Fixing v keeps a′ − a = p(u′ − u), |u′ − u| < p^k, so a′ − a | p^k; across blocks
a′ − a = p^(k+1)(…) does not divide p^k. Physical-space cross-check (p = 5, R = 2, m = 2, k = 1, two random real f,
exact): Σ = 0.2026 ≤ 1.4889 and 0.2060 ≤ 1.5014.

## (f) Arbitrary starts [D: `B/box.py`; read: `Starts`, `Boxes`, `Reindex`, `Joint`, `Cost`]
Reindexing y = x_j + p^L z, x_j = a + p^m(j + p^(K−m)v), L = i − ⌊i/2⌋ ≥ H = ⌊i/2⌋: `both_splits` is a bijection of
the p^r lifts (read; consistent with my enumeration). The start w_j = top(x_j) is arbitrary per j (`spread` takes any
w : I → W; `restriction` needs only injectivity of the translations, `covers` only that [0,D)² meets every grid
coset): nothing is assumed about the intercept. Band: label u ⇒ high coordinate in [⌊uM/B⌋, ⌊uM/B⌋ + ⌊M/B⌋ + 2), and
after translation by < D in the cyclic band of length J = ⌊M/B⌋ + D + 2 (wrap and overlaps allowed): both roundings
are charged (the +2). Every box is charged: `l1` uses the same bound for all B² boxes, and the sum of masses is 1. [D] `enlarge`
exhaustive (L ≤ 4, M ≤ 20, B ≤ 30, D ≤ 5): 0 failures of 945,000. The mutant band one shorter did NOT fail there
(0 failures): on that range the +2 has one unit of slack; a longer band only weakens the bound, so this is no defect.
`box` (p = 5, eight (H, K, m) with U < 0.9, three B each, r = H, H+1, c = 1, 3, v = 0, 1): every max mass ≤ U
(e.g. 0.00064 against 0.485); the area term μ alone fails at (H, K, m) = (5, 2, 1) (0.00038 > 0.00010), so the
centred term of U is needed.

## (g) Issue 221's and 222's kill rules [D for the content; issue texts read with `gh issue view`]
221: explicit unweighted error (`word_error`, 22/p^g; `projected` keeps 4·E_aΔ_a); the lower test a function of
y mod p^r (whole lower root); squared saving p^(−k) = p^(l−m) under the independent comparison law (`localized`/p^k,
tested in (h) as U ≤ E|f|²/p^k); both power directions c(2a, 3a²) and the refresh grid with the conditioning mod p;
no survival or comparison after low-word survival in any statement. 222: the joint words of the original root
conditional on its first m digits (Δ_a is exactly that); every box charged (`l1`); both roundings (+2); arbitrary
starts at cost M²/D² (`restriction`); a power saving sufficient at the recorded lengths ((b)); nothing on the
intercept. All met.

## (h) My programs [D]
`B/words.py` (args p R r m a₀ seed): enumerates every root y = a₀ + p·h, h < p^(i−1), builds V_e by CRT, checks the
CRT properties and the line identity on every root, computes Δ_a exactly (Fractions) for every class mod p^m above
a₀, and for each l: O's digit refresh vs Lean's shift set; for real tests f, G (random signs, single-word indicators,
a top-digit indicator, and an alternating worst-sign search: best G given f, then best f = sign(μ_G − Π_lμ_G))
the exact |C|² and the chain |C|² ≤ E_x|A|² ≤ E_aE_w|A_a|² + 4E_aΔ_a, E_aE_w|A_a|² ≤ E|f|²/p^k (A_a = line average of
(1 − Π_l)f: the `localized` part, the only part that is nonvacuous at small size); for characters the exact
worst-G value |C| = P_a(χ constant on the line of a); and the mutants.
- **Done (foreground, 12:4x UTC; p = 5, R = 1, r = 4, m = 2, a₀ = 2; 3,125 roots):** CRT failures 0; line identity
  failures 0 of 3,125; refresh sets equal (25 of 25 values, l = 1, 2); E_aΔ_a = 82/125. l = 1: RHS = 2.824; worst-sign
  |C|² = 0.2435 (> p^(−k) = 0.2, so the Δ term is not removable at this size), E_x|A|² = 0.3154 ≤ U + 4EΔ,
  U = 0.1869 ≤ E|f|²/p^k = 0.2; characters: max worst-G |C| = 1/5, |C|² = 0.04 ≤ p^(l−m); every test holds.
  l = 2 (k = 0): max |C|² = 1 (a character), RHS 3.624. This R = 1 case is degenerate (b = p) and Δ is large.
- **Detached run (12:50:17–12:51:23 UTC, all exit 0; outputs `B/out_box.txt`, `B/out_w_*.txt`, `B/progress.txt`),
  R > 1, l = 1 (and l = 2 for R = 2, p = 5):** CRT and line-identity failures 0 on every root; refresh sets equal.
  (p, R, r, m) = (5, 3, 8, 2), 1,953,125 roots: E_aΔ_a = 0.2873, RHS = 1.349, max |C|² = 0.1610, U = 0.1889 ≤ 0.2.
  (7, 2, 7, 2), a₀ = 3, 5,764,801 roots: E_aΔ_a = 0.1697, RHS = 0.8216, max |C|² = 0.1113, U = 0.1377 ≤ 1/7.
  (5, 2, 9, 2), 9,765,625 roots: E_aΔ_a = 0.0565, RHS = 0.4262 (nonvacuous), max |C|² = 0.1444, U = 0.1869 ≤ 0.2;
  l = 2: max |C|² = 1 (a character), RHS 1.226. Every test of every case holds, chain included; characters give
  at most p^(1−m) as O predicts. The rerun of (5, 1, 4, 2) reproduces the foreground numbers.

**Vacuous at every size I can reach (untested by computation):** `rate400`, `rate4000` (depth ≥ 160,900 / 2,267,000),
`rateA` (i ≥ 100(A+1)·9), `wide_error` (i ≥ 100), `word_error` (nonvacuous only if 22/p^g < 2, i.e. g ≥ 2 at
p ≤ 11 or g ≥ 1 at p ≥ 13, needing i ≥ 32 resp. 22, i.e. ≥ 5³¹ roots), `projection_bound`'s 89/p^k form (needs
p^k > 22 and b^m p^k ≤ p^d: i ≥ 56 at p = 5). Their arithmetic reductions are tested in (b); the inequalities themselves
are tested only through their parts: `projected` (no size hypothesis), `localized`, `enlarge`, `box`.
Mutants: tied refresh — the object differs from Π_l (on 565–595 of 625 words for a random f at l = 1, R = 1)
but the inequality still holds, as it must (the diagonal lies in the grid); two blocks mixed — `localized` fails
(count 2); root not conditioned mod p — a block containing non-units gives count p (`localized` fails), a block of
units of mixed classes does not (count 1); word without R^i — line identity fails on 1,875,000 of 1,953,125,
5,647,152 of 5,764,801 and 9,375,000 of 9,765,625 roots; word with c dropped — residue mod p^i wrong on every root.
Tied refresh in the R > 1 cases: differs from Π_l on 93–94 % of words, inequality holds (as predicted).

## (i) `check.py` [R]
`check_words`: CRT word built independently of c, its cell form, the line identity and the refresh set, at
(5,1,2,2,1) (R = 1, degenerate b = p), (5,3,3,2,2) (l = m), (7,2,2,2,1), over ALL units mod p^i (not only a₀'s class):
not vacuous, small. `energy`: one f, p = 5, m = 2, R = c = 1, one block, pairwise orthogonality and `localized`:
not vacuous, one instance. `endpoints`: only the first N depths after each cutoff and only l = h; the budget's worst
case is l = 1 (largest k) and is not tested there (it holds: (b)). None vacuous; none tests the regime.

## (j) Level and wording
See the closing section.

## The sentence the record may state

"Given a clean compile: C4.36's projection estimate (1) of §3.2, for O's objects exactly (root uniform on a unit
class a₀ mod p, a₀ < p, including 2; lower test any function of y mod p^r bounded by 1; CRT words R^i(R^(−i)y^e mod p^i),
quotient by b^r, m digits; two independent refreshes of the top l digits within their classes mod R^l; any test of
the words bounded by 1), is proved in Lean for every prime p ≥ 5 and R ≥ 1 prime to p in three ranges: R ≤ p^(15/2),
m = ⌊i/100⌋, 1 ≤ l ≤ 801, i ≥ 160,900, |C| ≤ p^(−i/400) (O and R1); R ≤ p⁹, m = ⌊i/1000⌋, 1 ≤ l ≤ 1130, i ≥ 2,267,000,
|C| ≤ p^(−i/4000) (C4.37 §2.1, R2); R ≤ p^A, m = ⌊i/(100(A+1))⌋, 1 ≤ l, m ≥ 2l + 7, |C| ≤ p^(−i/(400(A+1)))
(C4.44 §3.1, R4). Also proved: the unweighted per-class word error Δ_a ≤ p^(−i/20) when R ≤ p^A and 100(A+1)m ≤ i."
C4.36's §3.2 (1) then no longer rests on its written §3.1; §3.1 at O's own block length and exponent stays written
and unused elsewhere. C4.37 §2.1 and C4.44 §3.1 may say their projection step is compiled in the ranges they use.
**Must not state:** that C4.36 (or §3.3 weights, §3.4's (2), the drift of §5, §6–§7, the mass bound), C4.37's
transfer, C4.38, C4.44's sampler, the chain, any pinned statement or conjecture 4 is formalised; that O's §3.1 is
proved with exponent 1/20 at m = ⌊i/100⌋; that p₀ or any threshold of the chain is now effective.
**Target B, what is left, in order:** O §3.4's (2) (the projected law: classes mod R^l, exposure, weight ratio) with
the cutoff weights of §3.3 (signs, Z_c moments), then the drift (4) of §5, then §6–§7's potential summation and mass.

## What I did not do; my slips
Lean not compiled by me. `compile-2026-12-28c/REPORT.md` (appeared 12:55; read 12:56 UTC): all files compile
unmodified with warnings as errors; agrees with my reading. Its logs (`compile-2026-12-28c/logs/`, read 12:55 UTC) show rc 0 for all thirteen modules and `Lifts`, `Lines`, the thirteen source hashes
equal to the working copy's (checked by me), and `Check223.log` prints `words`, `redraw`, `original`, `rate400`, `rate4000`, `rateA`,
`wide_error`, `word_error` exactly as I read them above, each on propext, Classical.choice, Quot.sound only. Issues 221, 222 and the pull request body read (`gh`, read only).
Re-derived by me: (a) the identification of every object of `original` with O's (by reading and by rebuilding them
from the CRT definition), (b) all range arithmetic and the exactness of both cutoffs, (c) the list of uses of §3.1,
(d) the numeric inequalities, (e) the determinant and the orthogonality criterion. Only read: the Lean proofs
themselves (tactic steps), `both_splits`/`radix` bijections beyond my enumeration, `Lumen.Offset.lines` (PR 204's `Lines.lean`, 66 lines,
read whole: floor quotient of a CRT shift, no range bound; its statement is exactly what `actual` discharges).
My slips: (1) one file edit on ivory with `python3 -I -B` (under a second) without `timeout 20`, `nice -n 19` and the
idle I/O class; (2) the first M4 run (`words.py`, 3,125 roots, seconds) had no effective memory bound: `setrlimit`
is refused on that machine and the script then continued; every later run carries an in-process peak-RSS watchdog;
(3) my first `localized.py` run used the unit-only line criterion for the non-unit mutant (wrong count 1); corrected
to p^m | a(2u + 3av) and rerun; only the mutant lines changed.
