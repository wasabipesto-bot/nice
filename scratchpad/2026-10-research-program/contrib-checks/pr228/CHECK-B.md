# Pull request 228 (`projected-draw`), referee B

Lean not compiled by me. I read the twelve modules and the definitions they import from `bin-signs/` and
`line-energy/` as statements. My programs are in `B/` (`draw228.py`, `main228.py`, outputs `*.out`), written from
O §2 and §3.4 before I read `check.py`; run on the M4 in `~/claude/contrib-check-pr228-b/`, one process at a
time, nice 19, each run in the foreground under nine minutes, each enumeration bounded (2.5·10⁶) before it
starts. `B/FIRST.md` was written after reading the claim and O, before the proofs. I did not read the other
referee's files. The compile report `contrib-checks/compile-2026-12-28d/REPORT.md` did not exist when these
verdicts were written, so I could not compare printed statements with my reading.

## Verdict

**PROVED AS STATED for the exact identity, with one difference from the recorded text and no error.**
`identify_draw` is O's projected-law identity for the **killed**, unnormalised draw, exactly, on every payoff:
I re-derived it and computed both sides as measures on entire paths in 135 cases (76 with positive mass), all
equal, and the nine mutants that can fail do fail. The difference: O §3.4 states (2) for "this latter
probability law with the survival indicator" (the draw continued to the end without killing); Lean has the
killed recursion. The two are equal on every payoff (two-line argument in (d), checked in every case), but this
passage is not in Lean, and O §5–§7 and C4.44 §3.2–§3.3 work with the unkilled law (they drop the last-pair
survival requirement, use J = survival through n pairs, and Z without an indicator), so target B must list it.
The four rate theorems state ε_i exactly, under size conditions the record's ranges meet once p is large; they
are vacuous at every size I can reach and are untested by computation.

## (a) Statement audit (read from the sources; each step re-derived)

- `observed p R r m c a₀ F` = E over h < p^(i−1), y = a₀ + p·h, of paired(∅; x, v)·F(x, v), i = r + m; x = the
  first r pairs and v = the two upper m-digit words of rep_e = R^i·(c·y^e mod p^i) (`low`, `words`). `digits`
  reads units first, zeros kept, square at even index. paired(∅) = `score` with forbidden set {0}: all 2i letters
  distinct and nonzero, weight ∏_c weight(p, available c, count c), weight(p, m, q) = p^q/(m)_q for q ≤ ⌊p/2⌋
  and 0 above, available = p − 1 in bin 0 and p elsewhere, bin = letter mod R. This is ν_i F of O §2 with the
  same root law (y ≡ a₀ mod p uniform mod p^i; any a₀, also a₀ ≥ p, gives a complete class), the same cutoff
  weight on all i pairs and the same reading; F is any complex function of the whole path, which contains every
  f(S) of the record.
- `identify_draw` (hypotheses: p, R ≥ 1 coprime, R^(r+m)·c ≡ 1 mod p^(r+m), k ≤ m, 1 ≤ r + k; any a₀, any F):
  E_h E_{(a,b) < p^l × p^l} paired(x, v′)·F(x, v′) = `drawn`, where v′ = v + (b^k R^l a, b^k R^l b) mod b^m.
  No primality, no condition on a₀, no order between the two offsets; k = 0 (whole upper word drawn) and l = 0
  (no draw; both sides are then `observed`) are included, and both were computed.
- `drawn` = E over h < p^(j−1), y = a₀ + p·h, of mass(first 2j letters)·draw(x, F x, l, k, v), j = r + k, where
  x, v are built from the SHORT integer root at the FULL depth i with c. By `truncate`/`prefix_mass`/`lower_root`
  the first 2j letters are those of the depth-j word with inverse R^l·c (any inverse of R^j mod p^j gives the
  same word), and the draw depends only on the class of the upper words, which those 2j letters fix. I built the
  drawn side my own way (depth-j words with R^l·c, bins from the divisibility condition) and also transcribed
  the Lean definition literally; the two agree path by path in all 135 cases.
- What F may depend on: the path only, not the lower root as a separate argument. Nothing is lost: for a₀ prime
  to p the lower root is a function of the first j pairs (y ≡ V₃·V₂⁻¹ mod p^j), and for p | a₀ every mass is
  zero (the first letter is 0, since b | V_e); so every expression "depending on the lower root" (O §3.4) and
  every deadline evaluated "on the path including any given earlier prefix" (C4.44 §3.1) is a payoff F.
- Hypotheses not in the notes' first paragraph: none for the identity. The rate theorems add p prime, p ≥ 5,
  a₀ < p, a₀ prime to p (inherited from C4.46); the notes list them; the record (a₀ = 2) meets them.

## (b) Redraw and lower root (re-derived; computed)

