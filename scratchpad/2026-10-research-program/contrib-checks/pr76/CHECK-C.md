# Referee C (third reading): the chain at 9·10¹² (C12.54, C12.55) and the reduction C12.59

Written 2026-12-18 (started 14:18 UTC, finished 14:26 UTC by `date -u`). Working files: `contrib-checks/pr76/C/`
(`FIRST.md`, `ledger.py`, `sizes.py`, `controls.py`, `controls2.py` and their `*.out`). `controls.py` and
`controls2.py` are our own pr72 C scripts, adapted to the new moduli; the g = 9 part now uses the 16-step sweep of
`Hit.lean`. All runs except `sizes.py` were on the M4 in `~/claude/contrib-check-pr76-c/`, one process at a time,
`nice -n 19`, standard library only. `sizes.py` is integer arithmetic and ran on ivory in under a second. Nothing was
written under `/tmp`, contributed programs were neither run nor copied, and nothing was compiled. The A and B reports
of 76 and 80 were read only after the sections above "Against the earlier reports" were settled.

## Verdict

**THE CHAIN AND THE REDUCTION HOLD AS RECORDED.** Every leaf of the case tree at m ≥ 9·10¹² has a closing statement
whose hypotheses hold at that leaf at 9·10¹². The reduction C12.59 is correct as a conditional statement, and no base
or class falls through it. I found no gap. The tightest inequality is still the unit diagonal at Q = 1, r = 5
(rigorous ratio ≥ 1.0146). The tightest size condition is the (4;2;16) targeting error 9·98/N = 2.94·10⁻⁴ < 3·10⁻⁴.

**Statements that may be recorded.**
- (C12.54/C12.55) *For every base b with m = b − 1 ≥ 9·10¹² there is no nice two-run number.* This holds with the
  inputs exactly as listed in C12.55. The ones re-proved at 9·10¹² are C12.54, the g = 9 collision with R ≥ 7,000·H,
  (4;2;16) at the bar ⌈m/10⌉ and 7·2^i for i ≥ 41. The rest are cited in their own ranges.
- (C12.59) *For 16,000,000 < m < 9·10¹² with 5 ∤ m and m ≢ 2 (mod 4): IF every digit with an end ≥ ⌈m/10⌉ lies in
  one of the eleven classes of C12.54(b), THEN there is no nice two-run number in base m + 1.* The inputs are
  [C12], C12.56, C12.57, and the whole-base results C12.13, C12.16, C12.32, C12.34, C12.35, C12.37, C12.38,
  C12.39/40, C12.41, C12.44, C12.45, C12.46 and C12.58, plus Proposition V. With 5 | m or m ≡ 2 (mod 4) the base is
  closed outright by Proposition V.

## 1. The chain at m ≥ 9·10¹², leaf by leaf (what changed against pr72/CHECK-C.md)

**Leaves 0 and 4, and the reduction to a long digit,** do not depend on the threshold. Proposition V needs no size.
Every H = 1 row threshold and the C12.46/C12.45 split lie below 9·10¹².

**Leaf 1 (units) and Leaf 2 (classification), C12.54.**
- *Rank lemma, derived independently, prime by prime.* For k letters with v_p(G_i) = e₁ ≥ … ≥ e_k ≤ v_p(Z), the
  Vandermonde has v_p ≥ Σ_{i<j} min(e_i, e_j). This is e₂ + 2e₃ (k = 3) or e₂ + 2e₃ + 3e₄ (k = 4), so
  ΠG_i | Z·Vand. Consecutive gaps give Vand ≤ L³/4 (k = 3) and ≤ L⁶/27 (k = 4). With 1/Z ≤ a this yields the
  rates V and U.
- *Formula (1), re-derived term by term:*
  - Axes: A²√|j|.
  - Ranks 1–2: the non-small bound. The single small-line point in each row n is given zero charge.
  - Central block of diameter 80: gives the term 2A·C.
  - Outer blocks: use (l² + n²)^{1/4} ≤ √|l| + √|n|, both signs. This gives the term 4A(b₀u₁ + b₁u).
  - Rank ≥ 3: U for every letter, plus V − U once per block.
  - The two passes enter as in joint-cutoff. The rank bounds replace only the off-line 1/√r part.
