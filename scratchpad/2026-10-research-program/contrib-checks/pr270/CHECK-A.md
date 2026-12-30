# Pull request 270 (`initial-mass`, claim 269): check A

Referee A, by derivation from the recorded sources and exact arithmetic. Lean not compiled by me. Read: the notes,
the eight modules in full, the recorded definitions they rest on (`Energy.rep`, `spec`, `radix`; `Adjacent.rootPath`;
`Law.fresh`, `legal`, `used`, `mass`, `factor`, `odds`, `next_mass`, `read_digit`, `digit_mod`; `Bins.offset`,
`available`, `weight`; `Average.nu`; `Tail.total`; `Initial.firstDepth`, `Short`, `first`, `scale`, `early_mass`,
`coeff_lower`, `first_pos`, `fixed`, `growing`; `Taylor.coeff` and its constituents; `Family.block`), C4.36 §§2 and 7,
the entries C4.36, C4.66 to C4.68 and the compile report of 2026-12-30a. `FIRST.md` was written before the proofs were
read. The compile report of this batch (`compile-2026-12-30b/REPORT.md`) did not exist when these verdicts were
written (12:02 UTC by `date -u`); no comparison with it was made.

## Verdict

**PROVED AS STATED** (by reading; given a clean compile and the recorded C4.67, C4.68 and the modules they import).
No error, no gap, no counterexample, no hypothesis that nothing satisfies. Every difference from the recorded text
(listed below) is a sharpening or an explicit constant, none changes content. Conjecture 4 is OPEN; nothing here
decides it.

| Statement | Verdict |
|---|---|
| lifts (`square`, `cube`, `cross`, `new_digit`) and old prefix (`prefix_lift`) | proved as stated |
| at most 4l + 3 excluded lifts (`rejected`) | proved as stated; attained (89, 5, 1 parents in the three rows) |
| `failures` | proved as stated, every i ≥ 1, before the cap |
| `early`, lower side | proved as stated (the hypothesis 4i ≤ p is not needed for it; see (f)) |
| `early`, upper side | proved as stated (C4.68 `early_mass` with its d := i) |
| `first_estimate` | proved as stated |
| `fixed`, `growing` | proved as stated; hypotheses exactly the notes' list; satisfiable together |

## (a) Statement audit against C4.36 §2 ("Initial depths, written proof") and §7

The record's starting estimate: measure = uniform y = 2 + pa, 0 ≤ a < p^(i−1); words V_(k,i) = R^i(R^(−i)y^k mod p^i),
units first, square then cube, zeros read; retained = 2i letters distinct, nonzero, every bin count ≤ ⌊p/2⌋; weight
∏_c p^(k_c)/(m_c)_(k_c), m_c = p − [c = 0]. d = ⌈p^(2/5)⌉. Depth one: letters distinct nonzero (4, 8 mod p). Step
l ≥ 1: new digit of the root adds p^l·t; new labels have fixed offsets, quotients affine with slopes
R^(−(l+1))(2y, 3y²), slopes and difference nonzero; each test excludes ≤ 1 choice; ≤ 4l + 3 excluded. Cap automatic
through d; weight ≤ (1 − (2d + 1)/p)^(−2d); hence ν_i1 = 1 + O(d²/p), 1 ≤ i ≤ d. §7: "From §2, ν_s1 ≥ 1 − o(1)".

Which Lean statement carries which part:
- measure, words, retention, weight: not redefined; `failure` and `early` are stated on the recorded `rootPath`,
  `legal`, `Law.mass` and `Tail.total` (see (b)).
- depth one: `first_pair`. Step l: `liftRoot`, `reduces`, `residue`, `square`, `cube` (increments), `slopes` (2, 4,
  12, 8 units), `cancel`, `cross` (slope difference 8), `low_lift`, `prefix_lift`, `new_digit` (the actual new
  digit), `injective_digit`, `diagonal`, `forbidden`, `outside`, `extend`, `old_hit`, `rejected` (≤ 4l + 3).
