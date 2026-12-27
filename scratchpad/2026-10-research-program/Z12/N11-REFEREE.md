# N11 referee: independent check of `Z12/N11-ODD-FAMILY.md`

**Verdicts.** (1) §1.1 A1: CONFIRMED. (2) §1.2 A2: CONFIRMED (the run bound; the total b^(−O(log f)) is right in order).
(3) §1.3: (a) CONFIRMED AFTER REPAIR (it is [L]-checkable, not judgement: the budget is tier_bottom's e^(−108b), giving
L¹ ≤ about e^(−508b)·b^(−8), not e^(−502b)); (b) CONFIRMED as judgement, with one partial way round (§3 below); (c) NOT
CONFIRMED: the cited source does not say what N11 attributes to it, Senge–Straus is 1973 not 1971, and a
**logarithmic** (not log log) bound that applies to every c·ℓ^f is in the literature (E1). (4) Lemma N11.1: CONFIRMED.
(5) Witnesses: CONFIRMED for `BridgeInput`; for `SparseEstimate` CONFIRMED AFTER REPAIR (E2: band shift; repair
given). (6) §3.2: conditional law CONFIRMED and raised to [P]; boundary errors [P in outline]; diagonal response
CONFIRMED AFTER REPAIR (exact shape below; f* ≈ w + 2620b, not 2900b + O(w)). (7) §3.3/§3.4: judgement correctly
marked; Statement D CONFIRMED AFTER REPAIR (its right-hand side is garbled, E3); no restriction removes the diagonal.
(8) Edits to N9: right, NOT sufficient (two "plausible" sentences remain). (9) "Route R is blocked": justified as
judgement, with the wording of §9.

Labels: [P] proved by me, [C] computed by me (file in `Z12/n11-ref/`), [L] read (declaration named), [J] judgement.

## State and next step

- 02:59 UTC (`date -u`): brief and N11 read; file created. 03:02 UTC: own programs run on ivory (`check.py`, nine
  runs, one at a time, nice 19, ionice, ulimit, `timeout 20`, load ≤ 0.28, each a few seconds). 03:03–03:05 UTC: two
  papers fetched and read (§3c). 03:07 UTC (`date -u`): this report.
- Nothing of mine runs anywhere. The M4 and eventeo were not used.
- Next step (not mine): amend N11's §1.3 literature line and D (E1, E3); record route R as in §9.

## Limits first

- Nothing about existence. No Lean. Computations at 2-adic levels K ≤ 8 exhaustively, K = 10, 12 by 400 random pairs
  per class; conditional law at w = 3, 4 and f ≤ 8. Literature: two papers read in full text (named in §3c); Stewart's
  and Senge–Straus's papers themselves not read.

## Errors in N11 (reported first)

- **E1 (§1.3 "Known").** N11 cites Stewart "as described in arXiv 1704.00432": number of nonzero digits of n in two
  bases together > (log log n)/(2 log log log n). That paper (Bugeaud–Kaneko, read) states Stewart's theorem
  differently: for multiplicatively independent a, b, a^n in base b has more than (log n)/(2 log log n) nonzero digits;
  it does not mention Senge–Straus at all. Radcliffe (arXiv 2511.15850 v2, read) gives Senge–Straus as Period. Math.
  Hungar. 3 (1973) 93–100 (c_b(a^n) → ∞ iff log a/log b irrational, no explicit bound) and Stewart's Theorem 2 as
  c_b(a^n) > log n/(log log n + C) − 1 (c_b = base-b digit sum). More to the point, Radcliffe's Theorem 3 (elementary):
  if a | b and N is divisible by a^n but not by b, then c_b(N) > C·log n for large n, any 0 < C < 1/log(log b/log a).
  With a = ℓ, b = 2ℓ, N = c·ℓ^f (c odd, so b ∤ N): **every** c·ℓ^f has base-b digit sum > C·log f. So the known bound
  for exactly our numbers is logarithmic in f, not log log; N9's original "[J: only logarithmic lower bounds]" was
  closer than N11's correction. It is still far from the need (order b/ln b good digits), so the verdict stands.