- *Ledger in rational arithmetic with rigorous tails* (`ledger.py`, own implementation of (1); ratios are lower bounds):

| line | ratio here | text |
|---|---|---|
| pass 1, g = 1 | 1.0494 | 1.0487 |
| unit (4, 4) | 1.1148 | 1.1155 |
| diagonal Q = 1, r = 5 | 1.0146 | 1.016 |
| diagonal Q = 2, r = 3 | 1.0381 | |
| diagonal Q = 3, r = 2 | 1.0282 | |

  - Plateau slacks: 10⁻⁶ at (4, 4); .0001, .0001 and .00043 on the diagonals.
  - Caps: 10.6, 7.05 and 5.3. Every r from the first excluded value up to the cap is excluded, so the survivors are
    exactly {1,2,3,4}, {1,2} and {1}.
- *Resultant (4) at M*, exact (`sizes.py`):
  - The largest is g = 3, J = 47, Q = 7, τ = 39: 3.95·10¹² = 0.44·M.
  - The others are 0.23 M (g = 4), 0.12 M (g = 7), 0.14 M (g = 8), 0.16 M (g = 9) and 0.0006 M (units).
  - Every J bound holds exactly. The tightest is g = 4: 26.955 ≤ 27.
- *Box.* The projection rows have the same (Q, t) ranges as joint-cutoff, so the 57 pairs and the cube analysis of
  pr72 `box.py` carry over unchanged.
- *Unit algebra.* Proposition 5′ and Lemma T are unchanged. Proposition 6 (from 10¹²) applies.

**Leaf 3 (H > 10,560).** L₀ and L′ apply from 1.02·10¹⁰. Then P ≥ M/9 = 10¹² > 44,184,955 lets [C3], [C4], [C8]
and [C9] close the base.

**Leaf 5 (g = 9).** `Hit.lean` `nine`: I read its statement and the `collision` proof.
- *Hypotheses at the leaf:* m = 9RH; 7 ≤ H ≤ 10,560; 6z = 1 + Hw; 2 | R or 3 | R (R = 1 would force m ≤ 95,040);
  if R is even then X is odd (else 4 | g); `classes` is exactly the five g = 9 relations.
- *7,000·H ≤ R ⟺ m ≥ 63,000·H².* At H = 10,560 this is 7,025,356,800,000 ≤ 9·10¹². It holds up to H = 11,952.
- *What replaced 50,000:* the sweep now uses 16 increments in [D/16, D/8) (`hit`: 512C ≤ D, i.e. m ≥ 55,296H²)
  instead of 32 increments with 4096C ≤ D.
- *Size checks, by hand:*
  - The 16-step window needs 17C < D/16, which follows from 512C ≤ D.
  - iC ≤ 2D gives 6Hi ≤ R.
  - The span is l + 2R − a < H + 7R/3 < 3.15R ≤ 9HR/20 = m/20.
  - The step is 6b/(mH) < 7/8.
- *Conclusion:* J, K ≤ ⌈m/20⌉ + 5 by XII16 (E).
- *Label check:* Z in `Hit.lean` is ⌊b·X(1 + km + C(k,2)m²)/m³⌋ mod b, the cube digit of [X5.1].

**Leaf 6 ((4;2;16), §5.2).**
- *Zero-mode test:* w(1 − p) = .12075. Cost ≤ .0072755 (mine; text .007289). .5294/μ ≤ 4.6654, so r ≤ 21 and J = 5.
- *Resultant and line:* 8,192,000 < M. l³·256 + n³·256 = 0 forces the line ±(1, −1).
- *Plateau:* p − c = .625 ≥ D + 8/M with D = .624; w + h = .399 < .4 − 20/M.
- *#64 §1.2:* X − 4x = 2mA − 8(y − ε), so m | 32r(y − ε). R odd divides 8r, so R | r and R ≤ 21. P ≥ m/84 holds.
- *#64 §§2–4, read as used at N = 3·10⁶:*
  - S = 882; S/N < 1/380; 24S + 13 < N; 4(N − S)(N − 2S) > M.
  - 9S/N = .0026 < .024; 2N + m/18 < m/16.
  - R = 7: 9·98/N = .000294, leaving a margin > .004 at both ends of an interval of length ≥ .01.
  - R = 1: 400/N = 1.3·10⁻⁴ < .01, and the margin 182/N exceeds 9/N + 2/m.
  - The §4.1 table depends on P only modulo 8R³ and is independent of m.

