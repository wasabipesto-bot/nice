# Referee report on W3/C4-REFUTE.md (assignment C4B)

Labels: [P] proved here, [C] computed (program and range), [J] judgement, [L] lead from elsewhere.
Evidence: `W3/c4b-ref/`. I wrote none of the text under review and do not edit it. The pinned definitions are
used through my own transcription `W3/c4a-ref/ref_pinned.py` (written from the Lean text for the referee report
on C4-PROVE, `W3/REFEREE-C4-PROVE.md`).

## State and next step

State at 2026-12-24 07:23 UTC: **complete.** The M4 run (PID 8695, started 07:09:53 UTC) ended by itself (marker 07:13 UTC); `ov_recheck.out` copied to `W3/c4b-ref/`; `ps` on the M4 at 07:23 UTC shows nothing of mine. Slip recorded: that run was started without `nice -n 19` and reniced to the lowest priority 6 s later. Nothing of mine runs on ivory, eventeo or the M4. The author's repairs of 07:22 UTC are confirmed in §6, which holds the FINAL verdict table.

## 1. Verdicts, statement by statement

| Statement (author's label) | Against the pinned text | Verdict |
|---|---|---|
| §1 four-condition form | the same as Lemma 1.1 of C4-PROVE, which I refereed: exact | correct ([L] there, proved in C4-PROVE) |
| §2 checks [P] (degenerate bases, A_b empty for b ≡ 1 mod 5 and b ≡ 3 mod 4, `commonTop` of unequal lengths, empty lists, the exponent, layout and cost model, prose) | exact, with two exceptions | proved, after repairs D1 (δ > 1) and D2 (M = 0, δ = 2: a factor 2) |
| Lemma B1 [P] | `dig` exactly | proved as stated |
| Corollary B2 [P] | yes | proved as stated |
| Theorem B3 [P] | E(y) = lowDigits of y², y³ exactly | proved as stated |
| Example after B3 [P] | yes | proved (arithmetic re-done: |T| ≤ (b−1)/2 − 2s + 1, and (3b − 1)/10 ≥ 3b/10 − 1) |
| Remark (1) of §3 [P] | yes | proved (for s ≥ 2 as written; s = 1 also holds since b \| y² implies b \| y³) |
| Lemma T1 [P] | `commonTop` with `take s` exactly | proved as stated |
| §4 "\|D(x)\| ≤ 2s" [P] | yes | proved |
| Lemma W1 [P] (L even) | b^L = B² when L = 2s: exact | proved as stated |
| Smoothness bound of §5.3 [P] | uses W = ⌊B·frac ψ⌋, valid only for b^h \| x | the inequality is proved for all U/b ≤ x < U; the conclusion W(x, y+1) ≠ W(x, y) only after repair D3 (b^h \| x) |
| §5.2 zones [P] | yes | proved |
| §5.3 C4.1 bullet [P] (suffixes with y² < b^(s−2) fail clause 2; for H = 0 clause 3 fails on every pair) | yes | proved |
| Lemma R [P] | `JoinInput` for X₀, Y₀ holds (injectivity gives distinctness) | proved as stated |
| Proposition Q [P] (arithmetic on two hypotheses) | conj4's bound uses max(\|X\|,\|Y\|): correct reading | proved after repair D4 (distinct copies); numbers D5 |
| Proposition Q′ [P] | clause 2 = `Nodup` of `forcedDigits` | proved as stated (entropy arithmetic re-done, below) |
| Scope of Q, Q′ [P for the counting]: d ≤ ((b + 8)/10)·log₂ b | ℓ = ⌈L/2⌉ ≤ (b + 8)/10 | proved |
| Residue route (§8 (6)) [P] | (ii) is `DigitSumOK` via n ≡ x + y (mod b − 1) | proved (injectivity; bit count ((b − 12)/10)·log₂ b > N for N ≥ 2^11 with c ≥ 1 checked) |
| (Q), the narrowest open statement | — | stated correctly; it is the stopping point of the refutation side only (§4 below) |
| [C] 12, 13, 5, 0 of 243 orthogonal pairs pass at b = 57, 62, 82, 102 | — | reproduced with my transcription at all four bases (12, 13, 5, 0; and clauses 1 and 2 ⟺ orthogonal on all 1,024 pairs at each) |
| [C] γ = 0.0435, 0.047, 0.047 from the rates of `exp_rect.out` | — | arithmetic confirmed (−ln(108/1600)/62 = 0.0434, −ln(34/1600)/82 = 0.0470, −ln(13/1600)/102 = 0.0472) |

## 2. Defects, in reading order

**D1 (§2 "The exponent", last sentence).** "For δ ≥ 1 the bound still exceeds the cost of reading the input."
True for δ = 1 only: for 1 < δ < 2, C·b^k·M^(2−δ) is below M once M > (C·b^k)^(1/(δ−1)), and M can reach
b^(⌈L/2⌉) ≈ b^(b/10), which no fixed b^k absorbs. *Reach:* none (the section already reduces to δ ≤ 1). *Repair:*
"for δ ≤ 1".

**D2 (§2 "The exponent", first sentence).** "conj4 with δ implies it with every smaller δ′ > 0": at M = 0
(both lists empty) and δ = 2, Mathlib's 0^0 = 1 while 0^(2−δ′) = 0, so the bound with δ′ is C·b^k against
2C·b^k. *Repair:* "with δ′ and 2C". (A nit; nothing depends on it.)

**D3 (§5.3, smooth prefixes, the [P] after "The control does not reach the whole window").** The hypothesis is
written "for U/b ≤ x < U", but the conclusion W(x, y + 1) ≠ W(x, y) uses W = ⌊B·frac ψ⌋, the corollary of Lemma W,
which needs b^h | x. Without it the conclusion is false: [C] at b = 17, 20, 30, 40, 135 of 80,000 random (x, y)
with b ≤ y ≤ B/6 − 2 and x arbitrary have W(x, y + 1) = W(x, y) (`lemmas_check.txt`); with b^h | x, 0 of 5,490
(17 ≤ b < 200). The inequality 6/B < ψ(x, y+1) − ψ(x, y) < (6y + 6)/B ≤ 1 − 6/B itself is correct for all x in the
range (I re-did it: lower bound from x ≥ U/b and y ≥ b; upper from x < U and 3y² + 3y + 1 ≤ 3B² ≤ 3UB).
*Repair:* "for U/b ≤ x < U with b^h | x". *Reach:* none (the paragraph is about smooth prefixes).

**D4 (Proposition Q, "M = N·max(r₁, r₂)").** This needs the N·r₁ prefixes (and N·r₂ suffixes) to be distinct
entries; `JoinInput` demands distinct lists, so coinciding copies are merged and M can be smaller. Nothing in Q's
hypotheses excludes a prefix serving two vectors. *Repair:* add the hypothesis "copies of different vectors are
different entries" (and count r₁, r₂ as distinct copies). Under Q′'s hypothesis it holds automatically: Q′ proves
that the digit sets of D(x_(u,i)) differ for different u, and the same argument with the unit-vector prefixes
does it for E(y_(v,j)). So the combination Q + Q′ used in §0 item 3 and §6.2 stands.

**D5 (§6.2 "The numbers").** "γ between 0.0435 and 0.047 … for β = 1.385 between 19.6 and 23, for β = 5 between
5.4 and 6.4": with γ ∈ [0.0435, 0.047] the range is 21.3 to 23.0 (β = 1.385) and 5.9 to 6.4 (β = 5); 19.6 and 5.4
are the values for the model γ = 0.051. *Repair:* say the lower ends are the model's, or give 21.3 and 5.9.
(§0 item 3's "c < 21·δ/(2 − δ), respectively 5.9" uses γ ≈ 0.047 and is right.)

**D6 (§0 item 4, summary of Theorem B3).** Omits B3's hypotheses on y₀ (a unit with y₀² ≢ y₀³ mod b, both
outside T). *Repair:* add them. Wording only.

**D7 (§8 (Q), the sentence after it).** "If the answer is no, with sides bounded by a polynomial in b, then …":
the plain "no" already suffices (Lemma R's sides are 2^⌊d/2⌋ ≥ 2^(b^c) for some c > 0 when b ≤ poly(d) and b is
large); the added "with sides bounded by a polynomial in b" describes a stronger "no" and may be misread as a
needed hypothesis. *Repair:* drop it or say "(a fortiori if the sides are bounded by a polynomial in b)".

No defect found in Lemma B1, Corollary B2, Theorem B3, Lemma T1, Lemma W1, Lemma R, Proposition Q′, §5.2, the
scope count, or the residue route.

## 3. What I checked, and my computations

**Line by line.** B1: y² ≡ Y² + 2Yt·b^i (mod b^(i+1)) since 2i ≥ i + 1 (i ≥ 1), and the digit-i read-off with
Y² = q·b^i + r. B2: injectivity by 2(t − t′) ≡ 0 ≡ 3(t − t′); the map (σ′, κ′) ↦ 3y₀σ′ − 2κ′ is onto since
gcd(3y₀, 2, b) = 1, kernel of size b; (a), (b) via gcd(2y₀, b) = gcd(2, b), gcd(3y₀², b) = gcd(3, b); the
bijection y ↔ y² mod B for b prime to 6 follows digit by digit. B3: per element of F at most g₂ values of t for
the square digit and g₃ for the cube digit; coincidence y₀(3y₀ − 2)t ≡ c − c′ has 0 or g solutions; later digits
never change earlier ones (dig at i depends on y mod b^(i+1)). T1: the integers of length λ with leading digits P
form an interval. W1: ⌊n³/B²⌋ = x³B + 3x²y + ⌊(3xy²B + y³)/B²⌋, and ⌊α + β⌋ − ⌊α⌋ ∈ ⌊β⌋ + {0, 1}.
Lemma R: injectivity through e_j; U₀ ⟂ V₀. Q: union bound r₁r₂p ≥ 1/2; M^(2−δ) ≥ N^(2−δ)(2p)^(−(1−δ/2));
e^(βγd) = N^(βγc/ln 2); exponent below 2 ⟺ c < 2δ ln 2/(βγ(2 − δ)). Q′: zero vector ⇒ every D, E duplicate-free;
then clause 2 ⟺ disjoint sets; distinct sets per u via e_j; 2s ≤ L ≤ b/2; Σ_(k≤m) C(b, k) ≤ 2^(b·H(m/b));
H(1/5) = 0.721928, H′(1/5) = log₂ 4 = 2, m/b ≤ 1/5 + 3/(5b) gives 2^d ≤ 2^(0.72193b + 1.2), so
b ≥ (d − 1.2)/0.72193 ≥ 1.385d − 2 (margin at least 0.338 for every d ≤ 2000, `lemmas_check.txt`); with markers
d ≤ 2s ≤ (b + 3)/5. Scope: 2^d ≤ #prefixes < b^ℓ, ℓ = ⌈L/2⌉ ≤ (L + 1)/2 ≤ (b + 8)/10. Residue route: (ii)
depends on x + y mod (b − 1), so equal residues of x_u, x_u′ with u_j ≠ u′_j contradict separation at y_(e_j);
b ≥ 2^d + 1 ≥ N + 1 (c ≥ 1), and x ≥ b^(ℓ−1) has at least (ℓ − 1)·log₂ b ≥ ((b − 12)/10)·log₂ b bits, > N for
N ≥ 2^11 (at b = 2049: 203.7·11 = 2,241 > 2,048, and the left side grows faster than b). §2: A_b = ∅ for
b ≡ 3 (mod 4) because n²(n + 1) is even while b(b − 1)/2 is odd and b − 1 is even.

**[C] `lemmas_check.py`** (mine; ivory, 0.5 s; output `lemmas_check.txt`): B1 and the line of B2 at 1,987 cases
(b = 3..39, i = 1, 2, 3): 0 violations. B3 with T of the largest size its hypothesis allows, random qualifying
choices, 659 runs, 2,078 steps at b = 7..69, 97, 101, 128, 131: the number of qualifying digits never below a_i
(least slack 1), every E(y) duplicate-free and disjoint from T. W1 (both lines, L even, b = 7..129): 2,520 random
triples, 0 violations. The smoothness inequality: 5,490 cases (17 ≤ b < 200), 0 violations; D3's counterexamples
as stated. The entropy bound of Q′ checked exactly for b = 7..399.

**[C] The Orthogonal Vectors exhibit (§7 item 4)** (`ov_recheck.py`, run on the M4): the 32 prefixes and 32
suffixes are regenerated with the author's own search functions (`W3/c4b/exp_ov.py`, seed 1, the same sequence of
random calls as its `main`), and then all 1,024 pairs are evaluated with MY transcription: b = 57: `JoinInput` true, 243 orthogonal pairs, clauses 1 and 2 hold exactly on the orthogonal pairs (0 exceptions), 12 orthogonal pairs pass `JoinPasses`, 12 passing pairs in all; b = 62: the same with 13; b = 82: the same with 5. All three agree with the author's table. b = 102: the same with 0. All four agree with the author's table (output `W3/c4b-ref/ov_recheck.out`).
The entries themselves are listed in the output file.