- **E2 (§0 (ii), §4: "`SparseEstimate` stays false on the odd family").** `functional` indexes masks by word position;
  A' has up to two bands with square lengths s < s′, and the mixed witness needs nontrivial masks on the cube's low
  digits, which sit at positions s… in one band and s′… in the other. In the other band the same masks act on shifted
  digits and the clean character is lost, so the two bands' contributions are not controlled. Repair [P]: build the
  witness on band s′ and put one exceptional mask at position s: 1 on even digits, 0 on odd digits. In band s that
  position is the cube's digit 0, odd for odd n (b even), so band s and its kernel model (which keeps the low cube
  digits) vanish. In band s′ it is the square's leading digit (also kept by `splice`), which restricts n to a union of
  long intervals; the Gauss average 2^(−(F−3)/2) survives. This needs |T| = 1 ≤ ρb, true for large b.
  `BridgeInput` (per band) needs no repair.
- **E3 (Statement D).** The bound reads "≤ e^(−101b)/|A|·|A| = e^(−101b)": the normalisation is garbled, and the
  budget that the bridge applies to the small box is `tier_bottom`'s e^(−108b) (times `response_cap`'s |A|) [L
  `Rows.tiers`]. With the diagonal response used as a weight, D can be stated as: Σ over diagonal pairs of
  |Ŵ₂(r₁)||Ŵ₃(r₂)|·min(1, 2^(−(f−w−1)/2)) ≤ e^(−108b)/2 (f = level of r₁), which makes the cut-off f* automatic.
- **E4 (minor).** f* ≈ 2900b + O(w) does not follow from the stated sizes: with masses billAL² = b¹⁶e^(800b) and budget
  e^(−108b), 2^(−(f−w−1)/2) ≤ e^(−908b)b^(−16) gives f* = w + 1 + (1816/ln 2)b + O(log b) ≈ w + 2620b (2600b with
  e^(−101b)). Only the order O(b) matters.

## 1. A1 [P, L]

`Rows.short` [L]: card(smallAL size Q) ≤ b⁶Q³. Terms are ≥ 0, so S_avg ⇒ every term ≤ H^(−25); and sup ≤ H^(−28)/b⁶ ⇒
S_avg. Parseval over c mod 2^f: an L² bound X gives sup ≤ X^(1/2); sup Y gives L² ≤ 2^f·Y². An L² route would have to
reach X ≤ H^(−50), i.e. prove the worst case. Right; "not weaker in substance" is the correct wording (an L² technique is
not excluded, but it must prove the pointwise bound).

## 2. A2 [P]

If ‖β − x_i‖, ‖β − x_{i+1}‖ ≤ 1/(4b), then δ_i ≤ 1/(2b), so ‖bδ_i‖ = bδ_i and δ_{i+1} = bδ_i. For exact k = A·c/2^f and
i < f, δ_i = ‖(b−1)cℓ^i/2^(f−i)‖ ≥ 2^(−(f−i)) (odd numerator). A run of j + 2 positions forces b^j·2^(−(f−i)) ≤ 1/(2b):
length ≤ (f − i)/log₂ b + 1, inside N11's bound. Greedy covering: each run removes at most a fraction 1/log₂ b of the
remaining distance to f, so [0, f) needs ≥ about log₂ b·ln f run ends, each with an atom ≤ K(1/(4b)) ≈ 0.90: saving
0.9^(log₂ b·ln f) = b^(−O(log f)). Note positions i ≥ f have x_i ∈ ℤ, and with β = 0 their atoms are exactly 1, so
only positions below f count. **More from Liouville?** Near the top (f − i = s ≤ ½log₂ b), x_i = odd/2^s, so pairs
give atoms ≤ 2^s/b: a saving of e^(−c(ln b)²): the same order as b^(−O(log f)) for f ≤ log₂ H. The ℓ-adic argument
(Radcliffe Thm 3, E1) gives about C log f digits away from 0: also logarithmic. Nothing linear. A2 right.