- union bound over depths: `bad`, `failure`, `conditional`, `split_root`, `increment`, `loss`, `failures`.
- cap automatic and weight ≥ 1: `uncapped`, `unit_weight`; both sides at small depth: `early`.
- ν_i1 = 1 + O(d²/p): `threshold`, `room`, `exp_upper`, `first_estimate` (with `inverse`, `compatible` supplying v).
- §7's ν_s1 ≥ 1 − o(1): `uniform`, `bounds`, `fixed`, `growing` (with C4.68's `fixed`, `growing`).
Nine definitions and 33 theorems (3 + 4 + 6 + 3 + 7 + 3 + 4 + 3 by module), as the notes count.

## (b) The object

`failure p R v i` = 𝔼 over a : Fin (p^(i−1)) of `bad (atDepth p R v i (2 + p·a)) i`, `atDepth p R v i y` =
`rootPath p R i 0 (v i) y`. `Tail.total p R v 2 i` = `Average.nu p R i (v i) 2 (fun _ => 1)` = 𝔼 over
a : Fin (p^(i−1)) of `mass (rootPath p R i 0 (v i) (2 + p·a)) (2i)`. Same root 2 + pa, same inverse v_i at depth i,
same path, same denominator p^(i−1) (Fin 1 at i = 1). `rootPath` with r = 0: letter a = digit ⌊a/2⌋ of
`rep p R i (v i) e y` = R^i·(v_i·y^e mod p^i), e = 2 for even a (square first), units first, zeros read
(`read_digit`, a < 2i). `legal x (2i)`: every letter nonzero and different from all earlier ones: the record's
retention test without the cap. `Law.mass` = 0 off `legal`, else ∏ `weight p (available) (used)` with `weight` = 0
for k > ⌊p/2⌋ and p^k/(m)_k otherwise, `available` = p − [c = 0]: exactly §2's ν_i, the cap included. **Yes: the
object of `failure` and of `Tail.total` is the measure of C4.36 §2** (with C4.67's `total_eq`, also the original mass
of C4.49).

## (c) The lifts

By hand: Y_t² − y² = p^l·t·(y + Y_t), y + Y_t ≡ 4 (mod p), so Y_t² ≡ y² + p^l·4t (mod p^(l+1)); Y_t³ − y³ =
p^l·t·(y² + yY_t + Y_t²) with the bracket ≡ 12. Cross: Y_t² + Y_u³ ≡ Y_u² + Y_t³ gives p^l·8u ≡ p^l·8t (mod p^(l+1)),
so 8(u − t) ≡ 0 (mod p), u = t for t, u < p. 4, 12, 8 are units for every prime p > 3 (p = 5: 4, 2, 3).
`low_lift`: rep_(l+1)(Y_t) ≡ Y_t^e ≡ y^e ≡ rep_l(y) (mod p^l) (`spec` for v_(l+1) reduced, `reduces`, `spec` for v_l),
both ≡ 0 (mod R^l), CRT with gcd(p^l, R^l) = 1: equal modulo b^l; directions correct. `prefix_lift`: positions
a < 2l read digit ⌊a/2⌋ < l, unchanged by reduction modulo b^l (`digit_mod`). `new_digit`: rep_(l+1) < b^(l+1), so
rep_(l+1) = (rep mod b^l) + b^l·D with D the digit at position 2l + j; modulo p^(l+1), Y_t^(2+j) ≡ lowPart + b^l·D.
The factor R^(−(l+1)) and the offset: from b^l·D ≡ Y^e − lowPart (mod p^(l+1)) one gets D ≡ R^(−l)(c_e + e·y^(e−1)t)
(mod p), and the record's quotient (D − offset)/R has slope R^(−(l+1))(2y, 3y²); the Lean never needs that affine
form: it uses only "equal digits ⇒ equal Y^e modulo p^(l+1)" and the increments 4t, 12t, which is the right direction
for injectivity. Every hypothesis is ∀ v with R^i·v_i ≡ 1 (mod p^i), so all of this holds for every choice of inverse
representatives (my program: words identical under shifted representatives in every case).

## (d) The count 4l + 3

