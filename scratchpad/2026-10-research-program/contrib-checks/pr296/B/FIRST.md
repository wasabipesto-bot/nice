# PR 296, referee B: FIRST (written from the recorded text alone, before the contributed proof)

Source: C4.37, `contrib/lumen/paired-heads/TRANSFER.md` §§1 to 4 (read whole) and the entry C4.37 of `EXPERIMENTS.md`.
Of the contribution only the statement as quoted in the assignment has been read.

## 1. What the record's stability clause states

Setting (§1): integer b; I = [1/2, 3/4); t = (j + ξ)/N in I, j integer, 0 ≤ ξ < 1, real N > 0 (uniform over the grid
points in I). Digits: "the first i fractional digits" of x, floors at terminating expansions, i.e. the digit k
(k = 0, ..., i−1) is ⌊b^(k+1)x⌋ − b⌊b^k x⌋. A_i = Pr(first i digits of t² and of t³ are jointly distinct (2i letters,
pairwise distinct) and all in Z), Z ⊆ {0, ..., b−1}, z_* = |Z|, p_i = (z_*)_(2i)/b^(2i) (falling factorial).

(1): fix 0 < c < 1/4, γ > 0, 100γ < min(c, 1 − 4c); there is a fixed T (example T = ⌈100/γ⌉) such that for b
sufficiently large (depending on c, γ), z_* ≥ 3b/4, T ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d):
|A_d/p_d − A_T/p_T| = o(1) as b → ∞, uniformly in all other parameters (ξ, N, Z, d); constants depend on c, γ only.

