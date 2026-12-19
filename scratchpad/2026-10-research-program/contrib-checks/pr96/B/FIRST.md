# PR 96 (nonunit-box), referee B: before reading the proof

**Statement in my words.** For every m = b − 1 with m ≥ 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), and every digit
1 ≤ x < m with g = gcd(m, x²) > 1, put X = x³, d = gcd(m, X), Z = m/d, R an inverse of x²/g modulo m/g.
If J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉ then (i) OR (ii):
(i) there exist integers Q, A, τ with Q·X = g·m·A + τ, gcd(Q, A) = 1, 1 ≤ Q ≤ 64, 1 ≤ |τ|/g ≤ 300;
(ii) there exist coprime l, n, 1 ≤ l ≤ 7, 1 ≤ |n| ≤ 8, with r := Z/gcd(Z, l + nR) ≤ 340, and moreover (l, |n|)
in a per-(g, d) list with a per-pair cap on r (printed by cap.py).
(g, d) ranges over seven rows (3,3),(4,4),(4,8),(7,7),(8,8),(9,9),(9,27) (from XII15 Lemmas B, G under the
congruence hypotheses).

**What would refute it.** A non-unit digit at some m ≥ 16·10⁶ (5 ∤ m, m ≢ 2 mod 4) with a long end that has no
small cube relation (min over Q ≤ 64 of ‖Q·X/(gm)‖·gm > 300g, or only with gcd(Q,A) > 1) AND no small direction
with r ≤ cap. Also: a (g, d) outside the seven rows with a long end (statement of row list).
Note (ii) is a property of x² mod Z-ish only (R mod Z) and is quite weak: for a given (l, n) and r ≤ 340 it
picks the x with l·x²/g + n ≡ 0 modulo Z/r. Branch (i) contains the eleven classes of C12.63 (Q ≤ 3, |τ|/g ≤ 6).

**Small exact cases.** Below 16·10⁶ the complete data (exact run ends ≥ ⌈L/2⌉ for 10⁶ < b ≤ 1.6·10⁷; elines
for b ≤ 10⁶) give controls: every non-unit long end should be in branch (i) (it is in the eleven classes per
XII15 t4b), any outside both would be informative though not a counterexample below M. Above M: construct x
with branch (ii) true and (i) false (solve l·x²/g ≡ −n modulo Z/r with gcd(x², m) = g) and compute J, K exactly.
Lemma tests: (3) Z | r(l,n)·r(i,j)·(lj − in) — exact check on random Z, R.

**Where I expect weakness.** (a) The "simultaneous" Fourier bound: summing costs of all directions sharing a
modulus where gcd(Z, i + jR) can be large for many (i, j) at once (Z with many small prime powers); the claim
"each prime power paid once" needs that the gcd structure factorises over primes exactly. (b) Normalisation
as Z varies (Z ≥ M/d used as a lower bound where an upper or exact value is needed). (c) The margin .002 over
seven rows. (d) The case distinction branch (ii) (direction exceptional line) — whether the exceptional line
is handled with the same parameters for all rows.
