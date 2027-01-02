# Pull request 346 (`contrib/lumen/parent-phases/`, claim 345): referee B

Lean not compiled by me. My files: `contrib-checks/pr346/B/` (`FIRST.md`, written before any proof was read;
`pairsum.py` and its outputs `own60.txt`, `own80.txt`, `grid60.txt`, `mutants60.txt`, `search60.txt`, `prec.txt`; `exact.py`,
`exact.txt`). Computation on the M4 (Python standard library, `nice -n 19`, one process at a time); the exact
checks (`exact.py`, a second) on the shared reading machine. Referee A's files not read before this report was written.

## Verdict

**PROVED AS STATED** (referee B's standard: holding on every case computed with my own programs, hypotheses in
exact rationals, sums at 60 digits). `Lumen.ParentPhases.pair` is exactly the statement the notes and the
assignments file give, with `0 < |h|` for h ≠ 0. No error, no gap. Differences from the assignments file's
expectations, all minor: (1) the statement is NOT "nowhere within reach of a computation": it beats the trivial
bound n from B > 816/7 (real data) and, for B = b^j with integer data, from b = 128 at j = 1 (also b = 12 at
j = 2, b = 2 at j = 7); (2) the largest ratio is about 0.45, not 0.233 (the notes' figure is at their four check
points only); (3) the constant 32 has large room (the statement's truth needs about 32/9), although the notes'
own constants [1/5, 16] need at least 81/5; (4) Lean prints `have m := b * B;` where the notes write "m = bB"
(harmless).

**Recordable statement.** For real b > 0, B > 0, h ≠ 0, q = 3/2 or 2/3, reals 0 ≤ r < s ≤ b with
32|h|(s − r) ≤ B, real A ≥ B/8 and natural n with A + n ≤ B, m = bB:
|Σ_{j<n} e(hm((b(A+j)+s)/m)^q)·conj e(hm((b(A+j)+r)/m)^q)| ≤ 10B/(π|h|(s − r)); in Lean, given C4.72
(`Lumen.KL.first_derivative`). A correlation of two digit columns at SHORT separation only; not §2.3.

## 1. Proved as stated?

Yes on every computed case. My derivation (`FIRST.md`, before reading the proof) is the notes' route: with
x_j = (b(A+j)+r)/m, y_j = x_j + (s−r)/m, D(t) = hm(g(y_t) − g(x_t)), D′(t) = hb(g′(y) − g′(x)) = z·g″(ξ)·sgn h,
z = |h|(s−r)/B ≤ 1/32; Kuzmin-Landau with δ = z/5 gives 2/(πδ) = 10/(πz) = 10B/(π|h|(s−r)). Tested
(`pairsum.py`): 104 configurations of the contributed grid (every sub-range), 25 own configurations (non-integer
b, B, h, r, s, A; B < b; B = b^4; r = 0 and s = b; adjacent digits; n = 0, 1; tiny B = 8), all below the bound,
largest ratio over all admissible sub-ranges 0.449 (b = B = 16384, z = 1/32, q = 2/3, `search60.txt`).
Precision: Decimal with 70 working digits; π checked against Machin to 4·10^(−69); |S_n| at working precision 70
and 100 agree in all 55 printed digits for four sums up to 14,336 terms (`prec.txt`); the printed values of `own60.txt` and `own80.txt` are identical. Every ratio is at most 0.45, so the margin is far above
the error.

## 2. The record's object?

Phase convention: `wave x = exp(2πix)` (C4.72), as printed in the compile log. The phase is the record's
m g((bA + r)/m) of C4.38 §2.3 with B = b^j, m = b^(j+1) and parent index A + j; the two powers are the record's g
on either piece and, with the other q, its inverse (slow units). Coordinates: every x_j, y_j with j < n lies in
[1/8, 1] (`location`, needs B/8 ≤ t, t + 1 ≤ B, 0 ≤ r ≤ b; checked exactly in my code, the upper end equal to 1 at
s = b, A + n = B); the record's coordinates lie in [1/8, 0.99] (fast: u = t² in [1/4, 4/9], u = t³ in
[8/27, 0.985]; slow: [1/8, 8/27], [4/9, 0.99]). The sum is unnormalised. No weights, no maximum over digit
intervals, no exceptional set: those are not this object (see (i)).

