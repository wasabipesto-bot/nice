# PR 170 (query-barrier), referee A

**State (2026-12-26 11:53 UTC):** FINISHED. Verdicts written (§0). Nothing of mine runs on the M4 or on ivory.

## 0. Verdict

**No gap, no counterexample.** Both statements: **PROVED AS STATED** (an implication from the hypothesis of
Theorem K, restricted, to a deterministic N^(2−δ₀/2)·polylog algorithm for bichromatic Orthogonal Vectors in
dimension C·log₂ N for every fixed C). Small slips only (§4). Lean not compiled by me.

- (1) **One fixed mask F = {1}**: proved as stated. Gadget built from the definition and tested exhaustively for
  d = 1 to 4 (340 pairs) and on 288 random pairs at d = 6, 8: every WQ answer set equals the orthogonal set.
- (2) **One fixed suffix y = b**: proved as stated. Tested exhaustively for d = 1 to 7 and on 400 random pairs at
  d = 12; the window formula W(x, b) = B/b + 3 + 6E + 3b held at every prefix.
- (3) The accounting (§3 of the text): correct; the conclusion "conditional on the (deterministic) OV conjecture,
  the WQ hypothesis of Theorem K fails, already in each restricted form" follows.
- The remark "even without the restrictions, C4.1 already gives this": correct ON the record of C4.1 as stated
  ("legal lists with every n in A_b, a pair listed iff ⟨u, v⟩ = 0", a common forbidden set as the mask); I did
  not re-read C4.1's construction.

**The sentence the record may state.** *Under the Orthogonal Vectors conjecture (deterministic form), the
hypothesis of Theorem K (`W3/C4-PROVE.md` §3.4: one algorithm, uniform in b, that for EVERY sorted array A of
distinct prefixes in [U/b, U) preprocesses at cost c·b^k₀·|A|^(2−δ₀) and answers every query at cost
c·b^k₀·(1 + |A|^(1−δ₀) + out)) is false, and stays false when every query has the mask {1}, or when every query
has the suffix y = b; the bases used grow with the dimension (b = 3c² + 9 with c ≈ 10d, resp. b = 40d + 102), e = 1,
and the arrays have at most 2^d ≤ N entries, far below b²·4^b.* It must NOT state: anything about conjecture 4
(true or false), a lower bound for the pinned join, or that Theorem K is wrong (it is a proved implication; only
its hypothesis is refuted conditionally). Every pair of both gadgets FAILS `JoinPasses` (forced square digits
repeat), so Z = 0 on them and they say nothing about actual lists.

## 1. The object and the cited definitions, beside our record

- **Window.** The text uses W(x, y) = ⌊(xB + y)³/(bB²)⌋ mod B, x ∈ [B, bB), y ∈ [0, B), s digits padded. Ours
  (`W3/C4-PROVE.md` §1): W = ⌊n³/b^L⌋ mod B, n = xB + y, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋, e = L − 2s, B = b^s, U = b^(s+e).
  At e = 1, b^L = bB² and [U/b, U) = [B, bB): the same object (W\*) at e = 1. In both gadgets b ≡ 2 (mod 10),
  s = (b − 2)/10, so ⌊(b+3)/5⌋ = 2s + 1, s is the pinned s and e = 1 (recomputed from b in my program, not taken
  from the text). n ≥ 2 holds (n ≥ B²).
- **WQ (§3.4).** Input b, a b-bit mask F, a suffix y < B, a range, a sorted array A of distinct prefixes in
  [U/b, U); output the x ∈ A ∩ range with no window digit in F. The text's paraphrase is exact: A arbitrary (not
  an alive class), F an input, full range used, no density cutoff. WQ does NOT test conditions (i)–(iii) of
  Lemma 1.1; gadget 1 satisfies (i) and (ii) anyway (n ∈ A_b), gadget 2 does not need them.
- **Theorem K's cost hypothesis** quoted exactly: preprocessing c·b^k₀·|A|^(2−δ₀), each query
  c·b^k₀·(1 + |A|^(1−δ₀) + out), δ₀ ∈ (0, 1]. The record's dense threshold M ≥ b²·4^b sits in the CONCLUSION of
  Theorem K, not in the hypothesis: the text says so, correctly.