**Leaf 7 (m = 7·2^i, i ≥ 41; 7·2⁴⁰ = 7.70·10¹² < M ≤ 7·2⁴¹).**
- §5.3's "windows and axes" paragraph answers #68 A's gaps 1–3:
  - the identity ⌊bz⌋ = ⌊F + z⌋ − m⌊F/m⌋;
  - gcd(RX, m) = 7 for g′ ∈ {1, 4, 7};
  - the forced digits of a run.
- Its spans, .098m − 23 and .083m − 7, are A's corrected values.
- I re-derived the following:
  - the partner gcds: g′ ≤ 11.8, and g′ ∈ {1, 4, 7} because v₂(x²) is even and 7 ∥ m;
  - parity excludes Q = 2;
  - equal or opposite signs force a = c or a + c = m (cubing is a bijection on odd residues mod 2^i);
  - plateaux: .712 ≥ .6894, .494 ≥ .4908, .38 ≥ .3672, β with t ≥ 14 .38 ≥ .028, cross .01 ≥ .00784, interior .38 ≥ .0049;
  - Q₊f + (Q₊ + 1)/M < ρ in every row;
  - λ gives the margin .0047657.
- The tightest row, β with Q ≥ 4 (`ledger.py`, d± = 7, Q₊ = 80), has ratio ≥ 1.0383 at M and ≥ 1.2968 at 7·2⁴¹,
  which is where it is used.

## 2. The reduction C12.59

- **Where the long end comes from.** By [C12], u + v = ⌈b/5⌉ > m/5. So max(u, v) > m/10, and an integer above m/10
  is ≥ ⌈m/10⌉. Then u ≤ K(a) and v ≤ J(c). The digits 0 and m are excluded by XII5 §0.
- **Both ends are excluded.** If every window [a, a + W) contains two equal labels, then XII16 (E) gives
  J ≤ ⌈W⌉ − 1 and K ≤ ⌈W⌉ + 5.
  - For W = m/12: ⌈m/10⌉ − ⌈m/12⌉ ≥ m/60 − 1 > 266,000.
  - For W = 49m/500: the difference is ≥ m/500 − 1 > 31,000.
  - Both are far above 6.
- **Same eleven classes.** C12.54(b) lists six classes with g ∈ {3, 4, 7, 8}, identical to C12.57, and five with
  g = 9, identical to C12.56. (9;3;27) is empty whenever 9 | m: X = 27y³ gives 9y³ = mA ± 3, which is impossible
  mod 9.
- **Coverage.** A class digit with g = 9 forces 9 | m. C12.56 covers it unless m/9 is prime (m = 9P, C12.13, P > 1.78·10⁶
  ≥ 10⁶) or m/9 = 2^i3^j, so m = 2^i·3^k with k ≥ 2. That last family splits as follows:

| shape | closed by | first member above 1.6·10⁷ | requirement |
|---|---|---|---|
| i = 0: 3^k | C12.35 | 3¹⁶ | k ≥ 16 |
| i = 1 | Proposition V | | |
| i = 2: 4·3^k | C12.38 | 4·3¹⁴ | j ≥ 14 |
| k = 2: 9·2^i | C12.39/40 | 9·2²¹ | i ≥ 21 |
| i, k ≥ 3 | C12.46, then C12.45 | | below 10¹⁶, then above |

  For g ∈ {3, 4, 7, 8}, C12.57 covers everything except its table shapes:

