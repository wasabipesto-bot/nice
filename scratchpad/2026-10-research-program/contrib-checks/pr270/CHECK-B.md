# CHECK-B, pull request 270 (`contrib/lumen/initial-mass/`, claim 269, namespace `Lumen.Start`)

Referee B. Method B: the measure rebuilt from the recorded text (C4.36 §2, the paragraph "Initial depths, written
proof", and the conclusion of §7; EXPERIMENTS.md C4.36, C4.67, C4.68) in `B/FIRST.md` before the contributed proofs
were read; then the eight Lean modules read as statements, and every finite claim evaluated exactly (integers and
Fractions) by programs of my own (`B/enum.py`, `B/coeff.py`), written from the record and not from `check.py`.
Lean not compiled by me. Conjecture 4 is OPEN; nothing in this pull request decides it.

## Verdict

**No error, no gap, no counterexample, no hypothesis that nothing satisfies, no difference from the recorded text
that changes its content.** Per point (statements read in Lean, evaluated exactly with my own programs):
- lifts and agreement of the old prefix (`liftRoot` to `new_digit`): confirmed on every case computed;
- at most 4l + 3 excluded lifts (`first_pair` to `rejected`): confirmed on every case computed, attained;
- `failures`: confirmed on every case computed (worst 0.857 of the bound);
- `early`, lower and upper side: confirmed on every case computed with 4i ≤ p; neither side can fail beyond;
- `first_estimate`: confirmed (by hand; both inequalities on every table row);
- `fixed`, `growing`: read only (threshold log p ≥ 1.83·10^777, resp. 8.2·10^20 at a = 0); their arithmetic
  (`uniform`, `bounds`, `room`, `threshold`) redone by hand and sound; hypotheses exactly the notes' list and jointly
  satisfiable (R = 1, v_i = 1, s = ⌊p/8⌋, any prime above the threshold).
The object of `failure` and of `Tail.total` is the measure of C4.36 §2 (same root, inverse, letters, cap, weight,
denominator p^(i−1)). Sizes reached: p ≤ 29 through d = ⌈p^(2/5)⌉ for R = 1, 2, 3 (the contributed table, all
rows reproduced exactly), and deeper (p = 5 to depth 8, p = 7 to depth 7, p ≤ 19 to depth 5) with R up to 12;
2,447,638 root-depth evaluations, 34,146 legal parents. Nothing should stop the recording. Conjecture 4 is OPEN.

## 1. The record's starting estimate, written out, and which Lean statement carries which part

The measure (C4.36 §2): roots y = 2 + p·a, 0 ≤ a < p^(i−1), each with mass 1/p^(i−1) (i = 1: one root);
V_(k,i) = R^i·((v_i·y^k) mod p^i) for k = 2, 3 (the unique integer in [0, b^i) that is ≡ 0 mod R^i and ≡ y^k mod
p^i); the 2i base-b digits, units first, zeros read; bins by the digit mod R, bin 0 with m_0 = p − 1 letters, the
others with p; retained if the 2i letters are distinct, nonzero and every bin count k_c ≤ ⌊p/2⌋; weight
∏_c p^(k_c)/(m_c)_(k_c); ν_i1 = p^(−(i−1))·Σ_a weight. d = ⌈p^(2/5)⌉. The record's steps and their carriers:
- the first pair: distinct nonzero multiples of R (4, 8 distinct nonzero mod p): `first_pair` (legality; the digits
  ≡ 4, 8 mod p; "multiples of R" is not stated in Lean and is not needed);
- the lift Y_t = y + p^l·t and the old prefix: `liftRoot`, `reduces`, `residue`, `low_lift`, `prefix_lift`;
- the slopes R^(−(l+1))·(2y, 3y²) and their difference: Lean does not use offsets or quotient slopes. `new_digit`
  writes Y_t^e ≡ lowPart + b^l·D_e(t) mod p^(l+1) (D_e(t) the actual new letter), `square`/`cube` give the
  increments p^l·4t, p^l·12t mod p^(l+1), so equal letters on two lifts force equal t (`cancel`,
  `injective_digit`), and the cross equality forces 8t ≡ 8u (`cross`, `diagonal`). This covers a test against a
  letter in another bin (no lift) and in the same bin (at most one lift) at once, for any representative v;
- "at most 4l + 3 choices are excluded": `forbidden` (zero and the 2l old letters), `old_hit` (≤ 2l + 1 lifts per
  new letter), `extend`, `rejected` (≤ 4l + 3 among the p lifts of a legal parent, by a union bound, overlaps allowed);
- the union bound: `bad`, `failure`, `conditional`, `split_root`, `increment`, `loss`, `failures`;
- "the cap is automatic through depth d" and the weight bound: `uncapped`, `unit_weight` (weight ≥ 1 on legal paths
  when 4i ≤ p), the upper side `Initial.early_mass` of C4.68 (exp(8i²/p), where the record has
  (1 − (2d + 1)/p)^(−2d)); both in `early`;
- ν_i1 = 1 + O(d²/p) for 1 ≤ i ≤ d: `threshold`, `room`, `exp_upper`, `first_estimate` (explicit:
  1 − 3i²/p ≤ ν_i1 ≤ 1 + 8e·i²/p from log p ≥ 160);
- §7's "From §2, ν_s1 ≥ 1 − o(1)": `uniform`, `bounds`, `fixed`, `growing` (explicit o(1) = 12·p^(−1/5)).
`inverse`, `compatible`: a compatible sequence v exists (v_i = (R^i)^(−1) in ZMod (p^i)).

## 2. The object (point b)

`Tail.total p R v 2 i` = `Average.nu p R i (v i) 2 (fun _ => 1)` = 𝔼 over a : Fin (p^(i−1)) of
`Law.mass (rootPath p R i 0 (v i) (2 + p·a)) (2i)`. `rootPath … 0 …` reads, by `Bins.digits`, the digits of
`rep p R i (v i) e y` = R^i·((v_i·y^e) mod p^i), square at even positions, cube at odd ones, units first, zeros
read (a digit is ⌊V/b^j⌋ mod b). `Law.mass` is 0 unless `legal` (every letter nonzero and different from all
earlier ones), and otherwise ∏_c `Bins.weight p (available c) (used c)` = p^k/(m_c)_k for k ≤ ⌊p/2⌋, 0 above, with
`available` = p − 1 on bin 0 and p elsewhere. This is the record's ν_i1 exactly: same root, same inverse v_i at depth
i, same letters (the order, square/cube alternating, does not change the weight, which depends only on the bin
counts), same cap, same weight, the denominator p^(i−1) at every depth (Fin 1 at i = 1). `failure` averages
`bad (atDepth p R v i (2 + p·a)) i` with `atDepth` = `rootPath p R i 0 (v i)`: the same paths, the same index set
and denominator; `bad` is `¬ legal x (2i)`, the record's retention test without the cap. **Yes on every count.**
My own enumeration agrees: the tree of lifts and the direct enumeration over a < p^(i−1) give the same illegal
counts and the same ν_i1 on every case where both ran (226 depth rows, 0 differences).

## 3. Hypotheses of the end statements, as I read the Lean, and joint satisfiability (point h)

`fixed`: [NeZero p] [NeZero R] (so R > 0), p prime, 3 < p, p coprime to R, R^i·v_i ≡ 1 mod p^i for every i,
R² ≤ p^15, `Taylor.coeff 800 4` ≤ log p/100, 1 ≤ s, 8s ≤ pR. Conclusion: 5/8 ≤ ν_s1 and 1 − 12·exp(−log p/5) ≤
ν_s1, ν_s1 = `Tail.total p R v 2 s`. `growing`: the same with R ≤ p^a and `coeff (Family.block a) 4`,
block a = (a + 1)((a + 1)² + a + 2) + a + 10. Nothing is assumed beyond the notes' list. How C4.68's `Initial.fixed`
(printed in `compile-2026-12-30a/REPORT.md`: p prime, a₀ coprime to p, a₀ < p, p coprime to R, R² ≤ p^15, the
inverses, the coefficient, 8s ≤ pR, firstDepth p ≤ s) is supplied: a₀ = 2 coprime to p from `slopes` (p odd),
2 < p from 3 < p, the others passed through, and firstDepth p ≤ s left as the premise of `uniform`'s hypothesis
`ht`, used only in the branch s ≥ d₀. For s ≤ d₀ `uniform` uses `early` with 4s ≤ 4d₀ ≤ p from `Initial.scale`
at log p ≥ 160 (`threshold`: coeff n 4 ≥ 640n³ ≥ 640 gives log p ≥ 64,000). Both branches end at
1 − 3d₀²/p via `room` (at i = d₀ it absorbs the 1/(4p)); `bounds` then uses 8d₀²/p ≤ 1 (so ≥ 5/8) and
d₀ ≤ 2p^(2/5) (so 3d₀²/p ≤ 12p^(−1/5) = 12·exp(−log p/5)).
By hand: d₀ = ⌈p^(2/5)⌉ ≤ p^(2/5) + 1 ≤ 2p^(2/5); 4d₀ ≤ 8p^(2/5) ≤ p from p ≥ 32; 8d₀²/p ≤ 32p^(−1/5) ≤ 1 from
log p ≥ 5·log 32 ≈ 17.33 (the Lean asks 160: room); room: (i − 1)(2i + 3) + 1/4 ≤ 3d² ⇔ i² − i + 11/4 ≥ 0 for
i ≤ d (true for all real i); exp(x) ≤ 1 + e·x on [0, 1] (x·e^x bounds e^x − 1).
**Jointly satisfiable**: R = 1, v_i = 1 (R^i·1 = 1), any s with 1 ≤ s ≤ ⌊p/8⌋ (e.g. s = ⌊p/8⌋), any prime p with
log p ≥ 100·coeff(800, 4) (R² = 1 ≤ p^15; such primes exist since primes are unbounded). My exact value
(`B/coeff.txt`, from the recorded definitions of `coeff`, `Absolute.constant`, `coarse`, `stepSize`, `rateK`,
`Avoid.constant`, `cost`): ⌊100·coeff(800, 4)⌋ has 778 digits, 1.82721338358·10^777; growing a = 0 (block 13):
21 digits, 8.21176367132·10^20; a = 9 (block 1129): 1,092 digits, 4.53255671179·10^1091 (as recorded at C4.68).
So `fixed` and `growing` can only be read, never evaluated: their conclusions at reachable sizes lie outside their
hypotheses (information only, §5).

## 4. Per point: the statements against exact evaluation (points c to g, k, l)

All by `B/enum.py` on the M4 (outputs `B/table.txt`, `B/deep.txt`, `B/first.txt`, `B/spot.txt`, `B/outside.txt`):
304,914 root-depth evaluations in the table runs (p = 5, 7, 11, 13, 17, 19, 23, 29 through d = ⌈p^(2/5)⌉,
R = 1, 2, 3, two inverse representatives: the canonical v_i and v_i + 5p^i) and 2,142,724 in the deeper runs
(p = 5 to depth 8 with R = 1, 2, 3, 4, 6, 7, 12; p = 7 to depth 7 with R = 1, 2, 3, 4, 5, 10; p = 11 to depth 5
with R = 1, 2, 3, 12; p = 13 to depth 5 with R = 1 to 4; p = 17 (R = 1, 2), 19 to depth 5; 23, 29 to depth 4;
five of them again with the other representative); 34,146 legal parents with all their p lifts.
- **(c) Lifts and old prefix: confirmed on every case computed.** Each word satisfies the recorded
  characterisation (0 ≤ V < b^i, R^i | V, V ≡ y^k mod p^i): 0 failures. On every family of lifts the 2l old letters
  agree with the parent's (0 failures), the offset of each new letter is the same on all p lifts (0 failures), and
  the quotient (D − offset)/R moves by exactly 4r·t (square) and 12r·t (cube) mod p with r = R^(−(l+1)) mod p, the
  record's slopes R^(−(l+1))(2y, 3y²) at y ≡ 2 (0 failures). Both new letters are injective in t (0 failures), the
  diagonal has at most one lift (0 failures). Results identical under the two representatives. By reading: `square`,
  `cube` (increments p^l·4t, p^l·12t mod p^(l+1); the expansions are exact ring identities), `cancel`, `cross`
  (Y_t² + Y_u³ ≡ Y_u² + Y_t³ gives p^l·8t ≡ p^l·8u), `slopes` (2, 4, 12, 8 prime to p for prime p > 3; p = 5:
  4, 2, 3 mod 5). `low_lift`: modulo p^l, rep(l+1, Y_t) ≡ Y_t^e ≡ y^e ≡ rep(l, y) (the direction of each step is
  right), modulo R^l both are 0, then CRT. `new_digit`: Y_t^e ≡ lowPart + b^l·D_e(t) mod p^(l+1), for every v.
- **(d) At most 4l + 3: confirmed on every case computed.** On every legal parent the illegal lifts are exactly
  the lifts failing one of the 4l + 3 tests (0 mismatches), and their number is at most 4l + 3: maximum excess 0
  over all runs; 279 parents attain 4l + 3, e.g. p = 17, R = 1, l = 2, y = 189 (t ∈ {0, 1, 3, 8, 9, 10, 12, 13, 14,
  15, 16}). In Lean `old_hit` bounds each new letter's hits on `forbidden` (zero and the 2l old letters, a set of at
  most 2l + 1) by injectivity, so a letter in another bin (no lift) and in the same bin (one lift) are covered
  alike; `rejected` is a union bound, overlaps allowed, no independence. When 4l + 3 ≥ p the bound is vacuous and
  harmless (`conditional` then gives a bound above 1).