- **C4.22 / Lemma R (C4.4).** Nothing here contradicts them: Lemma R concerns pointwise reductions to the actual
  join (an all-pass rectangle under `JoinPasses`); these gadgets reduce to WQ, which ignores forced digits, and
  every pair fails `JoinPasses`. The pinned bound pays for the output; on these inputs Z = 0. Consistent.

## 2. Statement (1): one mask, line by line

Parameters: c = 10d + 1 (+10 if 3 | c), b = 3c² + 9, s = (b − 2)/10.
- b ends in 2: c ≡ 1 (mod 10) ⇒ 3c² + 9 ≡ 2. ✓ b ≥ 372 (d = 1: c = 11). s ≥ (3(10d+1)² + 7)/10 = 30d² + 6d + 1
  ≥ 16d + 17 (difference 30d² − 10d − 16 ≥ 4). ✓
- Encoding: P at positions s−2d−2−2i (i < d), F₀ = f·b^(s−8d−8), f = b − 2 − |u| − c − d ∈ [0, b) (f ≥ 3c² + 7 −
  c − 2d > 0); Y at 2d+2+2j and the pad d − |v| at 4d+2; y = c + Y. Positions disjoint, digits < b, so x and y are
  injective in u, v; P + F₀ < b^(s−2d−1), y < b^(4d+3) < B. ✓
- Length: n ∈ [B², 2B²) ⇒ n² ∈ [B⁴, 4B⁴), n³ ∈ [B⁶, 8B⁶): lengths 4s+1, 6s+1, sum 10s + 2 = b, n < b^(2s+1). ✓
  Digit sum of n: 1 + |u| + f + c + d = b − 1 ⇒ n ≡ 0 (mod b − 1); b even ⇒ b(b−1)/2 ≡ 0. ✓ x ≡ −c − d (mod b−1)
  for every u. ✓ gcd(c, b) = gcd(c, 9) = 1. ✓ (So n ∈ A_b and n is a unit.)
- **The cut.** Exponents of x ≥ s − 8d − 8 ≥ (s+1)/2 ⇔ s ≥ 16d + 17 ⇒ bB | x², b | x. Then
  n³/(bB²) = B·(x³/b) + 3y·(x²/b) + [3y² + 3Py²/B + 3F₀y²/B + y³/B²]/b, the first two integers ≡ 0 (mod B). With
  Py²/B = H + R/B (H the nonnegative-exponent part): W = ⌊(T + ρ)/b⌋ mod B, T = 3(y² + H) ∈ ℤ,
  ρ = 3R/B + 3F₀y²/B + y³/B². ρ ≥ 0 and ρ < 1 ⇒ ⌊(T+ρ)/b⌋ = ⌊T/b⌋. ✓
- **ρ < 1.** R/B = Pc²/B + (negative-exponent part of 2cPY/B) < c²/b^(2d+1) + 2cd/(b² − 1): the coefficient at
  exponent −2k counts pairs with i − j = k, at most d. 3F₀y²/B < 3b^(s−8d−7+8d+6−s) = 3/b; y³/B² < b^(12d+9−2s)
  < 1/b. Sum < 1/b² + 6cd/(b²−1) + 4/b < 1 (c²/b < 1/3). ✓ (I recomputed each exponent.)
- **Coefficients of T.** All exponents of c², 2cY, Y², 2cPY/B, PY²/B are even (P/B carries −2d−2−2i, Y carries
  2d+2+2j or 4d+2): the exponent-1 coefficient is 0. ✓ Exponent 0: 3c² + 6cD = b − 9 + 6cD. ✓ Higher: each source
  contributes at most 2cd, d², 2cd, d² (Y's coefficient sum is d, so Y² and PY²/B coefficients ≤ d²; for 2cPY/B at
  exponent 2k: Σ_{j−i=k} u_i v_j + u_{d−k}(d − |v|) ≤ |v| + d − |v| = d). 3(4cd + 2d²) < 30cd + 3c ≤ b. ✓ Top
  exponent max(8d+4, 6d+2) = 8d+4 < s. ✓
