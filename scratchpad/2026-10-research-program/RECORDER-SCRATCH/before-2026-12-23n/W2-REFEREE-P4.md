# Referee report on W2/P4-SINGLE-LABELS.md (P4: single labels)

*Written 2026-12-23 20:45 UTC (`date -u`) by an independent referee of this program, working alone. The author's files
and the record were only read. Labels: [P] proved by me here; [C] computed (program, range); [J] my judgement.
Working files: `W2/p4-ref/` (`ref.c`, `top.py`, `tb.py`, `myparams.py`, `lowcheck.py`, outputs `*_out.txt`,
`run_small.txt`, `run_m4.out`, `low.out`, `lowc.out`). None of the author's programs was reused.*

## 1. Verdict in short

| statement | verdict |
|---|---|
| Lemma W (a)-(f) | proved as stated |
| Subset form of M1 (weak point 1) | proved: Lemma F's count works for any P ⊆ 𝓜(s, m); it is used only in Proposition A |
| Lemma M1⁺ | proved as stated |
| Lemma LOW (i)-(v) (incl. weak point 3, p = 2) | proved as stated; numbers agree (§4) |
| Lemma TOP (i), (ii) (incl. weak point 2) | proved as stated; (i) sharp at b ≡ 3, 4 mod 5 (§4) |
| Lemma T | proved as stated |
| Theorem B | proved as stated (conditional on E1, M1, Lemma 1.2, Cor. E1.1 of line E, checked once) |
| Corollary B1 | proved as stated (constant 7 checked: 6.11 + o(1)); b₁ for composite b is double-exponential in 1/δ |
| Lemma G | proved as stated |
| Theorem U | proved as stated in §5.2; §0's restatement drops an additive term (repair 4) |
| Corollary U1 | **not proved for M̄₀ ≥ 2** (repair 1); proved for m ≡ 1 after a corrected estimate (repair 2) |
| Proposition A | [L] correctly read, but its **size claim (q up to b/(10⁵ log₂ b)) does not follow from it as written** (repair 3) |
| Remark 7.1 | proved as stated |
| (TB) | **false as stated** (repair 5); not a well-posed "one open input" until restated |
| Weak point 5 (E1 at h up to b/(400 log₂ b)) | sound: E1 is stated for every h with (S), and its proof uses h only through (S) and 1.3(a) |
| Weak point 6 (constants 7 and 5ε) | 7: correct. 5ε: correct for m ≡ 1; for M̄ ≥ 2 the proof fails before the constant (repair 1) |

## 2. Line by line

**Record citations.** Checked against `PUSH24/E/PROOF.md`: E1 (§0/§4) is stated for every admissible s, every
H ≥ 0, every h with (S), with E independent of s, H, h; Lemma 1.2, Corollary E1.1 and Lemma M1 (§5, on a fibre
(H, a ∉ E), P = 𝓜(s, m), distinct labels, |y| + K′ ≤ j) are quoted correctly. `PUSH24/E/CHECK.md` gives E1, E2, E3
"sound" and M1 "correct" in a single check: the author cites them as checked once, correctly. The subset form: Lemma
F's proof counts tuples of disjoint subsets of P and applies E1 to a pattern on ≤ j positions of 𝓜(s, m); for
P′ ⊆ 𝓜(s, m) the same count gives (g′)_M b^(−M)/m! with g′ = #P′ ≤ b, and M1's proof goes through verbatim [P]. In
fact Theorems B and U use M1 only with P = 𝓜(s, m) itself; subsets enter only through M1⁺ (proved directly from E1,
Lemma B) and Proposition A.

**Lemma W.** (a)-(f) re-derived [P]; in (e) the falling factorial (g − |y| + |c|)_(|c|) ≥ (g − |y|)^(|c|) is what is
needed and holds. (c) is lossy (see repair 3) but true.

**M1⁺.** Multiplying Lemma B by 1[digit_p = w] ≥ 0 and applying E1 to patterns on 1 + |μ| ≤ j positions gives
E_x[1_p T_k] = b^(−1)E_mod T_k (1 + 2θb^(−ρ)), and the M1 bookkeeping gives the bound [P].