- **(e) `failures`: confirmed on every case computed**, worst ratio illegal fraction / loss = 0.857 (p = 23,
  R = 3, i = 2: 6/23 against 7/23); i = 1: 0 failures, loss 0 (empty sum). The tree of lifts and the direct
  enumeration over a < p^(i−1) agree (226 depth rows compared, 0 differences), which checks `split_root`
  (2 + p(a + p^(l−1)t) = y + p^l·t). Heredity is not needed: `conditional` charges an illegal parent's children at
  most 1 = bad(parent). Σ_(l=1)^(i−1)(4l + 3) = 2i(i − 1) + 3(i − 1) = (i − 1)(2i + 3).
- **(f) `early`, both sides: confirmed on every case computed with 4i ≤ p**; no legal path is over the cap there
  (0 in the 50,637 pairs per table row with 4i ≤ p, and 0 in the deep runs). Smallest ν_i1 in that range 1.1116
  (p = 29, R = 3, i = 4, lower side −0.138). Beyond 4i ≤ p neither side fails on any case, and neither can fail at
  p ≥ 5: for 4i > p the loss (i − 1)(2i + 3)/p is ≥ 1 (the lower side is ≤ 0), and within the cap every factor is
  ≤ 2 (`Bins.falling`), so ν_i1 ≤ 4^i ≤ exp(8i²/p) as i ≥ p/4 > p·log 4/8. Rows marked "?" in the outputs (8i²/p ≥
  30, exp not evaluated) are covered by this. By reading: `uncapped`: before letter j < 2d, used ≤ j ≤ 2d − 1 <
  ⌊p/2⌋ (4d ≤ p, p odd: 2d ≤ ⌊p/2⌋), so `factor` is p/(available − used) with available − used ∈ [p − 2d, p]:
  each factor ≥ 1, bin 0 included; the upper side is C4.68's `Initial.early_mass` with d = i (its hypotheses
  4d ≤ p and i ≤ d met).
