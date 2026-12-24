# C4QT: conjecture 4, congruence rectangles beyond separated families

Brief: `W3/BRIEF-C4QT.md`. Files: `W3/c4qt/` (programs and outputs; the outputs were produced on the M4 and copied
here). Cited, frozen: `W3/C4-Q.md` = [Q1], `W3/C4-QE.md` = [QE], `W3/C4-QCE-REFEREE-2.md` = [R2]. Labels: [P] proved
here in full, [C] computed (range and exhaustiveness stated), [J] judgement, [L] read elsewhere. **Nothing here is a
proof or a refutation of conjecture 4.**

## State and next step

- (2026-12-24 20:11 UTC) Started; read the brief, the rules, C4.5/C4.3, [Q1] §§1, 3, [QE], [R2] §§2.6–2.7 and its files.
- (20:24 UTC) Local classification (Theorem C) found and checked exhaustively at every b ≤ 26.
- (20:31 UTC) Part 1 written below (Theorems C, R, T′, Corollary P″).
- (20:39 UTC) §5 filled from `rect.out` (every b ≤ 300); Part 2 written (§6: Lemma W0, Propositions W1–W3, data at
  b ≤ 26, the stop). The first targeted run of `check_class.py T` was too slow (a valuation by repeated division of
  numbers of a million bits); I stopped it (my PIDs 23401, 23403), replaced the valuation by one divisibility test,
  and restarted it.
- (20:42 UTC) All tests recorded (§2, §3, §5.2, §6); outputs copied to `W3/c4qt/`. **Finished.** Part 1 is complete
  as stated (Theorems C, R, T′ and Corollary P″, for every b ≥ 7); Part 2 stops at (T′_W). Next for the director:
  a referee for Theorems C, R, T′ (each step is meant to be checkable alone).

## Running processes

None. Every run ended with its marker file (`*.done` in the M4 folder); the two stopped starts are in the slips.

## 0. Result in short

1. **[P] Theorem C (the congruence, prime by prime).** For a prime p | b, (C) holds at p if and only if either the
   three inequalities (S1)–(S3) of Lemma S hold at p, or — only when e = 1 and p ≡ 1 (mod 3) — a new condition (L)_p
   holds: 3·v_p(x) < v_p(b), v_p(y) = v_p(b)·s + v_p(x), and (b^s·x + y)/y is, after removing the common power of p,
   a nontrivial cube root of unity modulo p^(v_p(b) − 3v_p(x)). The two alternatives exclude each other. At p = 2,
   p = 3 (with the factor 3), p ≡ 2 (mod 3), and at every p when e = 0, the congruence at p is exactly (S1)–(S3) at p.
2. **[P] Theorem R (rectangles, prime by prime).** At each p a congruence rectangle is of exactly one of two kinds:
   (R-S), the separated kind (the minima of the valuations satisfy the three family inequalities), or (R-L), which
   exists only for e = 1, p ≡ 1 (mod 3): all suffixes have the same valuation a·s + ξ₀ (3ξ₀ < a, a = v_p(b)), every
   prefix has valuation ξ₀ or at least a − 2ξ₀, and the unit parts lie in at most 2 classes mod p^(a−3ξ₀) on each
   side, with (number of prefix classes + 1)·(number of suffix classes) ≤ 4.
3. **[P] Theorem T′ ((T′) is TRUE, with an absolute constant, the same exponent).** For every b ≥ 7, every nonempty
   set X of valid prefixes and every set Y ⊆ [0, B) containing a NONZERO suffix such that (C) holds on X × Y:
   |X|·|Y| ≤ 4·3^(2/3)·κ·b^(s + e/3) < 18.72·b^(s + e/3), κ = 27/(7·13·19)^(1/3) < 2.2497; when e = 0 (and whenever
   no pair satisfies some (L)_p) the constant is 4·3^(2/3) < 8.33, as in Proposition T. In particular (T′) holds
   with C = 18.72 for all congruence rectangles with |X|, |Y| ≥ 2 — and, more than asked, already with |X| ≥ 1 and
   one nonzero suffix (only Y = {0} must be excluded). No factor depending on the number of primes is needed.
4. **[P] Corollary P″.** Theorem P of [Q1] (every condition of `JoinPasses` is a condition on one entry, except the
   disjointness of D(x) and S(y)) holds verbatim on EVERY congruence rectangle, in particular on the rectangles of
   kind (R-L) that lie in no separated family. So these are a new kind of family for (Q) on which the reduction
   holds, but by Theorem T′ they obey the same size bound.
5. **[C] Data (§5).** Exact largest congruence rectangles at every base 7 ≤ b ≤ 300 (exact counts through Theorem C and
   CRT, verified against a definition-only search at every b ≤ 26 and against direct scans at b = 35, 42). Largest
   |X||Y|/b^(s+e/3) with both sides ≥ 2: 0.9967 (b = 300). Rectangles outside every separated family with both sides
   ≥ 2 exist from b = 35 on (54 bases ≤ 300), largest ratio 0.148, always below the best separated one at its base.
6. **Part 2 (§6).** [P] (W) is "T = (n³ − y³)/b^s lies in an interval of length U around 0 mod b^(2s+e)" (Lemma W0);
   no pair with y = 0 has (W) without (C) (W1); an explicit family X_W × {0, 1} with (W) everywhere and (C) failing on
   every (x, 1) at every base where |X_W| ≥ 2 (W2: so both sides ≥ 2 do NOT force (C)); a pair with (W) and not (C)
   has gcd(T, b^(2s+e)) < b^(s+e), so (S1), (S2) and half of (S3) already force (W) ⟺ (C) (W3). [C] exhaustive for
   b ≤ 26: such rectangles are small (ratio ≤ 0.076 for s = 2). **I stop at (T′_W)**, the size bound for rectangles
   with (W) only: the carries couple the primes, so Theorem C has no analogue.