- **The carry.** 6cD ≤ 6cd < b (c > 2d) and 6cD ≥ 9 iff D ≥ 1 (c ≥ 11): exponent 0 overflows exactly once iff
  D > 0; exponent 1 then holds the carry 0 or 1; nothing carries further. ⌊T/b⌋ < b^(8d+4) < B, so
  W = ⌊T/b⌋: digit 0 is 1_{D>0}, every other digit is a multiple of 3 (hence ≠ 1). ✓ So WQ(F = {1}, y(v), A = x(·))
  returns exactly the orthogonal u. ✓ The enlargement of the mask by non-multiples of 3 is right (there are
  about 2b/3 > 4s of them).
- **Negative control** ("square digits 1, 2 are zero"): n ≡ c (mod b⁴) and c² < b ⇒ digits 1..3 of n² are 0, E(y)
  repeats 0, every pair fails `JoinPasses`. ✓ (tested: all 628 pairs).

## 3. Statement (2): one suffix

s = 4d + 10, b = 10s + 2 = 40d + 102, h = s/2 = 2d + 5, E = Σ (i+1)u_i b^(h+i), x = B + 1 + E, y = b.
- Legal and injective ✓. E < b^(h+d) ≤ B/b² (h + d = 3d + 5 ≤ s − 2) ✓, B | E² (2h = s) ✓, b | E ✓.
- n³/(bB²) = x³·b^(s−1) + 3x² + 3b + 3b(1+E)/B + b²/B². x ≡ 1 (mod b) ⇒ x³b^(s−1) ≡ B/b (mod B) ✓;
  x² ≡ 1 + 2E (mod B) ✓; the fraction 3b(1+E)/B + b²/B² ≤ 3/b + 3b/B + b²/B² < 1 ✓; the sum
  B/b + 3 + 6E + 3b < B ✓, so W = B/b + 3 + 6E + 3b exactly.
- Digits: 3 at 0 and at 1, 6(i+1)u_i at h + i (6d < b, no carry), 1 at s − 1 (h + d − 1 = 3d + 4 < s − 1) ✓.
  F(v) = {6(i+1) : v_i = 1} ⊆ [6, 6d] misses {0, 1, 3} and is injective in i ✓. Answers = orthogonal u ✓.
- b | n ⇒ y² = b² has digits 0, 1 equal to 0: every pair fails `JoinPasses` ✓ (tested).

## 4. Accounting (§3 of the text) and slips

- One array A = {x(u)} (deduplicated, |A| ≤ N), one preprocessing, at most N queries with the full range. Empty
  case: N·polylog N + c₀b^k₀(N^(2−δ₀) + N + N^(2−δ₀)). The clock argument is sound: if an orthogonal pair exists,
  the query of its v has out ≥ 1, so either an answer appears or the empty-case budget is exceeded; if none
  exists every out is 0 and the run ends within budget. It needs only the constants c₀, k₀, δ₀ (fixed numbers) and
  a step counter (constant overhead). Deterministic iff the WQ algorithm is (Theorem K's is a worst-case bound).
- The base grows: b = Θ(d²) = Θ(C² log² N) in (1), Θ(C log N) in (2); integers have O(s·log b) = polylog N bits,
  inside the record's cost convention (c·b·log₂ b bits). b^k₀ = polylog N ⇒ O(N^(2−δ₀/2)) for every fixed C with
  the SAME exponent: this contradicts OVC (for every ε > 0 some C has no O(N^(2−ε)) algorithm) at ε = δ₀/2. ✓
  The hypothesis must hold for every b (it does as stated in §3.4); at a fixed base nothing follows.
- Model change: Theorem K counts operations on the pinned machine, the reduction uses a log-cost RAM; the two
  differ by poly(b) = polylog N factors. Not stated in the text; harmless (slip S1).
- S2: "Each coefficient is at most 2cd, by fixing a difference" — at positive exponents the pad term must be
  counted with the pairs; the bound d still holds (§2 above). Wording only.
- S3: the reduction needs the constants c₀, k₀ to be known to the OV algorithm; they are fixed numbers, so the
  algorithm exists; the text's "fixed upper bound" says this implicitly.
- S4: "3 ∤ c" is used only for the unit claim, not for the WQ answers (my mutant with c = 21: answers right,
  no pair a unit).

## 5. What was tested (my program, M4), what cannot be

`A/qtest.py` (my own, from the pinned definitions: L, s, e from b; W from n³; WQ by digit extraction), output
`A/qtest-out.txt`; run 11:51:55–11:52 UTC on the M4, `nice -n 19`, busy count 1 before the start, one look.
- Gadget 1: exhaustive d = 1..4 (b = 372, 2892, 2892, 5052; 340 pairs), random 144 pairs each at d = 6, 8
  (b = 11172, 24852): WQ answers = orthogonal set at every v; per pair: unit, λ(n) = b, sieve congruence,
  digit 0 = 1_{D>0} and the others multiples of 3, E(y) repeats: all pairs.
- Gadget 2: exhaustive d = 1..7, random 20 × 20 at d = 12: answers right, the window formula right at every x,
  E(y) repeats.
- Mutants: spacing 1 in gadget 1 breaks the answers (2 of 4 masks at d = 2, 6 of 8 at d = 3) ✓; h shifted down
  by 1 or 3 in gadget 2 breaks the window formula (4 resp. 7 of 8 prefixes) ✓ (answers still right at d = 3 by
  accident: the formula is a sufficient route, not the only one).
- **What data cannot show:** the reduction and the OV implication are asymptotic and conditional; the tests check
  the gadgets' arithmetic only. The statement is not EMPTY: it is about WQ on small arrays (|A| ≤ 2^d), exactly
  where Theorem K's hypothesis quantifies. The size bounds m·n ≤ (b−1)B, n ≤ B are irrelevant here (WQ is not a
  rectangle statement).