**LOW.** (ii): the affine map u ↦ V(u) and the count b^(v−1) + g are right; (iii): E gcd(ρ², p^k) ≤ 2p^(⌊k/2⌋) + 1 by
min(i, k − i) taking each value at most twice [P]; (iv) for p = 2: the unit group mod 2^k is C₂ × C_(2^(k−2)), the
squaring kernel has order ≤ 4 = 2e, cubing is bijective; the lift count p^(i(1−1/e)) is right [P]; (v) re-derived,
the value 3/b is attained (b = 7, 97, e = 3, t = 0) [C].

**TOP.** (i) re-derived. (ii): for k ≥ k₀ + 2, y_(k−1) ≥ y_(k₀+1) > A^e, so b^(t+1)f′(y_k) ≤ f(y_k) − f(y_(k−1)) and the
sum telescopes to ≤ B − A; k₀, k₀ + 1 cost ≤ 2b^t f′(A^e) ≤ (2/e)A/b; non-contiguous K is harmless (terms ≥ 0) [P].

**T.** Bad blocks ≤ #multiples of b^(t_e) in (A^e, B^e] ≤ 2b^(h−1) per power; #T_det(h) ≤ 2(h − 1) [P]. Note (not an
error): T_det(h) is conservative: the digits at levels eL − h, often eL − h − 1, are also constant on ≥ 84–100 % of
full blocks [C, §4(e)]. This matters only for (TB).

**Theorem B.** Partition Π = B₀ ⊔ G ⊔ M_A ⊔ U, gap_T ⊆ M_C (uses e ≤ 3), admissibility of levels A, B, C, the
covered set R_A (a union of level-A and level-B fibres), and each step T0-T4 re-checked [P]: T1/T2 use that R_A lies
in full blocks (n mod b^(t+1) uniform there); T2 second part uses M1⁺ with |m − e_w| + K′ + 1 = j; T3 bounds the count
over R_A ∖ Part₀ by the count over R₀ (non-negative quantity) and uses M1⁺ at level C with P = M_A ⊆ M_C, p ∉ M_A;
T4 uses T-goodness. Assembly: (1 − a)(1 − c) ≥ 1 − a − c, and the stated Δ_B dominates what the steps give.
**Corollary B1**: with q ≤ M ≤ b^(1/3−δ), ε = b^(−δ/2): the four leading terms are 1.01, 2 (composite edge,
needs 6^ω ≤ b^(δ/2)), 1 (14·3^ω q b^(−1/2) ≤ b^(−1/6)), 2.1 (√q b^(−1/6) and q^(1/3)b^(−1/6) = o(b^(−δ/2)) as δ < 1/3),
all other terms O(b^(−1/3−2δ) log b): total 6.11 + o(1) ≤ 7 [P]. Robin's bound gives 6^ω ≤ b^(δ/2) once
ln ln b ≥ 4.96/δ, so the uniform b₁(δ) is ≥ exp(exp(5/δ)) for composite b; for prime b it is about 2^100 for moderate δ
[J]. "Effective" is right; "computed" it is not.

**Theorem U.** Lemma G (one and two families) [P]. Bands: Θ_i disjoint since ĥ_(i+1) = 3ĥ_i + κ + 5 ≥ eĥ_i + e + κ + 2
[P]; Π = B_u ⊔ Γ_u ⊔ 𝓜(u, m_i) ⊔ Θ_i ⊔ T_i; N_i a union of level-(u, ĥ_i) fibres; #(I_b ∖ N_i) ≤ 4b^(−1/3)#I_b; main
term via M1, W(c), W(e), W(d) [P]. E1 at h = ĥ_(R_t) ≤ b/(400 log₂ b): (S) holds there (64H log₂ b = 0.16b) and
nothing else in E1's proof depends on h (weak point 5 is fine).