## 3. §1.3

(a) [L `Rows.low_mass`, `Rows.diff_mass`, `Rows.tiers`, `billAL`, `Rows.raw`/`projected`]. `low_mass` bounds the small
box by Σ|f_u − g_u|·Σ|f_v| + Σ|g_u|·Σ|f_v − g_v|, and it reads the difference only through `diff_mass` (pointwise
`near` × `short`). So replacing `diff_mass` by an L¹ field is a change of one lemma: need L¹ ≤ e^(−108b)/(3·billAL b
depth H), billAL = b⁸·H^(4/depth), depth = 10⁶ (`TierPrice`), H^(4/10⁶) = e^(400.000004b): **L¹ ≤ about
e^(−508b)·b^(−8)**. N11 used e^(−101b) for the budget; the order is right, and this is [L/P], not [J].
(b) Necessity [J]. Ways round that I tried. (i) A different split, e.g. truncating at f*: for f > f* the response
itself decays (§6) **even without the odd restriction** [J: I have not checked the even n], so the digit statement is
needed only for a < f ≤ f* = O(b), i.e. c < 2^(O(b)). This narrows the need but does not change its kind. (ii) A
different pairing (`response` instead of Ŵ): only the diagonal survives (§6); there the response is a full class
fraction for f ≤ w + 1. (iii) Conditioning n mod 2^j: §7. I found no way round the digit statement at levels a < f ≤ f*.
(c) Literature: as in E1. I also searched for linear-count results on the digits of c·ℓ^f, or of c/2^f in base 2ℓ,
away from one value; I found none. The two papers named are what I read (pp. 1–3 of Bugeaud–Kaneko; Radcliffe
§§1, 3, 4, 6 and the references). Not read: Stewart 1980, Senge–Straus 1973, and Balog–Dartyge and Stolarsky (on the
digits of multiples, cited by Radcliffe; possibly relevant).

## 4. Lemma N11.1 [P, C]

