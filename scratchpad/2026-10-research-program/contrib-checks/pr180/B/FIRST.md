# PR 180, referee B: before reading the proof (written 2026-12-26 after 14:03 UTC)

## The statement in my words

For all integers b >= 2, s in {1..7}, B = b^s, all X subset [B, bB) of size m >= 1, all Y subset [0, B) of size
n >= 2 such that for every y in Y the map x -> floor((xB+y)^3/(bB^2)) mod B is constant on X:

  (K)  mn <= K b^(1/3) B, K = 2^(2^96035).
  (A-bounds) for every b with u = b^(1/48000) >= 2^40 and tau(b) <= u: s = 1 gives mn < b^(4/3 - 1/48000);
       2 <= s <= 7 gives mn <= 1000 b^(1/3) B.
  (b0) every b >= b0 = 2^(2^96032) satisfies (A).

(K) reduces to: (A-bounds) at b >= b0 plus (b0) plus the trivial count below b0
(m <= (b-1)B, n <= B, so mn/(b^(1/3)B) <= b^(2/3) B <= b^(2/3+7) < b^8 < b0^8 = 2^(8*2^96032) = 2^(2^96035) = K).
I checked this arithmetic and the divisor bound of "Removing (A)" by hand before reading further:
for p < 2^96000, a = 96000 j + r: a+1 <= 96000(j+1) <= 2^17 * 2^j <= 2^17 p^(a/96000) (j = 0: 96000 <= 131072;
j = 1: 192000 <= 262144; then 2^j doubles faster). For p >= 2^96000, a+1 <= 2^a <= p^(a/96000). So
tau(b) <= 2^(17 pi(2^96000)) b^(1/96000) <= 2^(17*2^96000) b^(1/96000) <= b^(1/48000) once
b >= 2^(96000*17*2^96000); 96000*17 = 1,632,000 < 2^21, so b >= 2^(2^96021) suffices, b0 = 2^(2^96032) is above.
u >= 2^40 iff b >= 2^1,920,000, far below b0. (b0) holds. Note: (K) needs (A-bounds) ONLY at b >= b0; the claim
"for every b with (A)" is a stronger, separate claim (smallest such b is 2^1,920,000; there 2^omega <= tau <= u
gives omega(b) <= 40).

## Smallest parameters

At s = 1: B = b, X subset [b, b^2), Y subset [0, b), window floor((xb+y)^3 / b^3) mod b = floor((x + y/b)^3) mod b.
At every computable b, (A) fails (u < 2^40), so the theorem says only the trivial (K) there. Nothing computable
can refute (K) or (A-bounds). Data can refute only lemmas with finite forms.

## What would refute it

- A step that uses b large in a way (A) does not give: e.g. u^k <= b^(p/q) with 48000 p/q < k, or "b^(1/4) >= 3"
  type facts that need b larger than 2^1,920,000 (they would then hold at b >= b0 only: the (K) claim survives,
  the "every b with (A)" claim does not).
- A finite lemma (union estimate, interpolation estimate, two-column bound) false at small parameters.
- A hidden constant (O, <<, sufficiently large) or a dependence on omega(b) not bounded by (A).

## Small exact tests planned

1. The union estimate of section 1 (number of exceptions in a union of p intervals): adversarial unions of
   intervals at small sizes, with mutants (drop 2p, drop 2J, drop the crossing term) that must fail.
2. The two general estimates of section 1, at small parameters exactly.
3. Interpolation (14) at l = 1 and l = 3: random and adversarial integer/rational polynomial families.
4. The two-column bound (2) as an inequality between exact counts at small b (u replaced by its role).

## Where I expect a proof of this shape to be weakest

- The new union estimate: a cover by 12 intervals at every scale with "flat points covered globally" - the
  global part may be counted once per step and added over 48,000 steps, or the crossing term may need
  2(J-1) per interval pair, not per cut.
- The ledger of powers of u against fixed powers of b; a 48000-step iteration losing a factor (1 + 1/u) or
  an additive term per step.
- Uniformity in omega(b) (3^omega <= u^2 used where 3^omega times something else is needed).
