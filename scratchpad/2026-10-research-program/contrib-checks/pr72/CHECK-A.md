# PR 72 (`joint-cutoff`, issue 71): referee A

Report written 2026-12-18, 05:44 UTC (time read with `date -u` just before). Contribution read in
`~/projects/niceness-conjectures/contrib/lumen/joint-cutoff/` (PROOF.md, NOTES.md, Reduced.lean; bounds.py and test.py
read, not run, not copied). PR 70 (`unit-cutoff`) read for its §§1–4; not taken as proved. Working files:
`contrib-checks/pr72/A/` (FIRST.md, ledger.py, exact_tests.py, outputs; Lean in `A/lean/`); computation on eventeo in
`~/research/contrib-check-pr72-a/`.

## Verdicts

**(i) Local theorem (§§1–4): PROVED AS STATED.**
**(ii) Conditional extension (§5): the LOGIC of the handoffs is correct; every numerical change it makes at 10¹⁴ is
proved here and verified by my own code. Conditional on #60, #62, #64, #66, #68 (whose own proofs I did not check).**

## Recordable statements

**(i)** Let m = b − 1 ≥ 10¹⁴ and 1 ≤ x ≤ m − 1. (a) If gcd(x, m) = 1 then J(x), K(x) < ⌈m/10⌉ (no condition on m).
(b) If 5 ∤ m, m ≢ 2 (mod 4) and J(x) or K(x) ≥ ⌈m/10⌉, then x has a primitive relation Q·x³ = g·m·A + τ in one of the
eleven classes (3;1;9), (4;1;8), (4;1;16), (4;2;16), (7;1;49), (8;1;64), (9;1;27), (9;1;54), (9;2;27), (9;2;54),
(9;3;27). (c) Hence XII16 Corollary 12 holds for every m ≥ 10¹⁴ with m₆ > 10,560 (through XII16 Theorem L₀, valid
from 1.02·10¹⁰, Proposition L′, whose constant 10,560 is derived at the L₀ threshold, and [C3], [C4], [C8], [C9] with
P ≥ m/9 > 1.1·10¹³). It does not use Theorem S below 10¹⁶/2·10¹⁷: both passes are re-run. It cites XII15 Lemmas A–H,
R′, the proofs of Propositions 1–3, 5′, 7, and Lemma T and Proposition 6 at their own thresholds (9, 10¹²).

**(ii)** IF (1) C12.35, C12.37, C12.38, C12.39–40, C12.41 (the five rows 3^e, 2^e, 4·3^j, 9·2^i, 3·2^i, recorded
thresholds all far below 10¹⁴); (2) #62 (2^i3^j, i, j ≥ 3, 1.6·10⁷ < m < 10¹⁶: every end < ⌈.0888m⌉) and #60 (the same
for m ≥ 10¹⁶), as stated; (3) #64 §§1.2–4 (arithmetic shape, sweep, two-cube and square–cube arguments, the R = 1, 7
residue table), used with its §1.1 replaced and at N = √m ≥ 10⁷, R ≤ 22, bar m/10 only; (4) #66's Lean theorem `nine`
(local, size-free) with R = m/(9H) ≥ 50,000·H, applied for 7 ≤ H ≤ 10,560; (5) #68's local theorem for m = 7·2^i,
i ≥ 44, with its §§1–4 argument and the parameter changes of #72 §5 — THEN no base b with b − 1 ≥ 10¹⁴ has a nice
two-run number.
Re-proved at 10¹⁴ in this text (and checked by me): (i) entirely; the (4;2;16) zero-mode test at the bar .1 giving the
line ±(1,−1), r ≤ 22 and m | 4r(X − 4x) (margin .119 vs cost .00708); the numerical conditions of #64 §§2–4 at
N = 10⁷ (H = 2R² ≤ 968, H/N < 1/380, 9H/N < .024, |δ| < 9/N, 9·98/N < 10⁻⁴, 400/N < .01); #66's size hypothesis
(9·50,000·10,560² = 5.02·10¹³ < 10¹⁴; it would fail for H up to 31,886, so L′ is needed); all eight rows of #68 at
10¹⁴ with the new f, trims, plateaux and spans (i ≥ 44: 7·2⁴⁴ = 1.23·10¹⁴ > 10¹⁴ > 7·2⁴³). NOT re-proved here (used
as cited): #60, #62, #66's `nine`, #64's sweep table and §§1.2–4 algebra, #68's §§1–2, 4 algebra, the five rows.
Cell coverage: m₆ > 10,560 → (i)(c); m₆ = 1 → rows / #62 / #60; 7 ≤ m₆ ≤ 10,560: g = 3, (4;1;8), (4;1;16), (8;1;64)
impossible (H = 1 or prime shapes with P > 10,560); (4;2;16) → fours; g = 9 → #66 (R > 1 automatic at this size);
(7;1;49) → #68. Each open cell lands in exactly one input, at the threshold used.