**What my computations share with the author's.** `lemmas_check.py` and the transcription: nothing but the Lean
text and the statements under test. `ov_recheck.py` shares the author's SEARCH (it must, to obtain the same
entries; the entries are not stored in `W3/c4b/`); the evaluation (`in_A`, `forcedDigits`, `JoinPasses`,
`JoinInput`) is mine. I did not re-run `exp_rect.py` or `b3_test.py`.

## 4. The narrowest open statement (Q)

*(Q) Are there c > 0 and infinitely many bases b with valid lists X, Y of at least 2^(b^c) entries each such that
every pair of X × Y passes `JoinPasses`?* Stated correctly: "valid" is `JoinInput`, the lists can be that long
(a side has at most b^(⌈L/2⌉) entries, ≈ b^(b/10)), and the implication "no ⇒ no pointwise reduction with
b ≤ poly(d)" follows from Lemma R (sides 2^⌊d/2⌋, 2^⌈d/2⌉ ≥ 2^(b^c) for c below 1/(degree), b large), with D7's
wording repair. Its reach is what the text says: one entry per vector; replicated reductions (the remark after
Lemma R) need only one passing copy pair per orthogonal pair, not an all-pass rectangle, so a "no" to (Q) does not
exclude them (Q and Q′ do that, for clause-2 encodings only).

