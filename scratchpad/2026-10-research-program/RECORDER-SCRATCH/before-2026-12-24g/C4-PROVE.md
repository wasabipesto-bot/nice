# C4A: conjecture 4, the positive side (report of assignment C4A)

Labels: [P] proved here, [C] computed (program and range), [J] judgement, [L] lead from elsewhere, not re-proved.

## State and next step

**Refereed and repaired, 2026-12-24 06:31 UTC** (report of the referee: `W3/REFEREE-C4-PROVE.md`, interim; every point
accepted; no statement changed other than at the places listed). Changed places, by line of this file: D1 §0
item 2 (l. 52) and §2 Proposition 2.1 (l. 122); D2 §2 Corollary 2.3 (l. 143 to 156); D3 §3.2 Proposition 3.2
(l. 193 to 198); D4 §3.1 (b) (l. 180), with no change to what §0, §3.4, §3.5 and §5 say about C4.2; D5 §5.1 R1
(l. 503) and R2 (l. 508); D6 §4.2 "What this gives" (l. 433); D7 §3.2 after Corollary 3.3 (l. 221), §4.2 Remark
(l. 413), §4.3 first paragraph (l. 443); remarks taken in: on Theorem K, §0 item 3 (l. 62) and §3.4 (l. 292); on
Proposition 4.1 (b), (c), §4.1 (l. 331).

State at 2026-12-24 06:31 UTC: **the report is complete; nothing is pending and nothing of mine runs on any machine.**

- **Written:** §0 (result in short), §1 (the pinned problem in formulas, Lemma 1.1), §2 (baselines), §3 (dense
  lists: C4.2, Propositions 3.1 and 3.2, Corollary 3.3, the table of exact counts for b ≤ 40, Theorem K), §4 (tree
  join; Lemma W with its exhaustive check for b ≤ 34 and the window identity, Theorem W′, Propositions W″ and W‴;
  exhibits at b = 64, 80, 97, 98, 100, 120, 128), §5 (routes and why each stops), §6 (what a Lean builder could
  take), §7 (weakest steps, not covered).
- **M4** (`justin@mayalaran`, folder `w3-c4a` in the lease folder that `W3/BRIEF.md` names): two runs of `count_small`. The first (bases 7 to 21, under a
  second) ran in the foreground of the call that compiled the program, at `nice -n 19`, at about 05:33:30 UTC
  (my call was issued at 05:33:26); it was not detached and its PID was not recorded; the busy count had been
  read (0) at 05:30:49. The second: PID 6227, started 2026-12-24 05:33:40 UTC (from `date -u` in the starting
  call; busy count 0 read in its own call at 05:33:35), ended by itself after base 40 (1,483 s for that base).
  Outputs copied to `W3/c4a/`. Nothing runs.
- **eventeo** (folder `~/research/w3-c4a/`): six runs, one at a time, each at `nice -n 19` with the
  start time from `date -u` in the starting call: PID 36904 from 05:37:37 UTC, PID 38340 from 05:41:38 UTC,
  PID 42614 from 05:50:40 UTC, PID 44796 from 05:57:22 UTC, PID 45940 from 06:00:11 UTC, PID 46788 from
  06:02:50 UTC. All ended, outputs copied to `W3/c4a/`; hold file `~/research/keep-up.w3-c4a` removed (last time
  06:05 UTC). Nothing runs.
- **ivory:** only runs of a second or less (the self-test of `pinned.py` for b ≤ 13, `exhibit.py` at b = 44, 48
  with small caps, `lemma_w_check.py` at eight bases up to 25, `window_identity_check.py`). Nothing runs.
- **Files** (`W3/c4a/`): `pinned.py` (pinned definitions transcribed, with the decomposition of §1 and its
  self-test); `count_small.c` with `small_7_21.txt`, `small_22_40.txt`; `count_check.py` with `check_7_21.txt`
  (the same counts from `pinned.py`); `exhibit.py` with `ex64_class.txt`, `ex80.txt`, `ex97_k1.txt`,
  `ex98_k1_all.txt` (`ex98_k1.txt`: first run, 300,000 pairs verified), `ex100.txt` (`ex100_ver300k.txt`: first
  run), `ex120.txt`, `ex128_k1.txt`; `lemma_w_check.py` with `lemma_w_7_34.txt`; `window_identity_check.py` with
  `window_identity.txt`.
- **Open for a successor:** Theorem K's window query (the dense kernel, §3.4, §5.1); a lower bound for the
  alive entries of the family of §4 for general b (it would turn §4.3 [J] into a theorem).

## 0. Result in short

Nothing here settles conjecture 4, and the dense regime is **not** closed. What is established:

1. **[P] §1.** `JoinPasses b x y` is the conjunction of four conditions of different kinds: (i) n = xB + y lies in
   one interval; (ii) x + y lies in a set of residues mod b − 1; (iii) the digit lists D(x) (of x alone) and E(y)
   (of y alone) have no repeat and are disjoint; (iv) the window value W(x, y) = ⌊n³/b^L⌋ mod B has no digit in
   D(x) ∪ E(y).
2. **[P] §2.** The trivial join and a mask join list the output at cost poly(b)·(1 + M + min(|X|·|Y|, 2^b·M + Q)),
   Q the number of pairs with (i), (ii), (iii). So, where 2^b ≤ M^(1−δ), the pinned bound can only fail on inputs
   with more than b^k·M^(2−δ) such pairs of which less than a share b^(−k) passes the window; for shorter lists
   the disjointness (iii) is a second, separate cost.
3. **[P]/[L]/[C] §3.** For dense lists the exponent δ is not what the conjecture asks: where Z ≥ M^(2−δ) the bound
   reads "at most 3C·b^k operations per listed pair", and the mask join misses it by the window factor Q/Z, which
   is (b/(b − 4s))^s = e^(0.051·b) in the model and is measured here exactly for b ≤ 40. C4.2 lists the pairs passing
   half of the window; its output term is then larger than Z by e^(Θ(b)), and its cost formula loses every saving
   at window width 2s/3. A reduction (Theorem K): a per-suffix *window query* at cost |A|^(1−δ₀) + output gives
   the pinned bound for every input with M ≥ b²·4^b. That query is the open kernel of the dense regime; Theorem K
   does not reduce conjecture 4 as a whole to it (the inputs with b^(k′/δ) < M < b²·4^b and many forced-compatible
   pairs stay uncovered).
4. **[P] §4.** An explicit product family of valid lists, of sizes about b^(s/2−2) each, on which **every** pair
   fails `JoinPasses` for one reason: a single digit a is both the leading digit of n² (a forced digit) and the
   top window digit (Lemma W, Theorem W′). On sublists of it Z = 0 while any algorithm that tests the window pair
   by pair on the forced-compatible pairs (the tree join) pays Q. [C] exhibits at b = 64, 80, 97, 98, 100, 120, 128.
5. **[J] §5.** The routes tried for the kernel and why each stops.

## 1. The pinned problem in formulas

**Notation (whole report).** b ≥ 2; L = ⌊(b + 3)/5⌋ (`rootLen b`); s = ⌊L/2⌋; e = L − 2s ∈ {0, 1}; B = b^s;
U = b^(L−s) = b^(s+e); N = b^(L+s) = U·B². `JoinInput b X Y` says: X and Y have no repeats, U/b ≤ x < U for
x ∈ X, y < B for y ∈ Y. For such a pair put n = xB + y; then b^(L−1) ≤ n < b^L and (x, y) ↦ n is a bijection of
[U/b, U) × [0, B) onto [b^(L−1), b^L). M = max(|X|, |Y|), Z = |`joinOutput b X Y`|; |Y| ≤ B and |X| < U ≤ b·B.
Small cases: 2 ≤ b ≤ 6 gives L = 1, s = 0, B = 1 (Y ⊆ {0}, no forced digit, no window); 7 ≤ b ≤ 11 gives s = 1.