- **(g) `first_estimate`: confirmed** (by hand, §3; its hypothesis log p ≥ 160 holds at no computable p, but both
  of its inequalities hold on all 162 table rows, 1 ≤ i ≤ d, including p = 5, 7, 11 where 4d > p).
  Explicit form of the record's ν_i1 = 1 + O(d²/p): 1 − 3i²/p ≤ ν_i1 ≤ 1 + 8e·i²/p.
- **First pair: confirmed** at every prime 5 ≤ p < 200, R ≤ 40 prime to p, both representatives (3,466 cases): legal,
  letters ≡ 4, 8 mod p, both in bin 0.
- **(l) The contributed table: all three rows reproduced exactly**, with both representatives: families with
  different new offsets 0 / 1,093 / 1,429; legal parents 995 / 1,342 / 1,681; overlapping tests 906 / 463 / 324;
  attaining 4l + 3: 89 / 5 / 1; legal paths killed by the cap 17 / 10 / 8; 50,819 root-depth pairs, 48,672 at the
  last depth, 2,147 families; 50,637 pairs with 4i ≤ p, none capped. Spot cases: p = 17, R = 1, y = 138: letters
  (4, 8, 15, 11), failing lifts exactly {0, 2, 3, 5, 6, 7, 9, 11, 12, 13, 15} (11 = 4l + 3); p = 7, R = 1, i = 2,
  y = 23: letters (4, 1, 5, 2), legal, four letters in bin 0 over the cap 3, weight 0. `check.py` was read, not
  run: it computes only (two CRT constructions, a sequential and a product weight, assertions); its "distinct
  offsets" counts all families, legal or not, as my 1,093 / 1,429 do (on legal parents only: 672 / 1,125).