## 1. Definitions (from [Q1] §1 and §3, with the referee's readings)

b ≥ 7; L = ⌊(b + 3)/5⌋, s = ⌊L/2⌋ ≥ 1, e = L − 2s ∈ {0, 1}; U = b^(s+e), B = b^s. Valid prefixes: U/b ≤ x < U (so
x ≥ 1); suffixes: 0 ≤ y < B. z = b^s·x, n = z + y. **(C)**: n³ ≡ y³ (mod b^(L+s)). Since L + s = 3s + e and
n³ − y³ = z·Q(z, y) with Q(u, v) = u² + 3uv + 3v², (C) holds iff p^(a(3s+e)) | z·Q(z, y) for every prime p | b,
a = v_p(b). A *congruence rectangle* is X × Y (sets, X of valid prefixes, Y of suffixes) with (C) on every pair.
For p | b put a = v_p(b), t = 1 if p = 3 else 0, c_p = (b/p^a)^s (a unit at p). For x ≥ 1, ξ = v_p(x),
x' = x/p^ξ; for y ≥ 1, η = v_p(y), y' = y/p^η; v_p(0) = ∞.
- (S)_p: 3ξ ≥ a·e, 2ξ + η + t ≥ a(s + e), ξ + 2η + t ≥ a(2s + e) — (S1)–(S3) of Lemma S at p (for y = 0 the last
  two hold trivially). (S1)–(S3) hold iff (S)_p holds for every p | b.
- (L)_p: e = 1, p ≡ 1 (mod 3), y ≠ 0, 3ξ < a, η = a·s + ξ, and Q(c_p·x', y') ≡ 0 (mod p^(a − 3ξ)).

## 2. Theorem C: the congruence prime by prime [P]

**Theorem C.** Let p | b and x ≥ 1, y ≥ 0. Then p^(a(3s+e)) | (b^s x + y)³ − y³ if and only if (S)_p or (L)_p, and
(S)_p and (L)_p never hold together. Consequently (C) holds iff for every p | b, (S)_p or (L)_p holds. If e = 0, or
p ∈ {2, 3}, or p ≡ 2 (mod 3), then (L)_p is false and the congruence at p is exactly (S)_p.

*Proof.* Put w = v_p(z) = as + ξ and N = a(3s + e). Since z ≥ 1 and y ≥ 0, Q(z, y) ≥ z² > 0, so the congruence at p
reads w + v_p(Q(z, y)) ≥ N. Compute v = v_p(Q(z, y)):
(a) y = 0: v = 2w.
(b) y ≠ 0, w < η: v(z²) = 2w, v(3zy) ≥ w + η > 2w, v(3y²) ≥ 2η > 2w; so v = 2w.
(c) w > η, p ≠ 3: v(3y²) = 2η, v(z²) = 2w > 2η, v(3zy) = w + η > 2η; so v = 2η.
(c′) w > η, p = 3: v(3y²) = 1 + 2η, v(z²) = 2w ≥ 2η + 2, v(3zy) = 1 + w + η ≥ 2 + 2η; so v = 1 + 2η.
(d) w = η = m: Q(z, y) = p^(2m)·Q(z₁, y₁) with z₁ = z/p^m, y₁ = y/p^m units at p. For p = 3: Q(z₁, y₁) ≡ z₁² ≢ 0
  (mod 3). For p = 2: Q(z₁, y₁) ≡ z₁² + z₁y₁ + y₁² ≡ 1 (mod 2). For p ≥ 5: Q(z₁, y₁) ≡ 0 (mod p) would give
  (2z₁ + 3y₁)² ≡ −3y₁² (mod p) (multiply by 4), so −3 would be a square mod p, which for p ≥ 5 holds iff p ≡ 1
  (mod 3) (quadratic reciprocity: (−3/p) = (p/3)). So v = 2m unless p ≡ 1 (mod 3), where v = 2m + v_p(Q(z₁, y₁)).
*p ≠ 3, outside case (d) with p ≡ 1 (mod 3).* Then v = 2·min(w, η) (with min(w, ∞) = w), and
w + 2min(w, η) = min(3w, w + 2η). So the congruence at p ⟺ 3w ≥ N and w + 2η ≥ N ⟺ 3ξ ≥ ae and ξ + 2η ≥ a(2s+e).
These two imply 2w + η = (3w + (w + 2η))/2 ≥ N, i.e. 2ξ + η ≥ a(s + e). So the congruence at p ⟺ (S)_p (t = 0).
*p = 3.* In cases (a), (b), (d): v = 2w and w ≤ η, so 2w < 1 + 2η; in case (c′) v = 1 + 2η < 2w. Hence always
v = min(2w, 1 + 2η) and the congruence at 3 ⟺ 3w ≥ N and w + 1 + 2η ≥ N ⟺ 3ξ ≥ ae and ξ + 2η + 1 ≥ a(2s + e). These
give 2w + η ≥ N − 1/2, hence (integers) 2w + η ≥ N, i.e. 2ξ + η ≥ a(s + e), so also 2ξ + η + 1 ≥ a(s + e). So the
congruence at 3 ⟺ (S)_3.
*p ≡ 1 (mod 3), case (d).* The congruence at p ⟺ 3m + v_p(Q(z₁, y₁)) ≥ N. If 3m ≥ N it holds, and (S)_p holds (3w ≥ N
and w + 2η = 3m ≥ N, then 2ξ + η ≥ a(s+e) as above). If 3m < N, (S)_p fails (its first inequality is 3w ≥ N), and
3m < N ⟺ 3ξ < ae ⟺ (e = 1 and 3ξ < a); then N − 3m = a − 3ξ, η = m = as + ξ, z₁ = z/p^(as+ξ) = c_p·x', y₁ = y', and
the congruence ⟺ Q(c_p x', y') ≡ 0 (mod p^(a−3ξ)): that is (L)_p. Conversely (L)_p gives η = as + ξ = w, so case (d)
with 3m < N and the congruence. In every configuration other than case (d) at p ≡ 1 (mod 3), (L)_p is false (it
needs η = w), and the congruence at p is (S)_p. Exclusion: (L)_p has 3ξ < a = ae, (S)_p has 3ξ ≥ ae. The last
sentence: b^(L+s) = ∏ p^(a(3s+e)). ∎