**Definitions.**
- E(y) = `lowDigits b (y²) s ++ lowDigits b (y³) s` (2s digits, zeros included).
- D(x) = `commonTop b ((xB)²) ((xB+B−1)²) s ++ commonTop b ((xB)³) ((xB+B−1)³) s` (at most 2s digits).
- λ(n) = `len b (n²) + len b (n³)`; n_lo = the least n ≤ b^L with λ(n) ≥ b, n_hi = the least n ≤ b^L with
  λ(n) ≥ b + 1 (each equal to b^L if there is none).
- R_b = {r ∈ [0, b − 1) : r² + r³ ≡ b(b − 1)/2 (mod b − 1)} (for b = 2 the modulus is 1 and R_2 = {0}).
- W(x, y) = ⌊n³/b^L⌋ mod B.

**Lemma 1.1 [P].** For b ≥ 2 and (x, y) with U/b ≤ x < U, y < B: `forcedDigits b x y = E(y) ++ D(x)`,
`joinWindow b x y` is the list of the digits `dig b W(x,y) i`, i < s, and `JoinPasses b x y` holds if and only if

- (i) n_lo ≤ n < n_hi;
- (ii) (x + y) mod (b − 1) ∈ R_b;
- (iii) D(x) has no repeat, E(y) has no repeat, and no digit occurs in both;
- (iv) no element of D(x) or E(y) is a digit `dig b W(x,y) i`, i < s.

*Proof.* `dig b m i = ⌊m/b^i⌋ mod b` depends only on m mod b^(i+1). (a) n ≡ y (mod B), so n^j ≡ y^j (mod B) for
j = 2, 3, and for i < s the digit i depends only on the residue mod B: `lowDigits b (n^j) s = lowDigits b (y^j) s`.
With s, B, n as in the definition of `forcedDigits` this gives `forcedDigits b x y = E(y) ++ D(x)`. A concatenation
has no repeat exactly when each part has none and the parts share no element: `Nodup` ⟺ (iii).
(b) `dig b (n³) (L+i) = ⌊n³/b^(L+i)⌋ mod b = ⌊⌊n³/b^L⌋/b^i⌋ mod b`, and for i < s this depends only on
⌊n³/b^L⌋ mod B = W. So the window is the digit list of W and the third clause of `JoinPasses` is (iv).
(c) `A b = sieveRoots b 2 3` is the set of n < b^(rootBound b 2 3) with λ(n) = b and n² + n³ ≡ b(b−1)/2
(mod b − 1). For b ≥ 2, `rootBound b 2 3 = (b−2)/5 + 1 = ⌊(b+3)/5⌋ = L`, and n < b^L holds. λ is nondecreasing, so
{n < b^L : λ(n) = b} = [n_lo, n_hi). Since B ≡ 1 (mod b − 1), n ≡ x + y, and n² + n³ ≡ r² + r³ for
r = (x + y) mod (b − 1). So n ∈ A b ⟺ (i) ∧ (ii). ∎

**[C]** `W3/c4a/pinned.py` (the pinned definitions transcribed) has both forms; its self-test compares `join_passes`
with the four conditions on every valid pair of the bases 2 to 13 (3,997 pairs, 45 passing): agreement.

**Sizes [P].** |E(y)| = 2s, |D(x)| ≤ 2s, so at most 4s ≤ 2L ≤ (2b + 6)/5 forced digits. Every integer that occurs
(n³ < b^(3L), the squares and cubes of xB and xB + B − 1, addresses up to a constant times M·b) has at most
c·b·log₂ b bits; n_lo and n_hi are found by bisection with at most L·log₂ b + 1 evaluations of λ.

**Cost convention.** "Cost" is counted in operations (arithmetic, comparison, read, write) on integers and
addresses of at most c·b·log₂ b bits; each costs at most c′·b·log₂ b on the pinned machine (`Machine.lean` charges
1 plus the bit lengths an instruction touches). "poly(b)" is a factor C·b^k with absolute constants. Sorting M
keys costs poly(b)·M, because log₂ M ≤ b·log₂ b. As in C4.2, the algorithms below are given in writing with an
operation count; **no RAM program and no proof of `RunsWithin` is supplied** for any of them. With that proviso
their statements carry [P].

## 2. Baselines: what is settled without any idea

**Proposition 2.1 (trivial join) [P].** Testing every pair with Lemma 1.1 lists `joinOutput` at cost
c₁·b^(k₁)·(1 + M + |X|·|Y|) (the term M: if one list is empty the product is 0, but a program that reads its
input, or moves it out of the cells where the output is written, still spends up to M). So, for δ ≤ 1 (then
M ≤ M^(2−δ)), the pinned bound (with k ≥ k₁ + k′ and C = 2c₁) holds on every input with
|X|·|Y| ≤ b^(k′)·(1 + M^(2−δ) + Z), in particular whenever M ≤ b^(k′/δ). ∎

Call x *alive* if D(x) has no repeat, y alive if E(y) has no repeat; H(x), G(y) ⊆ {0, …, b−1} are then the digit
sets, kept as b-bit masks. Let

  **Q = #{(x, y) ∈ X × Y : (i), (ii), (iii)}** (the *forced-compatible* pairs), so Z ≤ Q ≤ |X|·|Y|.

**Proposition 2.2 (mask join) [P].** `joinOutput` can be listed at cost c₂·b^(k₂)·(1 + M + K·|Y| + Q), where
K ≤ min(|X|, (b − 1)·2^b) is the number of distinct keys (H(x), x mod (b − 1)) of alive prefixes.

*Algorithm.* Compute D(x) for each x, drop the dead ones, sort the others by (H(x), x mod (b−1), x); a *class* is a
maximal run with equal key (H_c, r_c). For each y: compute E(y), skip if dead; compute the range
[⌈(n_lo − y)/B⌉, ⌈(n_hi − y)/B⌉) of the x with (i). For each class c with H_c ∩ G(y) = ∅ and
(r_c + y) mod (b − 1) ∈ R_b: find by binary search the entries of c in that range and, for each, compute W(x, y),
test (iv), and write the pair if it passes. *Correctness*: Lemma 1.1. *Cost*: per (y, c) a bounded number of
operations plus a binary search (≤ b·log₂ b steps); the pairs for which W is computed are exactly the pairs with
(i), (ii), (iii). ∎

**Corollary 2.3 [P].** Fix δ ∈ (0, 1) and k′. One program, the mask join of Proposition 2.2, meets the pinned
bound (with that δ and a suitable k, C) on every input that satisfies one of
- (a) |X|·|Y| ≤ b^(k′)·(1 + M^(2−δ) + Z) (in particular M ≤ b^(k′/δ), regime (i) of the brief; and every input
  whose shorter list has at most b^(k′)·M^(1−δ) entries);
- (b) 2^b ≤ M^(1−δ) and Q ≤ b^(k′)·(1 + M^(2−δ) + Z).

*Proof.* K ≤ |X| gives K·|Y| ≤ |X|·|Y|, and Q ≤ |X|·|Y|: the mask join costs at most
c₂·b^(k₂)·(1 + M + 2·|X|·|Y|) on every input, which on (a) is at most 4c₂·b^(k₂+k′)·(1 + M^(2−δ) + Z), because
M ≤ M^(2−δ). On (b), K·|Y| ≤ (b − 1)·2^b·M ≤ (b − 1)·M^(2−δ), and Q is bounded by hypothesis. The program makes no
test of (a) or (b) (condition (a) contains Z and could not be tested in advance): conjecture 4 asks for one
program, and this one serves both cases. ∎