## 5. Mutants (point k)

- **4l + 2 (the diagonal left out): fails** in 16 runs (R = 1 at p = 17, 19, 23, 29; R = 2 at p = 29; R = 3 at
  p = 23), on the parents that attain 4l + 3. It cannot fail at R = 1 and p ≤ 13 within depth d.
- **Root class y ≡ 1 mod p: fails** in all 3,466 first-pair cases (the two first letters coincide), so ν_i1 = 0
  for every i and the lower side of `early` fails at i = 1.
- **Denominator p^i: fails** at i = 1 in all 79 runs (ν_11/p = p/((p − 1)(p − 2)) < 1), 143 rows in all.
- **Cap ignored**, and **weight one on capped legal paths**: change ν_i1 in 98 rows, all with 4i > p (e.g. p = 7,
  R = 1, i = 2; p = 5, R = 12 up to 6,443 capped legal paths at i = 8), and break the step "legal ⇒ weight ≥ 1"
  of `unit_weight` there (y = 23 above has weight 0); they cannot fail `early` or `first_estimate`, since the cap
  never bites when 4i ≤ p and both sides are vacuous or loose beyond (§4 (f)).
- Information only, outside every hypothesis (log p tiny): the conclusion ν_s1 ≥ 5/8 fails at small sizes once 4s
  is well above p: p = 5, R = 8, s = 5: 0.567; p = 7, R = 8, s = 7: 0.539 (`B/outside.txt`). This shows the
  threshold is not decoration; it is not a counterexample to anything claimed.