**Corollary U1: the gap.** The proof says S_T ≤ 2.1√q b^(−1/6) + o(1/log b). Wrong: S_T is τ_top on T_det(ĥ_(R_t)),
which has ≈ 2ĥ_(R_t) ≥ 2H/3 positions of probability ≈ q/b each, so S_T ≥ (1 − o(1))·q/(600 log₂ b), a constant
multiple of ε when q ≍ ε log₃ b. Then F·S_T, with F = M̄^M up to b^(ε log₃ M̄₀) (≤ b^(1/12)), tends to infinity for
M̄ ≥ 2 and M ≍ ε log₃ b. Evaluating Theorem U's own bound [C, `myparams.py`]: M̄ = 2, ε = 1/12, M = 52 at b = 2^1000:
upper bound 3.0·10¹¹; M = 524 at b = 2^10000: 9·10¹⁵³; all hypotheses of U1 hold there. For m ≡ 1, F → 1 and
F·S_T ≤ ε/317 + o(1), so U1 survives (1.30 against 1 + 5ε = 1.417 at ε = 1/12, b = 2^1000 … 2^100000) [C, P].

**Proposition A.** Its hypothesis μ = 1 − M(b − g + M)/b − q²/b > 0 forces q² < b and, with b − g ≈ 4λ ≈ 2.2·10⁴·q·log₂ b,
q ≲ (b/(2.2·10⁴ log₂ b))^(1/2) [C: largest q with μ > 0 is 2^39.5 at b = 2^100, 2^487.8 at b = 2^1000, against
b/(10⁵ log₂ b) = 2^76.8, 2^973.4]. The claimed reach "|J| up to about b/(10⁵ log₂ b)" is therefore not what the
proposition as written gives. It is repairable (repair 3); the loss is in Lemma W (c), not in the record.

**(TB).** On a fibre whose block makes digit_p constant (= w₀), take J = {v} with v ≠ w₀ chosen so that the band
Θ₁ ∖ {p} has E_x[hits of v] ≤ (5κ + 24)/(b − 1) (exists by averaging over v), M ≥ 1, and sum (TB) over y ∈ {0, 1}:
left side ≥ Pr_x(Y^𝓜 ≤ 1) − (5κ + 24)/(b − 1) ≥ (P_g(0) + P_g(1))(1 − o(1)) − o(1) ≈ 0.73 (M1 with q = 1), right
side ≤ C/b. Contradiction for b large [P, given M1]. Such p exist in Θ₁ on almost every fibre: p = (e, eL − ĥ₁) lies
in Θ₁ for every κ ≥ 0 and its digit is constant on 99.3–100 % of random full blocks in all four shapes [C, `tb.py`,
b = 1002…1005, h = 20, 60]. So (TB) is false as stated, for every C.

**Remark 7.1.** Ratio (b − q)/(b − q) = 1 for m ≡ 1, m_v(b − q)/(b − M) in general, re-derived [P].

## 3. Repairs for the author, most serious first

1. **Corollary U1, M̄₀ ≥ 2.** Either restrict U1 to m ≡ 1 (M̄₀ = 1), or change the top ladder: replace
   H = ⌊b/(400 log₂ b)⌋ by H = ⌊b^(5/6)⌋ in §5.2. Then S_T ≤ 2.1√q b^(−1/6) + 2q b^(−1/6)(1 + o(1)), F·S_T ≤ b^(−1/12 + o(1)),
   R_t ≥ (5/6)log₃ b·(1 − o(1)), M/R_t ≤ 1.2ε(1 + o(1)), and the ratio is ≤ (1 + ε + o(1))/(1 − 2.2ε − o(1)) ≤ 1 + 5ε for
   ε ≤ 0.16 [P for the algebra; C: 1.327 at ε = 1/12, M̄ = 2, b = 2^1000 … 2^100000]. Corrected wording: "Corollary U1.
   Fix M̄₀ ≥ 1, ε ∈ (0, 1/8] with ε·log₃(M̄₀ + 1) ≤ 1/12 and ε(1 + ln M̄₀!) ≤ 1/4. Theorem U with H = ⌊b^(5/6)⌋ gives,
   for b ≥ b₂(ε, M̄₀), b mod 5 ≠ 1, all J, m with M̄ ≤ M̄₀ and M ≤ ε log₃ b: 1 − 2ε ≤ #E/(#I_b P_b(m)) ≤ 1 + 5ε."