So an input on which the mask join can fail the bound has **more than b^(k′)·M^(2−δ) forced-compatible pairs, of
which less than a share b^(−k′) passes the window**, or lies in the range b^(k′/δ) < M < 2^(b/(1−δ)) (regime (iii)).

The whole content of conjecture 4 beyond bookkeeping is therefore the window condition (iv) applied to many
forced-compatible pairs at once (dense lists, §3), and the disjointness (iii) when 2^b cannot be paid (§4 and the
other assignment, C4B).

## 3. Dense lists: what C4.2 gives, what the pinned statement asks, and the open kernel

### 3.1 C4.2 and what it lacks, exactly

**[L] C4.2** (`contrib/lumen/window-list/NOTES.md` in the public working copy; referee reports
`contrib-checks/pr155/CHECK-A.md`, `CHECK-B.md`: "proved as stated, in writing"). Replace `joinWindow` by the w cube
digits at positions L + o, …, L + o + w − 1 (0 ≤ o, o + w ≤ s) and keep everything else of `JoinPasses`. For
inputs with M ≥ B^(19/20) the pairs passing this test are listed at cost poly(b)·(1 + M^(2−δ) + Z_w), δ = 1/16 for
o = 0, w ≤ s/2 and δ = 1/40 for w ≤ s/3; Z_w is the number of pairs passing the **shortened** test. Its cost before
simplification is poly(b)·(1 + M·T + M·2^b·√(U·b^w·d) + Z_w) with d = b^⌈(e+o+w)/2⌉.

What it lacks for the pinned statement:

- **(a) The window, and this is not a matter of parameters.** Z_w ≥ Z, and no inequality bounds Z_w by
  poly(b)·(M^(2−δ) + Z) (§3.3: the ratio is e^(Θ(b)) in the model, measured below). **[P]** (arithmetic on its cost
  formula) For o = 0 the term M·2^b·√(U·b^w·d) is at least M·2^b·U, more than the trivial join, as soon as
  w + ⌈(e + w)/2⌉ ≥ s + e, in particular for every w ≥ (2s + e)/3. So its cost bound gives no saving beyond about
  two thirds of the window, and what it lists is Z_w, not Z.
- **(b) Density in the sense M ≥ B^(19/20) for the larger list.** It assumes only max(|X|, |Y|) ≥ B^(19/20) and
  nothing else about either list (its notes: "holes anywhere, or one very short list"). Its work per suffix and
  class is a function of U (the whole range of prefixes), not of |X|, which is why the larger list must be that
  long. Inputs with **both** lists shorter than B^(19/20) are outside it.
- **(c) The range of b.** The factor 2^b is absorbed by M^(1/100) only for ln b ≥ 729.6 (referee A).
- **(d) No RAM program** (the same holds for everything in this report).

### 3.2 For dense lists the conjecture asks for polynomial cost per listed pair; δ plays no role

**Proposition 3.1 [P].** Let C, k, δ be the constants of a program satisfying the pinned statement. On every input
with Z ≥ max(1, M^(2−δ)) its cost is at most 3C·b^k·Z. ∎ (C·b^k·(1 + M^(2−δ) + Z) ≤ 3C·b^k·Z.)

**Proposition 3.2 [P].** Let b ≥ 12 (so L ≥ 3), n ∈ A b, and suppose `MiddleUsesLeftover b n` (the property of
conjecture 3). Then `JoinPasses b x y` for the pair x = ⌊n/B⌋, y = n mod B (so n = xB + y), which is a valid
pair: U/b ≤ x < U and y < B.

*Proof.* First n ≥ b^(L−1): if n < b^(L−1) then len(n²) ≤ 2L − 2 and len(n³) ≤ 3L − 3, so
λ(n) ≤ 5L − 5 < 5L − 3 ≤ b and n ∉ A b. With n < b^L (Lemma 1.1 (c)) this gives U/b ≤ x < U. So len(n²) ≥ 2L − 1
and len(n³) ≥ 3L − 2. The low parts of `forcedDigits` are the digits of
n² and of n³ at positions 0, …, s − 1. If the squares of the ends xB ≤ n ≤ xB + B − 1 have the same length ℓ and
agree in their top c digits, then n² has length ℓ and the same top c digits (⌊·/b^(ℓ−c)⌋ is monotone); so the third
part of `forcedDigits` is the list of the digits of n² at positions ℓ − 1, …, ℓ − c for some c ≤ s, and
ℓ − c ≥ 2L − 1 − s ≥ s. Likewise the fourth part is the list of the digits of n³ at positions ℓ₃ − 1, …, ℓ₃ − c′,
c′ ≤ s, with ℓ₃ − c′ ≥ 3L − 2 − s ≥ 2L (because L − s = ⌈L/2⌉ ≥ 2). So `forcedDigits` lists digits of n² at
distinct positions and digits of n³ at distinct positions below L or from 2L on: a sub-multiset of
`cubeExterior b n`, which has no repeat. The window positions L, …, L + s − 1 lie in [L, 2L), so every window
digit is in `cubeMiddle b n`, hence not in the exterior, hence not a forced digit. ∎

**Corollary 3.3 [P from two leads].** *Leads:* [L1] the outside theorem that settles conjecture 3 (`conj3`: for
b ∈ ℬ = {2^k : k ≥ 3, 4 ∤ k}, b ≥ B₀, at least e^(−0.85b)·|A_b| roots have `MiddleUsesLeftover`; our readings are
in `Z3/`, not re-read here); [L2] |A_b| ≥ b^(L−2) for admissible b ≥ 128 (`W2/C24-ASSESSMENT.md`, Lemma 3).
*Statement:* if conjecture 4 holds with constants δ ≤ 1, C, k, then for every b ∈ ℬ with
b ≥ max(B₀, 128, e^(9/δ)) the program, run on the complete lists X = [U/b, U), Y = [0, B), lists all
Z_b ≥ e^(−0.85b)·b^(L−2) passing pairs at cost at most 3C·b^k·Z_b.

*Proof.* By Proposition 3.2 and the leads, Z_b ≥ e^(−0.85b)·b^(L−2). M < U = b^(s+e), so
M^(2−δ) < b^(L+e−δ(s+e)). It suffices that δ(s + e)·ln b ≥ (2 + e)·ln b + 0.85b; since s + e = ⌈L/2⌉ ≥ (b−1)/10,
it suffices that ln b·(δ(b−1)/10 − 3) ≥ 0.85b. For ln b ≥ 9/δ the left side is at least 0.9(b − 1) − 27/δ, and
0.05b ≥ 0.9 + 27/δ holds because b ≥ e^(9/δ) ≥ 18 + 540/δ for δ ≤ 1. Then Proposition 3.1. ∎