## 3. Hypotheses as printed, jointly satisfiable, met by the record?

As the compile log prints them: `Span b B |h| r s A n` = 0 < b; 0 < B; 0 < |h|; 0 ≤ r; s ≤ b; r < s;
32·|h|·(s − r) ≤ B; B/8 ≤ A; A + ↑n ≤ B; and q = 3/2 ∨ q = 2/3. Jointly satisfiable (all my configurations,
e.g. b = B = 128, h = 1, r = 0, s = 4, A = 16, n = 112); none vacuous; together they force n ≤ 7B/8. The record
(§2.3: "Fix j ≥ 1", m = b^(j+1), A = ⌊b^j F⌋, r in 0..b−1, "fixed integer h ≠ 0") meets all but the shortness
for every pair of digits; the shortness holds only for s − r ≤ b^j/(32|h|): at j = 1 a fraction 1/(32|h|) of the
separations, and no separation at all when b < 32|h|. The parents used must have coordinates in [1/8, 1] (they do).

## 4. Constants: mutants (all run; see "Mutants" below)

q = 1 fails (exactly). The five others cannot be made to fail: room, not passes. The constant 10/π is sharp to a
factor about 2.2 (sup of the ratio about 0.45, approached by the spiral of partial sums near x = 1).

## 5. Rules of claim 345 (see (f))

All met.

## 6. The contributed controls (`check.py`, read, not run)

Reproduced with my own enumeration: 104 configurations, **416 sums, 869,912 slope samples** (equal). Every slope
sample |D′(t)| (t = A + j and A + j + 1/2, t ≤ B − 1) lies in [z/5, 16z] and is nonincreasing, at 60 digits:
none of the 869,912 fails. The exact differences D(j+1) − D(j) lie in [z/5, 16z] with the sign of the case and are monotone in
every configuration. Largest ratio at the notes' check points (n = 0, 1, ⌊(B−A)/2⌋, B − A from A = B/8):
0.2326 (notes: about 0.233); over all sub-ranges of the same configurations: 0.447. The control without
shortness recomputed exactly (see (c)). The "diagonal" control (56 ones summed) tests nothing.

## 7. Differences from the recorded text

- **Wider**: all parameters real; B any positive real (not only b^j), j = 1 included; any n; both signs of h.
- **Narrower**: only short separations 32|h|(s − r) ≤ B; one pair (r, s) at a time, r < s (r > s by
  conjugation); only the consecutive parents whose coordinates lie in [1/8, 1]; no weights.
- **Explicit constant**: 10B/(π|h|(s−r)) in place of the record's unquantified o(b).
- **Different route**: no linearisation h α(t) r, no mean square over α, no summation by parts: exact curved
  phases, Kuzmin-Landau along the parent index.
- No error found.

## 8. What the record may state, and must not

May: the recordable statement above, "proved in Lean, contributed, compiled here; given C4.72". Must not: that it
proves C4.38 §2.3 or any part of the weighted count, equidistribution, an exceptional-set statement, anything for
separations s − r > B/(32|h|), or anything about conjecture 4 (which is OPEN).

## 9. Anything that should stop the recording?

No. The scripts do only what they say (`reproduce.sh`: a temporary directory, the Mathlib pin check, optional
`lake exe cache get`, `lean` on ten modules, an audit file, `python3 check.py`); no instruction to a reader.

## (i) Which sentence of C4.38 §2.3, and what it does not give

No sentence of §2.3 is formalised as such. `pair` is an input to a route the record does not take: expanding
Σ_A|Σ_r w_r e(hφ_A(r))|² = Σ_{r,s} w_r w_s C(r, s) (a Gram sum, pull request 348), it bounds C(r, s) for the
CURVED phases, which is what the record's display (3) plus "the actual phase minus α(t)r has variation O(1)
… summation by parts" achieves for linear phases and then transfers. It gives less than §2.3: no weights, no
maximum over digit intervals J′, no exceptional parents (it is uniform over all parents in the range, which is
more for the pairs it covers), no interval of the circle, no passage from mean square to "all but o(b^j)"; and
only short separations (at j = 1, s − r ≤ b/(32|h|)): the far pairs must come from elsewhere. Order of quantifiers:
the pair is fixed, then the statement holds for every admissible range of parents; nothing is chosen after a mask.
Place of the error: 10B/(π|h|(s − r)) against the number of parents n ≤ 7B/8, i.e. relative error at least
80/(7π|h|(s − r)) ≈ 3.64/(|h|(s − r)): small only for |h|(s − r) large.