2. **U1 proof, m ≡ 1.** Replace "S_T ≤ 2.1√q·b^(−1/6) + o(1/log b)" by "S_T ≤ 2.1√q·b^(−1/6) + q/(200 log₂ b)·(1 + o(1))
   ≤ ε/317 + o(1)", and carry the factor (1 + ε/300) into the final product (still 1.507 < 1.625 at ε = 1/8).
3. **Proposition A.** Replace μ by ν := e^q·m!·P_g(m) (exact, > 0), and take K′ = ⌈max(e²q, q + ln(6/(εν)))⌉,
   ρ = ⌈(2q + ln(4/(εν)))/ln b⌉; then |Pr_x(Y^P_J = m) − P_g(m)| ≤ ε·P_g(m) on every fibre, by the same proof [P]. State
   the range separately as [J]: ln ν ≈ −q(b − g)²/(2b²), so j grows by well under 1 % and q up to about b/(10⁵ log₂ b) is
   plausible; as written (with μ) the range is q ≲ (b/(2.2·10⁴ log₂ b))^(1/2). Same wording fix in §0 and §9.
4. **§0, Theorem U.** Write the bound as in §5.2, with the additive 4b^(−1/3)/(1 − M/R_b − M/R_t) and with Δ_U defined.
5. **(TB).** Restate in conditional-model form: "Pr_x(digit_p = w and Y = y) ≤ C·Pr_x(digit_p = w)·P_g(y)", quantify J,
   m, j, ρ, and move the positions whose digit is constant on the block into the determined set (as in T4). Keep the
   label [open]; the claim "(TB) is the one open input" and the sketch "(TB) ⇒ upper bound to b^(1/3−δ)" are [J]
   (sketch, not written), and the sketch must use the restated form (constant band digits in J cost Σ_p Pr(digit_p ∈ J)
   over blocks, like τ_top).
6. **params.py / §4.1 Numbers.** `delta()` uses 2ε/μ for the M1 term; the formula has ε/μ. Δ_B at q = M = 1,
   b = 2^100 is 0.0100, not 0.02. The lower ends in §5.2's table come from `deltaU()`'s "low", which is not Theorem B's
   formula (it contains F and band terms); say "a variant lower bound" or recompute from Δ_B (same values to 3
   decimals here).
7. **§7 wording.** At b ≡ 3 mod 5 the leading digit of n³ equals w with probability ≈ b^(−1/6)·((w + 1)^(1/3) − w^(1/3)) ≍
   b^(−1/6)w^(−2/3), not w^(−1/2); "≍ b^(−1/6)w^(−1/2)" is the n² case (b ≡ 4 mod 5). And "the lower bound stops at 1/3"
   means the method stops (it discards edge hits; by Remark 7.1 the true m ≡ 1 count may hold further): label [J].
8. **§2 ranges.** The quoted ranges are for the tested sets only; e.g. {2, 5, 9, 13} gives 1.045 at b = 29 [C], outside
   "0.74–1.04".