So on the lists of the actual search (complete, or complete after the end tests) the pinned conjecture says:
**the n ∈ A_b whose up to 4s forced end digits are distinct and absent from the s cube digits above position L can be
listed in b^(O(1)) operations each.** The "subquadratic exponent" has content only where
M^(2−δ) ≥ Z, which for lists of generic pass rate ρ = Z/M² = e^(−Θ(b)) means M ≤ ρ^(−1/δ) = e^(O(b)/δ): regimes (i)
and (iii) [J: the rate is the model's; Corollary 3.3 is the proved instance].

### 3.3 The window factor Q/Z

The mask join (Proposition 2.2) costs poly(b)·(2^b·M + Q); the pinned bound on dense lists is poly(b)·Z. The
missing factor is Q/Z.

**[J] (uniform-digit model).** A forced-compatible pair has f ≤ 4s distinct forced digits; each of the s window
digits avoids them with probability 1 − f/b, so Q/Z ≈ (b/(b − 4s))^s when f = 4s, which tends to
(5/3)^(b/10) = e^(0.0511·b). Passing only the lowest w window digits: Z_w/Z ≈ (b/(b − 4s))^(s−w).

**[C] Complete lists, exact** (`W3/c4a/count_small.c`, unsigned 128-bit integers, run on the M4, output
`small_7_21.txt`, `small_22_40.txt`, copies in `W3/c4a/`; for 7 ≤ b ≤ 21 the same counts were recomputed from
`pinned.py` by `count_check.py` on eventeo: identical lines; every base 7 ≤ b ≤ 40 was run; the bases not listed
(7, 11, 15, 16, 19, 21, 23, 26, 27, 31, 35, 36, 39) have no n ∈ A_b in the valid range, so Q = Z = 0;
"low w" = the pairs counted in Q whose lowest w window digits avoid the forced digits, so low s = Z):

| b | s | pairs \|X\|·\|Y\| | n ∈ A_b | Q | low 1 | low 2 | low 3 | Z | Q/Z | (b/(b−4s))^s |
|---|---|---|---|---|---|---|---|---|---|---|
| 8 | 1 | 56 | 2 | 1 | | | | 1 | 1.00 | 2.00 |
| 9 | 1 | 72 | 5 | 1 | | | | 1 | 1.00 | 1.80 |
| 10 | 1 | 90 | 24 | 15 | | | | 13 | 1.15 | 1.67 |
| 12 | 1 | 1,584 | 33 | 8 | | | | 5 | 1.60 | 1.50 |
| 13 | 1 | 2,028 | 36 | 26 | | | | 23 | 1.13 | 1.44 |
| 14 | 1 | 2,548 | 62 | 35 | | | | 27 | 1.30 | 1.40 |
| 17 | 2 | 78,608 | 483 | 195 | 149 | | | 106 | 1.84 | 3.57 |
| 18 | 2 | 99,144 | 1,112 | 279 | 204 | | | 136 | 2.05 | 3.24 |
| 20 | 2 | 152,000 | 10,638 | 3,493 | 2,472 | | | 1,784 | 1.96 | 2.78 |
| 22 | 2 | 4,919,376 | 80,406 | 18,957 | 13,044 | | | 8,950 | 2.12 | 2.47 |
| 24 | 2 | 7,630,848 | 98,707 | 19,021 | 12,953 | | | 8,830 | 2.15 | 2.25 |
| 25 | 2 | 9,375,000 | 1,606,456 | 385,284 | 264,670 | | | 181,836 | 2.12 | 2.16 |
| 28 | 3 | 4.65·10⁸ | 5,749,318 | 890,198 | 588,118 | 389,357 | | 257,760 | 3.45 | 5.36 |
| 29 | 3 | 5.74·10⁸ | 5,939,393 | 958,702 | 625,719 | 409,254 | | 267,919 | 3.58 | 4.96 |
| 30 | 3 | 7.05·10⁸ | 34,095,592 | 4,830,125 | 3,225,284 | 2,154,505 | | 1,440,075 | 3.35 | 4.63 |
| 32 | 3 | 3.33·10¹⁰ | 150,656,514 | 14,147,033 | 9,209,519 | 6,002,775 | | 3,916,638 | 3.61 | 4.10 |
| 33 | 3 | 4.13·10¹⁰ | 511,951,689 | 54,583,247 | 35,505,729 | 23,107,305 | | 15,053,150 | 3.63 | 3.88 |
| 34 | 3 | 5.10·10¹⁰ | 873,354,282 | 95,758,887 | 62,744,216 | 41,126,086 | | 26,972,781 | 3.55 | 3.69 |
| 37 | 4 | 3.42·10¹² | 24,600,244,252 | 1,705,496,684 | 1,096,081,257 | 705,010,680 | 453,857,670 | 292,412,598 | 5.83 | 9.64 |
| 38 | 4 | 4.23·10¹² | 17,332,034,847 | 1,227,165,225 | 788,870,405 | 507,407,878 | 326,549,798 | 210,274,923 | 5.84 | 8.90 |
| 40 | 4 | 6.39·10¹² | 475,622,126,676 | 28,612,606,975 | 18,586,091,270 | 12,077,797,715 | 7,851,658,676 | 5,106,191,437 | 5.60 | 7.72 |

Within one value of s the ratio of the measured Q/Z to the model column rises towards 1 as b grows (0.64 at
b = 28 to 0.96 at b = 34 for s = 3; 0.60, 0.66, 0.73 at b = 37, 38, 40 for s = 4; at the first bases of each s
the lists D(x) have fewer than 2s entries [J]). From one s to the next the measured Q/Z rises by the factor of
one more window digit: about 1.2, 2.1, 3.6, 5.7 for s = 1, 2, 3, 4. Each further window digit removes a share 0.34 to 0.36 of the survivors at s = 3, 4 (the
columns low 1, low 2, …); the model with f = 4s predicts 4s/b = 0.35 to 0.43 there. Extrapolated by the model [J]: 16.8 at
b = 64, 165 at b = 100, 1.5·10²² at b = 1000. The filter of C4.2 (lowest ⌊s/2⌋ digits) leaves
low 2/Z = 2.41 at b = 37, 38 and 2.37 at b = 40.

### 3.4 The reduction: a window query is all that is missing for dense lists

**Window query WQ.** Input: b; a b-bit mask F; a suffix y < B; a range [x′, x″); a sorted array A of distinct
prefixes in [U/b, U). Output: the x ∈ A ∩ [x′, x″) such that no digit of W(x, y) (positions 0, …, s − 1) is in F.

**Theorem K [P].** Suppose there are δ₀ ∈ (0, 1], c, k₀ and an algorithm that, after preprocessing an array A at
cost at most c·b^(k₀)·|A|^(2−δ₀), answers each query on A at cost at most c·b^(k₀)·(1 + |A|^(1−δ₀) + out), out the
size of the answer. Then `joinOutput` is listed, for every valid input, at cost at most
c′·b^(k′)·(1 + (b·2^b)^(δ₀)·M^(2−δ₀) + Z); in particular the pinned bound holds with δ = δ₀/2 on every input with
M ≥ b²·4^b.

*Proof.* Form the classes of Proposition 2.2 (keys (H, r); K ≤ min(|X|, (b−1)·2^b) classes with sorted arrays
A_c) and preprocess each: Σ_c |A_c|^(2−δ₀) ≤ M^(2−δ₀). For each alive y and each class c with H_c ∩ G(y) = ∅ and
(r_c + y) mod (b−1) ∈ R_b, ask WQ with F = H_c ∪ G(y), the range of (i), and A_c. By Lemma 1.1 the answers are
exactly the passing pairs, each once. The queries cost at most
c·b^(k₀)·(|Y|·K + |Y|·Σ_c |A_c|^(1−δ₀) + Z), and Σ_c |A_c|^(1−δ₀) ≤ K^(δ₀)·|X|^(1−δ₀) (Hölder), K ≤ K^(δ₀)·|X|^(1−δ₀).
If M ≥ b²·4^b then (b·2^b)^(δ₀) ≤ M^(δ₀/2). ∎

This is the precise form of "for dense lists a factor 2^b is affordable": it is affordable **given the query**.
It is not a reduction of conjecture 4 as a whole to the window query: Theorem K and Corollary 2.3 together leave
the inputs with b^(k′/δ) < M < b²·4^b that have many forced-compatible pairs, where the factor (b·2^b)^(δ₀) is not
absorbed by a power of M.
C4.2 supplies the query only for the cut window and with |A|^(1−δ₀) replaced by a power of U. For the full window
nothing known answers WQ faster than out·e^(Θ(b)) even for A the whole range (§5). Conversely, by Corollary 3.3
the pinned conjecture implies an amortised form of it on the complete lists.

### 3.5 Where the dense regime stands after this section

- **[P]** True problem, all valid inputs: cost poly(b)·(1 + 2^b·M + Q) (Proposition 2.2).
- **[L]** C4.2 as a first filter, M ≥ B^(19/20): cost poly(b)·(1 + M^(2−1/16) + Z_(⌊s/2⌋)), with the true forced
  digits, A_b, and the lowest ⌊s/2⌋ window digits; the survivors are then tested one by one.
- **Open:** replace Z_(⌊s/2⌋) (or Q) by Z. The factor between them is e^(Θ(b)) [J model; C for b ≤ 40], the
  bound allows b^(O(1)). No statement of the form "dense regime of conjecture 4 proved" can be recorded.

## 4. Lists of intermediate size: the tree join, and a family on which the window is decided at once

### 4.1 The tree join and its cost

**Definition.** The prefix trie has the leading digit strings of the x ∈ X as nodes; a node (an interval of
prefixes) carries the common leading digits, capped at s, of the squares and of the cubes of the ends of its
interval. The suffix trie has the trailing digit strings of the y ∈ Y as nodes; a node of depth j carries the
bottom j digits of y² and of y³. The *tree join* walks the product of the two tries, abandons a pair of nodes as
soon as the digits carried by the two nodes together show a repeat, and at a pair of leaves (x, y) tests (i),
(ii) and the window (iv). (The search's present overlap join is of this kind.)

**Proposition 4.1 [P].** (a) The certificate of a node is a sublist of the list D(x), resp. E(y), of every leaf
below it; hence no pair of nodes above a pair (x, y) with (iii) is abandoned, and the tree join reaches at least
every pair with (iii): at least Q window tests when the tests (i), (ii) are applied first, and at most
(s + e + 1)(s + 1)·|X|·|Y| pairs of nodes in all. (b) More generally any algorithm that evaluates the window
separately for each pair with (i), (ii), (iii) costs at least Q. (c) Consequently such an algorithm meets the
pinned bound on a family of inputs only if Q ≤ C·b^k·(1 + M^(2−δ) + Z) there.

*Proof.* (a) A suffix node of depth j fixes y mod b^j, hence the bottom j digits of y² and y³, which are among
the entries of E(y) (j ≤ s). A prefix node is an interval [x′B, x″B + B − 1] containing [xB, xB + B − 1]; if the
squares (cubes) of its ends have equal length and agree in their top c digits, so do the squares (cubes) of xB
and xB + B − 1 (monotonicity, as in Proposition 3.2), and the cap s is the same: the node's list is a prefix of
the corresponding part of D(x). A sublist of a list without repeats has none, and sublists of disjoint lists are
disjoint. The number of node pairs: each leaf pair has at most (s + e + 1)(s + 1) pairs of ancestors. (b), (c)
hold by the definition of the class of algorithms they speak about; they are not lower bounds for any algorithm
outside that class (one that decides the window for many pairs at once), and none is claimed. ∎

So the worst case of the tree join over arbitrary valid lists is governed by Q, and the question of the brief
becomes: are there valid lists with Q large and Z small? On complete lists Q/Z is the window factor of §3.3. The
next subsection gives lists with **Z = 0**.

### 4.2 Lemma W: a product family on which one digit is forced and in the window, for every pair

Let b ≥ 7 (so s ≥ 1), h = ⌈(s + e)/2⌉, g = s + e − h = ⌊(s + e)/2⌋, and for integers x, y ≥ 0

  ψ(x, y) = (3·x·y²·B + y³)/N  (N = b^(L+s) = U·B²).

**Lemma W [P].** Let a ∈ {1, …, b − 1}, κ ∈ {0, 1}, U/b ≤ x < U, y < B, and assume
- (W1) b^h divides x;
- (W2) a·b^(2L−1−κ) ≤ (xB)² and (xB + B − 1)² < (a + 1)·b^(2L−1−κ);
- (W3) a/b ≤ ψ(x, y) − ⌊ψ(x, y)⌋ < (a + 1)/b.

Then a is the first entry of D(x) and a = `dig b (n³) (L+s−1)`, the top digit of the window. So (iv) fails and
`JoinPasses b x y` is false.

*Proof.* By (W2) the two squares lie in [a·b^(ℓ−1), (a+1)·b^(ℓ−1)) with ℓ = 2L − κ: both have length ℓ and leading
digit a, so `commonTop b ((xB)²) ((xB+B−1)²) s` begins with a (s ≥ 1), and a ∈ `forcedDigits` by Lemma 1.1.
Next, n³ = x³B³ + 3x²yB² + 3xy²B + y³. By (W1), b^(2h) | x² with 2h ≥ s + e, so U | x²; hence N = U·B² divides
3x²yB² and x³B³. So n³ ≡ 3xy²B + y³ = N·ψ (mod N), i.e. n³ = qN + r with r = N·(ψ − ⌊ψ⌋). Then
`dig b (n³) (L+s−1)` = ⌊n³/(N/b)⌋ mod b = (qb + ⌊rb/N⌋) mod b = ⌊b·(ψ − ⌊ψ⌋)⌋ = a by (W3). ∎

**[C] Lemma W, exhaustively at small bases** (`W3/c4a/lemma_w_check.py`, eventeo, output `lemma_w_7_34.txt`).
For every base 7 ≤ b ≤ 34: every prefix with (W1) and with (W2) for some a and some κ ∈ {0, 1} (3,578 prefixes
in all; none for b ≤ 11, where no multiple of b^h lies in [U/b, U)), and every suffix y < B: 118,119,118 pairs
scanned, 3,594,046 of them with (W3). On all of these the pinned `commonTop` begins with a, the pinned
`dig b (n³) (L+s−1)` is a, and the pinned `JoinPasses` is false: 0 violations. Both values of κ occur at every
base from 12 on. 3,889 of these pairs satisfy (i), (ii), (iii): pairs removed by the window alone.

**Corollary (the window as a fractional part) [P].** If b^h divides x, then for every y < B

  W(x, y) = ⌊B·(ψ(x, y) − ⌊ψ(x, y)⌋)⌋.

*Proof.* As in the proof of Lemma W, n³ = qN + r with r = N·(ψ − ⌊ψ⌋). Since N = b^L·B,
W = ⌊n³/b^L⌋ mod B = ⌊r/b^L⌋ = ⌊B·(ψ − ⌊ψ⌋)⌋. ∎

So on prefixes x = b^h·x″ the whole window is the s-digit expansion of the fractional part of
3·x″·y²/(b^g·B) + y³/N, a form linear in x″. *Example [P]:* if 3 | b and s + e ≥ 2, the prefix x = U/3 is a
multiple of b^h, and for every y with y² < B: ψ = (y² + y³/(U·B))/B with y³ < U·B, so **W(x, y) = y²**; the
window digits are then the low s digits of y², which are the first s entries of E(y): every such pair fails (iv)
(s ≥ 1). [C] `W3/c4a/window_identity_check.py` (ivory, under a second, output `window_identity.txt`): the
identity and W = y² hold with the pinned definitions at b = 12, 15, …, 39, 60, 99, 120, 300 for x = U/3 and all
y with y² < B (the first 3,000 of them at b ≥ 60).

**Theorem W′ (rectangles) [P].** Let a, κ be as above, x₀ ≤ x₁ multiples of b^h in [U/b, U) that both satisfy
(W2), y₀ ≤ y₁ < B, and k an integer with k + a/b ≤ ψ(x₀, y₀) and ψ(x₁, y₁) < k + (a + 1)/b. Put
X = {x ∈ [x₀, x₁] : b^h | x}, Y = [y₀, y₁]. Then `JoinInput b X Y`, every pair of X × Y satisfies (W1) to (W3),
and `joinOutput b X′ Y′` is empty for all sublists X′ ⊆ X, Y′ ⊆ Y.

*Proof.* (W2) for x₀ and x₁ gives it for every x between them (both squares increase with x). ψ is nondecreasing
in x and in y, so k + a/b ≤ ψ(x, y) < k + (a + 1)/b on the rectangle: ⌊ψ⌋ = k and (W3). Lemma W. ∎

**Proposition W″ (sizes) [P].** Let s ≥ 6 (that is b ≥ 57) and a ∈ {1, …, b − 1}. There are x₀, y₀ such that
Theorem W′ applies with κ = 0 to X = {x₀ + i·b^h : 0 ≤ i < I}, Y = {y₀ + j : 0 ≤ j < J},

  I = ⌊b^(g−3/2)/108⌋,  J = ⌊b^(s/2−5/4)/72⌋  (both at least ⌊b^(s/2−2)/108⌋).

*Proof.* (1) For κ = 0, (W2) holds if U·√(a/b) ≤ x and x + 1 ≤ U·√((a+1)/b) (because xB + B − 1 < (x+1)B).
This interval has length U/(√b·(√(a+1) + √a)) − 1 ≥ U/(2b) − 1 and lies in [U/b, U). Let x₀ be the least multiple
of b^h that is ≥ U·√(a/b); then x₀ + i·b^h satisfies (W2) for 0 ≤ i ≤ b^(g−1)/2 − 2.
(2) For x < U, y < B: ψ(x, y+1) − ψ(x, y) = (3x(2y+1)B + 3y² + 3y + 1)/N ≤ 6(y + 1)/B (use x < U, N ≥ B³,
3y² + 3y + 1 ≤ 3(y+1)² ≤ 3(y+1)·B). And ψ(x₀, y) − ψ(x₀, y′) ≥ 3(x₀/U)(y² − y′²)/B ≥ 3(y² − y′²)/(√b·B) for
y ≥ y′.
(3) Put y_s = ⌈b^(s/2)⌉, y_t = ⌈2·b^(s/2+1/4)⌉. Then y_t² − y_s² ≥ 2·b^(s+1/2), so ψ(x₀, ·) increases by at least 6
between y_s and y_t, in steps of at most 6(y_t + 1)/B ≤ 18·b^(1/4−s/2) ≤ 1/(4b) (as b^(s/2−5/4) ≥ 72 for s ≥ 6,
b ≥ 57). So some y₀ ∈ [y_s, y_t] and some integer k have k + (a + 1/4)/b ≤ ψ(x₀, y₀) ≤ k + (a + 1/2)/b.
(4) For 0 ≤ j < J and any x < U: ψ(x, y₀ + j) − ψ(x, y₀) ≤ (J − 1)·18·b^(1/4−s/2) < 1/(4b) (all y here are below
3·b^(s/2+1/4)). For 0 ≤ i < I and y ≤ 3·b^(s/2+1/4): ψ(x₀ + i·b^h, y) − ψ(x₀, y) = 3·i·y²/(b^g·B) ≤ 27·i·b^(1/2−g)
< 1/(4b). And I − 1 ≤ b^(g−1)/2 − 2 (g ≥ 3). Hence ψ(x₁, y₁) < k + (a + 1/2)/b + 1/(2b) = k + (a+1)/b. ∎

**Remark [P] (the family inside A_b).** With κ = 0 every n = xB + y of the family has len(n²) = 2L. If a³ ≥ b
then n ≥ b^L·√(a/b) gives n³ ≥ b^(3L−1), λ(n) = 5L; if (a+1)³ ≤ b then b^(3L−2) < n³ < b^(3L−1), λ(n) = 5L − 1.
So (i) holds on the whole family when b ≡ 0 (mod 5) and a³ ≥ b, or b ≡ 4 (mod 5) and (a+1)³ ≤ b.
With κ = 1 every n of the family has len(n²) = 2L − 1 and b^(L−1)·√a ≤ n < b^(L−1)·√(a+1). If a³ ≥ b² then
b^(3L−2) ≤ n³ < b^(3L−1) (as (a+1)^(3/2) ≤ b^(3/2)), λ(n) = 5L − 2; if (a+1)³ ≤ b² then n³ < b^(3L−2),
λ(n) = 5L − 3. So (i) holds on the whole family when b ≡ 3 (mod 5) and a³ ≥ b², or b ≡ 2 (mod 5) and
(a+1)³ ≤ b². (For b ≡ 1 (mod 5), λ ≤ 5L = b − 1 and A_b is empty.) Condition (ii) holds on the sublists with
x ≡ r₁, y ≡ r₂ (mod b − 1), (r₁ + r₂) mod (b − 1) ∈ R_b.

**Proposition W‴ (sizes for κ = 1) [P].** Let s ≥ 8 (that is b ≥ 77) and a ∈ {1, …, b − 1}. There are x₀, y₀
such that Theorem W′ applies with κ = 1 to X = {x₀ + i·b^h : 0 ≤ i < I}, Y = {y₀ + j : 0 ≤ j < J},

  I = ⌊b^(g−2)/108⌋,  J = ⌊b^(s/2−3/2)/72⌋  (both at least ⌊b^(s/2−5/2)/108⌋).

*Proof.* The proof of W″ with these changes. (1) For κ = 1, (W2) holds if U·√a/b ≤ x and x + 1 ≤ U·√(a+1)/b.
This interval has length U/(b·(√(a+1) + √a)) − 1 ≥ U/(2b^(3/2)) − 1 and lies in [U/b, U). With x₀ the least
multiple of b^h that is ≥ U·√a/b, x₀ + i·b^h satisfies (W2) for 0 ≤ i ≤ b^(g−3/2)/2 − 2. (2) The step bound is
unchanged; x₀/U ≥ 1/b gives ψ(x₀, y) − ψ(x₀, y′) ≥ 3(y² − y′²)/(b·B). (3) With y_s = ⌈b^(s/2)⌉,
y_t = ⌈2·b^(s/2+1/2)⌉: y_t² − y_s² ≥ 2·b^(s+1), so ψ(x₀, ·) increases by at least 6 between them, in steps of at
most 6(y_t + 1)/B ≤ 18·b^(1/2−s/2) ≤ 1/(4b) (as b^(s/2−3/2) ≥ 72). So y₀ ∈ [y_s, y_t] and k exist as before.
(4) All y that occur are below 3·b^(s/2+1/2) < B. For j < J: ψ(x, y₀ + j) − ψ(x, y₀) ≤ (J − 1)·18·b^(1/2−s/2) < 1/(4b).
For i < I: ψ(x₀ + i·b^h, y) − ψ(x₀, y) = 3·i·y²/(b^g·B) ≤ 27·i·b^(1−g) < 1/(4b). And I − 1 ≤ b^(g−3/2)/2 − 2
(g ≥ 4, b ≥ 77). ∎

**What this gives.** On X′ × Y′ ⊆ X × Y (X′, Y′ any sublists of residue classes as above) the output is empty
by a one-line reason, the same for all pairs, while the tree join tests the window of every pair with (iii):
cost Q(X′, Y′), Z = 0. The family has at least ⌊b^(s/2−2)/108⌋ entries on each side for κ = 0 and ⌊b^(s/2−5/2)/108⌋ for κ = 1
(s ≥ (b − 6)/10). **[P]** Where ⌊b^(s/2−2)/108⌋ ≥ 2^(b/(1−δ)), the κ = 0 rectangle has room for lists of every
size in regime (iii) (b^(k′/δ) < M < 2^(b/(1−δ))); as s/2 − 2 ≥ (b − 46)/20, that inequality holds for all large b
(an estimate of the threshold: ln b ≈ 20·ln 2/(1 − δ), b ≈ e^(14/(1−δ))), and at no base of the exhibits of §4.3.
**[J]** Whether enough alive entries of one residue class remain in the rectangle there is not proved (§4.3).
Lemma W is also a first case in which condition (iv) is decided for a whole
rectangle at once: when U | x² the window is the digit string of the fractional part of the smooth function ψ.

### 4.3 Exhibits by exact computation

`W3/c4a/exhibit.py` builds the rectangle of Theorem W′ with exact integer tests of its hypotheses (from the chosen
x₀, y₀: J is the largest with ψ(x₀, y₀ + J − 1) < k + (a + 3/4)/b, then I is the largest allowed by (W2) and
ψ(x₁, y₁) < k + (a + 1)/b; so I is maximal for that J, and J is not maximal in general: at the three κ = 1
rectangles, b = 97, 98, 128, one more suffix still satisfies the hypotheses, as the referee found,
`W3/c4a-ref/exhibit_hyp.txt`; nothing below depends on it), checks the conclusion of Lemma W on the four corners and 20,000
random pairs with the pinned definitions, takes the sublists X′ (one residue class mod b − 1, D(x) without repeat)
and Y′ (one class, E(y) without repeat), counts the pairs with disjoint digit sets, and evaluates the pinned
`JoinPasses`, `A b` and `Nodup` on them. Run on eventeo.

All seven runs: Lemma W held on the four corners and 20,000 random pairs of the rectangle (0 violations), and on
the forced-compatible pairs of the sublists the pinned evaluation gave: all in A_b, all with `forcedDigits`
Nodup, **`JoinPasses` true on 0**. X′ = the alive prefixes of one residue class mod b − 1 (the first 6,000 of them
at b = 97, 100, 120, 128; at b = 98 the whole class, 5,703 alive of 30,311), Y′ likewise. κ = 0 at b = 64, 80, 100,
120 (b ≡ 4, 0 mod 5) and κ = 1 at b = 98, 128 (b ≡ 3 mod 5) and b = 97 (b ≡ 2 mod 5): all four residues of b
mod 5 with A_b nonempty occur. The digits a admitted by the script for (i) are exactly those of the Remark
(a ≥ 5 at b = 120, a ≥ 22 at b = 98, a ≥ 26 at b = 128, a ≤ 20 at b = 97).

| b | s, e, h | a | rectangle I × J | \|X′\| × \|Y′\| (scanned) | Q = pairs with (i), (ii), (iii) | share | pinned `JoinPasses` true | file |
|---|---|---|---|---|---|---|---|---|
| 64 | 6, 1, 4 | 2 | 4,215 × 5,278 | 24 × 29 (67, 84) | 42 | 6.0 % | 0 of 42 | `ex64_class.txt` |
| 80 | 8, 0, 4 | 42 | 173,559 × 89,274 | 671 × 207 (2,197, 1,130) | 4,946 | 3.6 % | 0 of 4,946 | `ex80.txt` |
| 100 | 10, 0, 5 | 52 | 34,175,844 × 17,583,389 | 6,000 × 6,000 (34,705, 68,557) | 447,056 | 1.24 % | 0 of 447,056 | `ex100.txt` |
| 120 | 12, 0, 6 | 62 | 8,551,040,761 × 4,400,259,890 | 6,000 × 6,000 (51,641, 75,524) | 168,403 | 0.47 % | 0 of 168,403 | `ex120.txt` |
| 97 (κ = 1) | 10, 0, 5 | 11 | 6,247,201 × 150,120,347 | 6,000 × 6,000 (30,990, 49,912) | 397,176 | 1.10 % | 0 of 397,176 | `ex97_k1.txt` |
| 98 (κ = 1) | 10, 0, 5 | 60 | 2,940,179 × 45,178,507 | 5,703 × 6,000 (30,311, 56,060) | 344,014 | 1.01 % | 0 of 344,014 | `ex98_k1_all.txt` |
| 128 (κ = 1) | 13, 0, 7 | 77 | 969,470,999 × 206,470,107,526 | 6,000 × 6,000 (178,228, 95,018) | 85,699 | 0.24 % | 0 of 85,699 | `ex128_k1.txt` |

Rectangles: b = 64: x₀ = 777472966656, step 64⁴, y₀ = 69,340; b = 80: x₀ = 1215624806400000, step 80⁴,
y₀ = 20,219,447; b = 100: x₀ = 72111025510000000000, step 100⁵, y₀ = 4,920,401,638; b = 120:
x₀ = 6408850993361989632000000, step 120⁶, y₀ = 1,466,016,621,663; b = 98: x₀ = 6458182399399614240, step 98⁵,
y₀ = 14,570,032,152; b = 128: x₀ = 169732496226263291637268480, step 128⁷, y₀ = 85,306,441,310,597; b = 97:
x₀ = 2521401183801991113, step 97⁵, y₀ = 9,181,752,343 (k = 0 in all seven).

The search for sublists in which *every* pair has (iii) found only small ones (2 × 2, 4 × 3, 3 × 7, 3 × 3, and 4 × 3, 5 × 3, 3 × 3 at b = 97, 98, 128):
on these lists the share of forced-compatible pairs among pairs of alive entries is a few per cent, the model
rate for disjoint digit sets. So the exhibit is: **Z = 0, and the tree join performs Q = 447,056 window tests on
two lists of 6,000 entries at b = 100** (Q ≈ 0.012·|X′|·|Y′|: quadratic in the list length with a constant that
depends on b only). The rectangle is far from exhausted by these sublists: at b = 100 the two residue classes
hold about 59,700 alive prefixes and 15,500 alive suffixes at the scanned shares [J: extrapolated], and there
are 99 × 8 admissible pairs of classes.

**[J] Large b.** Measured above: alive shares 0.36 (prefixes) and 0.35 (suffixes) at b = 64, 0.31 and 0.18 at
b = 80, 0.17 and 0.09 at b = 100, 0.12 and 0.08 at b = 120; among pairs of alive entries the share with disjoint
digit sets was 6.0 %, 3.6 %, 1.24 %, 0.47 % (uniform-digit model (1 − 2s/b)^(2s): 8.3 %, 2.8 %, 1.15 %, 0.47 %). At the
κ = 1 bases: alive shares 0.19 and 0.12 at b = 97, 0.19 and 0.11 at b = 98, 0.034 and 0.063 at b = 128; disjoint
share 1.10 %, 1.01 %, 0.24 % (model 0.99 %, 1.04 %, 0.27 %). If, as in the model, these shares are e^(−cb) for large b (c ≈ 0.094 for
4s distinct digits in all, of which about 0.045 for the disjointness alone), then on sublists X′, Y′ of alive
entries of size M the tree join costs e^(−0.045b)·M² against the allowed C·b^k·(1 + M^(2−δ)): it fails as soon as
M^δ ≥ C·b^k·e^(0.045b), and the family has room for M up to about b^(s/2−2) (b^(s/2−5/2) for κ = 1). By pigeonhole on the at most 4^b
pairs of masks there are then also sublists X″, Y″ with **all** pairs forced-compatible and
|X″|·|Y″| ≥ 4^(−b)·Q(X′, Y′). What is not proved: any lower bound on the number of alive prefixes and suffixes in
the family for general b (that is a statement about the middle digits of y³ for half-length y and about the
digits of (x/b^h)² and (x/b^h)³; no soft argument gives it).

## 5. Routes tried for what remains open, and why each stops [J unless marked]

### 5.1 The window query on the whole range of prefixes (the dense kernel)

Wanted: for a suffix y and a mask F, the prefixes x (of a class, or all) whose window W(x, y) has no digit in F,
at cost b^(O(1)) per answer or |A|^(1−δ₀) in all. The answers are a share (1 − |F|/b)^s = e^(−Θ(b)) of the range.

- **R1, classes on which the window is constant (C4.2).** [J] (model and order-of-magnitude counts) On average
  U/B = b^e prefixes share a full window value for a given y, so classes of constant full window are single
  prefixes; with the lowest w digits the classes are progressions, their number per suffix is about
  √(U·b^w·d), and the saving is gone at w ≥ (2s + e)/3 (the arithmetic of §3.1 (a), labelled there). What is
  listed is Z_w.
- **R2, linearisation in the upper half of x.** [P] (this congruence only) With t = ⌈(s + e)/2⌉ and
  x = x′ + b^t·x″: n³ ≡ n₀³ + 3n₀²·B·b^t·x″ (mod N), n₀ = x′B + y, because (B·b^t)² ≡ 0 (mod N). [J] (the rest of
  this item: counts of the uniform model) For fixed (y, x′) the window is
  the top s digits of an arithmetic progression of b^(s+e−t) ≈ √U terms modulo b^(2s+e−t). There are about √U
  points for B cells: a descent on the window digits from the top with a lattice-point test per cell visits
  about (b − |F|)^(s/2) cells per (y, x′) before the cells hold single points, i.e. U·(1 − |F|/b)^(s/2) per suffix,
  against U·(1 − |F|/b)^s answers. Half of the exponent of the window factor is saved, the other half is not.
  The count is from the uniform model of cell occupancy; it agrees with the limit of R1.
- **R3, both halves of x free (no linearisation).** The window is then the top s digits of a quadratic polynomial
  in x′, x″ modulo a power of b with a genuine cross term 6n₀·B²·b^t·x′x″. Splitting into two lists and asking
  for sums in a union of (b − |F|)^s intervals costs more than R2 (only s/4 digits are populated per list).
- **R4, counting instead of listing.** Bilinear exponential-sum bounds for n³/N over X′ × Y′ give counts, not
  lists. By my arithmetic (not checked further): with a completion bound of the shape (|X′|·|Y′|·B)^(1/2) for
  the bilinear sums and the bound (b − |F|)^(s/2) for the ℓ¹-norm of the normalised Fourier transform of the
  digit-restricted set (Cauchy–Schwarz digit by digit), the error exceeds the main term (1 − |F|/b)^s·|X′|·|Y′|
  on every box inside [U] × [B]. Not pursued.
- **R5, smooth rectangles (Lemma W).** When U | x² the window is the digit string of the fractional part of
  ψ(x, y), a polynomial with small derivatives. By the computation of Proposition W″ with a target of length
  b^(−w) instead of 1/(4b), the rectangles of alive suffixes on which the top w window digits are constant have
  about b^(s−2w+O(1)) pairs: for w = 1 the family of §4, single pairs from w ≈ s/2 on. For general x the phase
  n³/N moves by 3x²/U (mod 1) per unit step of y, which is not small. So the rectangle structure decides whole
  blocks of pairs only on a thin set of prefixes and only for the top digits.

Common reason: every method above certifies a set of pairs through at most about (2s + e)/3 window digits at a
time, and the pairs that survive j digits number Q·(1 − f/b)^j, which exceeds Z by e^(Θ(b)) unless j ≥ s − O(log b).
A method within the pinned bound on dense lists has to resolve all s window digits for many pairs at once. This
is the listing face (O) of `C2/ASSESSMENT.md` §1.2 for one third of the middle digits, with the alphabet
restriction "avoid F" in place of "complete a permutation".

### 5.2 Structure in regime (iii) beyond a general disjointness join

- **The tries** are what the tree join uses; by §4 its cost is Q whatever the output.
- **The families {H(x)} and {G(y)}.** For gcd(6y, b) = 1 the digit j of y² and of y³ is an affine bijective
  function of digit j of y once the lower digits are fixed (`C2/ASSESSMENT.md` Lemma 3 [L]); so the lists E(y) of
  the b^s suffixes are as free as a triangular law allows, and an arbitrary sublist Y is an arbitrary subfamily. I
  found no property of an arbitrary subfamily (bounded VC-type dimension, a small biclique cover of the
  disjointness graph, a useful order) that would make "H(x) ∩ G(y) = ∅" easier than for general sets of size 2s
  in a universe of b digits. Whether hard instances can be embedded with the window neutralised is the question
  of assignment C4B (`W3/C4-REFUTE.md`), not answered here.
- **The window on sparse lists.** Lemma W shows that (iv) alone defeats pair-by-pair methods on lists of any
  size up to b^(s/2−2), with (iii) holding on a share of the pairs that depends on b only. On those lists an
  algorithm that knows Lemma W answers at once; I see no general device that finds such rectangles in arbitrary
  lists (R5).

## 6. For a Lean builder

The two regimes did not close, so there is no program statement to hand over. What could be formalised from
this report, in decreasing order of usefulness:
1. Lemma 1.1 as stated (an `iff` between `JoinPasses b x y` and (i) to (iv), for U/b ≤ x < U, y < B), with
   `forcedDigits b x y = E y ++ D x` and `joinWindow b x y = (List.range s).map (dig b (W x y))`.
2. Lemma W: under (W1), (W2), (W3), `¬ JoinPasses b x y`; its corollary W = ⌊B·frac ψ⌋ for b^h | x; and Theorem W′ (`joinOutput b X′ Y′ = []` on
   rectangles). Both are finite arithmetic (divisibility, monotonicity, one division with remainder).
3. Proposition 3.2: `MiddleUsesLeftover b n → n ∈ A b → 12 ≤ b → JoinPasses b x y` for n = x·b^s + y.
The algorithmic statements (Propositions 2.1, 2.2, Theorem K) would each need a RAM program and a proof of
`RunsWithin`; none is written.

## 7. Weakest steps, what was not covered

- **Weakest step of what is labelled [P]:** the operation counts of Propositions 2.1, 2.2 and Theorem K are in
  the word model described in §1, not `RunsWithin` proofs; the constants of Propositions W″ and W‴ (108, 72, s ≥ 6, s ≥ 8) were
  derived by hand (W″ re-derived a second time, W‴ once) and the hypotheses of Theorem W′ are what the script tests exactly (the script's I, J are
  larger than the proposition's because it uses the exact conditions). Corollary 3.3 rests on two leads that were
  not re-read here ([L1] the outside proof of conjecture 3, [L2] Lemma 3 of `W2/C24-ASSESSMENT.md`).
- **Not proved:** any bound poly(b)·(M^(2−δ) + Z) for the true window beyond Corollary 2.3; any lower bound on a
  RAM; the failure of the tree join for large b as a theorem (it needs a lower bound on the number of alive
  entries of the family of §4, or an upper bound for Z on complete lists; §4.3 [J]).
- **Not covered:** C4.2's argument was not re-derived (taken as [L] with its two referee reports; referee B's
  report was not read, only A's); the Lean file of C4.2 was not looked at; the file of
  assignment C4B (`W3/C4-REFUTE.md`) held only its State section when last read (05:53 UTC), so nothing of it
  is used and its reduction is not assessed; the uniform-digit model figures (0.0511, 0.094, 0.045) are model arithmetic,
  compared with exact counts only for b ≤ 40 and on the family at the seven bases of §4.3.