## 6. Differences from the recorded C4.36 §§2 and 7 (none an error)

1. The slopes: Lean never uses the offsets or R^(−(l+1)); it works with Y^e modulo p^(l+1) and digit equality
   (`new_digit`, `cancel`, `cross`). Same content; I checked the record's slope form separately (§4 (c)).
2. The first pair: Lean proves legality and the residues 4, 8 mod p, not "multiples of R" (true, checked).
3. The weight bound: exp(8i²/p) with 4i ≤ p (C4.68) in place of (1 − (2d + 1)/p)^(−2d); explicit constants
   1 − 3i²/p and 1 + 8e·i²/p in place of 1 + O(d²/p); "the cap is automatic through depth d" becomes 4i ≤ p,
   derived from log p ≥ 160 for i ≤ d.
4. §7: the record's "ν_s1 ≥ 1 − o(1)" at s = ⌊L/2⌋ with p⁶ ≤ R ≤ p⁷ becomes ν_s1 ≥ 1 − 12p^(−1/5) and ≥ 5/8 at
   every 1 ≤ s ≤ b/8 (s = ⌊⌊(b + 3)/5⌋/2⌋ ≤ b/8 for b ≥ 12), with R² ≤ p^15 (covers p⁶ to p⁷ and up to p^7.5) at
   n = 800, or R ≤ p^a at n = block a, from log p ≥ 100·coeff(n, 4); through C4.66 to C4.68, i.e. for the indexed
   family with vacant extras inside the proof (C4.68 (ii)), not through the record's §6 at its own constants.