Re-derived. (v odd, any u) n ↦ n + 2^(K−1): the square is unchanged mod 2^K (K ≥ 2), the cube gains 3n²·2^(K−1) ≡
2^(K−1), so the phase moves by v/2 ≡ 1/2: S = −S. (u odd, 4 | v) n ↦ n + 2^(K−2): the square gains n·2^(K−1) + 2^(2K−4)
≡ 2^(K−1) (K ≥ 4) and the cube gains 3n²2^(K−2) + … ≡ 0 times v/2^K ∈ ℤ (4 | v), so +1/2. (u even, v even) is not primitive.
All cases are covered; the proof is right (N11's displayed change of phase is the same computation, divided by 2^K).
[C] `lemma_3_7.out`, `lemma_8_8.out` (all primitive pairs, K ≤ 8), `sample_10.out`, `sample_12.out`: off-diagonal sums
are exactly 0 for K ≥ 4; **every** diagonal pair (u odd, v ≡ 2 mod 4) has |S|/2^(K−1) = 2^(−(K−3)/2) (min = max) for
4 ≤ K ≤ 8 and in the samples at 10 and 12. At K = 3 the pure square is constant (|S| = 2^(K−1)) and the diagonal is 0:
this is why K ≥ 4 is needed; harmless since the relevant level is f + w ≥ a + w + 1.

## 5. The witnesses [C, P]

[C] `witness_20.out`, F = 3…20: over odd n, |avg e(−n²/2^F)| ≤ 2·10^(−16) for F ≥ 4; |avg e(−(n² + 2n³)/2^F)| =
2^(−(F−3)/2) exactly; over all n, e(−n²/2^F) averages 2^(−(F−1)/2) (N9.1's value). Refutation [P, carried over from
N9.1 (b)–(f) and my N9 referee §A, re-checked for the change]: masks e(−d·b^i/2^F) on the square and e(−2d·b^i/2^F) on
the cube, F = G + 2. The cube's phases are integral for i ≥ F − 1, so the word is e(−(n² + 2n³)/2^F). The cube's middle has
one live position G, with mask (−1)^d, i.e. middle frequency 1/2. The square's middle frequency is ℓ^G/4. Neither is
within 1/(4q) of the coprime spectrum, so both projections are ≤ |Θ|·2H/V. In the odd band the step is 2(b − 1),
and n runs over all odd residues mod 2^F every 2^(F−1) steps. Gap ≈ 2^(−(G−1)/2)·|band| ≫ e^(−101b)|A′|, with F against
the guard exactly as in N9.1. So the odd-family `BridgeInput` is false; `SparseEstimate` with the repair E2.

## 6. §3.2 [P, C]

- **Conditional law, made [P].** Odd n: the outer low digits fix n² and n³ mod 2^w, hence n₀ = n mod 2^w (any w ≥ 1).
  With n = n₀ + 2^w t: ⌊n²/2^w⌋ ≡ const + 2(n₀t + 2^(w−1)t²) and ⌊n³/2^w⌋ ≡ const + 3n₀²t + 3n₀2^w t² + 2^(2w)t³. By the
  permutation criterion mod 2^k (a₁ odd, a₂ + a₄ + … even, a₃ + a₅ + … even), for w ≥ 2: pure square at level f ≥ 2
  and pure cube at level g ≥ 1 sum to 0 over t mod 2^level. Mixed with g > f − 1: multiply by 2^g, linear coefficient
  3vn₀² + 2^(g−f+1)un₀ odd, higher coefficients even: 0. With f − 1 > g: multiply by 2^(f−1), linear un₀ + even, odd: 0.
  Only g = f − 1 survives. The ℓ-part and odd parts separate by CRT. [C] `cond_3_5.out`, `cond_4_5.out`: every
  non-diagonal (f, g) is exactly 0, except (f, g) = (1, 0) (square at level 1 is constant: not a 2-adic level).
- **Boundary errors, [P in outline].** Within a residue class modulo the odd moduli (ℓ^w, b − 1, q₂) the 2-part is complete
  over each period P ≤ 2^(f)·ℓ^w(b−1)q₂ ≤ b^(w+1)H². The outer high digits are monotone in n: ≤ 2b^w + 1 pieces. The
  offset phase has total variation O(H) (summation by parts). So error ≤ (2b^w + O(H))·P per pair, ≤ b^(O(w))H^(O(1))
  e^(800b) after weighting, ≪ e^(−108b)|A| since |A| ≥ b^(rootLen−2), w ≤ rootLen/10 and rootLen·ln b ≫ C₀b for large b.
  It could fail only if `outer` were not a function of the outer digits; it is (`fixedEnds` [L]). Constants not written.
- **Diagonal response; the coordinator's computation checked.** Linear coefficient n₀(u + 3v′n₀)/2^(f−1), quadratic
  2^w(u + 6v′n₀)/2^f = odd/2^(f−w): both right [P]. [C] `condiag_3_8.out`, `condiag_4_8.out` (all odd u, v, n₀):
  for f ≤ w + 1, |avg_t| = 1 exactly on a fraction 2^(−(f−2)) of the odd n₀ classes and 0 elsewhere; for f ≥ w + 1,
  |avg_t| = 2^(−(f−w−1)/2) on one class mod 2^w (fraction 2^(−(w−1))) and 0 elsewhere. The coordinator's statement is
  right up to the boundary (f ≤ w + 1, not f ≤ w) and a factor √2 (2^(−(f−w−1)/2), not 2^(−(f−w)/2)). Consistency: the
  product 2^(−(w−1))·2^(−(f−w−1)/2) = 2^(−(f+w−3)/2) is N11.1's value at K = f + w. Worst `outer` picks that class, so
  |response| ≤ |A|·2^(−(f−w−1)/2) for f ≥ w + 1. **f* ≈ w + 2620b** (E4).

## 7. §3.3, §3.4 [J unless marked]

- §3.3 is correctly marked [J]. The "69 is nice in base 10" check is right (4761 and 328509 use each digit once) [P].
- D: E3; "D is of the same blocked kind" is justified. A diagonal pair needs a small product, so for the worst masks one of
  the two words must have a small 2-adic coefficient. That is the worst-case digit statement for the square word (level
  f) or the cube word (level f − 1), at precision ≈ e^(−908b)·2^((f−w−1)/2).
- **Further restrictions** [P for the mechanism, C]. Fixing n mod 2^j is the conditional law with w replaced by j
  (`condiag_*`): the diagonal survives at every level above j + 1, and levels ≤ j become constants, i.e. main terms
  needing 2-power denominators in the spectrum (the N6.2′ obstruction). Removing the diagonal needs j ≥ f* + w = Θ(b),
  so no. n coprime to b (ℓ ∤ n) acts on the ℓ-part only and leaves the 2-adic diagonal untouched (CRT). No restriction
  removes it.
- CommonSparse on the odd family: not attempted beyond noting that the consumer-class mechanism of my N9 referee §C
  (gap ≈ b^(−(G−t)/2)) is unaffected [J].

## 8. The edits to N9

The two WITHDRAWN marks (N9 l. 66–67 and l. 288–291) are right. Not sufficient: (i) l. 69 "with the needed count of good
positions this is [J] plausible" and l. 284 "Plausible [J, C]: by N9.5 it follows from …" now contradict "blocked" and
should carry "(blocked: N11 §1.3)". (ii) The literature remark at l. 287 should point to E1 here (logarithmic bound for
all c·ℓ^f, Radcliffe Thm 3). (iii) The state section's "next step: a session on Lemma S_avg" (l. 17) is stale.

## 9. "Route R is blocked"

Justified as judgement: the need is a count of order b/ln b of base-2ℓ digits away from a common value for every odd
c < 2^f, a < f ≤ f*. The best results read are logarithmic in f. Suggested public wording for the open-target list:
"Route R needs Lemma S_avg, which (up to the factor b⁶H³) is a worst-case statement at every 2-adic small frequency: for
every odd c < 2^f, c·ℓ^f must have of order b/log b base-2ℓ digits away from any common value; no averaged form is
weaker. The best known results give order log f (Stewart for pure powers; Radcliffe 2026, Theorem 3, for all multiples
of ℓ^f), so the route is blocked, not refuted; restricting to odd n leaves the same statement on the mixed diagonal."

## What I read, what I did not; slips

- Read: N11 whole; N9 l. 55–70 and 270–310; Lean statements of `Rows` (`short`, `raw`, `projected`, `near`),
  `Rows.diff_mass`, `low_mass`, `high_mass`, `Saving`, `one_tier`, `tiers`, `billAL`, `depth` (`TierPrice`), `response`,
  `fixedEnds`, `response_cap`, `response_saves` (statement), `row_identity`; `Z12/n11/complete.out` (head).
- Not read: N11's `odd.py` (my programs are independent), `masked_average`, `tier_bottom`'s proof, `Core.band`,
  `UpperLayout.upper_estimate`, `Low.eventual_exterior`; the even-n response (§3b(i) is [J]).
- Slips: two Python heredoc edits (of my own `check.py` and of this report) ran without the nice/timeout wrapper (instantaneous). Two
  arXiv PDFs were fetched to the session's tool-results folder (outside the program tree) and converted to text with
  `pdf2txt` under nice and `timeout 30` (a Python run above the 20-second cap the brief sets; each ended in about a second); the text copies were deleted after reading. Nothing under /tmp; no Lean;
  nothing sent.
