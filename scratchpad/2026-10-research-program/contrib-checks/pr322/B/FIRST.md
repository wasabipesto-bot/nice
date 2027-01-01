# FIRST.md, referee B, pull request 322 (`clean-step`), written before reading any contributed proof

Sources read so far: `paired-heads/TRANSFER.md` §§1 to 4, the entry C4.37, issue 321, and the STATEMENTS and
DEFINITIONS (no proof bodies) of the seven modules, of 320's `delta`, `clean`, `cost`, `Redraw.paired`, and the
recorded definitions `Bins.digits`, `ok`, `apart`, `address`, `combine`, `Idx`, `nodes`, `torus`, `curve`,
`window`, `sample`, `empirical`, `splitIndex`, `level`, `Shift.digits`.

## 1. The record's A_i

Word for word (§1): "Take integer base b, I = [1/2, 3/4) and a uniform point t = (j + ξ)/N ∈ I for integer j,
arbitrary 0 ≤ ξ < 1 and real N > 0. Let A_i be the probability that the first i fractional digits of each of
t², t³ are jointly distinct and in Z ⊆ [0, b) ∩ ℤ. Use floors at terminating expansions."

My symbols. W = {j ∈ ℤ : 1/2 ≤ (j + ξ)/N < 3/4} (left end closed, right end open); t_j = (j + ξ)/N; no further
shift. For x ∈ [0, 1) and k ≥ 1 the k-th fractional digit is δ_k(x) = ⌊b^k x⌋ mod b (the floor convention: a
terminating expansion is read with trailing zeros, never with trailing b − 1). The word of t at depth i is the
2i letters δ_1..δ_i of t² and δ_1..δ_i of t³, leading zeros kept (a zero digit is the letter 0). "Clean" at
depth i, alphabet Z: the 2i letters are pairwise distinct (across and within the two numbers) and each lies in
Z. A_i = #{j ∈ W : clean}/#W. Since t ∈ [1/2, 3/4), t² ∈ [1/4, 9/16), t³ ∈ [1/8, 27/64): integer parts 0.

Lean reading (definitions only): `full b i t` = (⌊b^i t²⌋.toNat, ⌊b^i t³⌋.toNat); `readPair b i u` =
`Bins.digits b i u.1 u.2`, position j ∈ [0, 2i) reads (u.1 if j even, u.2 if j odd) / b^(j/2) mod b; so position
2k reads δ_(i−k)(t²), position 2k+1 reads δ_(i−k)(t³): units first, i.e. the LAST fractional digit first; the low
i digits of ⌊b^i x⌋ are exactly δ_1..δ_i (x ∈ [0,1)), leading zeros kept since the width is fixed at i.
`letters` = the image set; `passAt` = 1 iff letters ⊆ Z and #letters = 2i (⇔ injective word). `prob` = sum over
`window ξ N (1/2) (1/4)` = Ico ⌈N/2 − ξ⌉ ⌈3N/4 − ξ⌉ of passAt at (j + ξ)/N, divided by the count. For N > 0
this is W exactly. So `prob b i Z N ξ` = A_i, for any real ξ (wider than the record's 0 ≤ ξ < 1, harmless), the
order of reading irrelevant (a set is tested). Lean's 0/0 = 0 for an empty window (not the record's case).

## 2. p_i and the ratio