| shape | closed by | first member above 1.6·10⁷ | requirement |
|---|---|---|---|
| 3P | C12.16 | P > 5.33·10⁶ | P ≥ 3.7·10⁶ (range A plus the bridge, as in its addendum) |
| 3·2^i | C12.41 | i ≥ 23 | i ≥ 23 |
| 4P | C12.32 | P > 4·10⁶ | P ≥ 4·10⁶ |
| 8P | C12.34 | P > 2·10⁶ | P ≥ 2·10⁶ |
| 2^i | C12.37 | 2²⁴ | e ≥ 24 |
| 7·2^i | C12.58 for 22 ≤ i ≤ 43 | 7·2²² | 7·2²¹ is in the exact run |

  Every threshold was checked against the entry titles and `sizes.py`. m = 16,000,000 itself is divisible by 5.
  Units, and non-units outside the classes, are excluded by the hypothesis. **No base or class falls through.**

## 3. Controls from the definitions (`controls.out`, `controls2.out`)

- **Moduli:**
  - m₁ = 7·2⁴¹ = 1.54·10¹³;
  - m₂ = 9·9919·2²⁷ = 1.20·10¹³, with H = 9919 and R/H = 13,531, inside the new regime 7,000 ≤ R/H < 50,000;
  - m₃ = 12·2,500,000,000,003.
- **Validation:** the digit formulas were checked against brute-force expansion.
- **Units:** for 150 digits per modulus, both ends, a square–cube equality falls inside ⌈m/10⌉ in all 900 ends.
- **g = 9 at m₂:** there are 108 class digits: 54 of (1,27) and 108 of (2,54); the other classes are empty. Over 648
  (digit, start) cases with starts in both end windows, the 16-step sweep of `Hit.lean` gives Z(l) = Z(l + 2R) with
  20(l + 2R − a) < m and 6Hi ≤ R in all 648. The largest delay is 13 of the 16 steps.
- **(4;2;16):** 6 digits at m₁ and 22 at m₂, with R ∈ {1, 3, 7, 13, 21}.
  - R ∈ {3, 13, 21}: the predicted two-cube equalities at d = λm/(2T) at both ends of every digit.
  - R = 7: square–cube matches at both ends, from k ≈ 0 or k ≈ m/16.
  - R = 1, ε = +1: a match at m/16.
  - R = 1, ε = −1 (x = m/2 − 2), long scans: matches at both ends of both moduli. The square positions go up to
    m/16 + 99.9√m at m₁, so the 100√m allowance is used almost in full, as at 10¹⁴, and is still inside it.
- **Sevens at m₁:**
  - The two (7;1;49) digits sum to m.
  - With 480 partners (160 each of gcd 1, 4, 7) and both orientations, the cross collision exists for every unit
    partner and every gcd-4 partner (640/640). The proof uses it only for these.
  - For gcd-7 partners it found 95 of 320 within 20,000 positions; the proof does not use a cross collision there.
  - For the pair of the two sevens it found none within 200,000 positions; that case is closed by the middle segment,
    which I did not test.

## Against the earlier reports

Read after the above.
- A and B of 76 report the same ratios. Mine are slightly lower because my tails are cruder:
  - diagonal 1.0146 against A's 1.01628;
  - pass 1 1.0494 against [1.051, …];
  - β 1.0383 against [1.0397, …].
- B's diagonal cap at Q = 2 is 6 and mine is 7.05. Both are conservative and r = 7 is excluded anyway.
- Both A and B leave the algebra of #64 and #68 cited, and neither ran digit controls near 9·10¹². Sections 1 and 3
  above supply both.
- A and B of 80 derived the same reduction. No disagreement.

## Not checked

- The Lean files: I did not compile them and relied on A's compile. I read the statements of `nine`, `collision` and
  `hit`.
- The ledger lines other than the five above and the β row, and the non-unit projection rows (A and B did these).
- The #64 §4.1 table.
- The cited whole-base theorems themselves (only their stated ranges).
- XII15 Lemmas A–H.
- The middle-segment collision for the pair of sevens, at the digit level.
- C12.56 and C12.57 themselves (taken as recorded).