**Remark (the mechanism, [P]).** For p ≡ 1 (mod 3) and k ≥ 1, λ² + 3λ + 3 has exactly two roots λ₁, λ₂ mod p^k
(discriminant −3 is a nonzero square mod p, roots simple, Hensel), λ₁λ₂ = 3 and λ₁ − λ₂ (square −3) are units, and
Q(u, v) ≡ (u − λ₁v)(u − λ₂v). For a unit v, Q(u, v) ≡ 0 (mod p^k) iff u ≡ λ₁v or u ≡ λ₂v (mod p^k): the two factors
differ by the unit (λ₂ − λ₁)v, so at most one is divisible by p, and that one carries all of p^k. With ζ = λ + 1,
ζ² + ζ + 1 = λ² + 3λ + 3: (L)_p says n₁ ≡ ζ·y₁ (mod p^(a−3ξ)) for a primitive cube root of unity ζ, n₁ = n/p^m. This
is [R2]'s λ-mechanism, now with every case (any a = v_p(b), any ξ with 3ξ < a) and shown to be the only one.

**Consequence.** If e = 0, or b has no prime factor ≡ 1 (mod 3), then (C) ⟺ (S1)–(S3) for every pair, every congruence
rectangle with a nonzero suffix is separated (Lemma T0 of [QE]) and Proposition T applies. [P]

**[C] Tests** (`c4qt/check_class.py`, outputs `classE.out`, `classR.out`, `classT.out`, `mut.out`):
- E, exhaustive: every b in [7, 26], every valid x, every y in [0, B): (C) from the definition against the product of
  the local conditions: 0 mismatches over 40.2 million pairs; (S)_p and (L)_p never both true. Pairs with some
  (L)_p: 6 at b = 14, 489 at b = 26, none at other b ≤ 26 (as [R2]).
- R, random structured pairs at 214 bases (7 ≤ b < 200 and 21 bases with high prime powers: 7⁴·2, 7⁵·2, 3⁶·2, 2⁹,
  13³·2, 19²·4, 31²·6, …): the LOCAL statement at one prime: 10,104 pairs, 0 mismatches.
- T, targeted at (L)_p (bases 14, 26, 35, 2·7³, 4·7³, 2·7⁴, 3·7⁴, 4·7⁴, 5·7⁴, 6·7⁴, 2·7⁵, 2·13⁴, 3·13⁴, …: a = v_p(b)
  up to 5, ξ ∈ {0, 1}, pairs on a root class and one step off it): 792 pairs, 407 with (L)_p, 0 mismatches.
- Mutants (each must fail): drop (L)_p (fails at b = 14, (32, 7)); modulus p^(a−3ξ+1) (fails at b = 14); modulus
  p^(a−3ξ−1) (fails at b = 14, (16, 7)); t = 0 at p = 3 (fails at b = 9, 12, 15; first (3, 3) at b = 9).

## 3. Theorem R: congruence rectangles prime by prime [P]

**Theorem R.** Let p | b, X a nonempty set of positive integers, Y a nonempty set of nonnegative integers. Then the
congruence at p holds on X × Y if and only if exactly one of the following holds.
- **(R-S)** With α = min_X v_p(x) and γ = min_Y v_p(y) (γ = ∞ iff Y = {0}): 3α ≥ ae, 2α + γ + t ≥ a(s + e),
  α + 2γ + t ≥ a(2s + e). Then every pair satisfies (S)_p.
- **(R-L)** e = 1, p ≡ 1 (mod 3), and for some ξ₀ with 3ξ₀ < a: (i) every y ∈ Y is nonzero with v_p(y) = as + ξ₀;
  (ii) every x ∈ X has v_p(x) = ξ₀ or v_p(x) ≥ a − 2ξ₀; (iii) some x ∈ X has v_p(x) = ξ₀; (iv) Q(c_p x', y') ≡ 0
  (mod p^k), k = a − 3ξ₀, for every x ∈ X with v_p(x) = ξ₀ and every y ∈ Y.
In case (R-L), let W = {c_p x' mod p^k : x ∈ X, v_p(x) = ξ₀} and V = {y' mod p^k : y ∈ Y}. Then |W| ≤ 2, |V| ≤ 2,
and if |V| = 2 then |W| = 1; hence (|W| + 1)·|V| ≤ 4. The pairs with v_p(x) = ξ₀ satisfy (L)_p, the others (S)_p.