p_i = (z)_(2i)/b^(2i), z = #Z, (z)_k = z(z−1)…(z−k+1). (z)_(2i) = (z)_(2i−2)·(z−2i+2)(z−2i+1). Hence, when
p_(i−1) ≠ 0, i.e. z ≥ 2i − 2: p_i/p_(i−1) = (z−2i+2)(z−2i+1)/b², which is 0 for z ∈ {2i−2, 2i−1}. When
z < 2i − 2, p_(i−1) = p_i = 0 and the ratio is 0/0 (undefined; 0 under Lean's convention). `factor b z (i−1)` =
(z −ℕ 2(i−1))·(z −ℕ 2(i−1) −ℕ 1)/b² = L·max(0, L−1)/b², L = max(0, z − 2i + 2). Expectation: factor = ratio
whenever the ratio is defined (z ≥ 2i − 2); z ≥ 3b/4 with 2i ≤ b/5 is sufficient, not necessary. Only place of
difference: z < 2i − 2 (ratio undefined, factor 0), and Z ⊄ [0, b) (then #Z is not the count of usable letters;
excluded in Lean by `Z ⊆ range b`).

## 3. The recursion of §4 and what iteration needs

§4: |A_i − (p_i/p_(i−1))·A_(i−1)| ≪ 4^i·b^(−γi/2): main factor p_i/p_(i−1); error ABSOLUTE; implied constant may
depend on c, γ (§1: "Constants may depend on c, γ"); asserted for T ≤ i ≤ d, b large. Then "p_i ≥ 4^(−i)",
divide by p_i, sum 16^i·b^(−γi/2) over T < i ≤ d. Display (1) needs
Σ_(T<i≤d) |A_i/p_i − A_(i−1)/p_(i−1)| = Σ |A_i − (p_i/p_(i−1))A_(i−1)|/p_i = o(1): the RELATIVE error. A finite
one-step statement that can be iterated must: hold for every i in (T, d] with the same b, Z, N, ξ, d (so N's
lower bound must be in terms of d, not i); have a main factor exactly p_i/p_(i−1) (needs p_(i−1) > 0); have an
explicit error E_i with Σ E_i/p_i → 0, i.e. with p_i ≥ 4^(−i), E_i·4^i summable and small: b^(γ/2) > 16 at the
least. An absolute bound E_i ≥ 1 says nothing.

## 4. The counting identity

S a set of n letters in Z (clean word, n = 2(i−1)). Ordered pairs (a₁, a₂) ∈ [0, b)² keeping it clean: need
a₁, a₂ ∈ Z \ S and a₁ ≠ a₂. Count (z−n)(z−n−1) if z − n ≥ 2; 0 if z − n ∈ {0, 1} (natural subtraction gives
the same). The b diagonal pairs (a, a) always fail (they repeat a letter) and the pairs with a letter outside Z
or in S fail; all b² pairs are in the denominator, so the factor is over b², not b(b−1). Z empty: 0 (and no
clean word exists for n ≥ 1; for n = 0 the empty word is clean, count 0). If S is not clean (#S < n or S ⊄ Z),
every extension is not clean: 0 = choices·0. Needs Z ⊆ [0, b) (a letter of Z outside the digit range cannot be
drawn).

## 5. The digit identity

b^r x = ⌊b^r x⌋ + {b^r x}; times b^m: b^(r+m)x = b^m⌊b^r x⌋ + b^m{b^r x}; the first term is an integer, so
⌊b^(r+m)x⌋ = b^m⌊b^r x⌋ + ⌊b^m{b^r x}⌋ for every real x, integer b^r x included ({·} = 0). x ≥ 0 is used only to
pass to natural numbers (`toNat`): for x < 0, ⌊b^r x⌋ < 0 is clipped to 0. Example b = 2, r = m = 1,
x = −1/4: ⌊4x⌋.toNat = 0, but ⌊2{2x}⌋.toNat + 2⌊2x⌋.toNat = ⌊2·1/2⌋ + 0 = 1. Since ⌊b^m{·}⌋ < b^m, the pair
(high, low) is the `combine (b^m)` of the r-digit head and the m-digit tail, and the low m digits of the sum are
the tail, the next r the head (needs low < b^m). With R = b^r: `Shift.digits R t` = (⌊Rt²⌋, ⌊Rt³⌋) and
`address (b^m) (torus (curve R t))` = (⌊b^m{Rt²}⌋, ⌊b^m{Rt³}⌋): exactly the two parts.

## 6. Hypotheses without which the exact step fails (identity equal_gap; `step` itself has a huge bound)

- Denominator b(b − 1): the refreshed term of `delta` averages over all b² nodes with weight b^(−2); with
  b(b−1) the gap moves by choices·(1/(b(b−1)) − 1/b²)·prob_(i−1) ≠ 0. E.g. b = 2, Z = {0, 1}, i = 1: factor
  1/2 versus 1.
- A dropped leading zero of the cube: b = 2, i = 1: δ_1(t³) = 0 for all t (t³ < 27/64 < 1/2); dropping it
  leaves the one letter δ_1(t²), always clean: "A_1" = 1 instead of Pr(t ≥ 2^(−1/2)) ≈ 0.17.
- Closed window [1/2, 3/4]: b = 2, N = 4, ξ = 0, i = 1: half-open W = {2} (t = 1/2: digits 0, 0, not clean),
  A_1 = 0; closed adds t = 3/4 (t² = 0.1001₂, t³ = 0.011011₂: digits 1, 0, clean): 1/2. 320's `delta` is on the
  half-open sample, so the identity breaks.

## 7. Degenerate cases

i = 1: A_0 = 1 (empty word clean; `letters b 0` = ∅), factor z(z−1)/b² = p_1/p_0. r = 0: head empty, R = 1.
m = 0 in a generic lemma: address (b^0) of a torus point = (0, 0). `delta b m` with m = 0 uses m − 1 = 0 in ℕ:
at_split needs 0 < m. Z empty: prob_i = 0 (i ≥ 1), factor 0. Z = range b: clean = injective. #Z < 2i: A_i = 0
and factor(i−1) = 0 (L ≤ 1): both sides 0. b = 2: outside the range; generic lemmas should still hold.

## 8. Size (expectation before computing)

Range: 100γ < min(c, 1−4c) ≤ 1/5 ⇒ γ < 1/500 ⇒ i ≥ ⌈100/γ⌉ ≥ 50001, b ≥ 10d ≥ 10i ≥ 500010. Trivial bound:
prob ∈ [0,1], factor ∈ [0,1) ⇒ |gap| ≤ 1. 4^i·C₀·b^(−γi/2) < 1 ⇔ b > 4^(2/γ)·C₀^(2/(γi)) > 4^1000 ≈ 10^602.
Relative to p_i (p_i ≥ 4^(−i) when z ≥ 3b/4): needs about b^(γ/2) > 16, b > 2^(8/γ) > 10^1204.

## 9. Where a formal statement of this shape is weakest

The glue with 320 (the same sample and the same forbidden set in both terms; the refreshed letter being the
deepest pair; the combine convention of `Idx`); the identification factor = p_i/p_(i−1) (paper only); the size:
the bound is vacuous throughout any reachable range, and the error is absolute.
