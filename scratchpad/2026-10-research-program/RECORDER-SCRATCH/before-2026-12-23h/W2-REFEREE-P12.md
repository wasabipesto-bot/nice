# Referee report on W2/P12-MOMENT.md (the moment barrier, its open part)

*Independent referee, alone (no subagents). Scripts and outputs in `W2/p12-ref/`; one exact LP run on the M4 in
`~/claude/w2-p12ref/` (`nice -n 19`). Labels: **proved here**, **verified by computation** (script, command, output),
**read** (place), **a source's claim (unchecked)**, **my judgement**. Written 2026-12-23 (times below from `date -u`).*

## Verdict per item

| item | verdict |
|---|---|
| 1. Definitions, direction | correct; the objects are the record's (LINE2 §1 = `AGENDA/round2/LINE2-RESULT.md` §1, MB §1); direction stated right |
| 2. Theorem A | **proved as stated** (both directions; laws and certificates checked by hand and exhaustively) |
| 3. Theorem C | (a) **proved as stated**; (b) **proved as stated for b ≥ 30**; the gap 27 ≤ b ≤ 29 is **closed here by exact certified LP**: M(b, 5) equals the closed form at b = 27, 28, 29. One factual error in the report: its own stored `W2/p12/d5check.txt` already contains b = 27, 28, 29 (all equal), contrary to §3 and §7 |
| 4. Theorem B | **proved as stated** (constants recomputed to 50 digits; range b ≥ 8 covered) |
| 5. Recompute | M(b, 4) for 2 ≤ b ≤ 30, M(b, 5) for 5 ≤ b ≤ 30, M(16, 6), M(20, 6), M(17, 7), M(21, 8), M(30, 7): **all agree exactly** with the report and the record |
| 6. Evidence, "where routes stop" | reproducible from stored outputs (Table 1 Christoffel column and R recomputed exactly); "the lower bound is the loose side" is a **judgement** asymptotically (proved only at the computed sizes); one wording repair in the proposed DEAD-ENDS paragraph; nothing in the record contradicted |
| 7. Public sentences | below |

## 1. Definitions and direction

**Read** (`AGENDA/round2/LINE2-RESULT.md` §1, "Words, model", "Counts, profile", "Statistic class", "Event", "LP"; `MB/PROOF.md`
§0–§1): words in {0,…,b−1}^b, U uniform, counts c_a, profile = partition of nonzero counts, S_D = label-symmetric polynomials
in the counts of degree < D, pand = (1^b), the LP maximising q(pand) over laws on profiles matching E_U on S_D, D* =
2⌊(b−1)/5⌋. The report's §0 states exactly these; the citation "LINE2 §1" is that file and section and says what the
report attributes to it. The equivalent word-level form (MB Lemma 1(d)) needs D − 1 ≤ b, which the report does not repeat;
it holds at every D used (D ≤ D* < b).