*Proof.* If no pair satisfies (L)_p, every pair satisfies (S)_p (Theorem C); the conditions (S)_p are monotone in
ξ and η, and each of 3ξ, 2ξ + η, ξ + 2η is minimal at a pair of minimisers, so (R-S) holds; conversely (R-S) gives
(S)_p for every pair by monotonicity. Suppose a pair (x₀, y₀) satisfies (L)_p and put ξ₀ = v_p(x₀), so 3ξ₀ < a and
e = 1, p ≡ 1 (mod 3). For y ∈ Y, (x₀, y) fails (S1) at p, so it satisfies (L)_p: y ≠ 0 and v_p(y) = as + ξ₀ (i).
For x ∈ X with ξ = v_p(x): if 3ξ < a, then (x, y₀) fails (S1) at p, so satisfies (L)_p, so as + ξ = v_p(y₀) =
as + ξ₀ and ξ = ξ₀, and (iv) holds for x; if 3ξ ≥ a, then (x, y₀) cannot satisfy (L)_p, so satisfies (S)_p, whose
third inequality with η = as + ξ₀ reads ξ ≥ a − 2ξ₀ (ii). (iii) is x₀. Conversely, assume (i)–(iv): pairs with
v_p(x) = ξ₀ satisfy (L)_p by (i), (iv); for v_p(x) = ξ ≥ a − 2ξ₀ and η = as + ξ₀: 3ξ ≥ 3a − 6ξ₀ > a (as 3ξ₀ < a),
ξ + 2η ≥ a(2s + 1), and 2ξ + η ≥ 2a − 4ξ₀ + as + ξ₀ = a(s + 1) + (a − 3ξ₀) > a(s + 1): (S)_p. The two kinds
exclude each other: (iii) gives an x with 3v_p(x) < a = ae, against 3α ≥ ae.
Classes: fix x₀ with v_p(x₀) = ξ₀ and u₀ = c_p x₀' (a unit). By the Remark, a unit v has Q(u₀, v) ≡ 0 (mod p^k) iff
v ≡ u₀/λ₁ or v ≡ u₀/λ₂; so |V| ≤ 2. Symmetrically, fixing y₀, W ⊆ {λ₁y₀', λ₂y₀'}, |W| ≤ 2. If V = {v₁, v₂},
v₁ ≢ v₂, each w ∈ W lies in {λ₁v₁, λ₂v₁} ∩ {λ₁v₂, λ₂v₂}, so w = λ₁v₁ = λ₂v₂ or w = λ₂v₁ = λ₁v₂. Both at once would
give λ₁/λ₂ ≡ v₂/v₁ ≡ λ₂/λ₁, so (λ₁ − λ₂)(λ₁ + λ₂) ≡ 0; but λ₁ − λ₂ is a unit and λ₁ + λ₂ = −3 is a unit (p ≠ 3). So
|W| ≤ 1, and |W| = 1 by (iii). ∎

So a rectangle of kind (R-L) at p is, at p, a 1 × 2 or 2 × 1 (or 1 × 1) pattern of unit classes mod p^k on the
λ-part of X, together with the class 0 mod p^(a−2ξ₀) on X and the exact valuation as + ξ₀ on Y. [R2]'s observation
that every such pair found at b ≤ 26 has one suffix is explained by size: Y needs room below B for valuation as + ξ₀
at p, which at b = 14, 26 leaves at most three suffixes and no two in compatible classes; from b = 35 on there are
(R-L) rectangles with two suffixes (§5).

**[C] Tests** (`c4qt/check_local.py`, output `local.out`): on the local profile graphs (built from Theorem C) for
p ∈ {2, 3, 5, 7, 11, 13, 19, 31, 37}, a with p^a ≤ 2500, s = 1..4, e = 0, 1, five cofactors: every local maximal
rectangle, found by brute-force closure, is of kind (R-S) with the stated form or of kind (R-L) with the stated class
counts; numbers in §5. Mutants: "|V| ≤ 1" and "class-free part {v ≥ a − 2ξ₀ + 1}" must fail.

## 4. Theorem T′ [P]

**Theorem T′.** Let b ≥ 7, X a nonempty set of valid prefixes, Y ⊆ [0, B) a set containing at least one nonzero
suffix, with (C) on X × Y. Then
  |X|·|Y| ≤ 4·3^(2/3)·κ·b^(s + e/3),  κ = 3³/(7·13·19)^(1/3) = 2.2496…,
so |X|·|Y| < 18.72·b^(s + e/3). If no pair of X × Y satisfies any (L)_p (always when e = 0), then
|X|·|Y| ≤ 4·3^(2/3)·b^(s + e/3) (< 8.33·b^(s+e/3)), and the factor 3^(2/3) may be dropped when 3 ∤ b.
In particular (T′) holds with the absolute constant C = 18.72 for every congruence rectangle with |X|, |Y| ≥ 2.

*Proof.* Let Λ be the set of primes p | b at which X × Y is of kind (R-L) (Theorem R), and Σ the other primes of b
(kind (R-S)). For p ∈ Σ let α_p = min_X v_p(x), γ_p = min over the nonzero y ∈ Y of v_p(y) (finite; adding y = 0
does not change a minimum of valuations used in (R-S), since v_p(0) = ∞). For p ∈ Λ let ξ_p = ξ₀, η_p = as + ξ₀,
k_p = a − 3ξ₀ ≥ 1, q_p = p^(k_p). Put
  M = ∏_Σ p^(α_p) · ∏_Λ p^(ξ_p),  G = ∏_Σ p^(γ_p) · ∏_Λ p^(η_p),  Q = ∏_Λ q_p (Q = 1 if Λ = ∅).
*Step 1 (divisibility).* M | x for every x ∈ X (at p ∈ Λ, v_p(x) ∈ {ξ₀} ∪ [a − 2ξ₀, ∞) ⊆ [ξ₀, ∞)); G | y for every
y ∈ Y (at p ∈ Λ, Y has no zero and v_p(y) = η_p).
*Step 2 (the trade-off).* For p ∈ Σ, adding the second and third inequalities of (R-S): 3(α_p + γ_p) + 2t ≥
a(3s + 2e), so p^(α_p + γ_p) ≥ p^(a(s + 2e/3))·3^(−2t/3). For p ∈ Λ (where e = 1, p ≠ 3):
ξ_p + η_p = as + 2ξ₀ = a(s + 2/3) − 2k_p/3. Multiplying over p | b:
  M·G ≥ b^(s + 2e/3) · 3^(−2/3) · Q^(−2/3)  (the 3^(−2/3) only if 3 | b).
*Step 3 (ranges).* Put R_x = U/M and R_y = B/G. Then X ⊆ {M·w : w ∈ I_x}, I_x = [U/(bM), U/M), an interval of length
less than R_x, and Y ⊆ {G·u : u ∈ [0, R_y)}. R_x > 1 since M ≤ x < U for x ∈ X; R_y > 1 since G ≤ y < B for a
nonzero y ∈ Y. By Step 2,
  (★) R_x·R_y = b^(2s+e)/(M·G) ≤ 3^(2/3)·b^(s + e/3)·Q^(2/3).
