# PR 68 referee B: FIRST (written before reading the proof, 2026-12-18 ~05:40 UTC)

## Statement (local theorem), in my words
For every i with m = 7·2^i ≥ 2·10^17 (i.e. i ≥ 55), b = m + 1, and every nice two-run number
n = [a]^u[c]^v in base b (a ≠ c, u, v ≥ 1, u + v = L = ⌈b/5⌉ by [C12]): neither u ≥ m/10 with
gcd(a², m) = 7, nor v ≥ m/10 with gcd(c², m) = 7.
(gcd(x², 7·2^i) = 7 ⟺ 7 | x and x odd.) It is a statement about pairs: it does not bound J(x), K(x) of a
single seven-digit below m/10.

## What would refute it
A nice two-run number at such m with a seven-digit run ≥ m/10 (out of reach). Refutation of a step: a
cross-run comparison that is not a real constraint (positions not both inside the actual digit windows of
n² and n³); a partner digit class not covered (partner = 0, m, unit, g = 4 non-class, g = 28, 16, …);
the case where the partner run is short (u ≤ 2, partner = m); a claimed collision position that is not one
when tested by exact digits.

## Small exact tests
- Classification of g = 7 digits at m = 7·2^i: x³ mod 7m; which have x³ ≡ ±49 (mod 7m) (class (7;1;49)).
- Exact low/high square and cube digits of a sparse word n = [a]^u[c]^v at m = 7·2^i, i = 55..60, at the
  positions the proof names (modular arithmetic mod b^k is enough for low digits; high digits via
  F(k) formula / exact rationals).
- Cross-run identity: low square digits of n² come from c²/m²-type expansions only up to the window; check
  that the address arithmetic (R, N, g) matches exact digits.

## Where a proof of this shape is weakest
- Windows: which digits of n² and n³ really equal the single-digit expansions (carries from the other run
  near the junction; XII15 Lemma B windows).
- "the partner square has the same gcd": derived from E − 4 ≤ m/g only when the partner run is long
  (≥ .085m needs the single-end bound < .115m for the seven, proved here, not cited).
- Uniformity in i (i from 55 to ∞) of the triangular average / projection error terms.
- The two-sevens case: a + c ≡ 0 (mod m)? "digits must sum to m"; the middle cube segment (cube digits
  in the middle of n³ that depend on both digits) — is it a genuine digit window of n³?

## Synthesis (part ii) — my own cell list, made from XII16 §6 and L′ before reading §6 of the contribution
Above 2·10^17, after [V] (5 ∤ m, m ≢ 2 mod 4) and [S](b) (units):
1. G·P, G ∈ {3,4,8,9}: [C3], [C4], [C8], [C9] (whole-base statements).
2. m₆ > 10,560: Corollary 12 with L′.
3. m₆ = 1 (m = 2^e·3^f, e = 0 or e ≥ 2): all classes of the table possible → needs a whole-m statement: PR 60.
4. m₆ = H, 7 ≤ H ≤ 10,560, gcd(H, 30) = 1, m = 2^e·3^f·H:
   - (4;2;16) [α′: 2^e·3^f·H, e ≥ 4, 3^f·H ≤ 2,177] → PR 64 (single-digit, any m ≥ 10^16).
   - g = 9 classes [(9;1;27),(9;3;27): 3^f·W f≥3 W≤2,688; (9;1;54),(9;2;54): W ≤ 10,560; (9;2;27): γ′ H ≤ 2,688]
     → PR 66 (single-digit, 7 ≤ H ≤ 31,886, m ≥ 10^16).
   - (7;1;49) at m = 7·2^e (H = 7, f = 0 only) → PR 68 local theorem (PAIR statement: so the cell 7·2^e must
     be closed at the level of the nice number, using PR 64 for the other long-run digit class at 7·2^e).
   - every other class: excluded by Theorem L table (3;1;9) only 3P/3·2^e, (4;1;8) only 4P/8P/2^e,
     (4;1;16) 4P, (8;1;64) none.