**Is it where both sides stop?** No, not literally. The refutation side (C4-REFUTE) stops at (Q) and at the
equidistribution of the window jointly with the forced digits. The proof side (C4-PROVE, as refereed) stops at a
different, algorithmic statement: the window query WQ of its Theorem K (list, for one suffix and a mask, the
prefixes of a class whose window avoids the mask, in |A|^(1−δ₀) + output), plus the inputs with
b^(k′/δ) < M < b²·4^b and many forced-compatible pairs. The two share one object, the joint behaviour of the s
window digits of (xB + y)³ on rectangles of prefixes and suffixes: C4-PROVE has all-FAIL rectangles (Lemma W, one
digit) and needs fast listing of the passing pairs; C4-REFUTE needs all-PASS rectangles and finds none. An
equidistribution theorem on rectangles would answer (Q) "no" [J: that is the author's own remark, not proved] and
would also show that WQ cannot be answered from leading digits alone; it would not by itself give WQ. So (Q) is
the narrowest open statement of the refutation side, and the common stopping point of both is the window on
rectangles, in two different forms [J].

## 5. Not covered

- `exp_rect.py` (the rates 0.161 … 0.008) and `b3_test.py` were not re-run; I checked the γ arithmetic and ran my
  own B3 test.
- The [J] parts: §4's top-digit bullets, §5.1 "what it says", §5.3's sparse-prefix argument (the author marks it
  unproved), §6.1's model count, "no third family was found".
- C4.1 [L] was not re-read.
- The Orthogonal Vectors literature statements of §1 (cited, not checked).

## 6. Confirmation of the repairs (author's changes of 2026-12-24 07:22 UTC, read at each place)

| Defect | Place in `W3/C4-REFUTE.md` | Finding |
|---|---|---|
| D1 | §2 "The exponent" (l. 112–117) | repaired as proposed ("for δ ≤ 1"), with the case 1 < δ < 2 stated correctly as immaterial. Correct. |
| D2 | same place | repaired as proposed (constant 2C, the reason 0^0 = 1 stated). Correct. |
| D3 | §5.3 smooth prefixes (l. 298–308) | repaired as proposed: the inequality kept for every x in the range, the conclusion W(x, y+1) ≠ W(x, y) restricted to b^h \| x, with my counterexample count cited as [L]. Correct. |
| D4 | Prop. Q (l. 342–346) and the note after Q′ (l. 375–377) | repaired as proposed: hypotheses "r₁ distinct prefixes, r₂ distinct suffixes, copies of different vectors are different entries"; the note proves it under Q′ on both sides (distinct digit sets give distinct entries). Correct. |
| D5 | §6.2 "The numbers" (l. 379–383) and §8 (l. 465–466) | repaired as proposed: 21.3 to 23.0 and 5.9 to 6.4 for the measured γ, 19.6 and 5.4 named as the model's. Correct. |
| D6 | §0 item 4 (l. 54–59) | repaired as proposed: B3's hypotheses on y₀ and the inequality stated. Correct. |
| D7 | §8 after (Q) (l. 492–500) | repaired differently and correct: the words on polynomial sides are dropped, the consequence of a plain "no" is stated with its reason (sides 2^⌊d/2⌋, 2^⌈d/2⌉ ≥ 2^(b^c) once b is large), and the reach of a "no" (not replicated reductions; those are Q and Q′, clause-2 encodings only) is added. |
| New paragraph "Where the two sides stop" (§8, l. 505–513) | [J], taken from my §4 | says what my §4 says; labelled [J]; WQ and the uncovered range b^(k′/δ) < M < b²·4^b quoted correctly from C4-PROVE. No new defect. |

## 7. FINAL verdict table (after the repairs)

| Statement | Verdict |
|---|---|
| §1 four-condition form | correct (proved in C4-PROVE as Lemma 1.1) |
| §2 checks [P] (with δ ≤ 1 and 2C) | proved |
| Lemma B1, Corollary B2 [P] | proved |
| Theorem B3 and its example [P]; §0 item 4 | proved |
| Remark (1) of §3 [P] | proved |
| Lemma T1 [P]; \|D(x)\| ≤ 2s [P] | proved |
| Lemma W1 [P] (L even) | proved |
| Smoothness bound of §5.3 [P] (inequality for all x; conclusion on W for b^h \| x) | proved |
| §5.2 zones [P]; §5.3 C4.1 bullet [P] | proved |
| Lemma R [P] | proved |
| Proposition Q [P] (arithmetic, with distinct copies; p ≤ e^(−γb) and b ≥ βd − 3 are hypotheses, the rate is measured, not proved) | proved |
| Proposition Q′ [P] and the note after it | proved |
| Scope count d ≤ ((b + 8)/10)·log₂ b [P]; residue route [P] | proved |
| (Q) and the sentences after it | stated correctly |
| [C] 12, 13, 5, 0 of 243 orthogonal pairs pass at b = 57, 62, 82, 102 | reproduced at all four bases with my transcription (the entries from the author's search) |
| [C] γ from the rates of `exp_rect.out` | arithmetic confirmed; rates not re-run |

Nothing in the report claims a refutation of conjecture 4, and nothing should be recorded as one. The verdicts
are mine alone (one referee).