*Step 4 (classes).* For p ∈ Λ let A_p be the set of residues mod q_p of w = x/M (x ∈ X) and V_p that of u = y/G
(y ∈ Y). If v_p(x) ≥ a − 2ξ₀ then v_p(w) ≥ a − 3ξ₀ = k_p, w ≡ 0. If v_p(x) = ξ₀ then x' = μ·w with the p-unit
μ = M/p^(ξ₀), so w ≡ (c_p μ)^(−1)·(c_p x') ranges over (c_p μ)^(−1)·W. Likewise y' = (G/p^(η_p))·u. By Theorem R,
|A_p| ≤ |W| + 1 ≤ 3, |V_p| ≤ 2 and |A_p|·|V_p| ≤ 4. By the Chinese remainder theorem, w mod Q lies in a set A of
∏|A_p| residues and u mod Q in a set V of ∏|V_p| residues.
*Step 5 (counting).* A half-open real interval of length ℓ contains at most ⌈ℓ/q⌉ ≤ max(1, 2ℓ/q) integers of one
residue class mod q (if ℓ/q > 1 then ⌈ℓ/q⌉ < ℓ/q + 1 < 2ℓ/q). Hence
  |X| ≤ |A|·max(1, 2R_x/Q), |X| ≤ max(1, 2R_x) = 2R_x, |Y| ≤ |V|·max(1, 2R_y/Q), |Y| ≤ 2R_y.
*Step 6 (four cases).*
 (i) 2R_x ≥ Q and 2R_y ≥ Q: |X||Y| ≤ 4R_xR_y·|A||V|/Q² ≤ 4·3^(2/3)·b^(s+e/3)·∏_Λ (|A_p||V_p|·q_p^(−4/3)) ≤
   4·3^(2/3)·b^(s+e/3), because |A_p||V_p| ≤ 4 < 7^(4/3) ≤ q_p^(4/3) (q_p ≥ p ≥ 7).
 (ii) 2R_x ≥ Q > 2R_y: |X||Y| ≤ (|A|·2R_x/Q)·2R_y ≤ 4·3^(2/3)·b^(s+e/3)·∏_Λ (|A_p|·q_p^(−1/3)), and
   ∏_Λ |A_p| q_p^(−1/3) ≤ ∏_Λ max(1, 3q_p^(−1/3)) ≤ κ: the q_p are powers of distinct primes ≡ 1 (mod 3), and
   3q^(−1/3) > 1 only for q < 27, i.e. q ∈ {7, 13, 19} (7² = 49 > 27), whose factors multiply to κ.
 (iii) 2R_y ≥ Q > 2R_x: likewise |X||Y| ≤ 4·3^(2/3)·b^(s+e/3)·∏_Λ max(1, 2q_p^(−1/3)) ≤ 4·3^(2/3)·2·7^(−1/3)·
   b^(s+e/3) (only q = 7 has 2q^(−1/3) > 1), and 2·7^(−1/3) < κ.
 (iv) 2R_x < Q and 2R_y < Q: |X| ≤ |A|, |Y| ≤ |V|, so |X||Y| ≤ ∏_Λ |A_p||V_p| ≤ 4^(|Λ|) ≤ ∏_Λ p ≤ b ≤ b^(s+e/3).
In every case |X||Y| ≤ 4·3^(2/3)·κ·b^(s+e/3). If no pair satisfies an (L)_p, then Λ = ∅, Q = 1, case (i) applies and
gives 4·3^(2/3); the factor 3^(2/3) is 1 when 3 ∤ b (Step 2). Numerically 4·3^(2/3)·κ = 18.717…. ∎

**Remarks.** (1) The hypothesis "Y has a nonzero suffix" cannot be dropped: Y = {0} is a congruence rectangle with
X = {x : b^e | x³}, of size about U/∏p^⌈ae/3⌉, which exceeds 18.72·b^(s+1/3) for instance at b = 2^18 (L = 52429,
e = 1: X = the multiples of 64 in [U/b, U), |X| > b^(s+1)/65, and b^(2/3)/65 = 4096/65 > 63) [P, arithmetic]. (2) The exponent: the data of §5 and [R2] reach |X||Y|/b^(s+e/3) ≥ 0.99 at
bases up to 300 [C] (e = 0); I did not prove a matching lower bound for all b, and for e = 1 the data stay below
0.89 (b = 24) and below 0.51 for b ≥ 100. (3) Step 6 (i) shows that rectangles of kind (R-L) whose two
ranges are both long pay the factor ∏ 4q_p^(−4/3) ≤ 4·7^(−4/3) < 0.3 against the separated bound — [R2]'s
expectation "one factor p more" in the regime where counting is by density; cases (ii)–(iv) are the short-range
regimes, where only the weaker constant is proved.
(4) Constant for the brief's form: C = 18.72 works for every b; no dependence on the number of primes ≡ 1 (mod 3).

**Corollary P″ [P].** Theorem P and Corollary P′ of [Q1] hold with F_x × F_y replaced by any congruence rectangle
X × Y (X valid prefixes, Y suffixes): every pair passes `JoinPasses` iff (a), (b), (c) of Theorem P hold.
*Proof.* The proof of Theorem P uses the family only through "the window of (x, y) is win(y)"; the second half of the
proof of Lemma S derives this from n³ ≡ y³ (mod b^(L+s)) alone (n³ = y³ + b^(L+s)K, so ⌊n³/b^L⌋ = ⌊y³/b^L⌋ + BK).
(C) is exactly that congruence. ∎ So the rectangles of kind (R-L) are a new kind of family for (Q) — they lie in no
separated family — on which the reduction to single-entry conditions plus one disjointness still holds; by Theorem
T′ they are no larger than the separated ones up to the constant.

**[C] Tests of Theorem T′:** §5 (every base 7 ≤ b ≤ 300: the largest |X||Y|/b^(s+e/3) over all congruence rectangles
with a nonzero suffix, against 18.72). Mutants: constant 1/2 in place of 18.72, and exponent s with constant 1 in
place of s + e/3 (both must fail; §5).

## 5. Data [C]

### 5.1 Congruence rectangles, every base 7 ≤ b ≤ 300

**Method.** `c4qt/rect.py` (the M4, 294 bases in about ten minutes in all). By Theorem C, (C) for a pair depends only on
the local profiles (valuation at each p | b, plus the unit class mod p^(a−3ξ) where (L)_p is possible), so the
congruence graph on profiles is a product over p of local graphs; every maximal rectangle is a product of local
maximal rectangles (found by brute-force closure), and the number of valid prefixes and of suffixes in a product of
local profile sets is an exact CRT count. This is exact for every rectangle (not sampled), but it relies on Theorem C.
**Independent checks:** `c4qt/brute_rect.py C` (definition only: (C) evaluated on every pair, every maximal rectangle
by closure) agrees on every column at every b in [7, 26] (`bruteC.out`; also reproduces [R2]'s 487 × 1 at b = 26);
`c4qt/witness.py` lists the best rectangle with an (L)-pair at b = 35 and b = 42 and recomputes X' = {x valid : (C)
with every y ∈ Y} by scanning every valid x directly: 3332 × 2 at b = 35 (Y = {17150, 25725}) and 506268 × 2 at
b = 42 (Y = {518616, 1555848}), every pair failing (S1)–(S3), exactly as counted (`witness.out`).

**Results** (`rect.out`; ratio r = |X||Y|/b^(s+e/3); summary by `c4qt/summarize.py`):
- Largest r over congruence rectangles with |X|, |Y| ≥ 2: 0.9967 (b = 300, a separated family with |Y| = 3); for
  e = 0 the maximum over 149 bases is 0.9967, for e = 1 over 145 bases 0.8860 (b = 24), and 0.5052 for e = 1, b ≥ 100.
  Largest r with X nonempty and Y containing a nonzero suffix (the hypothesis of Theorem T′): the same 0.9967.
  Theorem T′'s 18.72 (and Proposition T's 8.32) are never approached; the exponent is reached up to a factor ≈ 1.