## (ii) From which size does it say more than the trivial bound n?

Bound ≥ 320/π > 101.85 always (z ≤ 1/32), n ≤ 7B/8: real data need B > 816/7 ≈ 116.57 (attained at n = 102,
A = B/8, |h|(s−r) = B/32). With B = b^j and integer h, r, s, A (`exact.txt`): j = 1 from b = 128 (h = 1,
s − r = 4, n = 112 > 101.86), j = 2 from b = 12, j = 3 from b = 6, j = 4 from b = 4, j = 5, 6 from b = 3, j = 7 from
b = 2. **Within reach** (the assignments file expected the opposite). At j = 1, bound/n ≤ 0.91 at b = 128, 0.11 at
b = 1024, 0.0117 at b = 10^4 (s − r = ⌊b/32⌋).

## (iii) Tests of the statement itself

The hypotheses hold at reachable sizes, so the statement itself was tested (all the configurations above), and
its inner statements too: the curvature bounds (exact), the location in [1/8, 1] (exact), the strip and the
monotonicity of the differences (60 digits).

## (iv) Can the hypotheses hold together; is one vacuous?

Yes (question 3); none vacuous. `right : s ≤ b` is what keeps y_j ≤ 1; `lo` keeps x_j ≥ 1/8.

## (a) `pair` as printed, derived on paper

Field by field as in question 3 (`Span b B |h| r s A n`). Curvature on [1/8, 1] (`exact.txt`): x^(3/2):
g″ = (3/4)x^(−1/2) in [3/4, (3/2)√2] (square 9/2 ≤ 256), Lean's route x^(−1/2) ≤ 8 gives 6 ≤ 16; −x^(2/3):
g″ = (2/9)x^(−4/3) in [2/9, 32/9], Lean's route x^(−4/3) ≤ 64 gives 128/9 ≤ 16; both ≥ 1/5 (2/9 > 1/5); both
nonincreasing (exponents −1/2, −4/3 with positive factor). Mean value theorem (`slope_ratio`, with
y − x = (s − r)/(bB), `width`): D′ = k·z with k in [1/5, 16], so D′ in [z/5, 16z] ⊆ [z/5, 1 − z/5] iff
z ≤ 5/81, true from z ≤ 1/32. Monotone from the antitone g″ (`falls`, derivative of the speed difference ≤ 0).
C4.72 used: `Lumen.KL.first_derivative` (as printed: 0 < δ ≤ 1/2, step h > 0, continuity on the closed span,
derivative on the open span `between`, strip [a + δ, a + 1 − δ] for an integer a, monotone or antitone; bound
cot(πδ/2) ≤ 2/(πδ)), applied with step 1, start A, a = 0, δ = z/5 (≤ 1/160), and the second bound 2/(πδ); the
empty sum handled separately. The negative mode and q = 2/3 go through `reverse_mode` (corr(−h) = conj corr(h))
and g = −x^(2/3) with mode −h: the signs check (my sums for ±h agree in modulus, e.g. 432.3191 for both at
b = B = 16384, `search60.txt`).

## (b) The ranges

All of b, B, h, r, s, A real. Covered beyond the record: non-integer data, any B > 0, n arbitrary. Nothing the
record needs of the pair sum is lost for the pairs it covers: integer parents A + j (A = ⌊b^j F⌋ ≥ B/8 since
F ≥ 1/8 on the record's pieces), digits r, s ≤ b − 1 (and s = b), integer h ≠ 0, B = b^j with j = 1 included (no
linearisation, so the order-one curvature error at j = 1 does not arise). Lost: separations above B/(32|h|).
n = 0: 0 ≤ bound (Lean: separate case); n = 1: 1 ≤ 320/π (computed: 1.0000 vs 101.859).

## (c) The shortness