**Direction (my reading, checked against `PUBLIC/DEAD-ENDS.md` row "Upper bounds on the number of nice numbers from
low-degree symmetric statistics").** M(b, D) is the largest pandigital mass that no statistic of S_D can rule out, so a
larger M means a stronger barrier (such statistics certify less), a smaller M a weaker one. Theorem B raises the proved
lower bound on M (e^(−0.85b) → e^(−0.7473b − 2 ln b − 2.89)) and so strengthens the barrier; Theorem C lowers the upper
bound at D ≥ 5 slightly (a weaker barrier, by a factor 1 − O(1/b)); Theorem A shows degree < 4 statistics cannot push the
mass below 3/8. The report's phrases "the lower-bound exponent moves from 0.85 to 0.7473" (§0) and "moved only on the lower
side (0.85 → 0.747)" (§6) have the direction right: the exponent γ in M ≥ e^(−γb) decreased.

## 2. Theorem A (M(b, 4))

**Proved here (line by line).**
- Lemma 0: on profiles p_1 = b, so S_4 = span{1, S2, S3}, S_5 = span{1, S2, S3, S4, S2²}; E_U S_r = (b)_r/b^(r−1);
  E S2² = 4(Var X + (E X)²) = (b − 1)²(b + 2)/b with MB Th. 1's Var X = (b − 1)²/(2b). Correct.
- (a) c(c − 2)(c − 3) = (c)_3 − 2(c)_2 + 2c (expanded: c[(c−1)(c−2) − 2(c−1) + 2] = c(c² − 5c + 6)); values 0, 2, 0, 0
  at c = 0, 1, 2, 3 and > 0 for c ≥ 4; E_U P1 = ((b²−3b+2)/b + 2)/(2b) = (b² − b + 2)/(2b²). Correct for every b ≥ 1.
- (b) c(c − 3)² = (c)_3 − 3(c)_2 + 4c; values 4, 2, 0, 4, 20, 54, 112 at c = 1…7. The sum is ≥ 4 when Σc ≡ 1 (mod 3):
  not all counts ≡ 0; a count ≡ 1 gives ≥ 4; otherwise the r counts ≡ 2 satisfy 2r ≡ 1, so r ≥ 2 and the sum ≥ 4. E_U P2 =
  ((b−2)/b + 1)/4 = (b − 1)/(2b). Correct (b ≥ 2).
- (c), b ≡ 0, 2 (mod 3), b ≥ 6: S2(3^j 2^((b−3j)/2)) = b + 3j, S3 = 6j; 1 − M = (b − 1)(b + 2)/(2b²); (1 − M)·6j* =
  (b − 1)(b − 2)/b and (1 − M)(b + 3j*) = b − 1. j* ≥ 1 ⇔ (b − 6)(b + 1) ≥ 0 (needed only for odd b, where the smallest
  admissible j is 1; for even b, j0 = 0 always works); the largest admissible j (b/3 or (b − 2)/3) is ≥ j*. Correct.
- (c), b ≡ 1 (mod 3), b ≥ 4: λ′ = 3^((b−4)/3)2², λ″ = 3^((b−1)/3)1; E_R S2 = 2b(b − 1)/(b + 1), E_R S3 = 2(b − 1)(b − 2)/(b + 1);
  times (b + 1)/(2b) these are U's values. Correct.
- "≥ 3/8 for every b ≥ 4": (b − 1)/(2b) is increasing (3/8 at b = 4); (b² − b + 2)/(2b²) = 1/2 − (b − 2)/(2b²) ≥ 4/9 for
  b ≥ 6; b = 5 gives 2/5 (computation below). Correct; M(b, 4) → 1/2 from both forms.

**Verified by computation** (`W2/p12-ref/check.py`, `python3 -I check.py lemma0 26`, `A 26`, `C 26` → `lemma0_A_C.txt`):
Lemma 0's four moments against U's exact profile law for 2 ≤ b ≤ 26; P1 ≥ 0 on every profile, P1(pand) = 1, E_U P1 = closed
form for every 2 ≤ b ≤ 26; the same for P2 at every b ≡ 1 (mod 3); the explicit laws of (c) are probability laws on valid
profiles and match E S2, E S3 exactly at every claimed b ≤ 26. Exact LP: `check.py lp 4 2…30` → `lp_D4.txt`: equality
with the closed form at every 2 ≤ b ≤ 30 except b = 3 (2/9) and b = 5 (2/5). (At b = 2 the value 1/2 also equals the closed
form of (a); the theorem does not claim b = 2, harmless.)

**Theorem A as it stands:** M(b, 4) = (b² − b + 2)/(2b²) for b ≡ 0, 2 (mod 3), b ≥ 6 (and b = 2), M(b, 4) = (b − 1)/(2b) for
b ≡ 1 (mod 3), b ≥ 4; M(3, 4) = 2/9, M(5, 4) = 2/5; hence M(b, 4) ≥ 3/8 for b ≥ 4 and → 1/2.

## 3. Theorem C (D ≥ 5)

**(a) Proved here.** X = S2/2 is an integer; P = (X − n)(X − n − 1)/(n(n + 1)) has degree 4, is ≥ 0 at integers, P(pand) = 1.
With E X = (b − 1)/2, E X² = (b − 1)²(b + 2)/(4b) and (b − 1)²(b + 2) = b³ − 3b + 2: b even, b(b + 2)E P = 2b − 1 + 2/b; b odd,
(b² − 1)E P = 2(b − 1)²/b. Both closed forms correct, and the differences from 2/(b + 2) are (b − 2)/(b²(b + 2)) and
4/(b(b + 1)(b + 2)) as stated. **Monotonicity in D (proved here):** for D ≤ D′, S_D ⊆ S_D′, so every law feasible for D′ is
feasible for D, and M(b, D′) ≤ M(b, D); equivalently a certificate P ∈ S_5 is admissible for every D ≥ 5 (weak duality:
q(pand) ≤ E_q P = E_U P). So (a) holds for every D ≥ 5, b ≥ 2.

**(b) Proved here for b ≥ 30.** The two-point law of S2 on {2n, 2n + 2}: equating its variance with the required one gives
u = b²(b + 2)/((b − 1)(b² + b + 2)) (even), b(b + 1)/(b² − b + 2) (odd), and 1 − 1/u is exactly the value of (a) (I redid both
expansions); μ₁ lies strictly inside (2n, 2n + 2) for b > 2. ℓ̄ and j̄ are correct ((iii) − (iv) gives 6E j =
3(b − 1)(b − 2)u/b²), j̄ < 1/2. Support validity: i ≥ 0 needs L ≤ (n − 9)/6 (holds via ℓ̄ < (b + 2)/24 for b ≥ 40, and L = 1,
n ≥ 15 for 30 ≤ b ≤ 39); m ≥ 0 needs L ≥ 1, i.e. ℓ̄ ≥ 1. A point the proof uses without saying it: S_5 contains no product of
S2 with S3 or S4 (degree ≥ 5), so the coupling of X with (j, l) is irrelevant to the moments; independence is not needed.
**Where 30 comes from:** ℓ̄ ≥ 1 (with the factor u) fails at b = 28 (ℓ̄ = 0.998) and b = 27 (0.957); at b = 29, ℓ̄ = 1.041
so L = 1, but i ≥ 0 fails at the product cell X = n = 14, j = 1, l = 2 (i = −1). So the inequality that fails below 30 is
m ≥ 0 (b ≤ 28) and i ≥ 0 (b = 29), both for the product coupling. **Verified by computation** (`check.py Claw 5 400` →
`claw.txt`): the literal product law is valid and matches all four moments exactly for every 30 ≤ b ≤ 400 and for no b < 30;
a non-product coupling (X ∈ {n, n + 1}, j ≤ 2, l ≤ L + 2, any joint law with the required means, valid cells only) is
feasible exactly at b = 10, 12, 14 and 16 ≤ b ≤ 29 — the same set where the LP equals the closed form.

**The gap 27–29: closed (verified by computation).** My own exact LP (`W2/p12-ref/reflp.py`, `check.py lp 5 5…30` on ivory,
10.8 s in total, → `lp_D5.txt`), each value certified by an exact primal on all rows and an exact dual polynomial ≥ 1[pand]
on every profile: M(27, 5) = 13/189, M(28, 5) = 257/3920, M(29, 5) = 28/435, each equal to the closed form. **Error in the
report:** §3 says the b = 27 run "did not finish… so 27 ≤ b ≤ 29 are covered by neither", and §7 says `d5check.txt` covers
b = 5…26; the stored `W2/p12/d5check.txt` (modified 16:36 UTC, before the report's 16:39) contains b = 27, 28, 29 with
"equal: True". The text is stale against its own output; the conclusion (equality there) is right and now independently
confirmed.

The exact LP values quoted in §3 (M(11, 5) = 35/242, M(13, 5) = 1646/12675, M(15, 5) = 102/875, equality at 10, 12, 14,
16–26, strict inequality at 5–9, 11, 13, 15) all agree with mine to the last digit.

**Theorem C as it stands:** for every b ≥ 2 and D ≥ 5, M(b, D) ≤ (2b² − b + 2)/(b²(b + 2)) (b even), 2(b − 1)/(b(b + 1))
(b odd); M(b, 5) equals this for b = 10, 12, 14 and every b ≥ 16 (proof for b ≥ 30; exact certified LP for the rest,
two independent programs agreeing), and is strictly smaller for b = 5–9, 11, 13, 15.

## 4. Theorem B

It sharpens MB Theorem 6 (`MB/PROOF.md` §4, "Theorem 6 (the corollary range)"), same nodes a_i = 2i, same V_2, same
inputs (ρ_a ≤ e^(8/7)e^(bf(a/b)), MB Lemma 4; read, checked in `MB/CHECK.md`).

**Proved here (line by line).** Lagrange weights ℓ_i(b) = (−1)^(k−i)C(k, i)(x)_{k+1}/(k!(x − i)) (recomputed). (x)_{k+1}/k! =
(k + 1)C(x, k + 1) ≤ (k + 1)C(N, k + 1) since 0 < x − j ≤ N − j for j ≤ k; 1/(x − i) ≤ 1. (1) D* ∈ [0.4b − 2, 0.4b − 0.4],
m/N ∈ [0.8 − 4.8/(b + 1), 0.8); the lower end is ≥ ½ for b ≥ 15; ln C(N, m) ≤ N H(m/N), H decreasing on [½, 1],
|H′| ≤ ln 4 on [½, 0.8]: ln C(N, m) ≤ ((b + 1)/2)H(0.8) + 2.4 ln 4. (2) C(k, i) ≤ e^(kH(i/k)); the bracket κH(α) + f(2κα) is
increasing in κ (derivative H(α) + 2α f′(2κα) ≥ 0, f′(θ) = −ln(1 − θ)), κ < 0.4; φ″ < 0 since −0.64α² + 0.96α − 0.4 has
negative discriminant; φ′ = 0 ⇔ (1 − α)/α = (1 − 0.8α)². Collecting: ln V_2 ≤ (g + H(0.8)/2)b + 2 ln(k + 1) +
8/7 + H(0.8)/2 + 2.4 ln 4, and 2 ln(k + 1) ≤ 2 ln b + 2 ln 0.4.

**Verified by computation** (`W2/p12-ref/bconst.py`, 50-digit Decimal, own code → `bconst.txt`): α* = 0.94317228832842…,
g = 0.49701786693067…, H(0.8) = 0.50040242353818…, slope g + H(0.8)/2 = 0.74721907869977 ≤ 0.747220; additive constant
8/7 + H(0.8)/2 + 2.4 ln 4 + 2 ln 0.4 = 2.88758 ≤ 2.89. All agree with the report's `gconst.py` values.

**Range.** The analytic part needs b ≥ 15 (stated b ≥ 16, fine). For 8 ≤ b ≤ 460 the checker's exact sweep (`MB/check/th6.txt`,
read: max ln V_2/b = 0.72919 on 8…320, 0.73429 on 321…460) gives ln V_2 ≤ 0.7343b, below the bound. Small b against exact LP
values (mine): −ln M(b, D*) = 0.78 (b = 11–15, D* = 4), 2.49 (b = 16, D* = 6), 3.96 (b = 21, D* = 8), against a bound
≥ 0.747·11 + 2 ln 11 + 2.89 ≈ 15.9; the inequality holds with the right direction (it is very loose at small b).

**Remarks.** (i) The record already listed "the 0.744 from nodes 2i" as a measured value (`MB/PROOF.md` §5, the `vlp.py`
bullet); Theorem B proves the corresponding constant, it is not a new method (the report says so). (ii) "0.74722 is the
true growth rate of V_2" (§4) is unproved (marked "not needed"); consistent with th6.txt's slowly rising ln V_2/b. (iii) The
0.3124 upper exponent quoted in §0 is MB's, evaluated in floating point (MB §3 says so).

**Theorem B as it stands:** for every b ≥ 8 and 1 ≤ D ≤ D*, −ln M(b, D) ≤ 0.74722·b + 2 ln b + 2.89.

## 5. Independent recomputation

Own program `W2/p12-ref/reflp.py`: rows are power-sum monomials p_ν (parts ≥ 2, |ν| ≤ D − 1) plus 1 (a different basis
from the report's S_r/F_μ), U's profile law from multinomial counts (asserted to sum to b^b), a dense two-phase Fraction
simplex, then an exact certification independent of the pivoting (primal ≥ 0 satisfying every row, dual polynomial
≥ 1[pand] on every profile, E_U of it, recomputed from U's law, equal to the primal value). Nothing from `W2/p12/` or `MB/`
is imported.

| quantity | mine (exact) | report / record | agreement |
|---|---|---|---|
| M(b, 4), 2 ≤ b ≤ 30 | `lp_D4.txt` | `d4check.txt` (3…26), closed forms, record 56/121, 67/144, 6/13, 23/49, 106/225 | exact, every b |
| M(b, 5), 5 ≤ b ≤ 30 | `lp_D5.txt` | `d5check.txt` (5…29), M(30, 5) = 443/7200 | exact, every b |
| M(16, 6) | 2029/24576 | `AGENDA/round2/out/out_b16_D6.txt` | exact |
| M(20, 6) | 2271013/31520000 | `out_b20_D6.txt` | exact |
| M(17, 7) | 3381502107752/88047773304183 = 0.03840531 | `out_b17_D7.txt` 3.840531e−02 | all printed digits |
| M(21, 8) | 51375055703945/2707412152034016 = 0.018975706 | record 0.018976, `patdrv.txt` 1.897571e−02 | all printed digits |
| M(30, 7) (M4) | 150574688563/5874405120000 = 0.0256323297 | Table 1 2.563e−2, `patdrv.txt` 2.563233e−02 | all printed digits |

M(30, 10) (= D*, float 3.337232e−3 in Table 1) was started on the M4 at 16:46:45 UTC and stopped by me by PID at 16:49:05
UTC after about 2 CPU-minutes without output (30 rows × 5604 profiles in pure-Python Fractions); not computed.

## 6. Evidence and "where the routes stop"

- **Table 1 (reproducible).** `W2/p12/patdrv.txt` and `run40.log` contain every M value of Table 1. I recomputed the
  Christoffel column exactly (`extra.py` → `extra.txt`, ‖G_k‖² = Σ_{s≤k}C(b, s)a_s) and R = M·‖G_k‖²: all 13 rows agree
  (0.568 against the report's 0.569 at (30, 13) is rounding of the printed M). These M are float optima, not certificates
  (the report says so); three of them (M(21, 8), M(30, 5), M(30, 7)) now have exact certified values that agree.
- **Certified family lower bounds.** `repmp20/30/40.txt` print "EXACT: reproduction True … CERTIFIED M(b,D) ≥ …" with the
  values of the report's table; I did not rerun `repmp.py`. I checked Lemma R itself: the proof is correct (U_j density
  b^(−b)β_j e_j(c)/C(b, j); P(S ⊆ T) = (j)_s/(b)_s; needs D − 1 ≤ b for MB Lemma 1(a)), and `extra.py` verifies the exact
  reproduction identity E_U[fψ] = f(pand) on every row and 1/max ψ ≤ M at (12, 5) (two node sets), (16, 6), (17, 7).
- **"The lower bound is the loose side."** At the computed sizes it is a proved fact: e.g. at b = 40, D* = 14 the truth lies in
  [9.76e−6, 3.16e−4] (exact family certificate; Christoffel with k = 6), i.e. ln M/b ∈ [−0.288, −0.201], far above
  e^(−0.747b). As a statement about the asymptotic exponent it is **a judgement** (the report labels the verdict [J], but §0's
  bold "Evidence (§5) says the lower bound is the loose side by far" should carry the same label). The 0.33 extrapolation,
  "R a function of k²/b", "the Christoffel power is the truth for every fixed D" and "Lemma-4 route cannot go below
  0.62–0.66" are judgements or conjectures and are labelled so. "‖G_k‖² ≍ b^⌊k/2⌋" in §3 is unproved ("not written out");
  w_2 = b/2 and w_3 = 2b/3 I recomputed (a_2 = 1/(b − 1), a_3 = 4/((b − 1)(b − 2))).
- **§6 upper side:** the Cauchy–Schwarz optimality of (G_k/G_k(pand))² among squares of one polynomial of ES-degree ≤ k is
  correct (q(pand) = E_U[qg] = E_U[qG_k]).
- **Repair to the proposed DEAD-ENDS paragraph:** "against a truth near e^(−0.3b)" states an extrapolation as fact. Replace by:
  "against float-LP optima with ln M/b = −0.190 and −0.224 at D* for b = 30, 40 (not certificates; exact family
  certificates give ln M/b ≥ −0.258 and −0.288 there; the asymptotic exponent is open)".
- **Against the record:** nothing contradicted. MB's "M(b, 4) ≈ 0.46, lower bound not proved" is now proved (Theorem A
  closes it); MB Th. 1's 2/(b + 2) is improved by O(1/b³), as stated; Theorem B proves MB's measured 0.744-type constant for
  nodes 2i. `PUBLIC/DEAD-ENDS.md`'s row quotes e^(−0.85b); after acceptance it should read e^(−0.747b) (not changed by me).

## 7. Two sentences for the public record

Proved (written, exact-LP checked): degree < 4 label-symmetric count statistics cannot push the pandigital mass below
(b − 1)/(2b) or (b² − b + 2)/(2b²) (exact values, so at least 3/8 and tending to 1/2), at degree < 5 the exact value is
(2b² − b + 2)/(b²(b + 2)) (b even) or 2(b − 1)/(b(b + 1)) (b odd) for b ≥ 16 and b = 10, 12, 14, and at the corollary degree
2⌊(b − 1)/5⌋ the mass is at least e^(−0.7473b − 2 ln b − 2.89) (previously e^(−0.85b)). Open: the true exponent at that degree,
which lies between 0.312 and 0.747 by proof and about 0.19–0.22 at b = 30, 40 by floating-point LP (an extrapolation suggests about
0.33, not evidence of the constant), and the whole question with the real constraints (leading digits, digit sum, two words,
block laws).

## 8. What I did not check; rules; state

Not checked: `repmp.py` and the certified family bounds of §5's second table (outputs read, not rerun); `patdrv.py`/HiGHS runs
beyond the three exact matches; the float-evaluated 0.3124; MB's inputs (ρ bound, th6.txt) beyond reading; prior literature.

Rules: no subagents; nothing written under /tmp or /dev/shm; on ivory every run under
`nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout … python3 -I …'` after reading load1 (≤ 0.64 throughout); one
process at a time. Deviation: two ivory runs took about 11 s each (`check.py lp 5 5…30`, `check.py lp 8 21`), longer than "a
few seconds" in the brief (well inside IVORY-RULES' five-minute limit). M4: count read in a separate call before each start
(3 both times), `nice -n 19`, one process at a time, inside `~/claude/w2-p12ref/`, PID in `run.pid`; no sleep, no wait loop.
The M(30, 10) run was stopped by its recorded PIDs (80727 timeout wrapper, 80729 python). State at hand-back: nothing of
mine runs on ivory or on the M4 (checked with `ps`, 16:49 UTC). Files on the M4: `~/claude/w2-p12ref/` (copies of
`reflp.py`, `check.py`, outputs; `lp_30_7.txt` copied back here).