5. The root class is fixed at a₀ = 2 in every statement (`total p R v 2`), as the record and the claim require.
6. s < d₀ is covered too (the record's §7 starts at d).

## 7. The claim's rules (issue 269, as written in the assignment), one by one

p prime > 3: met (`hp`, `3 < p`). p coprime to R: met. The compatible inverse at each depth: met (every statement
quantifies over v with R^i·v_i ≡ 1 mod p^i; `compatible` shows one exists). The first pair separately, p = 5
included: met (`first_pair`; p = 5 in my runs). No extension to arbitrary units without both first letters and all
three slopes: met (a₀ = 2 is fixed; the root-1 mutant fails). Agreement of the entire old prefix on each lift: met
(`prefix_lift`, all 2l positions). For l ≥ 1 collisions with zero, each of the 2l old letters and the other new
letter, overlaps allowed: met (`forbidden`, `old_hit`, `diagonal`, `rejected`). At most 4l + 3 excluded choices
among the p lifts, no independence: met. R = 1 and R > 1 with distinct offsets: met (R up to 12 computed; R = 2, 3
rows have 1,093 / 1,429 families with distinct new offsets). Changed inverse representatives: met (two in my runs,
identical results). l = 1: met (included in every run). The last step: met (the induction runs to l = i − 1).
An empty sum: met (i = 1). The cap: met (`failures` before the cap; `early` with 4i ≤ p; capped legal paths exist
and are counted beyond). Direct enumeration against the split with the p^(i−1) denominator: met (both in Lean,
`failure`/`split_root`, and in my runs). No claim of transfer, final count or a conjecture result: met (the notes
stop at the weighted mass). **All rules met.**

## 8. What may be recorded (point m), and what not

**May be stated:** for p > 3 prime, R > 0 prime to p, any v with R^i·v_i ≡ 1 mod p^i for every i, and the measure
of C4.36 §2 on roots y ≡ 2 mod p (`Tail.total p R v 2 i`, denominator p^(i−1), with the cap): the fraction of roots
whose 2i letters contain a zero or a repeat is at most (i − 1)(2i + 3)/p for i ≥ 1 (each legal parent has at most
4l + 3 illegal lifts among its p lifts); 1 − (i − 1)(2i + 3)/p ≤ ν_i1 ≤ exp(8i²/p) for 1 ≤ i, 4i ≤ p;
1 − 3i²/p ≤ ν_i1 ≤ 1 + 8e·i²/p for log p ≥ 160, 1 ≤ i ≤ ⌈p^(2/5)⌉, no upper bound on R; and, with C4.66 to C4.68,
ν_s1 ≥ 5/8 and ν_s1 ≥ 1 − 12·p^(−1/5) at every 1 ≤ s with 8s ≤ pR, under R² ≤ p^15 and log p ≥ 100·coeff(800, 4)
(about 1.83·10^777) or R ≤ p^a and log p ≥ 100·coeff(block a, 4) (about 8.2·10^20 at a = 0): the lower bound on the
mass of C4.36 §7 ("From §2, ν_s1 ≥ 1 − o(1)") in Lean, from thresholds beyond any computation. Uses: C4.68
`Initial.fixed`, `Initial.growing`, `early_mass`, `scale`, `first`, `first_pos`, `coeff_lower`, `firstDepth`,
`Short`; C4.67 `Tail.total` (and through C4.68 the remaining-mass statements of C4.67 and C4.66's records); the
recorded definitions `Average.nu`, `Law.mass`, `legal`, `Bins.weight`, `rootPath`, `Energy.rep`, `spec`, `radix`.
Without C4.66 to C4.68 `fixed`, `growing` fall; `failures` and everything before it stand (`RootFailures` imports
none of them); `early`, `first_estimate`, `uniform`, `bounds`, `threshold` use C4.68's `early_mass`, `scale`,
`first`, `coeff_lower` (the lower side of `early` stands in content without them).
**Must not be stated:** a count of distinct classes (claim 271), (Y0), the transfer estimate, the chain as a whole,
an effective threshold, content at a reachable size (the end statements' hypotheses fail at every computable p;
§5 shows the conclusion itself fails at small sizes), anything on conjecture 4 beyond "open". Still between this
and the count of C4.36 §1: the weight bound per root (3^(2s) in the record) and the passage from roots to classes η
(not this pull request); then target B's transfer and thresholds.

## 9. Not checked, compile report, own conduct

Not checked: the Lean proofs beyond their statements (I read every statement and every definition it unfolds to;
the proofs I read for structure only); the 33 axiom lists. The batch compile report
`contrib-checks/compile-2026-12-30b/REPORT.md` did not exist when these verdicts were written (the folder held only
`eventeo/` and `logs/`), so no comparison. Lean not compiled by me. Scan of the eight modules for the brief's rule-5
tokens: no hit; 33 theorems and 9 definitions counted, 542 lines. Nothing in the contribution looked out of place
(`reproduce.sh` read: builds, prints, runs `check.py`; its cache fetch is opt-in under `GET_CACHE`).
Own conduct: Python on ivory only under `timeout 20` and `nice -n 19`, each run under a second (the two spot cases,
`coeff.py`, one edit); the M4 runs in the folder assigned to this check, one process at a time, after the busy
count (1, then 0), the long one detached with a marker and looked at once (it had finished); outputs copied here.