`redraw`/`step` add b^k·R^(m−k)·a, a < p^(m−k), to each word modulo b^m (integer addition, carry out of the
top dropped). Since b^m/(b^k R^l) = p^l this is the subgroup T = b^(m−l)R^l·Z mod b^m of O §3.2, each element
once, independently in the two coordinates: it is `Lumen.Energy.redraw` of C4.45 itself (imported, unchanged).
Lift elimination: if y ≡ x mod p^j then rep_e(y) ≡ rep_e(x) modulo p^j·R^i = b^j·R^l; after division by b^r the
upper words agree modulo b^k·R^l, so they differ by an element of T and the redraw average is the same for all
p^l lifts. No independence of the two upper words before the redraw is used. My left side enumerates every
root at depth i and every pair of offsets, with carries and composite R (4, 6, 9) and composite p (9): equal to
the drawn side on every path.

## (c) The draw letter by letter (re-derived; computed)

The next letter of a word at position j+t is any d with R^(j+t+1) | P + b^(j+t)·d (P = the exposed integer):
since R^(j+t) | P this fixes d mod R, so exactly p letters of one bin; my program asserts this at every step of
every case, and that the number of remaining letters equals m_s − q_s (the recorded 1/(m_c − k_c)). This is
O's class condition v + b^j·C ≡ 0 mod R^(j+l) exposed digit by digit. `odds` = p/(m_s − q_s) if the letter is
nonzero, unused and q_s < ⌊p/2⌋, else 0; times 1/p it is one over the spare count (`probability`). The cap: a
letter is refused when q_s ≥ ⌊p/2⌋ before it, i.e. when the new count would exceed ⌊p/2⌋; C4.46's weight allows
counts up to and including ⌊p/2⌋ (`factor_eq`: weight(q+1) = weight(q)·factor(q), q+1 ≤ ⌊p/2⌋ ⟺ q < ⌊p/2⌋):
the same rule, in the bin of zero (p − 1 letters) and at p = 5 (cap 2; both cap mutants fail there). `order`:
the cube's multiplier uses the history with the new square (the stale-history mutant fails). No division by a
survival probability anywhere (the renormalised mutant fails).

## (d) The end of O §3.4, not in Lean

