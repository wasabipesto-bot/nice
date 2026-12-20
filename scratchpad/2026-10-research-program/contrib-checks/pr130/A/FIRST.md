# PR 130, referee A: statement before the proof (written 2026-12-20, before reading PROOF.md)

**Statement (`small_square`).** For every natural m ≥ 16,000,000, every natural x with 1 ≤ x < m and
gcd(x, m) = 1, and every integer d with 1 ≤ |d| ≤ 10 such that m | x² − d, if t₀(m, x) ≥ 20, where
t₀ = min(x³ mod m, m − x³ mod m), then x is not a long-end digit in base b = m + 1 (`F12S.Long (m+1) x`
false: neither the high end nor the low end of the run of x has length ≥ ⌈m/10⌉ in the package's sense).
`c12_65a`: the same with |d| ≤ 5 and t₀ ≥ 21 (a weakening), with the type of the field `Remaining6.c12_65a`.

**What would refute it.** One (m, x, d) with m ≥ 1.6·10⁷, x² ≡ d (mod m), 1 ≤ |d| ≤ 10, gcd(x, m) = 1,
t₀ ≥ 20 and a long end. The exact run (`PUSH24/XII6/anvil/`, b ≤ 16,000,000) is just below the range; nothing
above it is exhaustive. In Lean terms: a mismatch between `F12S.Long` and what `Block` extracts from it.

**Small exact cases.** The theorem itself has no small instances (m ≥ 1.6·10⁷). Its lemmas do: the progression
of square labels Y + d·i (mod b) along a square window for x² ≡ d (mod m) at small m; the Fejér weights'
nonnegativity; the arithmetic of the two bounds meeting at 59/10000, which I will redo exactly.

**Where a proof of this shape should be weakest.**
1. The two strict bounds meet at the same number 59/10000: every constant (239/1000, 61, 18², the width
   L ≈ m/40) must be uniform in m, d, x, t₀; a bound valid only asymptotically or only at sample m fails.
2. Uniformity in d: the projected contribution depends on d through the step P·d; |d| = 10 is the extreme.
3. t₀ ≥ 20 must enter the lower bound (cube positions within distance t₀ of the forbidden arc); a slip there
   could make the bound hold only for larger t₀.
4. The Lean statement must be about the package's own `Long`, `t0` (a narrow rebuild could differ).