The clause: (1) "is also valid on replacing A_d on the left by" A_d^st = Pr(A_d-event AND both d-digit strings
(of t² and of t³) are unchanged for ALL t′ in the CLOSED window [t, t + b^(−s)]), for any s ≥ 2d (s need not be an
integer as written; nothing says so). Same quantifiers as (1). §4 last paragraph gives the proof: at i = d, failure of
stability forces z(t) (R_* = b^(d−m), m = ⌊cd⌋) within 4R_*b^(−s) ≤ ρ = b^(−m−γd/2) of a b^(−m) grid line in some
coordinate; §2.4 gives probability O(b^(−γd/2)) ("including exact boundary hits", "including when b^d exceeds the
number of grid points"); "still o(1) after division by p_d", using "Throughout the range p_i ≥ 4^(−i)".

So the clause decomposes as |A_d^st/p_d − A_T/p_T| ≤ |A_d/p_d − A_T/p_T| + (A_d − A_d^st)/p_d, and the piece this PR
is offered for is the second term: (A_d − A_d^st)/p_d ≤ Pr(unstable)/p_d = O(4^d b^(−γd/2)) = O((4/b^(γ/2))^d), which is
o(1) as b → ∞ uniformly in d ≥ T (for b^(γ/2) > 4 the bound is decreasing in d), uniformly in ξ, N, Z, constant
depending on nothing (given §2.4's constant). A Lean statement that is this piece must contain: an arbitrary event
(or at least the record's A_d, a predicate in t alone once Z is fixed); the same sample and denominator; both powers;
all d letters with the floor convention; the closed window with its right endpoint; real s ≥ 2d; the normaliser
(n)_(2d)/b^(2d) with 3b ≤ 4n; a bound that tends to 0 as b → ∞ with constants depending on c, γ at most. It does NOT
contain (1) itself; a statement of "A_d^st satisfies (1)" needs (1), which is written, not in Lean.

## 2. My own derivation of the containment

(i) For x, y in [0, 1): letters k < d of x and y all agree iff ⌊b^d x⌋ = ⌊b^d y⌋ (the letters k < d are the base-b
digits of ⌊b^d x⌋ written with d places, since ⌊b^(k+1)x⌋ = ⌊⌊b^d x⌋/b^(d−k−1)⌋). For x ≤ y: they differ iff some integer
a has b^d x < a ≤ b^d y (strict on the left: ⌊b^d x⌋ < a; weak on the right: a ≤ ⌊b^d y⌋ iff a ≤ b^d y). A carry across
a prefix (x = 0.0(b−1)(b−1)..., y past the next grid point) changes all letters at once and is the same event.
Outside [0,1) the letters k < d only see ⌊b^d x⌋ mod b^d: a multiple of b^d between gives agreement despite a crossing.

(ii) Window: u ↦ u^q increasing on u ≥ 0, so {u^q : u ∈ [t, t+h]} = [t^q, (t+h)^q], h = b^(−s). Some u in the closed
window changes the q-string iff ⌊b^d (t+h)^q⌋ ≠ ⌊b^d t^q⌋ iff an integer multiple of b^(−d) lies in (t^q, (t+h)^q].
(Needs (t+h)^q < 1: t < 3/4 and h ≤ 1/4 (b ≥ 2, s ≥ 2) give t + h < 1.) The right endpoint counts: (t+h)^q = a/b^d
exactly is a failure that an open window would miss.

(iii) Then 0 < a/b^d − t^q ≤ (t+h)^q − t^q ≤ C_q·h, with C_2 = 2, C_3 = 3 on 0 ≤ t ≤ u ≤ 1 (on I and h ≤ 1/4 even
3/2 and 27/16); 4 has room. Multiply by R = b^(d−m): Rt^q lies within 4Rh = 4b^(d−m−s) (strictly positive distance,
below) of a/b^m ∈ b^(−m)ℤ. The fractional part {Rt^q} = Rt^q − ⌊Rt^q⌋ is within the same distance of (a − b^m⌊Rt^q⌋)/b^m,
an element of b^(−m)ℤ that may be 1 (wrap-around: a closeTo test must allow a = B, or measure on the circle).

(iv) Width: 4b^(d−m−s) ≤ b^(−m−γd/2) iff b^(s−d−γd/2) ≥ 4, true for s ≥ (1 + γ/2)d + log_b 4; s ≥ 2d gives it when
b^((1−γ/2)d) ≥ 4, e.g. γ ≤ 1 and d ≥ 4 (any b ≥ 2), or b ≥ 4 and d(1−γ/2) ≥ 1. So s ≥ 2d is much more than needed.

(v) Event: for any A, chance(A) − chance(A ∧ stable) = chance(A ∧ unstable) ∈ [0, chance(unstable)], equality for
A = failures. Same denominator #sample (the record's sample is nonempty: N(1/4) ≥ 1 points need N ≥ 4; at the
record's N it is huge).

(vi) Normaliser: (n)_(2d) = Π_{j<2d}(n − j) and n − j ≥ n − 2d + 1 ≥ 3b/4 − b/5 + 1 > b/2 for 10d ≤ b (natural
division d ≤ ⌊b/10⌋ gives 10d ≤ b), so p_d ≥ (1/2)^(2d) = 4^(−d). Then (A − A^st)/p_d ≤ 9π²(4/b^(γ/2))^d if
Pr(strip) ≤ 9π² b^(−γd/2) (294's `fine` at i = d).

## 3. Size

Admissible γ: γ > 0 and 100γ < min(c, 1 − 4c) for some c; max_c min(c, 1−4c) = 1/5 at c = 1/5, so exactly
0 < γ < 1/500; d ≥ ⌈100/γ⌉ ≥ 50,001, b ≥ 10d ≥ 500,010. 9π²(4/b^(γ/2))^d < 1 needs b^(γ/2) > 4, i.e. b > 16^(1/γ) > 2^2000
≈ 1.15·10^602. Expected least b (sup over γ → 1/500, d = ⌊b/10⌋): ⌊b/10⌋·ln(b^(1/1000)/4) > ln(9π²), i.e.
b ≈ 2^2000 + 10^4·ln(9π²) ≈ 2^2000 + 44,867: to be computed exactly. At γ = 1/501: b > 16^501 = 2^2004 ≈ 10^603.3.
Threshold ⌈(4 + 36π²)^(1002)⌉ at η = 1, γ = 1/501: ≈ 10^2560.6, far above.

## 4. Hypotheses without which each step fails; degenerate cases

- t ≥ 0 (monotonicity), t + h < 1 (letters = digits; else a crossing of 1 can be invisible mod b^d), h ≤ 1/4.
- Containment needs only s ≥ (1+γ/2)d + log_b 4; it FAILS for s = d (width 4b^(−m) ≫ ρ) and should fail for small
  shortening only in toy sizes where the width inequality is tight.
- Closed strips (≤) needed: a crossing at distance exactly 4Rh can occur only with the constant tight; with the
  constant 4 (room) an exact-distance hit at width W = 4Rh is impossible, but closed vs open matters if the toy
  width is set to the true maximal distance.
- s = 2d exactly: fine. Right-endpoint hit: counted, covered (distance ≤ C_q h). Wrap-around: needs a = B.
- b^d > #sample: containment is pointwise, unaffected; only the probability bound (294) is concerned.
- Negative ξ, non-integer N: pointwise containment unaffected; sample definition must accept them.
- 3b ≤ 4n with n < 2d impossible in range; natural subtraction n − j harmless because n ≥ 2d.

## 5. Where a formal statement may fall short (to check)

Letters for u^q ≥ 1 (not reached in range); open vs closed window; strict/weak crossing; one power only; the
normaliser's n not tied to A (harmless: more general); "o(1)" replaced by an explicit threshold: uniform in d, N, ξ,
Z, depends on γ, η only? The bound is below 1 only beyond 2^2000: the statement has no content at any reachable size.
The clause itself (A_d^st in (1)) is NOT in Lean while (1) is not.

## 6. Plan of exact tests (toy sizes)

Exact rationals: crossing criterion vs letter-by-letter definition at many u in the window (incl. endpoints and the
crossing points themselves); containment with W = C·R·h for toy (b, d, m, s); exhaustive small samples with shifts
ξ (incl. negative), non-integer N; event inequality for several A; (n)_k ≥ (b/2)^k grid to the boundary; mutants.
Untested by the toy replacement: the width inequality 4Rb^(−s) ≤ ρ at γd ≥ 100 (checked separately as an exponent
inequality) and the probability bound of 294 (not refereed here).
