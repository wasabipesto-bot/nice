import C6K2.Core2
/-! conj6k2: the explicit roots (core Lean only). Each is the block formula `C6K2.rowRoot` (Core2.lean) applied to
the contributed row (k, m, s, f, A, B, Δ, M, C) of PR 6 (`contrib-checks/pr6/rows.txt`, confirmed in
`contrib-checks/pr6/CHECK.md`):
n = f p² b^(L−3) + (b^E − 1)/p + A b^E + Σ_{i=1}^{s−1} ((B + (i−1)Δ) mod M) b^(E − i m) + C,
b = 2^k, p = b − 1, L = ⌊(b+3)/5⌋, E = s m. The kernel evaluates these formulas itself. -/

namespace C6K2

def root21 : Nat := rowRoot 21 86 4820 18 3467995752563 884997022921 486947976445 4398042316801 50955817537
def root22 : Nat := rowRoot 22 168 4904 9410 591019352364 1905578108520 5850905884395 5864059218603 4444741919241
def root23 : Nat := rowRoot 23 235 6835 588 62659206565529 37468663874215 54679758997952 70368727400449 39067297021047
def root25 : Nat := rowRoot 25 310 20950 32 395437125706551 1038077503117858 875341588590803 1125899839733761 300155747196908
def root26 : Nat := rowRoot 26 138 95145 49667 35860159681736 241817504427739 1501057828696815 1501199831050923 11784940825355

end C6K2