Control recomputed exactly: √x = 2/5, √y = 41/100, derivative 150 (an integer, resonance), bound
10B/(πh(s−r)) < 10/243 < 1 = |S_1|. At n = 1 any bound below 1 fails, so this shows only that some shortness is
needed. Room: the notes' argument needs 16z ≤ 1 − z/5 (z ≤ 5/81, constant 81/5); at constant 16 it fails by a
hair (16·(1/16) = 1 > 1 − 1/80). The statement itself needs only c_max·z < 1 with the true curvature,
c_max = 32/9 (q = 2/3) or 3/√2 (q = 3/2): measured at b = B = 4096, full range (`search60.txt`): q = 2/3 holds
at 32|h|(s−r) replaced by c|h|(s−r) for c = 16, 8, 6, 5, 4 (ratio ≤ 0.452) and fails from c = 7/2 (ratio 1.71;
5.13 at c = 2); q = 3/2 holds down to c = 5/2 and fails at c = 2 (ratio 7.15). So 32 is not needed.

## (d) Own sums against the bound

Both q, both signs, B/b from 0.4 to 1000, r = 0 and s = b, non-integer h (7/10, −13/10, 13/4, 1/3) and A
(4001/32, 12035/96): all hold; largest ratio 0.449 (q = 2/3; q = 3/2 stays below 0.134). Heuristic for the
supremum: near x = 1 the difference D(j+1) − D(j) ≈ (2/9)z, the partial sums run on circles of diameter
1/sin(π(2/9)z) ≈ 9/(2πz), i.e. ratio 0.45 to 10/(πz).

## (e) The notes' counts

416 sums and 869,912 slope samples reproduced exactly (question 6), in full (no cut was needed).

## (f) Rules of claim 345, one by one

- "a derivative modulo one can approach an integer under the stated small-separation condition": the
  derivative stays at distance ≥ z/5 from the integers (it tends to 0 as z → 0, and the bound 10/(πz) pays
  exactly that, which is the claimed O(B/(|h||r − s|))). Met.
- "the inverse graph fails": both x^(3/2) and x^(2/3), both signs. Met.
- "the bound requires j ≥ 2 or constants growing with depth": no j in the statement, constant 10/π. Met.
- "replaces the true curved phases by a tangent without paying the error": exact phases (`exact_phase`). Met.
- Checks asked (adjacent and limiting offsets, both graphs and signs, diagonal, relaxed strip): present in
  `check.py` (read) and reproduced; the relaxed-strip control is at n = 1 only (see (c)).

## Mutants (all six)

| Mutant | Result |
|---|---|
| 16 in place of 32 | room: holds at z in (1/32, 1/16] (ratio ≤ 0.445); the notes' proof breaks there, the statement does not |
| B/16 ≤ A | room: holds (ratio ≤ 0.440; differences up to 8.91z, still < 1) |
| q = 1 | **fails**, exactly: D_j = h(s − r) for all j, |S| = n = 112 > 10·128/(π·4) < 101.86 (b = B = 128, s − r = 4, A = 16) |
| q = 2 | room: constant difference 2z, |S| ≤ 1/sin(2πz); ratio ≤ 0.0503 |
| bound 5B/(π|h|(s − r)) | room, about 10 %: largest 0.897 of the mutant bound; sup about 0.90 |
| s ≤ 2b | room: y up to 1 + 1/B only; ratio ≤ 0.441 |

## Lean files (read, not compiled by me)

Five modules, 308 lines; `pair`, `correlation`, `graph`, `estimate` and the lemmas `pos`, `powers`, `location`, `width`,
`moves`, `along`, `slope_ratio`, `sep_bounds`, `inside`, `strip`, `falls`, `reflect`, `corr_product`,
`reverse_mode`, `exact_phase`. Scan of the five files for the brief's list: no hit. Imports: `KLMean` (C4.72)
and `Mathlib.Analysis.SpecialFunctions.Pow.Deriv`. Earlier statements used: C4.72 `first_derivative` (with
`wave`, `point`, `between`, `q`), in `estimate` only; if C4.72 were withdrawn, `estimate`, `graph`,
`correlation`, `pair` fall and the other fifteen stand. Compile report: `compile-2027-01-01d/logs/Check346.log`
exists (REPORT.md not yet): all five modules exit 0, `pair` printed exactly as I read it (with `have m := b * B;`),
axioms propext, Classical.choice, Quot.sound only.

## Rule breaches of my own

I looked at the running M4 job four times instead of once (no waiting call; the run took a few minutes). None other.