- Rectangles with both sides ≥ 2 that lie in NO separated family (some pair with an (L)_p) exist at 54 of the bases
  ≤ 300, the first being b = 35, 42, 52, 56, 62, 63, 65, 74, 76, 84, …; none at b ≤ 34, which explains [R2]'s
  single suffixes. Among them the largest r is 0.1484 (b = 126 = 2·3²·7, 2 suffixes); at every one of these bases the
  best (L)-rectangle is strictly smaller than the best separated one, by a factor between 0.8 (b = 35, 65) and
  0.017 (b = 183). The bases with e = 1 and a prime ≡ 1 (mod 3) that have none: b = 14, 26 and the primes 13, 43, 73, 103,
  163, 193, 223, 283 (at a prime-power base an (R-L) suffix would need v_p(y) ≥ as, i.e. y ≥ B).
- (L)-rectangles with one suffix are larger: largest r = 0.4608 (b = 273 = 3·7·13, Y a single suffix, (L) at 7 and
  13 at once). Still far below the bound.
- Selected rows (|X| × |Y| of the best rectangle with both sides ≥ 2, r; then the best with an (L)-pair):
  b = 30: 8700 × 3, 0.967 | b = 35: 1666 × 5, 0.059; (L) 3332 × 2, 0.048 | b = 42: 1012536 × 3, 0.281; (L) 506268 × 2,
  0.094 | b = 84: r 0.301; (L) 0.075 | b = 126: r 0.297; (L) 0.148 | b = 210: r 0.9952 | b = 273: r 0.154; (L) 0.034 |
  b = 300: r 0.9967. The full table of the 64 bases with e = 1 and a prime ≡ 1 (mod 3) is printed by `summarize.py`.