`injective_digit`: D_j(a) = D_j(b) ⇒ Y_a^e ≡ Y_b^e (mod p^(l+1)) ⇒ a = b (`cancel` with 4 or 12). `diagonal`: if
D_0 = D_1 at a and at b, the two sums Y_a² + Y_b³ and Y_b² + Y_a³ are both lowPart₂ + lowPart₃ + b^l(D_0(a) + D_0(b))
modulo p^(l+1), so `cross` gives a = b: at most one lift. `old_hit`: the forbidden set {0} ∪ {x_0, …, x_(2l−1)} has
≤ 2l + 1 elements and an injective digit meets it on ≤ 2l + 1 lifts. The old digits are the SAME on every lift
(`prefix_lift`), so each test "new digit = fixed value" holds on ≤ 1 lift whatever its bin: no bin argument is needed,
the same-bin and other-bin cases are both covered by injectivity. `extend`: off A_0 ∪ A_1 ∪ B a lift of a legal parent
is legal at 2l + 2 (the new pair's mutual test is B). Union bound, overlaps allowed: ≤ 2(2l + 1) + 1 = 4l + 3. When
4l + 3 > p the statement is weaker than trivial and stays true. Measured: no legal parent exceeds 4l + 3 in 6,441
families (three rows); attained by 89, 5, 1 legal parents (R = 1, 2, 3).

## (e) The sum

`split_root`: `Energy.radix` with A = p^(l−1), B = p: index a + p^(l−1)·t, and 2 + p(a + p^(l−1)t) = 2 + pa + p^l·t =
Y_t exactly (l ≥ 1). `conditional`: a legal parent charges #illegal lifts/p ≤ (4l + 3)/p; an illegal parent charges
1 ≥ every child's average (no heredity of legality is used, nor needed; it is not proved here). Induction from
i = 1 (failure 0 by `first_pair`, loss 0, the empty sum): (i − 1)(2i + 3) + 4i + 3 = 2i² + 5i = i(2(i + 1) + 3). ✓

## (f) The mass

`uncapped`: before letter j < 2i (with d := i), used ≤ j ≤ 2i − 1; 4i ≤ p and p odd give 2i ≤ (p − 1)/2 = ⌊p/2⌋, so
used < p/2 (`factor` condition), available − used ≥ p − 1 − (2i − 1) ≥ 2i > 0 and ≤ p: factor p/(m − k) ≥ 1, zero bin
included. `unit_weight`: product of such factors from mass 1 at length 0. `early` lower side: 1 ≤ mass + bad pointwise
(mass ≥ 1 on legal, ≥ 0 elsewhere), averaged: 1 ≤ ν_i1 + failure ≤ ν_i1 + loss. Upper side: `Initial.early_mass (X a)
hd le_rfl`, i.e. C4.68's statement with its d := i and its i := i: hypotheses 4i ≤ p and i ≤ i, both met.
Observation (room, not an error): the lower side holds for every i ≥ 1 without 4i ≤ p, because for i ≥ 2 and prime p
the bound is nontrivial only when (i − 1)(2i + 3) < p, which forces 4i ≤ p (i = 2: 7 < p < 8 impossible; i ≥ 3:
2i² + i − 3 ≥ 4i). The Lean keeps the hypothesis; harmless.

## (g) The first estimate

`threshold`: coeff n 4 ≥ 640n³ ≥ 640 (n ≥ 1) gives log p ≥ 64,000 ≥ 160. `room`: (i − 1)(2i + 3) + 1/4 = 2i² + i −
11/4 ≤ 3i² ≤ 3d² since i² − i + 11/4 > 0 (discriminant −10). `Initial.first`: d₀ ≤ 2p^(2/5); `scale` (at log p ≥ 160,
Short): 4d ≤ p (8p^(2/5) ≤ p from log p ≥ 3.5) and 8d²/p ≤ 32p^(−1/5) ≤ 1 (from log p ≥ 5 log 32 ≈ 17.3).
`exp_upper`: e^x(1 − x) ≤ 1 gives e^x ≤ 1 + xe^x ≤ 1 + ex on [0, 1]. Hence for 1 ≤ i ≤ d₀: 1 − 3i²/p ≤ ν_i1 ≤
exp(8i²/p) ≤ 1 + 8e·i²/p. This is the record's ν_i1 = 1 + O(d²/p) with constants 3 and 8e, per depth i, no
restriction on R.

## (h) Every depth: `uniform`, `bounds`, `fixed`, `growing`

`uniform`: s ≤ d₀: `early` at s (1 ≤ s, 4s ≤ 4d₀ ≤ p) and `room` at s ≤ d₀; s ≥ d₀: `early` at d₀ (`first_pos`),
then ν_s1 ≥ ν_(d₀)1 − 1/(4p) ≥ 1 − loss(d₀) − 1/(4p) ≥ 1 − 3d₀²/p. `bounds`: 8d₀²/p ≤ 1 gives 3d₀²/p ≤ 3/8; d₀² ≤
4e^(4X/5) = 4e^(−X/5)·p gives 3d₀²/p ≤ 12e^(−X/5) (X = log p). Both checked by hand.

`Start.fixed` as written (implicit p, R, s, v; instances NeZero p, NeZero R): (1) p prime; (2) 3 < p; (3) p coprime
to R; (4) ∀ i, R^i·v_i ≡ 1 (mod p^i); (5) R² ≤ p^15; (6) `Taylor.coeff 800 4` ≤ log p/100; (7) 1 ≤ s; (8) 8s ≤ pR.
Conclusion: 5/8 ≤ ν_s1 and 1 − 12·exp(−(log p/5)) ≤ ν_s1, ν = `Tail.total p R v 2`. `Start.growing`: (5) replaced by
R ≤ p^a (a natural, implicit) and (6) by `coeff (Family.block a) 4` ≤ log p/100. Nothing is assumed beyond the notes'
list (NeZero R is R > 0). C4.68's `Initial.fixed` (printed in the 2026-12-30a report) is applied with a₀ = 2:
p prime ← (1); 2 coprime to p ← `slopes` (p odd); 2 < p ← (2); p coprime R ← (3); R² ≤ p^15 ← (5); inverses ← (4);
coefficient ← (6); 8s ≤ pR ← (8); d₀ ≤ s is left as the hypothesis of the branch s ≥ d₀ in `uniform`. Same for
`Initial.growing`. No hypothesis on K, M, extras, U or temperature (discharged inside C4.68). log p ≥ 160 ← (6) through
`threshold` (block a ≥ 10 ≥ 1).

**Witness** (all hypotheses together): R = 1, v_i = 1 (R^i·1 = 1), any prime p with log p ≥ 100·`coeff 800 4`
(infinitely many primes), any s with 1 ≤ s ≤ ⌊p/8⌋ (e.g. s = ⌊p/8⌋); R² = 1 ≤ p^15; p > 3. Checked. **Smallest
admissible log p** (exact, `A/coeff.py`, my own transcription of the recorded definitions, exact rationals): fixed row
100·`coeff 800 4` = 1.82721338358…·10^777 (integer part of 778 digits, leading digits 182721338358); growing row
100·`coeff 13 4` = 8.21176367132…·10^20 (a = 0, block 0 = 13, R = 1 only), 1.63303844751…·10^33 (a = 1, block 25),
4.53255671179…·10^1091 (a = 9, block 1129). These agree with C4.68 (ii). So for R = 1 both bounds hold from log p ≈
8.21·10^20 (through `growing` with a = 0), smaller than the notes' "about 1.83·10^777", which is the fixed row's.
All are beyond any computation.

## (i) What it gives

With C4.66 to C4.68: for p prime > 3, R > 0 coprime to p, either R² ≤ p^15 and log p ≥ 100·`coeff 800 4`, or R ≤ p^a
and log p ≥ 100·`coeff (block a) 4`, any compatible inverses, a₀ = 2, at EVERY depth 1 ≤ s ≤ pR/8:
ν_s1 ≥ max(5/8, 1 − 12p^(−1/5)), with no hypothesis on any starting quantity. This is C4.36 §7's "From §2,
ν_s1 ≥ 1 − o(1)" (explicitly 1 − 12p^(−1/5)), for s up to b/8 (the depth of §1, s ≈ b/10, is inside). Still between it
and the count of §1, and not in this pull request: the weight bound per root (record: 3^(2s)) and the passage from
retained roots to distinct unit classes η = R^(−s)y; the transfer (C4.37); everything after.

## Statements of C4.66 to C4.68 used

Directly: C4.68 `Initial.early_mass`, `first`, `first_pos`, `scale`, `coeff_lower`, `fixed`, `growing`,
`firstDepth`, `Short`; C4.67 `Tail.total` (definition). Through C4.68's `fixed`/`growing`: C4.67's
`fixed_remaining`/`growing_remaining` and C4.66's `Delayed.fixed`/`growing` with their records. Without C4.66 or C4.67,
`uniform`'s branch s ≥ d₀ loses its input and `fixed`, `growing` fall; `failures`, `early`, `first_estimate` and
everything before them stand (they use only `early_mass`, `scale`, `first`, `first_pos` of C4.68, which do not depend
on C4.66/C4.67 in content, and `Tail.total` as a name for `Average.nu`).

## Differences from the recorded C4.36 §§2 and 7 (none an error)

1. d₀ = ⌈exp(2·log p/5)⌉, the same number as ⌈p^(2/5)⌉.
2. ν_i1 = 1 + O(d²/p) becomes 1 − 3i²/p ≤ ν_i1 ≤ 1 + 8e·i²/p per depth i ≤ d₀, from log p ≥ 160; and
   1 − (i − 1)(2i + 3)/p ≤ ν_i1 ≤ exp(8i²/p) under 4i ≤ p alone.
3. The weight bound (1 − (2d + 1)/p)^(−2d) is replaced by C4.68's exp(8i²/p); the lower bound uses weight ≥ 1,
   implicit in the record.
4. "The cap is automatic through depth d" becomes `uncapped` under 4i ≤ p.
5. The record's affine quotients with slopes R^(−(l+1))(2y, 3y²) and fixed offsets are replaced by congruences of
   Y_t^e modulo p^(l+1) with increments 4t, 12t and difference 8t; constancy of the offsets is not used (it holds:
   0 violations in my program).
6. The illegal fraction (i − 1)(2i + 3)/p is stated at every i ≥ 1, before the cap, with no size condition.
7. §7: "ν_s1 ≥ 1 − o(1)" becomes explicit (5/8 and 1 − 12p^(−1/5)) at every 1 ≤ s ≤ b/8, under the rows of
   C4.66–C4.68 (R² ≤ p^15 with n = 800, or R ≤ p^a with n = block a) and their thresholds; the record's sum over "at
   most p^8 steps" with p^(O(1))e^(−p^(1/4)/10) per step is C4.67/C4.68's comparison ν_s1 ≥ ν_(d₀)1 − 1/(4p). The
   record has a fixed test family and K; ν·1 here takes none.
8. Explicit hypotheses the record does not carry: 3 < p, log p ≥ 160 (`first_estimate`), the coefficient thresholds.

## (j) Rules of claim 269, one by one

1. p prime > 3: met (hypothesis). 2. p coprime to R: met. 3. compatible inverse at each depth: met (∀ i; `compatible`
supplies one). 4. first pair separately, p = 5 included: met (`first_pair`; mine: 186 cases, p ≤ 29, R ≤ 8, three
representatives). 5. no extension to arbitrary units without both first letters and all three slopes: met (a₀ = 2
throughout; root class 1 makes the first two letters equal in all 62 cases I ran). 6. agreement of the entire old
prefix: met (`prefix_lift`, all 2l positions). 7. collisions with zero, each old digit and the other new digit,
overlaps allowed: met. 8. ≤ 4l + 3 among p lifts, no independence: met. 9. R = 1 and R > 1 with distinct offsets: met
in the controls (1,093 and 1,429 families with different new offsets at R = 2, 3, reproduced); the Lean is uniform in
R. 10. changed inverse representatives: met. 11. l = 1, the last step, the empty sum, the cap: met (l ≥ 1 induction,
i = 1 base, `failures` before the cap, `uncapped`). 12. direct enumeration against the split, p^(i−1) denominator: met
(`split_root`; mine and the contributed controls). 13. no claim of transfer, final count or conjecture: met.

## (k), (l) Own programs (`A/enum.py`, output `A/enum.out`, run on the M4, exact rationals)

Written from the record (no contributed code copied). Reproduced exactly, all three rows R = 1, 2, 3: 50,819
root-depth pairs, 48,672 at the last depth, 2,147 families; legal parents 995, 1,342, 1,681; parents attaining 4l + 3:
89, 5, 1; none exceeding; legal paths killed by the cap 17, 10, 8; families with different new offsets 0, 1,093,
1,429; no prefix disagreement, no non-injective new digit, no family with two diagonal lifts, offsets constant in t,
words unchanged under a second inverse representative. p = 17, R = 1, l = 2, y = 138: old digits (4, 8, 15, 11),
failing t exactly {0, 2, 3, 5, 6, 7, 9, 11, 12, 13, 15} (eleven = 4l + 3). p = 7, R = 1, i = 2, y = 23: digits
(4, 1, 5, 2), legal, weight 0 with the cap, 2401/360 without. Small cases p ∈ {5, …, 23}, R ∈ {1, 2, 3, 4, 6}
coprime, i ≤ 7, ≤ 30,000 roots: `failures` never violated; inside 4i ≤ p (95 cases) neither side of `early` fails;
outside, neither side failed at any reached depth (the lower side cannot, by (f); the upper side has wide room).
Mutants: 4l + 2 fails (the 95 attaining parents); root class 1 fails at depth one (62 of 62); denominator p^i fails
the lower side of `early` in 65 of 95 inside cases; the cap ignored and capped paths at weight one change ν_i1 in 48
cases, all outside 4i ≤ p: inside, no mutant of the cap can fail, because the bin count stays ≤ 2i ≤ ⌊p/2⌋ (`uncapped`).
`check.py` read, not run: it computes only (assertions on the same quantities; it does not test the upper side of
`early`); nothing in it or in `reproduce.sh` does more than build and compute (`reproduce.sh` offers `lake exe cache
get` under a variable, as before).

## Lean files

Scan of the eight files for the rule-5 tokens: no hit except plain `decide` on small numerals (`0 < 2`, `1 < 2`,
`0 < 2` in `slopes`, `1 ≤ 800` in `threshold`); no `sorry`, `axiom`, `native_decide`, `#eval`, `opaque`,
`implemented_by`, `extern`, `macro`, `elab`, `syntax`, `unsafe`, `IO`. Imports: `RootPair` (C4.36's chain, recorded)
and `InitialRecords` (C4.68). Lean not compiled by me; the 2026-12-30b compile report was not available.

## The sentence the record may state

"For p prime > 3, R > 0 coprime to p, b = pR, any naturals v_i with R^i·v_i ≡ 1 (mod p^i) for all i, a₀ = 2 and
ν_i1 = `Tail.total p R v 2 i` (the measure of C4.36 §2, denominator p^(i−1)), proved in Lean (given a clean compile and
C4.66 to C4.68): the fraction of roots whose 2i letters contain a zero or a repeat is at most (i − 1)(2i + 3)/p for
i ≥ 1; 1 − (i − 1)(2i + 3)/p ≤ ν_i1 ≤ exp(8i²/p) for 1 ≤ i, 4i ≤ p; 1 − 3i²/p ≤ ν_i1 ≤ 1 + 8e·i²/p for log p ≥ 160 and
1 ≤ i ≤ ⌈p^(2/5)⌉; and, with C4.66 to C4.68, ν_s1 ≥ 5/8 and ν_s1 ≥ 1 − 12p^(−1/5) at every 1 ≤ s ≤ b/8, under R² ≤ p^15
and log p ≥ 100·`coeff 800 4` (≈ 1.827·10^777) or R ≤ p^a and log p ≥ 100·`coeff (block a) 4` (≈ 8.21·10^20 at a = 0,
R = 1): the lower half of C4.36 §2 and the mass conclusion "ν_s1 ≥ 1 − o(1)" of §7 as a lower bound, from thresholds
beyond any computation." It must not state: a count of distinct classes, (Y0), the transfer estimate, the chain as a
whole, an effective or reachable threshold, content at a reachable size, anything on conjecture 4 beyond "open".

## What should stop the recording

Nothing found. Pending only the compile of this batch (`compile-2026-12-30b/REPORT.md`), which was not available.

## Rule breaches of my own

None. ivory: one short Python run under `nice -n 19 timeout 20` (`coeff.py`) and reading; nothing under `/tmp`. M4:
one run in the M4 folder of this check after a busy count of 0, finished; its (empty) error file deleted there.
