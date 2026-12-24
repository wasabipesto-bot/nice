# Referee report on W3/C4-QX.md ([P] statements: Lemma Q, Proposition L, Proposition K; the statement (M))

Started 2026-12-24 21:32 UTC, final 21:34 UTC (`date -u`). Files: `W3/c4qx-ref/` (`qtest.py`, `qtest.out`, run on the M4).

## 1. Verdicts

| Statement | Verdict | One line |
|---|---|---|
| Lemma Q | proved as stated | P(y) = d(3y² + 3Bσy + B²q); the weights (y₃−y₂, −(y₃−y₁), y₂−y₁) kill degrees 0, 1 and give D on y²; the bound uses Lemma A of C4-QW |
| Proposition L (i) | proved as stated | every step checked; exponent (BU²)^(1/3)B^(4/9) = b^(13s/9+2e/3); the other branch gives ≤ 6C₁U ≤ b^(13s/9+2e/3) (needs 3e ≤ 4s) |
| Proposition L (ii) | proved as stated, about the two inequalities only | κ = 2s/5 is forced by min_d [(dB²/U)^(1/3) + (U/d)^(1/2)] = (5/2)(2/3)^(3/5)B^(2/5); ξ = 13s/15 + 2e/3; 19/15 right and optimal for this construction |
| "leads 1–2, even fully proved, cannot reach (T′_carry)" | true only as qualified (defect 1) | follows for proofs that use the leads only as per-pair size bounds (L1), (L2) |
| Proposition K | proved as stated | e = 0: \|X\| < U = b^s |
| [C] lead 2 false literally (b = 120) | confirmed by definition | T(x, 70) − T(x, 50) ≡ 0 mod N for all 119 prefixes (it is 7200x(x+1)); H₂ = 68.26, ratio 1.743 |
| (M) | not stated precisely (defect 2); with the repair, (M) ⟺ (T′_carry) given Theorem T\* | — |

## 2. Details

- **Lemma Q.** Σc_i = 0, Σc_i y_i = 0, Σc_i y_i² = (y₂−y₁)(y₃−y₁)(y₃−y₂) (checked symbolically and at (0, 1, 2)); the
  combination is 3dD exactly over ℤ, then mod N for any representatives r_i. Under (W\*) at the three suffixes, Lemma A
  of C4-QW gives representatives with |r_i| < U (0 when no carry), so |Σc_i r_i| < U·2(y₃ − y₁) bounds the least absolute
  residue; vacuous when 2U(y₃ − y₁) ≥ N/2.
- **Proposition L (i).** Minimum suffix gap ≤ (B−1)/(k−1) ≤ 2B/k; (L2)'s first term increases and third decreases in
  e′, bounded at e′ ≤ 2B/k and e′ ≥ 1; (L1) at the extreme prefixes, d ∈ [|X| − 1, U), first term ≤ B^(2/3); the two
  branches as written; constants depend on C₁, C₂ only. The hypotheses used: (L1), (L2) for the rectangle itself,
  absolute constants, |X|, |Y| ≥ 2.
- **Proposition L (ii).** (L1) holds for EVERY pair as soon as k ≤ C₁·f_min, f_min ≈ 2.0·B^(2/5), because f(d) ≥ f_min
  for every d; the report's extra condition "some multiple of U/K in [d₀, 2d₀]" is not needed (harmless). (L2) holds for
  every gap e′ ≥ B/k when K ≤ (BU²/k)^(1/3). Maximising ξ + κ = s + 2e/3 + 2κ/3 under κ ≤ 2s/5 gives 19s/15 + 2e/3 >
  s + e/3. Feasible: ξ ≤ s + e, k ≤ B. The sets are abstract (sizes and gaps), not rectangles, as the report says.
- **Defect 1.** (ii) shows that the NUMERICAL constraints (L1), (L2) on sizes and gaps cannot give b^(s+e/3). A proof
  using lead 1 through the SETS it bounds (e.g. intersections over many pairs of X, or with Lemma Q) is not excluded.
  Repair: "leads 1 and 2, used as per-pair size bounds, cannot reach (T′_carry)".
- **Defect 2 ((M)).** Missing: the quantifiers (for every b ≥ 7, or every virtual (b, s, e) with s ≥ 1; C absolute);
  ν(Y) should be written max over window tuples (v_y) of #{x ∈ [U/b, U) : w(x, y) = v_y for all y ∈ Y}. With that, (M)
  plus Theorem T\* gives ν(Y)|Y| ≤ max(C, 18.72)·b^(s+e/3) for every |Y| ≥ 2 (if a maximising class has no carry it is
  (C\*) and T\* bounds it), hence (T′_W\*) and (T′_carry); conversely (T′_carry) gives (M) (a class with a carry has ≥ 2
  prefixes). So "(M) is (T′_carry) restated" is right, up to the constant.

## 3. Tests (`qtest.out`)

Lemma Q, exhaustive over every pair x < x′ of valid prefixes and every triple y₁ < y₂ < y₃ < B, T from the cube, at
(b, s, e) = (5,1,0), (7,1,0), (10,1,0), (12,1,0), (16,1,0), (7,1,1), (10,1,1), (12,1,1), (14,1,1), (4,2,0), (5,2,0), (6,2,0),
(3,2,1), (4,2,1), (3,3,0): 12.1 million triples, 0 failures of the congruence; mutant without the 3: fails on almost all.
The bound on the 6,942 triples with equal windows: 0 failures, largest ratio 0.76 of 2U(y₃ − y₁); mutant U(y₃ − y₁)
fails (b = 7, 10, 12, 14 with e = 1; b = 4, s = 2, e = 1). The b = 120 example: by definition, all 119 prefixes.

## 4. What the record may state

Lemma Q as stated. Proposition L: if leads 1 and 2 hold with absolute constants as per-pair size bounds on (W\*)
rectangles, they give |X||Y| ≤ C·b^(13s/9+2e/3), and as such bounds cannot give less than b^(19s/15+2e/3); so they do not
suffice for (T′_carry). Proposition K. Lead 2 with constant 1 is false (b = 120, s = 1). (M), with the quantifiers above,
is equivalent to (T′_carry) given Theorem T\*; both open.

## 5. Not covered; slips; what runs

Not covered: leads 1, 2 themselves and the data of §1 (only the b = 120 example). Slips: the job wrapper PID 28790 was
recorded at start; its python child ended within seconds, before I read it. Nothing of mine runs (M4 and ivory, 21:34 UTC).