Equality, for l ≤ h and every payoff: up to the first cap violation the two processes have the same step
probabilities, 1/(number of remaining letters of the indicated bin), and that number is ≥ p − 1 − ⌊p/2⌋ + 1 ≥ 1
before any violation; counts only grow, so survival to the end = no violation at any step; a path of the
unkilled law with the indicator therefore carries the killed law's mass if it survives and 0 otherwise, whatever
the law does after a violation. Hence D_l F = E_unkilled[1_survive·F] (`nokill` in my code: equal in all 135
cases). The unkilled law is a probability law only when no bin can run out, e.g. p − 1 − ⌊p/2⌋ ≥ 2l; at p = 5 it
ran out in several of my cases (counted as "undefined steps"), always on paths already past the cap. Which form
is used afterwards: C4.44 §3.1 uses the killed draw ("killing at the cap"), as Lean does; O §5 ("take the draws
without killing unless the indicator is inserted"), O §6 ("drop just the last pair's survival requirement"),
O §7, C4.44 §3.2 ("continuing even if the cap is crossed") and §3.3 ("dropping last-pair killing only in the
positive term") use the unkilled law. So the passage is a short step, but a step: target B must list it.

## (e) Tests (computed)

`leftAt x v h` = nonzero letters not among the first 2·min(h, i) letters: C4.44's S_h, S_0 omitting zero.
`memberships` against C4.46's `respects` (lower part d = 0, upper part d = r): on every path of three cases,
nine random tuple families of lengths 1–3 with deadlines 0..i+1 (both sides of the split, inside the redrawn
block, beyond i), the two statistics agree exactly. `fixed_gap`: gap(test U) = delta(U) exactly for U = ∅, one
and two letters, in three cases; `timed_gap`: equal in floating point to 0 difference for t = 0.7 and −1.3.
With 0 ∈ U the literal test is 0 and the gap is 0 while delta(U) ≠ 0 (computed: 113/768, 35/192), so the
hypothesis 0 ∉ U is needed; no recorded use needs 0 ∈ U (S never contains 0, so 1[U ⊆ S] = 0 there too). At
U = ∅, gap = ν_i(1) − drawn mass (computed: 75/256 − 7/48 = 113/768): `fixed400`/`fixedA` at U = ∅ is the
statement "ν_i(1) is the killed-draw mass up to ε_i" used by O §7 and C4.44 §3.1, in the killed form (see (d)).

## (f) Rates (read and recomputed by hand; untested by computation)

`absorb`: |z|^(400N) ≤ 100^(400Ni)·p^(−i) and 100^(2000N) ≤ p³ give |z|^(2000N) ≤ p^(3i−5i), so
|z|^(1000N) ≤ p^(−i): checked. `budget` the same with L·B. Hence:
- `fixed400`/`timed400`: |gap| ≤ p^(−i/1000) = ε_i of O §3.3, for R² ≤ p^15 (R1's R ≤ p^(15/2)), m = ⌊i/100⌋,
  1 ≤ l ≤ 801 = h, i ≥ 160900, under 100^2000 ≤ p³ (p ≥ 10^1333.4). The cutoff i ≥ 160900 loses nothing: at
  such p, O's d = ⌈p^(2/5)⌉ > 10^533. The written inequality, under an extra size condition met for large p.
  `timed400` with L = 1 needs (100^i·e^(2|t|))^2000 ≤ p^(3i), met for |t| = O(p^(1/4)), i ≥ p^(2/5), p large; the
  sum over polynomially many tests (L > 1) is pull request 230's.
- `fixedA`/`timedA`: |gap| ≤ p^(−i/(1000(A+1))), R ≤ p^A, m = ⌊i/(100(A+1))⌋, 1 ≤ l, 2l + 7 ≤ m, under
  100^(2000(A+1)) ≤ p³, i.e. log p ≥ (2000·log 100/3)(A+1) ≈ 3070.1·(A+1). At A = 9 (R2): l ≤ 1130 needs m ≥ 2267,
  i.e. i ≥ 2,267,000 (2·1130 + 7 = 2267, ⌊i/1000⌋ ≥ 2267): checked. C4.46's `weighted4000` (R ≤ p^9,
  ⌊i/1000⌋, l ≤ 1130, i ≥ 2267000, exponent 4000) is implied by `weightedA` at A = 9 (exponent 400·10;
  l ≤ 1130 and i ≥ 2267000 give 2l + 7 ≤ ⌊i/1000⌋), so nothing is lost by the absence of a `rate4000` row. R4 (C4.44, growing A): log p ≥ 4621(A+1)
  implies the size condition (4621 > 3070.2); 2l + 7 ≤ m with l ≤ h = n+1 is C4.44's "d₀ ≫ (A+1)(h+1)",
  a hypothesis the application must discharge (true for large p), not proved here.
- All four are vacuous at every size I can reach (p ≥ 10^1334, and i ≥ 160900 or 2l+7 ≤ m): untested.

## (g) Issue 227's kill rules

Residual lift eliminated (measure equality over all lifts × offsets); offsets independent (see the remark in
(h) on what a single offset does); equal multiplicity for every next letter of the indicated bin, with carries and
composite R (asserted at every step); the ratio 1/(m_s − q_s) for a new allowed letter, zero for a repeat, a
zero letter or the cap; no normalisation by survival; the composed formula on cases with killed branches (stops
up to 289) and roots of partial survival (up to 7). All met.

## (h) My programs (own code, exact rationals)

Identity, as measures on entire paths (left side: every root at depth i × every offset pair; drawn side: my
construction from depth-j roots with R^l·c, and the literal Lean transcription), `ident5.out`, `ident7.out`:
p = 5, R ∈ {1, 2, 3, 4, 6}, a₀ ∈ {2, 3}, (r, m, k) ∈ {(1,2,0), (1,2,1), (1,2,2), (2,1,0), (1,3,1), (2,2,1),
(0,3,1)}, plus R = 4 with a₀ ∈ {0, 7}; p = 7, R ∈ {2, 3, 4, 5, 6}, a₀ ∈ {2, 5}, (r,m,k) ∈ {(1,2,0), (1,2,1),
(2,1,0), (1,2,2)}; (p, R) = (5, 7), (5, 9), (4, 3), (6, 5), (9, 2), (9, 4). So R composite (4, 6, 9) and prime
(2, 3, 5, 7), a₀ = 2 and other units, k = 0, 0 < k < m, l = 0, l = m, r = 0. 135 cases, 0 paths differ, 0
differences with the literal Lean form, 0 between killed and unkilled-with-indicator. Vacuous (all masses 0):
59 cases: the 42 with p = 5 and R ≤ 3, the 2 with p | a₀, 4 with p = 7, R = 2, a₀ = 2, and 11 of the 12 with
composite p; I count them as checks of nothing. Non-vacuous prime R: 2 (p = 7, a₀ = 5), 3, 5 (p = 7), 7
(p = 5); composite p is tested non-vacuously in one case only, (p, R, a₀, i, j) = (9, 2, 2, 3, 1).

The notes' table (`table.out`), from my code: (5,3,2,1) 0 | 0 | 1 | 0; (5,4,4,3) 75/256 | 5/16 | 11 | 0;
(5,4,4,2) 75/256 | 7/48 | 84 | 2; (5,6,4,2) 13/48 | 79/160 | 102 | 3; (7,4,4,2) 5243/6480 | 1127/1200 | 289 | 7;
(7,6,3,3) 49/40 | 49/40 | 0 | 0 (observed, drawn, cap stops counted per refused letter, roots with
0 < survival < 1): all six rows as printed. The first row is vacuous (no path has positive mass).

Mutants (`mut.out`, `mut2.out`; number of paths that differ, five cases): renormalised by survival 112, 497,
1446 (fails); cap one higher 511, 570, 48 and one lower 112, 497, 684 (fail); used letter not deleted 140, 330,
1617 (fails); availability p in the bin of zero 504 at (7,4) (fails; 0 where no draw reached bin 0); bin from the
wrong word 112, 817, 2454 (fails); lower root with c instead of R^l·c 148, 879, 2066 (fails); cube multiplier on
the history without the new square 96, 148, 378 (fails). Two mutants of the assignment CANNOT fail, and do not:
(1) the cube exposed before the square gives the same measure, because the weight and sampling without
replacement are exchangeable (same bin: 1/(n(n−1)) either way; the cap kills iff the final count exceeds it);
"square first" is a convention, not a condition. (2) One offset for both words (a₂ = a₃) gives the same left
side whenever 3a₀ ≢ 2 mod p, the record's a₀ = 2 included: the root lifts move the upper words along
(2y, 3y²)·T and with the diagonal this fills T² because y(2 − 3y) is a unit (exact when 2j ≥ i, observed also
at j = 1, i = 3). At 3a₀ ≡ 2 (a₀ = 4 for p = 5, a₀ = 3 for p = 7) it fails on every path (351, 692, 722, 1732).
So the independence of the two offsets is what Lean assumes and what O states, but at a₀ = 2 the identity would
hold without it; this is not a defect.

## (i) The contributed `check.py` (read, not run)

Per shorter root it enumerates the two complete residue classes of the depth-i words (the coset of b^j·R^l)
with the falling-factorial weight and compares, path by path, with its own letter-by-letter killed draw from
the depth-j representatives (inverse taken directly mod p^j, equivalent to R^l·c); it asserts that every lift's
words lie in that coset and keep the first j pairs, so the lift elimination is tested through the coset, not by
enumerating lifts × offsets as a measure. The "observed" column is the unrefreshed weighted mass. It tests
nothing of `gap`, the tests or the rates. Vacuous part: row (5,3,2,1) compares two empty dictionaries; the final
assertions only require one non-trivial row and l = 0 equal.

## (j) Level and wording

May be stated, given a clean compile: "The exact identity behind C4.36 (2) is proved in Lean
(`Lumen.Law.identify_draw`): for coprime p, R, any a₀, any split i = r + m, 0 ≤ k ≤ m, j = r + k ≥ 1 and any
complex payoff of the whole path, the weighted expectation with both upper words refreshed in their classes mod
R^l equals the depth-j weighted expectation (inverse R^l·c) of the unnormalised draw killed at the cap. With the
C4.46 bounds, |ν_i f − drawn| ≤ ε_i is proved in Lean for f = 1[U ⊆ S_i] (0 ∉ U) and for the exponential tests
with deadlines, with ε_i = p^(−i/1000) for R² ≤ p^15, m = ⌊i/100⌋, 1 ≤ l ≤ 801, i ≥ 160900, and
ε_i = p^(−i/(1000(A+1))) for R ≤ p^A, m = ⌊i/(100(A+1))⌋, 2l + 7 ≤ m, each under 100^(2000N) ≤ p³ (and, for
the exponential, (L·100^i·e^(2|t|))^(2000N) ≤ p^(3i)); these hold on R1's and R2's ranges and under R4's
log p ≥ 4621(A+1) once p is large." Still written: the passage from the killed draw to O's unkilled law with the
survival indicator (two lines, (d)); that the record's depths meet 2l + 7 ≤ m and the size conditions (true for
large p); the sum over the family (pull request 230).

Must not be stated: that "equation (2) of C4.36 is proved in Lean" in the unkilled form O §5–§7 use; nor that
the drift (4), the comparison of the draws at (i, h) and (i−1, n), the potential (6), the summation over tests,
the mass bound of §7, the chain C4.36–C4.44, or conjecture 4 are formalised; nor that any rate was tested by
computation.

Target B after this: (1) the killed/unkilled passage, (2) the summation over the recorded family at the
recorded parameters (pull request 230), (3) the comparison of adjacent draws and the drift, (4) the potential
and mass.

## Rules

One M4 process at a time, busy count read before each start (0 every time). The first run failed to import my
own module because `-I` drops the script's folder; its traceback, which printed the M4 home path, was
overwritten by the next run before anything was copied here; later runs used `-B -E -s`. Nothing of mine is
left running on the M4 or on ivory; nothing was written under `/tmp` or `/dev/shm`.
Written by 2026-12-29 00:06 UTC (date -u).
