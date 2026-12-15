# PR 12, referee C: before reading the proof

Written after reading only the theorem statement and the definitions (PROOF.md lines 1-14).

## Statement in my words

For every integer b with m = b - 1 >= 10^8,000,000, put L = ceil(b/5). For every digit a in [1, m], every digit
c in [0, m] and all integers u, v >= 1 with u + v = L, let n = a·(b^u - 1)/m·b^v + c·(b^v - 1)/m (u copies of a,
then v copies of c). Let D be the number of distinct base-b digits appearing in n^2 or n^3 (ordinary
representations, no leading zeros). Then D <= (1 - 10^-700,000)·b.

Corollary claimed: no nice number in such a base has a root whose base-b representation has at most two runs.
Derivation needed: (i) nice means n^2, n^3 together have exactly b digits, each used once, so D = b; (ii) if n has
l digits, len(n^2) in {2l-1, 2l}, len(n^3) in {3l-2, 3l-1, 3l}, sum in [5l-3, 5l]; sum = b gives
l in [b/5, (b+3)/5], an interval of length 3/5, so l = ceil(b/5) = L; (iii) a one-run word is a = c (any split
u, v >= 1 since L >= 2); a two-run word is a != c; leading digit a >= 1; c = 0 allowed. All covered.

## What would refute it

A base b >= 10^8e6 + 1 and a two-run word of length L whose square and cube jointly miss fewer than 10^-700000·b
digit values. Not testable directly; only the proof can be checked, and small analogues of each lemma.

## Small exact tests I expect to run

- The length lemma (ii) and the ceil identity for many b.
- Model/expansion: (mn)^p = (a b^L + (c-a) b^v - c)^p expanded; the junction/interval decomposition and the
  "positions omitted" count, compared with exact digits of n^p for small b, a, c, u, v, including c = 0, a = c,
  a = m, c = m, u = 1, v = 1.
- Any "excess" combinatorics: padding count, excess <= delta b + const.
- Any uniform Fourier/linear estimate with small instances (a sum over residues mod m of a linear/quadratic
  phase), with m having many small prime factors (m = 2·3·5·7·11·13 ..., highly composite m).

## Where I expect a proof of this shape to be weakest

- Uniformity of constants in m and in its factorisation (gcd of the run lengths/digits with m; divisor-sum
  factors like d(m) or log m hidden in "O(1)").
- The final exponent ledger: a chain of losses T^k, delta^-1, log m, with the threshold chosen just above the
  binding inequality; a slip of a factor in one exponent could move the threshold.
- Counting blocks/intervals: number of junctions is O(1) per power (p+1 choose 2 terms?) but the number of
  positions charged may scale with junction count.
- Degenerate words where some Z_e vanish (a = c gives c - a = 0; c = 0 kills the constant term), where the
  "intervals" become longer and the model differs.