## 6. Lean file and check.py (read, not run)

Scan (rule 5): the only hit is three `#print axioms` lines; no `sorry`, `axiom` declaration, `native_decide`,
`#eval`, `IO`, `extern`, `macro` etc. Clean. **Lean not compiled by me.**
- `window`: for naturals with x = B + P + F, P·y² = H·B + R, bB | x², 3B(R + F·y²) + y³ < B², 3(y²+H)/b < B:
  (xB+y)³/(bB²) mod B = 3(y²+H)/b. This is the cut of §2 given the split and ρ < 1; it does NOT state the bound
  ρ < 1 for the gadget, the evenness of exponents, or anything about digits.
- `carry`: b = 3c² + 9, c ≥ 2, 10·dot < c ⇒ (3c² + 6c·dot + b²·tail)/b = 1_{dot≠0} + b·tail. The exponent-1
  coefficient being 0 is built in as the shape b²·tail; that tail's digits are multiples of 3 below b is NOT in
  Lean.
- `fixed`: B = bT, B | E², b | E, the two size bounds ⇒ ((1+B+E)B + b)³/(bB²) mod B = T + 3 + 6E + 3b. The formula
  of §3, without the digit reading.
- Not in Lean: the coefficient estimates, the encodings, the digit conclusions, the reduction, the accounting
  (the text says so). `check.py` read: it asserts the same facts as my program on the same ranges (with
  s = b//10, equal to (b−2)/10 here) and the spacing-1 control; I did not run it or copy it.

## 7. What it does to Theorem K as a route (high-value block, item 1)

Theorem K stays a proved implication. Its hypothesis, as recorded (arbitrary arrays, mask an input, no size
cutoff), is false under OVC: already by C4.1, and now even with one fixed digit as mask or with one fixed suffix.
So item 1's proving route "supply WQ" is closed in that form; a route through Theorem K needs a weaker query that
the OV gadgets do not reach: arrays only of size ≥ b²·4^b-type (here |A| ≤ 2^d ≪ 4^b), alive suffixes (E(y)
without repeats: every gadget suffix fails), true masks F = H_c ∪ G(y) of a real class, or an amortised bound over
the whole join. It says nothing about the truth of conjecture 4, nor about the pinned join on actual lists.

## 8. My slips

No rule breach known to me. Nothing under /tmp on ivory; computation on the M4 only, one process (PID recorded,
ended by itself). The brief's PLAN-file line is not written (today's rules forbid writing into a plan file).