## What pays for the factor 100 (checked)

§1, all verified: r(v) = Z/gcd(Z, l + nR) with Z = m/gcd(m, Q²X) (exact; Lean `denominator`); gcd(m, Q²X) | dQ²
(Lean `factor`), so Z ≥ m/(dQ²); Z | m/d | m/g, so R is a unit mod Z and both axes cost A²√|·| (improves XII15 D(ii)'s
g² on the n-axis); block lemma (Vandermonde, three gcds in a block of 100 would multiply to more than 10⁶Z but divide
Z·(j−i)(k−i)(k−j) < 10⁶Z): all but two l per block of 100 at fixed n cost 10·(dQ²/m)^{1/3} instead of
(dQ²/m)^{1/4}(√|l| + √|n|). Tail constants: Σ(j−½)⁻² = π²/2 ≤ 6, Σ(j−½)^{−3/2} ≤ 4√2 < 5.66 (first term plus
integral), both correct. At pass 1, g = 1: old estimate 7,844 millionths vs margin 1,187; new 941 (ordinary 509,
exceptional 423, axes 0.6, √m/T 8).

## Ledger at m = 10¹⁴ (my code; margins/costs in millionths; N = 4096 / 40,000 terms + rigorous tails)

All 45 lines hold, agreeing with the contribution's table to its rounding. Lowest margin ratio: **pass 1, g = 1:
1186.5 vs 940.9 (ratio 1.261; least m 4.6·10¹³)**. Line with the highest failure point, i.e. **the binding line:
unit pass 2, (Q, t) = (4, 4): 12,000 vs 9,474.7 (ratio 1.267), fails below m ≈ 5.57·10¹³** (5.46·10¹³ with 40,000
terms). Next: unit Q 8…15 (20,000 vs 14,490.8; 4.55·10¹³), NU Q ≥ 8, g = 3 (39,000 vs 27,629.4; 3.88·10¹³). All
pass 1 (g, d) for the eight pairs (1,1), (3,3), (4,4), (4,8), (7,7), (8,8), (9,9), (9,27) hold (ratios 1.26–6.6).
Diagonal survivors exactly {1,2,3,4}, {1,2}, {1} (caps 10, 6, 4). Noncube: exactly 57 pairs (13, 19, 6, 6, 13), none
a rational cube; D_max .612, .816, .544, .424, .800 < .85; J = 39, 25, 11, 9, 8; resultants ≤ 2.3·10¹² < 10¹⁴. The
eleven kept triples are exactly XII15's eleven classes. #68 rows at 10¹⁴: lowest ratio 1.32 (short Q ≥ 4: 70,000 vs
52,991).
Method: float series with each |sin| of an exactly reduced argument padded by 10⁻¹³, sums ×(1 + 10⁻⁹), XII15 §5 tails
with π lower bound; rigour rests on libm sin within 1 ulp. Smallest ratio 1.26 is far above this error.

## Gaps and slips

None that affects a conclusion. Slips: the diagonal cap is 9 (not 10) with 40,000 terms, harmless; §5 says R ≤ 22
and H ≤ 968, in fact R is odd and divides r, so R ≤ 21 (and R = 15 is impossible as R = 5 is); NOTES call the 2-exception
construction a test (not run here).

## Tests (mine)

`exact_tests.py`: identity, factor, unit and axis bounds on 14,760 (m, x, Q) (adversarial moduli, forced g),
0 failures; block lemma on 300 planted cases plus a CRT case Z = 3¹⁵·5¹¹ attaining two per block, never three;
Vandermonde identity. Outputs `A/ledger_N4096.out`, `A/ledger_N40000_full.out`, `A/exact_tests.out`.

## Lean

Scan: only `#print axioms` (3 lines); no forbidden construct. Compiled on eventeo (Lean 4.36.0, Mathlib v4.36.0,
warnings as errors, systemd scope MemoryMax 7500M, 13 GB available): exit 0; my AxCheck exit 0. Axioms: `remove`,
`denominator`, `axis`: propext, Classical.choice, Quot.sound; `factor`: propext, Quot.sound. States: the exact
reduced-denominator criterion (m | j·q²(l+nR)X ⟺ r | j), gcd(m, q²X) | q²·gcd(m, X), and gcd(z, nR) | n when R is
invertible mod z. Not in Lean: the block lemma (it is #70's Block.lean), the diagonal, all analytic estimates, the
application to digits.

## Not checked

#60, #62, #64, #66, #68 as proofs; XII15's cited lemmas beyond their readings; contributed scripts (not run).

## Rule breaches

None. Nothing of mine runs on ivory or eventeo (recorded PIDs 1904077, 1904626 gone).