- **Mutants of Theorem T′** (on the same data): constant 1/2 in place of 18.72 fails at 55 bases (first b = 9);
  exponent s with constant 1 fails at 22 bases (first b = 12). [Remark (1)'s Y = {0} counterexample is arithmetic.]

### 5.2 Tests of Theorems C and R (outputs in `c4qt/`)

- `classE.out` (exhaustive, b ≤ 26), `classR.out` (random structured, 214 bases), the mutants of §2: as stated there.
- `classT.out` (targeted (L)_p, a up to 5): 792 pairs, 0 mismatches; its two mutants fail: modulus p^(a−3ξ+1) 355 mismatches, p^(a−3ξ−1) 283.
- `local.out`: 6,448 local maximal rectangles of kind (R-S) and 291,600 of kind (R-L), 0 failures. Mutants: "|V| ≤ 1" fails on 145,800 (R-L) rectangles, "class-free part {v ≥ a − 2ξ₀ + 1}" on all 291,600.

### 5.3 Part 2 data (b ≤ 26, exhaustive; `bruteW.out`)

Largest rectangles with (W) on every pair, both sides ≥ 2, and (C) failing on at least one pair (|X| × |Y|, r):
b = 7: 3 × 2 (0.857); 10: 2 × 2 (0.40); 11: 4 × 2 (0.73); 12: 3 × 3 (0.33); 13: 4 × 2 (0.26); 14: 4 × 2 (0.24);
15: 4 × 2 (0.22); 16: 5 × 2 (0.25); 17: 5 × 2 (0.035); 18: 5 × 4 (0.062); 19: 8 × 2 (0.044); 20: 6 × 3 (0.045);
21: 6 × 4 (0.054); 22: 10 × 3 (0.022); 23: 14 × 2 (0.019); 24: 42 × 3 (0.076); 25: 40 × 2 (0.044); 26: 9 × 2
(0.009); none at b = 8, 9. Typical shape: Y = {0, 1} or {0, 1, multiples of a large power}, X = multiples of a
power of b's primes: family W2 and carries. At the composite bases with s = 2 (18, 20, 21, 22, 24, 25, 26) they are
1.5 to 18 times smaller than the largest congruence rectangle at the same base; at the prime bases 17, 19, 23 there is
no congruence rectangle with both sides ≥ 2 at all (`bruteC.out`) while W-only ones of 5 × 2, 8 × 2, 14 × 2
exist; at s = 1 all are a handful of entries. The largest W-only ratio at s = 2 is 0.076 (b = 24).

## 6. Part 2: equal windows without the congruence

**Notation.** (W) for a pair: `joinWindow b x y` = `joinWindow b 0 y`, i.e. ⌊n³/b^L⌋ ≡ ⌊y³/b^L⌋ (mod B). D = n³ − y³ =
z·Q(z, y) is divisible by b^s; T = D/b^s = b^(2s)x³ + 3b^s x²y + 3xy²; ρ_y = y³ mod b^L.

**Lemma W0 [P].** (W) holds iff B·T + ρ_y ≡ r (mod b^(L+s)) for some 0 ≤ r < b^L; equivalently T mod b^(2s+e) lies in the
real interval [−ρ_y/b^s, (b^L − ρ_y)/b^s) taken mod b^(2s+e), an interval of length b^(s+e) = U containing 0. (C) is
T ≡ 0 (mod b^(2s+e)).
*Proof.* y³ = b^L·h + ρ_y with 0 ≤ ρ_y < b^L; ⌊n³/b^L⌋ = ⌊(y³ + D)/b^L⌋ = h + ⌊(ρ_y + D)/b^L⌋. So (W) ⟺ ⌊(ρ_y + D)/b^L⌋ ≡ 0
(mod B) ⟺ (ρ_y + D) mod b^(L+s) < b^L. With D = B·T and b^(L+s) = B·b^(2s+e) this is the statement. ∎
So (C) asks 2s + e digits of T to vanish, (W) only that T lie in a window of relative size b^(−s): (W) is an
archimedean (short-interval) condition, not a p-adic one.

**Proposition W1 [P].** For every valid x, (W)(x, 0) ⟺ (C)(x, 0) ⟺ b^e | x³. So no pair with y = 0 has (W) without (C).
*Proof.* T(x, 0) = b^(2s)x³ ≡ b^(2s)·(x³ mod b^e) (mod b^(2s+e)), ρ₀ = 0, the interval is [0, b^(s+e)). If e = 0 all three
hold. If e = 1: b^(2s)·r with 0 ≤ r < b lies in [0, b^(s+1)) iff r < b^(1−s) iff r = 0 (s ≥ 1); and (C)(x, 0) is
b^(3s+1) | b^(3s)x³. ∎

**Proposition W2 (an explicit family at every base) [P].** Let X_W = {x : U/b ≤ x < U, b^e | x³, b^(s+e) | 3x²,
3x·b^s ≤ b^L − 2}. Then (W) holds on X_W × {0, 1}, (C) holds on X_W × {0} and fails on every pair (x, 1), x ∈ X_W.
*Proof.* y = 0: Proposition W1 (b^e | x³). y = 1: ρ₁ = 1; T = b^(2s)x³ + 3b^s x² + 3x ≡ 3x (mod b^(2s+e)) by the two
divisibilities, and 0 < 3x < 3U ≤ b^(2s+e) (b ≥ 3, s ≥ 1), so T mod b^(2s+e) = 3x, and (W) ⟺ B·3x + 1 < b^L, which
is the third condition. (C)(x, 1) ⟺ b^(2s+e) | 3x, false as 0 < 3x < b^(2s+e). ∎
Size: X_W is the set of multiples of m = ∏_p p^(max(⌈ae/3⌉, ⌈(a(s+e) − t)/2⌉)) in [U/b, (b^L − 2)/(3B)], about
b^(s+e)/(3m) ≈ b^((s+e)/2)/3 elements: tiny against b^(s+e/3) for large s, but ≥ 3 at every b in [12, 41] and
0 at b ≤ 11 [C, `w2.out`].
So **(W) without (C) occurs on rectangles with both sides at least 2 at every base where |X_W| ≥ 2**; the answer to
"does a rectangle with both sides at least 2 force (C)?" is no.

**Proposition W3 (what an equal window without the congruence costs p-adically) [P].** If (W)(x, y) holds and (C)(x, y)
fails, then K = gcd(T(x, y), b^(2s+e)) < b^(s+e). In particular: if b^e | x³, b^(s+e) | 3x²y and b^(s+e) | 3xy²
(the first two of (S1)–(S3) and HALF of the third), then (W)(x, y) ⟺ (C)(x, y). The same holds on a whole rectangle
when these divisibilities hold on all of it (e.g. through valuation minima as in Lemma T0).
*Proof.* Let t₀ be the representative of T mod b^(2s+e) in the interval J of Lemma W0. Since 0 ≤ ρ_y < b^L,
J = [−ρ_y/b^s, (b^L − ρ_y)/b^s) ⊆ (−U, U) (for ρ_y = 0 it is [0, U)), so |t₀| < U. K divides b^(2s+e) and T, hence
t₀. (C) fails, so t₀ ≠ 0, so K ≤ |t₀| < U. Second sentence: b^e | x³ gives b^(2s+e) | b^(2s)x³; b^(s+e) | 3x²y gives
b^(2s+e) | 3b^s x²y; and b^(s+e) | 3xy². So U | T, U | b^(2s+e), K ≥ U, and (C) cannot fail; (C) ⇒ (W) always
(second half of the proof of Lemma S). ∎
So a pair with (W) and not (C) misses the condition b^(2s+e) | T by more than s base-b digits' worth in total over
the primes (∏_p p^(min(v_p(T), a(2s+e))) < b^(s+e) against b^(2s+e)): equal windows without the congruence come from
the archimedean side (carries), never from a p-adic near-miss of the congruence by s digits or fewer.

**Where I stop (Part 2).** The statement I could not prove is
> **(T′_W)** there is an absolute C with |X|·|Y| ≤ C·b^(s + e/3) for every rectangle of valid prefixes and suffixes
> with |X|, |Y| ≥ 2 on which (W) holds for every pair.

(By Theorem T′ it would suffice to bound the rectangles containing a pair with (W) and not (C).) The exact missing
step: for a fixed set Y with |Y| ≥ 2, a bound on #{x ∈ [U/b, U) : T(x, y) mod b^(2s+e) ∈ J_y for every y ∈ Y} in
terms of the valuations of Y. Theorem C decomposes (C) prime by prime because (C) is a divisibility; (W) is
membership in an interval of length U in Z/b^(2s+e), which is not a union of classes modulo any proper divisor, so
the carries couple the primes and the method of Theorem T′ does not apply. Proposition W3 removes the p-adic near
misses (it leaves only pairs where at least s digits' worth of the valuation of T is missing); what remains is
archimedean. Concretely for e = 0 (L = 2s) the condition is explicit [P, from n³ = x³B³ + 3x²yB² + 3xy²B + y³]:
(W) ⟺ 3x²y + c(x, y) ≡ 0 (mod B), with the carry c(x, y) = ⌊(3xy²B + y³)/B²⌋ − ⌊y³/B²⌋, 0 ≤ c(x, y) ≤ 3xy²/B + 1;
the question is how large a product set can satisfy "3x²y ≡ −c(x, y) (mod B)" with c not identically compatible with
0, a sum-product-type statement for which I have no proof. [J] I expect (T′_W) to hold with a much smaller constant
for the W-only rectangles (data: ratios ≤ 0.08 at b ≤ 26, and family W2 has ratio about b^((s+e)/2 − s − e/3)/1.5 → 0).

**[C] Data for Part 2** (`c4qt/brute_rect.py W`, output `bruteW.out`; exhaustive: every valid x, every y in [0, B),
every maximal rectangle by closure, at every b in [7, 26]): the table in §5.3.
**[C] Checks of W0–W3** (`c4qt/w2.py` → `w2.out`, mutants `c4qt/w2mut.py` → `w2mut.out`):
- W0: 15,720 random pairs at every b in [7, 400) (biased to y ∈ {0, 1} and x divisible by b): 0 failures. Mutant
  (interval length b^(L−1)): 24 failures.
- W1: every valid x at every b in [7, 40] (15.3 million prefixes): 0 failures. Mutant (b^(e+1) | x³): 60,185 failures.
- W2: |X_W| = 0 at b ≤ 11; 3, 4, 4, 4, 5 at b = 12 … 16; 5 to 42 at b = 17 … 26; 9 to 520 at b = 27 … 41; every
  prefix of X_W checked directly against the pinned window at every b in [7, 41] ((W) with y = 0, 1; (C) with 0, not
  with 1): 0 failures. Ratio 2|X_W|/b^(s+e/3) falls from 0.26 (b = 13) to 0.0004 (b = 41). Mutant (size condition
  dropped): 3,624 failures at b in [12, 35]. Against §5.3, X_W × {0, 1} IS a largest W-only rectangle at b = 13, 14,
  15, 16, 17 (4 × 2, 4 × 2, 4 × 2, 5 × 2, 5 × 2); elsewhere the largest is bigger (b = 19: 8 × 2 against 6 × 2; 23:
  14 × 2 against 7 × 2; 25: 40 × 2 against 37 × 2; 18, 21: 5 × 4, 6 × 4 against 5 × 2, 6 × 2), through carries.
- W3: every pair with (W) and not (C), every b in [7, 24] (36,693 pairs): K < U always (0 failures); the largest K is
  12288 against U = 13824 at b = 24, so the bound is nearly attained. Mutant (K < U/b): fails at every base.

## 7. Weakest steps, not covered, slips

- **Weakest steps (for the referee).** Theorem C case (d) for p ≥ 5 uses (−3/p) = (p/3) (standard); Theorem R's class
  count uses that λ₁ ± λ₂ are units mod p (λ₁ − λ₂ squares to −3, λ₁ + λ₂ = −3, p ≠ 3); Theorem T′ Step 2 at the
  primes of Λ uses e = 1 (true there by Theorem R); Step 5's counting inequality is used with real interval ends;
  Step 6 (iv) uses 4 < 7 ≤ p for the primes of Λ.
- **Not covered.** No Lean. The data of §5 is exact through Theorem C (checked against definition-only programs at
  every b ≤ 26 and by direct scans of two witnesses), not an element-by-element enumeration beyond b = 26. Part 2's
  data is exhaustive only for b ≤ 26 (s ≤ 2): at s = 3 the window graph has 10⁹–10¹¹ pairs per base and no product
  structure, and I did not write the C search. The constant 18.72 is not optimised (data: ≤ 1).
- **Slips.** (1) The targeted test of Theorem C first computed valuations by repeated division of numbers of a million
  bits and was far too slow; stopped twice (my PIDs 23401/23403, then 23751/23752), fixed (one divisibility test; the
  constructed valuations), and the base 2·19⁴ dropped. (2) Remark (1) first named b = 2¹² as a Y = {0} counterexample;
  there the ratio is 16 < 18.72; corrected to b = 2¹⁸ before hand-back. (3) A first draft of §5.3 said W-only
  rectangles are "10 to 100 times smaller" than congruence ones at s = 2; false at the prime bases 17, 19, 23 (no
  congruence rectangle there) and at b = 25 (factor 1.5); corrected. (4) The random test R hits (L)_p in only 126 of
  10,104 pairs; the targeted test T was added for that reason. (5) The mutant outputs of §2 were first only printed;
  rerun into `mut.out`.