9. **Corollary B1.** Say that the uniform b₁(δ) is ≥ exp(exp(5/δ)) for composite b (Robin's bound), i.e. effective but
   not practical.

## 4. Recomputed numbers (mine vs the author's)

(a) Lemma TOP [C, `top.py`; exact big-integer counts on I_b at b = 1002–1005, 2003, 2004, agreeing with the closed form
to < 5·10⁻¹⁶; closed form, error ≤ 2/#I_b, at b ≈ 10⁶, 10⁷, 10⁸]. Ratio exact/(bound (i)), w = 1, 2, 5:

| b | n², b ≡ 4 mod 5 | n³, b ≡ 3 mod 5 | b ≡ 0, 2 mod 5 (larger of n², n³) |
|---|---|---|---|
| ≈ 10⁶ | 0.820, 0.890, 0.945 | 0.772, 0.860, 0.931 | ≤ 0.086 |
| ≈ 10⁸ | 0.820, 0.890, 0.945 | 0.772, 0.860, 0.931 | ≤ 0.042 |

Bound (i) holds everywhere; sharp up to 1.3 at b ≡ 3, 4 mod 5 (author: "sharp"), and of order b^(−1/3) at b ≡ 0, 2 mod 5.
At the other shape's power the small labels never lead (probability 0). Second digit: b·Pr ≤ 1.160 against
1 + 2b^(−1/6) = 1.632 (b = 1002–2004).

(b) Lemma LOW [C, `ref.c low`, M4]: primes 5 ≤ b ≤ 199, e = 2, 3, t ≤ 3 (b ≤ 47) or t ≤ 2: max b·π = 3.000 (b = 7, 97,
e = 3, t = 0): bound 3/b holds and is attained. Composites 4…256 incl. 2^k (k ≤ 8), 27, 125, 243, 36, 100, 210: every
value satisfies (i)-(iv) (188 lines, no violation); e.g. Z₃(256) = 32 vs 6·b^(2/3) = 242; Z₃(125) = 25 vs 150; b·π at
t = 1 reaches 4.875 (b = 256, e = 3) against (ii)'s 24.5.

(c) Exactly-once / exactly-twice ratios to P_b(m) [C, `ref.c count`, exhaustive; b = 23, 25 on ivory, 29 on the M4]:

| b | J | once: mine | his | twice: mine | his |
|---|---|---|---|---|---|
| 23 | {0,1} | 0.9208 | 0.9208 | 1.040 | 1.040 |
| 23 | {1,2} | 0.9799 | 0.9799 | 1.567 | 1.567 |
| 23 | {20,21,22} | 0.9949 | 0.9949 | 0.727 | 0.727 |
| 25 | {0,1} | 0.7591 | 0.759 | 1.134 | 1.134 |
| 25 | {1,2} | 0.9712 | 0.971 | 1.022 | 1.02 |
| 25 | {22,23,24} | 0.9643 | 0.964 | 0.836 | 0.84 |
| 29 | {0,1} | 0.9593 | 0.9593 | 1.280 | 1.280 |
| 29 | {1,2} | 1.0254 | 1.025 | 1.822 | 1.82 |
| 29 | {26,27,28} | 0.9673 | 0.967 | 0.793 | 0.79 |
| 23/25/29 | {2,5,9,13} (mine) | 1.033 / 1.013 / 1.045 | – | 1.365 / 1.112 / 1.426 | – |

Counts agree exactly with `out_b23.txt`, `out_b25.txt`, `out_b29.txt`. #I_b = 0 at b = 21, 26, 31, 36 (b ≡ 1 mod 5).

(d) Parameters [C, `myparams.py`, prime b, ε = 0.01]: Δ_B(q = M = 1, b = 2^100) = 0.0100 (his 0.02, repair 6);
largest q with Δ_B ≤ 0.1: log₂ q / log₂ b = 0.262 at 2^100 (his 0.258), 0.326 at 2^1000 (his 0.326). Theorem U upper
ends (R_b = ⌈M/0.02⌉): 1.0536 (b = 2^100, q = M = 1; his 1.054), 1.0777 (q = 1, M = 2, M̄ = 2; his 1.078), 1.0668
(b = 2^1000, q = M = 20; his 1.067).

(e) (TB) positions [C, `tb.py`]: fraction of 400 random full level-h blocks on which digit (e, eL − h − d) is constant,
h = 20 and 60: d = 0: 0.993–1.000 for both powers in all four shapes; d = 1: 0.17–1.00; d = 2: 0–0.90.

## 5. The exponent, the excluded class, the summaries

- **c = 1/3 − δ** is what Theorem B gives, with the stated quantifiers (every J, every m with M ≤ b^(1/3−δ), every
  b ≥ b₁(δ), b mod 5 ≠ 1) [P]. The barrier is the method's: τ_top ≥ 1 for J ⊇ {1, …, ⌈b^(1/3)⌉} at b ≡ 4 mod 5 (the
  leading digit of n² always lies in [1, b^(1/3))), so Theorem B is vacuous there; inside B1's range it is never
  vacuous once 7b^(−δ/2) < 1. For larger q the general Theorem B is vacuous (Δ_B ≥ 1) for small-label J.
- **b ≡ 1 mod 5:** I_b is empty (Lemma 1.1; [C] at 21, 26, 31, 36), so every statement is vacuous there; the exclusion
  is needed only to define L and the shapes, not for truth.
- **U1's range** M ≤ ε log₃ b is set by M/R_t; the dependence on M̄ enters only through F and 1/P_b(m), and is right
  after repair 1 (as stated, the proof needs M̄ = 1).
- **"P4 holds two-sided over all positions for a logarithmic set of labels":** acceptable for m ≡ 1 if read as "ratio in
  [1 − 2ε, 1 + 5ε] for M ≤ ε log₃ b, hence 1 + o(1) for M = o(log b)"; for bounded multiplicities ≥ 2 only after repair 1.
- **"The lower bound holds to b^(1/3−δ)":** right, with relative error 7b^(−δ/2), on I_b (not the admissible classes).
- **(TB):** not well posed as written (false; J, m, j, ρ unquantified); "the one open input" is a judgement on an
  unwritten sketch.
- **Conjectures 1, 2, 4: "nothing moves"** — I agree [J]: the results control events of probability e^(−O(M)) with
  M ≤ b^(1/3); the conjectures need all b labels at e^(−Θ(b)), and §8's references to C2.1/C2.3 are accurate.

Sentences I would allow in a status document: *"P4 (refereed once): over all b digits of n², n³ on I_b, #E(J, m) ≥
(1 − 7b^(−δ/2))·#I_b·P_b(m) for every J, m with M ≤ b^(1/3−δ) and b ≥ b₁(δ) (written proof on line E's E1 and M1,
which are checked once). Two-sided, the ratio lies in [1 − 2ε, 1 + 5ε] for M ≤ ε·log₃ b when every label is
prescribed once (for bounded multiplicities after a referee repair of the top ladder). The middle digits alone follow
the model for far larger J (line E's Lemma M1); the obstacle is the band below the leading digits."*

## 6. Not checked

The residue-class claims of §2 (χ²/df mod b − 1), the samples at b = 32–40, the b ≤ 22 runs; the author's `p4test*.c`;
line E itself (E1, Lemma P, Proposition X: taken as the record states them); Robin's 1983 constant (taken as cited);
the (TB) ⇒ b^(1/3−δ) sketch; the range claim of the repaired Proposition A (repair 3, only estimated); b₁, b₂ numerically.

## 7. Rules

ivory: one C file (`ref.c`, `cc -O2`), all runs under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`; load
read in its own call before each run (0.02–1.12). **Slip:** one run of `myparams.py` (a slow loop over 3^R_t at
b = 2^(10⁶)) ran to its 280-second timeout, beyond the "few seconds" of the brief (inside IVORY-RULES' 300-second cap);
the program was then rewritten and later runs took seconds. Nothing under /tmp or /dev/shm. M4: `~/claude/w2-p4-ref/`
only; busy count read in its own call (1); one process chain `run_m4.sh` under `nice -n 19`, PID 32782, started
20:35:05 UTC, finished 20:35:26 UTC; looked at once after the end; nothing killed. Nothing sent or pushed.

## Second pass (repaired parts only)

*Written 2026-12-23 20:50 UTC (`date -u`) by the same referee, on the author's text as repaired (first line: repairs applied 20:48 UTC).
Nothing was re-run.*

1. **Corollary U1 (a)** (m ≡ 1, ε ∈ (0, 1/8], M = q ≤ ε log₃ b, b ≥ b₂(ε), b mod 5 ≠ 1): **proved as stated** [P]. The
   corrected S_T ≤ 2.1√q·b^(−1/6) + 2Hq(1 + 3b^(−1/6))/b ≤ ε/317 + o(1) is right (2H/b = 1/(200 log₂ b)); F = 1 + o(1);
   the final product (1 + ε/30)(1 + ε/300)(1 + ε)/(1 − 2ε) ≤ 1 + 5ε (1.507 at ε = 1/8) checked.
2. **Corollary U1 (b)**: **proved as stated** [P], line by line on the author's text: (S_U) with ĥ_(R_t) ≤ b^(5/6);
   β* ≤ b/8; R_t ≥ log₃(2H/(κ + 5)) − 1 = (5/6)log₃ b·(1 − o(1)); 2qβ*/b ≤ 10q b^(−1/6) + o(1); F ≤ b^(ε log₃ M̄₀)(1 + o(1))
   ≤ b^(1/12)(1 + o(1)); F·S_T ≤ b^(−1/12+o(1)); F·S_B ≤ b^(−1/6+o(1)) (needs 6^ω ≤ b^(1/12), absorbed in b₂; the
   "o(b^(−1/2))" in S_B is loose wording, the terms it names are O(log⁴ b/b) and O(3^ω q b^(−1/2)), harmless);
   4b^(−1/3)/P_b(m) ≤ 8b^(−1/3+0.228) using P_b(m) ≥ e^(−q)(1 − o(1))/m!, m! ≤ (M̄₀!)^q; M < R_b; final
   (1 + ε + o(1))/(1 − 2.2ε − o(1)) ≤ 1 + 5ε for ε ≤ 0.16. Exact statement: for M̄₀ ≥ 2, ε ∈ (0, 1/8] with
   ε·log₃(M̄₀ + 1) ≤ 1/12 and ε(1 + ln M̄₀!) ≤ 1/4, there is b₂(ε, M̄₀) (existence; for composite b ineffective in
   practice, via Robin) such that for every b ≥ b₂ with b mod 5 ≠ 1 and all J, m with M̄ ≤ M̄₀, M ≤ ε·log₃ b:
   1 − 2ε ≤ #E/(#I_b·P_b(m)) ≤ 1 + 5ε. His 1.238 (b = 2^600 … 2^1000, M1 precision 0.01) and my 1.327 (precision 1/12)
   are consistent. Conditional, like everything here, on line E's E1 and M1 (checked once).
3. **Proposition A** with ν: **proved as stated** [P]: η ≤ ενe^(−q) gives η/m! ≤ ε·P_g(m) (the max in K′ covers εν ≥ 6).
   Since ν ≥ μ (Lemma W (c)), the range where μ > 0 and (S) holds, q ≲ (b/(2.2·10⁴ log₂ b))^(1/2), is proved; beyond it is
   labelled [J], correctly.
4. **(TB)** as restated (conditional-model form, block-constant positions moved to D(H), quantifiers given): well posed,
   and my refutation no longer applies (it used a constant digit, now excluded, and the bound is now relative to
   Pr_x(digit_p = w)); it remains open and unchecked.
5. **Old claims gone, small items in:** confirmed in §0, §8, §9, §10: the "b/(10⁵ log₂ b)" range is now [J]; the
   "o(1/log b)" estimate appears only as the withdrawn claim; the additive 4b^(−1/3) (§0), Δ_B = 0.0100 (§4.1),
   w^(−2/3) (§0, 4.5, §7), b₁ ≥ exp(exp(5/δ)) (§0, B1) are in. One leftover: §0 and §9 still say U1 (b) is "to be
   re-checked"; after this pass that can read "refereed once".
6. **Status sentences I allow:** *"P4 (refereed twice on the repaired parts): over all b digits of n², n³ on I_b,
   #E(J, m) ≥ (1 − 7b^(−δ/2))·#I_b·P_b(m) for every J, m with M ≤ b^(1/3−δ), b ≥ b₁(δ), b ≢ 1 mod 5 (written proof,
   conditional on line E's E1 and M1, each checked once). Two-sided: the ratio lies in [1 − 2ε, 1 + 5ε] for M ≤ ε·log₃ b,
   for every label prescribed once and for bounded multiplicities, b large; so P4 holds as 1 + o(1) for M = o(log b).
   Open: the upper bound for polynomially many labels; a candidate input is the top-band statement (TB), unchecked."*
