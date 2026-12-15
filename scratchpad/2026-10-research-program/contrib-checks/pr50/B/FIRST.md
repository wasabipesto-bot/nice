# PR 50 referee B: first notes (written after the statement and §1 setting, before the proof body)

**Statement.** For every integer j ≥ 29, with b = 4·3^j + 1 and m = b − 1 = 4·3^j: there are no digits a ≠ c,
a ≠ 0, 0 ≤ a, c ≤ m, and lengths u, v ≥ 1 such that n = [a]^u[c]^v (u copies of a then v copies of c, base b) is
nice, i.e. the base-b digits of n² and n³ together are 0, 1, …, m each exactly once.

**Inputs it may use (all cited from PUSH24):** [C12] reduction (u + v = L = ⌈b/5⌉, u ≤ K(a), v ≤ J(c)); XII5
Lemma 1 (square digit forms, step s = x² mod m, period m/g) and Lemma 2 (windows of 2T − 1 distinct square and cube
labels for an end E ≥ 7); XII2 Lemma N(i) (cube digits D(k) = ⌊b{F(k)/m}⌋), Lemma 5 (2-adic digit sum; needs 4 | m,
a and c even). None of these needs m to have a large prime factor (Lemma 1, 2, N are exact digit formulas valid for
every b ≥ 3; Lemma 5 for 4 | m). Theorem C / Corollaries of XII5 need m ≥ B₁(α) only, but give a list depending on
divisors of m/d below R — for m = 4·3^j the divisors 3^i below R are few (≈ log₃ R), so Theorem C would be usable.

**What refutes it:** one nice two-run word in one such base; or a step that holds only for m with a large prime.

**Small exact cases:** b = 13, 37, 109, 325, 973, 2917 (j = 1..6): direct search for nice two-run words is
feasible for j ≤ 3 or 4 in Python; [C12] already covers b ≤ 100,000 (j ≤ 9). Lemmas: square digits AP of step
x² mod m (Lemma 1); cube digit formula; end lengths J, K computed exactly per digit for j up to ~7; whether long
ends (≥ 0.1m) exist at all for small j and which digits have them; 2-adic digit-sum constraint: v₂(m) = 2 is even,
so Lemma 5 says a, c cannot both be even (e = 2 is not odd) — that is presumably the "even-digit exclusion" if
both are even; one even digit is the harder case.

**Where I expect weakness:** (1) j ≥ 29 threshold: the needed inequality presumably compares a window length
≈ 0.1m/(something) with m/g or a cube-digit spacing; check margin. (2) gcd(x², m) can be as large as 4·3^(2⌊j/2⌋)?
No: g = gcd(x², m) ≤ m; for x divisible by 3^i, g = gcd(x²,4·3^j) can be big — but then E ≤ m/g + 4 forces short ends.
The proof must handle digits with g up to ~10 (long end > 0.1m means m/g + 4 > 0.1m, so g ≤ 9 roughly: g ∈ {1,2,4,3,6,12,9,18,36}∩{g ≤ 10}). (3) The modulus 4·3^j: CRT
mixing of the 4-part and 3-adic part; the claimed "bounded cost" of removing the 2-part. (4) The local test mod 6561
= 3^8 as a finite certificate: recompute.
