# P12: the moment barrier, its open part

*Refereed once on 2026-12-23 (`W2/REFEREE-P12.md`, scripts `W2/p12-ref/`); repairs applied 2026-12-23 16:50 UTC. The referee recomputed independently, with his own exact simplex in another basis: M(b, 4) for 2 ≤ b ≤ 30, M(b, 5) for 5 ≤ b ≤ 30, and five values at D ≥ 6 (M(16, 6), M(20, 6), M(17, 7), M(21, 8), M(30, 7)), all agreeing exactly with this report and the record. He did NOT check: `repmp.py` (outputs read, not rerun); the float-evaluated exponent 0.3124 (MB's); MB's inputs (ρ bound, `th6.txt`) beyond reading; M(30, 10) (started, not computed).*

*Written by an agent of this program, alone (no subagents, no outside model, no web). Folder `W2/p12/`; computations on
the M4 in `~/claude/w2-p12/` (`nice -n 19`, one process at a time), light exact checks there too. Labels: [P] proved
here (proof below), [V] verified by computation (script, command, output), [R] read in the record (place), [S] a
source's claim, unchecked, [J] my judgement. Work 2026-12-23 15:50–16:39 UTC (times from `date -u`).*

## 0. The statement worked on, and the result in brief

**Definitions [R: `AGENDA/round2/LINE2-RESULT.md` §1; `MB/PROOF.md` §1; `EXPERIMENTS.md` MB.1 "Setting"].** A word is
w ∈ {0,…,b−1}^b; the uniform model U makes the b^b words equally likely. The counts are c_a(w) = #{i : w_i = a}
(Σ_a c_a = b); the profile is the multiset of nonzero counts, a partition of b. S_D is the space of polynomials in
c_0,…,c_{b−1} of degree < D that are symmetric under all permutations of the b labels (basis F_μ, |μ| ≤ D − 1). "pand"
is the profile (1^b). **M(b, D)** is the value of the LP: maximise q(pand) over probability laws q on profiles with
E_q P = E_U P for every P ∈ S_D (equivalently, MB Lemma 1, the largest probability that a word is a permutation under a
law whose average over labels and positions is (D − 1)-wise uniform). D* = 2⌊(b − 1)/5⌋. By LP duality
M(b, D) = min{E_U P : P ∈ S_D, P ≥ 0 on every profile, P(pand) = 1}.

**MB.1 as checked [R: `MB/PROOF.md` §0, `MB/CHECK.md`]:** M(b, D) ≤ 2/(b + 2) for D ≥ 5; M(b, 2k + 1) ≤ 1/‖G_k‖², which is
e^(−0.3124b + O(ln b)) at D = D*; M(b, D) ≥ e^(−0.85b) for b ≥ 8, D ≤ D*; M(b, 3) = (b − 1)/b; M(b, 4) bounded below by a
constant "not proved (measured 0.46–0.47 for 11 ≤ b ≤ 15)".

**P12 as posed [R: `OPEN.md` item P12; the wave-2 brief (not published)]:** the true exponent of M(b, D*) between 0.312 and 0.85;
whether M(b, 4) stays above a constant; the real constraints (not started here, as the brief says, because the
idealised gap has not closed).

**Results.**
- **Theorem A [P, V]:** M(b, 4) is exactly (b² − b + 2)/(2b²) for b ≡ 0, 2 (mod 3), b ≥ 6, and (b − 1)/(2b) for
  b ≡ 1 (mod 3), b ≥ 4. Small cases: M(3, 4) = 2/9, M(5, 4) = 2/5. So M(b, 4) → 1/2, and M(b, 4) ≥ 3/8 for every b ≥ 4. The second open question is closed.
- **Theorem C [P, V]:** for every b ≥ 2 and D ≥ 5, M(b, D) ≤ (2b² − b + 2)/(b²(b + 2)) (b even) resp. 2(b − 1)/(b(b + 1))
  (b odd), and **M(b, 5) equals this for b = 10, 12, 14 and every b ≥ 16** (proof for b ≥ 30, exact LP for the rest; strictly smaller at b = 5–9, 11, 13, 15). So M(b, 5) = 2/b − O(1/b²):
  for D = 5 the upper bound's power of b is the truth.
- **Theorem B [P]:** −ln M(b, D) ≤ 0.74722·b + 2 ln b + 2.89 for every b ≥ 8 and D ≤ D*: the lower-bound exponent moves
  from 0.85 to 0.7473 (same certificate as MB Th. 6, sharp bookkeeping). This is a narrowing, not a new method.
- **The gap at D*: open.** [J] Evidence (§5) says the **lower bound is the loose side** by far (a proved fact at the computed sizes, a judgement for the asymptotic exponent), and that the upper bound
  (Christoffel) is tight up to a factor that decays slowly with k: [V, float LP to b = 40, k ≤ 9] the ratio
  M·‖G_k‖² stays in [0.37, 1] and is close to a function of k²/b alone, about e^(0.1 − k²/(2b)); extrapolated (a
  judgement) the exponent at D* would be about 0.33. The representer family behind the 0.85 (MB Lemma 3), with the
  exact maximum over profiles instead of MB Lemma 4's worst-case bound, gives **exactly certified** lower bounds within a
  factor 2–13 of the LP optimum at b ≤ 40 (e.g. M(40, 14) ≥ 9.76e−6 against 1.30e−4, while the best Lemma-4 bound there
  is about e^(−0.55·40) ≈ 3e−10, interpolating `MB/v40.txt`): most of the loss is in the worst-case step (the family itself loses about e^(0.065b)). No explicit family of such certificates for all b
  was found, so the asymptotic lower bound stays at 0.7473.

## 1. Small D: the constraint space

Write (c)_r = c(c − 1)…(c − r + 1) and S2, S3, S4 for Σ_a (c_a)_r with r = 2, 3, 4: functions of the profile (labels
with c_a = 0 contribute 0). The statistics S2, S3, S4 (no subscript) are not to be confused with the spaces S_D.

**Lemma 0 [P].** As functions on profiles of b, S_4 = span{1, S2, S3} and S_5 = span{1, S2, S3, S4, S2²}. Under U,
E S2 = b − 1, E S3 = (b − 1)(b − 2)/b, E S4 = (b − 1)(b − 2)(b − 3)/b², E S2² = (b − 1)²(b + 2)/b.

*Proof.* Every symmetric polynomial of degree ≤ 4 in the c_a is a polynomial in the power sums p_r = Σ_a c_a^r of
weighted degree ≤ 4, i.e. in span{p_1^i p_2^j p_3^l p_4^m : i + 2j + 3l + 4m ≤ 4}. On profiles p_1 = b is constant, so
the span is {1, p_2, p_3, p_4, p_2²} (degree ≤ 4) and {1, p_2, p_3} (degree ≤ 3). Since c² = (c)_2 + c,
c³ = (c)_3 + 3(c)_2 + c and c⁴ = (c)_4 + 6(c)_3 + 7(c)_2 + c, we have p_2 = S2 + b, p_3 = S3 + 3S2 + b,
p_4 = S4 + 6S3 + 7S2 + b, which gives both spans. Under U each c_a ~ Bin(b, 1/b), so E(c_a)_r = (b)_r/b^r and
E Sr = (b)_r/b^(r−1) (r = 2, 3, 4). For E S2²: S2 = 2X with X = Σ_a C(c_a, 2) the number of position pairs with equal digits;
E X = (b − 1)/2 and Var X = (b − 1)²/(2b) (MB Th. 1, checked [R: `MB/CHECK.md` Claim 1]: the C(b, 2) pair indicators
have mean 1/b and are pairwise independent). So E S2² = 4(Var X + (E X)²) = (b − 1)²(2/b + 1) = (b − 1)²(b + 2)/b. ∎

[V] `W2/p12/d5check.py` recomputes all four right-hand sides from the exact profile law of U (rational arithmetic) for
every b it runs, and asserts equality.

So M(b, 4) is a two-moment problem in (S2, S3) and M(b, 5) a four-moment problem in (S2, S3, S4, S2²).

## 2. Theorem A: M(b, 4) exactly

**Theorem A [P].** (a) For every b ≥ 1, M(b, 4) ≤ (b² − b + 2)/(2b²). (b) For b ≡ 1 (mod 3), b ≥ 4,
M(b, 4) ≤ (b − 1)/(2b). (c) Equality holds in (a) for b ≡ 0, 2 (mod 3) with b ≥ 6, and in (b) for b ≡ 1 (mod 3) with
b ≥ 4. The two remaining small cases are M(3, 4) = 2/9 and M(5, 4) = 2/5 [V, `d4check.txt`; confirmed by the referee's exact LP]. In particular M(b, 4) → 1/2, and M(b, 4) ≥ 3/8 for every b ≥ 4 (b ≡ 1: (b − 1)/(2b) ≥ 3/8; b ≡ 0, 2, b ≥ 6: ≥ 4/9; b = 5: 2/5).

*Proof.* (a) Let P1 = (1/(2b)) Σ_a c_a(c_a − 2)(c_a − 3). The identity c(c − 2)(c − 3) = (c)_3 − 2(c)_2 + 2c gives
P1 = (S3 − 2S2 + 2b)/(2b), so P1 ∈ S_4 (degree 3). For integers c ≥ 0, c(c − 2)(c − 3) is 0 at c = 0, 2, 3, equals 2 at
c = 1, and is positive for c ≥ 4; so P1 ≥ 0 on every profile, and P1(pand) = 2b/(2b) = 1. By Lemma 0,
E_U P1 = ((b − 1)(b − 2)/b − 2(b − 1) + 2b)/(2b) = (b² − b + 2)/(2b²). Weak duality gives (a).

(b) Let P2 = (Σ_a c_a(c_a − 3)² − 4)/(4(b − 1)). From c(c − 3)² = c³ − 6c² + 9c and the expressions of p_2, p_3,
Σ_a c_a(c_a − 3)² = S3 − 3S2 + 4b, so P2 ∈ S_4. Nonnegativity when Σ_a c_a = b ≡ 1 (mod 3): the term c(c − 3)² is 0 for
c ∈ {0, 3}; it is ≥ 54 for c ≡ 0 (mod 3), c ≥ 6; it is ≥ 4 for c ≡ 1 (values 4, 4, 112, … at c = 1, 4, 7, …); it is
≥ 2 for c ≡ 2 (values 2, 20, … at c = 2, 5, …). Since Σ c_a ≡ 1 (mod 3), some c_a ≢ 0 (mod 3). If some c_a ≡ 1 the sum
is ≥ 4. Otherwise every nonzero residue is 2, and their number r satisfies 2r ≡ 1 (mod 3), so r ≥ 2 and the sum is ≥ 4.
Hence P2 ≥ 0. P2(pand) = (4b − 4)/(4(b − 1)) = 1, and by Lemma 0
E_U P2 = ((b − 1)(b − 2)/b − 3(b − 1) + 4b − 4)/(4(b − 1)) = ((b − 1)(b − 2)/b + (b − 1))/(4(b − 1)) = (b − 1)/(2b).

(c) Lower bounds, by explicit laws on profiles. Write 3^j 2^i 1^m for the profile with j labels of count 3, i of count 2,
m of count 1 (and b − i − j − m labels of count 0; this needs 3j + 2i + m = b, and then i + j + m ≤ b holds).

*Case b ≡ 0, 2 (mod 3), b ≥ 6.* For j with 0 ≤ j ≤ b/3 and j ≡ b (mod 2) let λ_j = 3^j 2^((b−3j)/2). Then
S2(λ_j) = 6j + (b − 3j) = b + 3j and S3(λ_j) = 6j. Put j* = b(b − 2)/(3(b + 2)) and M = (b² − b + 2)/(2b²), so that
1 − M = (b − 1)(b + 2)/(2b²). Admissible j0 ≤ j* ≤ j1 exist: the smallest admissible j is 0 (b even) or 1 (b odd), and
j* ≥ 1 ⇔ b² − 5b − 6 ≥ 0 ⇔ b ≥ 6; for the largest, write b = 3m + r: if r = 0 then j = m = b/3 is admissible (b − 3m = 0)
and b/3 > j*; if r = 2 then j = m = (b − 2)/3 is admissible (b − 3m = 2) and (b − 2)/3 ≥ b(b − 2)/(3(b + 2)). Take
π ∈ [0, 1] with πj1 + (1 − π)j0 = j* and Q = M·δ_pand + (1 − M)(π δ_{λ_j1} + (1 − π) δ_{λ_j0}). Then
E_Q S3 = (1 − M)·6j* = ((b − 1)(b + 2)/(2b²))·(2b(b − 2)/(b + 2)) = (b − 1)(b − 2)/b and
E_Q S2 = (1 − M)(b + 3j*) = ((b − 1)(b + 2)/(2b²))·(2b²/(b + 2)) = b − 1, which are U's values (Lemma 0). So Q is feasible and
M(b, 4) ≥ M.

*Case b ≡ 1 (mod 3), b ≥ 4.* Let λ′ = 3^((b−4)/3) 2² (S2 = 2b − 4, S3 = 2b − 8) and λ″ = 3^((b−1)/3) 1¹ (S2 = S3 = 2b − 2).
With ϵ = 2/(b + 1) and R = (1 − ϵ)δ_λ′ + ϵδ_λ″: E_R S2 = 2b − 4 + 2ϵ = 2b(b − 1)/(b + 1) and
E_R S3 = 2b − 8 + 6ϵ = 2(b − 1)(b − 2)/(b + 1). With M = (b − 1)/(2b), 1 − M = (b + 1)/(2b), Q = Mδ_pand + (1 − M)R has
E_Q S2 = b − 1 and E_Q S3 = (b − 1)(b − 2)/b. ∎

Complementary slackness explains the supports: P1 vanishes exactly on profiles with all counts in {0, 2, 3}, P2 on those
with all counts in {0, 3} and one count off by the minimal amount; the extremal laws live there.

**[V] Exact LP check.** `W2/p12/d4check.py` (M4, `~/claude/w2-p12/`, the exact rational simplex of `MB/momlp.py` imported
unchanged): for every b in 4 ≤ b ≤ 26 the exact LP value equals the closed form where Theorem A claims it, the
certificates satisfy min P ≥ 0 and E_U P = closed form exactly; also M(3, 4) = 2/9 and M(5, 4) = 2/5 (the two
exceptions; Theorem A claims nothing there); output `W2/p12/d4check.txt`. It also agrees with the five
D = 4 values already in the record (`AGENDA/round2/out/out_b{11..15}_D4.txt`: 56/121, 67/144, 6/13, 23/49, 106/225).

## 3. Theorem C: M(b, 5) exactly for b = 10, 12, 14 and b ≥ 16, and a sharper bound for every D ≥ 5

**Theorem C [P].** Let X = S2/2 (an integer on every profile) and n = b/2 for b even, n = (b − 1)/2 for b odd.
(a) For every b ≥ 2 and D ≥ 5, M(b, D) ≤ E_U[(X − n)(X − n − 1)]/(n(n + 1)), which equals
(2b² − b + 2)/(b²(b + 2)) for b even and 2(b − 1)/(b(b + 1)) for b odd. (Both are below MB Th. 1's 2/(b + 2), by
(b − 2)/(b²(b + 2)) resp. 4/(b(b + 1)(b + 2)): a small gain; the point is (b).)
(b) For every b ≥ 30, M(b, 5) equals the value in (a). With the exact LP (below): M(b, 5) equals it for b = 10, 12, 14 and every b ≥ 16, and is strictly smaller for b = 5–9, 11, 13, 15.

*Proof.* (a) P = (X − n)(X − n − 1)/(n(n + 1)) has degree 4 in the counts, so P ∈ S_5 ⊆ S_D; it is ≥ 0 at every integer X;
P(pand) = 1 since X(pand) = 0. With E X = (b − 1)/2 and E X² = (b − 1)²/(2b) + (b − 1)²/4 (Lemma 0):
for b even, n(n + 1) = b(b + 2)/4, 2n + 1 = b + 1, and
b(b + 2)·E P = (b − 1)²(b + 2)/b − 2(b² − 1) + b(b + 2) = (2b² − b + 2)/b;
for b odd, n(n + 1) = (b² − 1)/4, 2n + 1 = b, and (b² − 1)·E P = (b − 1)²(b + 2)/b − 2b(b − 1) + (b² − 1)
= (b − 1)(2b − 2)/b, so E P = 2(b − 1)/(b(b + 1)).

(b) The law. Let M be the value in (a) and u = 1/(1 − M). Let R be the law of the profile 4^l 3^j 2^i 1^m (m = b − 2i − 3j − 4l)
where (j, l) and X are independent: X ∈ {n, n + 1} with P(X = n + 1) = p, (j, l) ∈ {0, 1} × {L, L + 1} with product
weights, and i = X − 3j − 6l (so that S2 = 2i + 6j + 12l = 2X). Its statistics: S3 = 6j + 24l, S4 = 24l.
Feasibility of Q = Mδ_pand + (1 − M)R needs, by Lemma 0,
(i) E_R S2 = (b − 1)u, (ii) E_R S2² = (b − 1)²(b + 2)u/b, (iii) E_R S3 = (b − 1)(b − 2)u/b,
(iv) E_R S4 = (b − 1)(b − 2)(b − 3)u/b².
*(i)–(ii):* a two-point law on {2n, 2n + 2} with mean μ₁ has variance (μ₁ − 2n)(2n + 2 − μ₁). The required variance is
(b − 1)²u((b + 2)/b − u). Equating, the u² terms cancel and u = 4n(n + 1)/((b − 1)(4n + 2) − (b − 1)²(b + 2)/b).
For b even this is u = b²(b + 2)/((b − 1)(b² + b + 2)), i.e. M = 1 − 1/u = (2b² − b + 2)/(b²(b + 2)), and
μ₁ = (b − 1)u = b²(b + 2)/(b² + b + 2) ∈ (b, b + 2) = (2n, 2n + 2) for b > 2. For b odd, u = b(b + 1)/(b² − b + 2),
M = 2(b − 1)/(b(b + 1)), and μ₁ = (b − 1)b(b + 1)/(b² − b + 2) ∈ (b − 1, b + 1) = (2n, 2n + 2) (clearing
denominators: μ₁ > b − 1 ⇔ 2b > 2, and μ₁ < b + 1 ⇔ 0 < 2). So p = (μ₁ − 2n)/2 ∈ (0, 1) and (i), (ii) hold.
*(iii)–(iv):* they say E l = (b − 1)(b − 2)(b − 3)u/(24b²) =: ℓ̄ and E j = ((iii) − (iv))/6 = (b − 1)(b − 2)u/(2b²) =: j̄.
Since 1 < u ≤ (b + 2)/b, 0 < j̄ < (b − 1)(b − 2)(b + 2)/(2b³) < 1/2; take L = ⌊ℓ̄⌋ and product weights on
{0, 1} × {L, L + 1} with marginal means j̄ and ℓ̄.
*Validity of every support profile* (i ≥ 0 and m ≥ 0 for X ∈ {n, n + 1}, j ∈ {0, 1}, l ∈ {L, L + 1}):
i ≥ 0 is worst at X = n, j = 1, l = L + 1 and needs L ≤ (n − 9)/6; since L ≤ ℓ̄ < (b + 2)/24 (use (b−1)(b−2)(b−3)/b³ < 1)
and n ≥ (b − 1)/2, it suffices that (b + 2)/24 ≤ (b − 19)/12, i.e. b ≥ 40; for 30 ≤ b ≤ 39 directly: 1 ≤ ℓ̄ < 41/24 (lower
bound: next sentence), so L = 1, and n ≥ 15 gives (n − 9)/6 ≥ 1. m = b − 2i − 3j − 4l = b − 2X + 3j + 8l ≥ 0 is worst at X = n + 1, j = 0, l = L and needs
8L ≥ 2n + 2 − b ∈ {1, 2}, i.e. L ≥ 1, which holds since ℓ̄ ≥ (b − 1)(b − 2)(b − 3)/(24b²) ≥ 1 for b ≥ 30.
So Q is a feasible law with Q(pand) = M. ∎ (Referee's remark: S_5 contains no product of S2 with S3 or S4, so the coupling of X with (j, l) never enters the moments; independence is not needed.)

Note: n is not chosen by optimising (a) over n; (b) shows the choice is optimal for b ≥ 30 by matching.

**[V] Exact LP check.** `W2/p12/d5check.py` (M4, exact rational simplex of `MB/momlp.py`): for 5 ≤ b ≤ 29 the
certificate of (a) is exact (min P = 0, P(pand) = 1, E_U P = closed form) at every b, and the exact LP equals the closed
form at b = 10, 12, 14 and every 16 ≤ b ≤ 29; it is strictly smaller at b = 5–9, 11, 13, 15 (e.g. M(11, 5) = 35/242,
M(13, 5) = 1646/12675, M(15, 5) = 102/875). The run was stopped by me after b = 29 (an earlier version of this report said it stopped at b = 27 and left 27–29
uncovered; that was stale against the stored output, as the referee found); b = 27, 28, 29 are equal (13/189, 257/3920,
28/435), confirmed independently by the referee's exact certified LP (`W2/p12-ref/lp_D5.txt`); output
`W2/p12/d5check.txt`. It also agrees with the record's D = 5 values (`MB/check` own LP; `AGENDA/round2/out`; M(30, 5) =
443/7200 = (2·900 − 30 + 2)/(900·32)).

**What A and C say about the "shape" question [J].** For fixed D the record had: power of b at most ⌊D/4⌋ − ½ (upper,
Th. 4) or 1 (D ≤ 8, Th. 1), at least (D − 1)/2 (lower, Th. 7). Now D = 3, 4, 5 are exact: b⁰, b⁰ (limit 1/2), b^(−1).
The Christoffel bound gives M(b, 2k + 1) ≤ 1/‖G_k‖² with ‖G_k‖² ≍ b^⌊k/2⌋ for fixed k (w_s = C(b, s)E(Y − 1)^s and
E(Y − 1)^s is of order b^(−⌈s/2⌉) by the standard Gamma-moment asymptotics, not written out here; exactly w_2 = b/2,
w_3 = 2b/3), i.e. power ⌊(D − 1)/4⌋; at D = 5 that is the truth. The LP data at fixed k
(ratio M·‖G_k‖² → 1 as b grows, §5) suggest the Christoffel power is the truth for every fixed D (a conjecture, not
proved).

## 4. Theorem B: the lower bound exponent 0.7473

**Theorem B [P].** For every b ≥ 8 and 1 ≤ D ≤ D*, −ln M(b, D) ≤ 0.747220·b + 2 ln b + 2.89.

*Proof.* Exactly MB Th. 6's certificate (nodes a_i = 2i, i = 0…k, k = D* − 1, x = b/2), with the same checked inputs
[R: `MB/PROOF.md` Th. 5, Th. 6; `MB/CHECK.md` Claim 2]: M(b, D) ≥ M(b, D*) ≥ 1/V_2 with
V_2 = Σ_{i ≡ k (2)} C(k, i)·(x)_{k+1}/(k!(x − i))·ρ_{2i}, ρ_a ≤ e^(8/7)·e^(b f(a/b)), f(θ) = (1 − θ)ln(1 − θ) + θ,
(x)_{k+1}/k! ≤ (k + 1)·C(⌈b/2⌉, k + 1), x − i ≥ 0.1b + 1.4 ≥ 1. Only the two exponential estimates are sharpened.
(1) Let N = ⌈b/2⌉ ∈ [b/2, (b + 1)/2] and m = k + 1; since 0.4b − 2 ≤ D* ≤ 0.4b − 0.4, m ∈ [0.4b − 2, 0.4b − 0.4]. So
0.8 − 4.8/(b + 1) = (0.8b − 4)/(b + 1) ≤ m/N ≤ (0.8b − 0.8)/b < 0.8, and the lower end is ≥ ½ for b ≥ 16. H is decreasing
on [½, 1], so ln C(N, m) ≤ N·H(m/N) ≤ N·H(0.8 − δ) with δ = 4.8/(b + 1). By the mean value theorem and
|H′(θ)| = ln(θ/(1 − θ)) ≤ ln 4 on [½, 0.8], H(0.8 − δ) ≤ H(0.8) + δ ln 4. Hence
ln C(N, m) ≤ ((b + 1)/2)·H(0.8) + ((b + 1)/2)(4.8/(b + 1)) ln 4 ≤ 0.2502013(b + 1) + 3.3272, with H(0.8) = 0.5004024.
(2) Σ_i C(k, i) e^(b f(2i/b)) ≤ (k + 1) max_i exp(b[κH(i/k) + f(2κ i/k)]) with κ = k/b < 0.4. The bracket is increasing in κ
(its κ-derivative is H(α) + 2α f′(2κα) ≥ 0, f′(θ) = −ln(1 − θ) ≥ 0), and 2κα < 0.8 < 1, so it is at most
g := max_{α∈[0,1]} φ(α), φ(α) = 0.4H(α) + f(0.8α). φ is strictly concave on (0, 1): φ″(α) = −0.4/(α(1 − α)) + 0.64/(1 − 0.8α),
and 0.64α(1 − α) − 0.4(1 − 0.8α) = −0.64α² + 0.96α − 0.4 < 0 for all α (discriminant 0.9216 − 1.024 < 0). Its maximiser
solves (1 − α)/α = (1 − 0.8α)², α* = 0.9431722883…, and g = φ(α*) = 0.4970178669… [V: `W2/p12/gconst.py`, 60-digit
decimal bisection on φ′, output in §7].
Collecting, with k + 1 ≤ 0.4b: ln V_2 ≤ 8/7 + ln(k + 1) + 0.2502013(b + 1) + 3.3272 + ln(k + 1) + g·b
≤ (0.4970179 + 0.2502013)b + 2 ln(0.4b) + 4.7203 ≤ 0.747220b + 2 ln b + 2.8877 for b ≥ 16.
For 8 ≤ b ≤ 460 the checker's exact sweep gives ln V_2 ≤ 0.7343b [R: `MB/CHECK.md` Claim 2, `MB/check/th6.txt`], which is
smaller. ∎

The record already listed about 0.744 for these nodes as a measured value (`MB/PROOF.md` §5, the `vlp.py` bullet: "0.744 from nodes 2i"), so Theorem B proves a constant that was known numerically. The exponent 0.74722 is the true growth rate of V_2 (its largest term has that exponent; not needed). The LP-optimal
node choice of the same Lemma 4 bound (`MB/vlp.py`) gives ln V/b = 0.62, 0.63, 0.63, 0.64 at b = 30, 40, 50, 80 [R:
`MB/v*.txt`], so the **Lemma-4 route cannot go below about 0.62–0.66** whatever the nodes [J from those values; the
asymptotic optimum of that one-dimensional LP is not computed].

## 5. Which side of 0.312 … 0.85 is loose: the evidence

**Method [V].** `W2/p12/patdrv.py` + `W2/p12/patrows.c` (M4, `~/claude/w2-p12/`, floating-point HiGHS LP via a venv in that
folder): the LP of §0 with the constraints written as the pattern law of a random (D − 1)-tuple of positions (MB Lemma 1;
rows = partitions μ of D − 1, each divided by its U-value; columns scaled to max entry 1 because HiGHS rejects
coefficients above 1e15). Every run checks the rows against U's exact profile law (max error ≤ 5e−14) and reproduces the
record's exact values (M(21, 8) = 0.018976, M(21, 9) = 0.0077551, M(25, 8) = 0.017412, M(30, 5) = 0.0615278). These are
**numerical optima, not certificates**. Christoffel = 1/‖G_k‖², k = ⌊(D − 1)/2⌋, computed exactly (MB Lemma 2(b)).

**Table 1 [V]** (`W2/p12/patdrv.txt`; odd D = 2k + 1; R = M·‖G_k‖², the LP optimum over the Christoffel bound):

| b | D | k | M (float LP) | ln M / b | 1/‖G_k‖² | R | k²/b |
|---|---|---|---|---|---|---|---|
| 21 | 9 | 4 | 7.755e−3 | −0.231 | 1.038e−2 | 0.747 | 0.76 |
| 30 | 5 | 2 | 6.153e−2 | −0.093 | 6.250e−2 | 0.984 | 0.13 |
| 30 | 7 | 3 | 2.563e−2 | −0.122 | 2.778e−2 | 0.923 | 0.30 |
| 30 | 9 | 4 | 5.257e−3 | −0.175 | 5.848e−3 | 0.899 | 0.53 |
| 30 | 11 | 5 | 1.364e−3 | −0.220 | 2.020e−3 | 0.675 | 0.83 |
| 30 | 13 | 6 | 3.509e−4 | −0.265 | 6.173e−4 | 0.569 | 1.20 |
| 30 | 15 | 7 | 1.042e−4 | −0.306 | 2.125e−4 | 0.490 | 1.63 |
| 40 | 9 | 4 | 3.438e−3 | −0.142 | 3.601e−3 | 0.955 | 0.40 |
| 40 | 11 | 5 | 9.699e−4 | −0.174 | 1.186e−3 | 0.818 | 0.63 |
| 40 | 13 | 6 | 2.152e−4 | −0.211 | 3.159e−4 | 0.681 | 0.90 |
| 40 | 15 | 7 | 5.880e−5 | −0.244 | 1.003e−4 | 0.586 | 1.23 |
| 40 | 17 | 8 | 1.540e−5 | −0.277 | 3.149e−5 | 0.489 | 1.60 |
| 40 | 19 | 9 | 3.859e−6 | −0.312 | 1.048e−5 | 0.368 | 2.03 |

Even D at the corollary degree: M(30, 10) = 3.337e−3 (D* = 10; ln M/b = −0.190), M(30, 12) = 8.687e−4. The run b = 40,
D = 21 (627 rows) was stopped by me after about 8 minutes without output; b = 50 was not run (§8).

**Reading [J, from Table 1].**
- R ≤ 1 everywhere (it must be: Theorem 2 of MB), and R stays in [0.37, 1] at every measured size: the Christoffel
  bound is within a factor 3 of the optimum up to k = 9.
- R is, to within ±0.03, a function of k²/b alone: (30, 7) and (40, 8) give 0.490 and 0.489 at k²/b = 1.63 and 1.60;
  (30, 6) and (40, 7) give 0.569 and 0.586 at 1.20 and 1.23; (30, 5) and (40, 6) give 0.675 and 0.681 at 0.83 and 0.90.
  For 0.6 ≤ k²/b ≤ 2, −ln R ≈ 0.5·k²/b − 0.1. At fixed k, R → 1 as b grows (k = 4: 0.747, 0.899, 0.955 at b = 21, 30, 40):
  for fixed D the Christoffel power of b looks exact (proved at D = 5, Theorem C).
- If −ln R grows like b·h(k/b) with h(κ) ≈ κ²/2 (the measured law, extrapolated far outside the measured range
  k²/b ≤ 2), then at the corollary degree (k ≈ 0.2b) the true exponent would be about 0.3124 + 0.02 ≈ 0.33. This is
  an extrapolation, not evidence of the constant; what the data do show is that the upper bound is the near side.
- The measured ln M/b at D ≈ 0.4b + 1 is −0.231, −0.265, −0.277 at b = 21, 30, 40, moving toward the upper bound's
  asymptotic value; the proved lower bound is e^(−0.747b) and the best possible Lemma-4 bound is e^(−0.62b) to
  e^(−0.64b) at b ≤ 80 [R: `MB/v*.txt`]. At b = 40, D = 13 the truth is e^(−0.211b): the Lemma-4 bound loses a factor
  of order e^(0.3b) there.
- **Verdict [J]:** the loose side is the lower bound (0.85, now 0.747), by a wide margin; the upper bound 0.3124 is
  probably within a few hundredths of the truth at D*, and slightly loose (the factor R decays).

**The representer family with the exact maximum [V].** Is the loss of the lower bound in the family of representers
(MB Lemma 3) or in its worst-case step (MB Lemma 4)? The family: ψ(c) = Σ_j γ_j β_j u_j(c), u_j(c) = e_j(c)/C(b, j)
(the elementary symmetric mean of the counts), β_j = b^j/(b)_j, with Σ_j γ_j (j)_s = (b)_s for s ≤ D − 1. It contains
MB Lemma 3's φ (the agreement probabilities are linear in the e_j(c)/(b)_j). **Lemma R [P]:** for such γ,
E_U[Pψ] = P(pand) for every P ∈ S_D, hence M(b, D) ≥ 1/max_c ψ(c). *Proof.* β_j u_j is the density of the law U_j
(a uniform j-subset T of positions carries a uniform injection, the other positions iid uniform): the U_j-probability of
a word w is b^(−b)·β_j·P_T(w_T injective) = b^(−b)β_j e_j(c)/C(b, j). For P of Efron–Stein degree ≤ D − 1 (MB Lemma 1(a))
and |S| = s, E_{U_j} P^{=S} is 0 unless S ⊆ T (a coordinate outside T is uniform and independent of the rest) and equals
E_Perm P^{=S} if S ⊆ T (w_S is then a uniform injection); P(S ⊆ T) = (j)_s/(b)_s. So E_U[P β_j u_j] =
Σ_s ((j)_s/(b)_s)·p_s with p_s = E_Perm P^{=s}, and E_U[Pψ] = Σ_s p_s = E_Perm P = P(pand). If P ≥ 0 and P(pand) = 1,
1 = E_U[Pψ] ≤ max ψ·E_U P. ∎
`W2/p12/repmp.py` finds the best γ of this family (90…220-digit simplex by column generation) and then **checks the
result exactly** (rational arithmetic: the reproduction identities, and max_c ψ(c) over every profile of b), so each
line below is a proved lower bound at that (b, D):

| b | D | certified lower bound (exact) | ln/b | LP optimum M (Table 1 / record) | ln/b | factor lost |
|---|---|---|---|---|---|---|
| 20 | 7 | 9.337e−3 | −0.234 | 3.380e−2 | −0.169 | 3.6 |
| 20 | 9 | 2.434e−3 | −0.301 | (not computed; M(21, 9) = 7.76e−3) | | |
| 30 | 5 | 3.412e−2 | −0.113 | 6.153e−2 | −0.093 | 1.8 |
| 30 | 7 | 5.081e−3 | −0.176 | 2.563e−2 | −0.122 | 5.0 |
| 30 | 10 = D* | 4.318e−4 | −0.258 | 3.337e−3 | −0.190 | 7.7 |
| 30 | 13 | 5.484e−5 | −0.327 | 3.509e−4 | −0.265 | 6.4 |
| 40 | 14 = D* | 9.759e−6 | −0.288 | 1.297e−4 | −0.224 | 13.3 |
| 40 | 17 | 1.211e−6 | −0.341 | 1.540e−5 | −0.277 | 12.7 |

(M(40, 14) = 1.297e−4 from `patdrv.txt`.) The factor lost grows with b: at D* it is 7.7 at b = 30 and 13.3 at b = 40,
i.e. ln(factor)/b = 0.068 and 0.065. So the family's own exponent seems to sit about 0.06–0.07 above the truth [J, two
sizes]: an exponential loss, but a small one next to Lemma 4's (ln/b ≈ 0.33–0.36 at these sizes).

For comparison, at b = 30, D = 13 the best Lemma-4 bound gives ln/b = −0.62 [R: `MB/v30.txt`, k = 12]; the same family
with the exact maximum gives −0.327. **Most of the loss of the proved
lower bound is in the worst-case step, not in the family:** at these sizes the family is within a factor 2–13 of the
truth. At every computed optimum the maximum of ψ is attained at several profiles at once (ψ(pand) = max ψ in every case, and the
first other maximiser printed is (10, 10, 10), (15, 15), (15, 15), (10, 10, 10) at b = 30, D = 5, 7, 10, 13 and (7, 7, 6) at
b = 20, D = 9: profiles with two or three labels, where ψ reduces to Σ_{j≤3} γ_j β_j u_j), an equalisation that a
closed-form γ would have to reproduce.

## 6. Where each route stops

**Upper side (the 0.312).** MB Th. 2's certificate (G_k/G_k(pand))² is optimal among squares of one symmetric
polynomial of degree ≤ k [P: for symmetric q of degree ≤ k, q(pand) = E_U[q·G_k] ≤ ‖q‖·‖G_k‖ by Cauchy–Schwarz, since
E_U[q g] = q(pand) and q ⊥ g − G_k]. Any improvement must use that the counts are integers: Theorems A and C do exactly
that (c(c − 2)(c − 3) ≥ 0 and (X − n)(X − n − 1) ≥ 0 on integers), and the LP's factor R (§5) shows such certificates gain
a factor of roughly e^(−k²/(2b)) at the measured sizes. I found no family of integrality certificates for growing D; the
route stops there. Nearest earlier items: MB Th. 1 and 2.

**Lower side, worst-case step (MB Lemmas 3–4, Th. 5–6).** Theorem B sharpens the bookkeeping to 0.7473; the best nodes
cannot beat about 0.62–0.66 (`MB/vlp.py`), because Lemma 4 replaces each agreement ratio by its maximum over all words,
which is attained at pand itself term by term, so the cancellation between positive and negative terms of the
reproducing measure is lost. Stops at ≈ 0.62–0.66 [J, from the LP values at b ≤ 80].

**Lower side, the same family with the exact maximum (Lemma R).** Lemma R is proved, and the family's exact optimum is within a factor
2–13 of the truth at b ≤ 40 (§5; about e^(0.065b) at D*). What is missing is an explicit γ, for every b, with a proved bound on
max_c Σ_j γ_j β_j e_j(c)/C(b, j). Two partial tools: (i) u_j(c) is nonincreasing in j with u_0 = u_1 = 1 (Newton's
inequalities make it log-concave), so max_c ψ ≤ max_J Σ_{j≤J} γ_j β_j [P: a nonincreasing [0, 1]-sequence with
u_0 = u_1 = 1 is a convex combination of the indicators 1[j ≤ J], J ≥ 1] — a provable relaxation, but [J] for γ
supported on spread nodes with alternating signs and unimodal magnitudes it gains only a polynomial factor over Lemma 4
(such an alternating sum is bounded by its largest term, which already has the Lemma-4 exponent); I did not compute its
exact optimum; (ii) for a profile with m singletons, u_j(c) is a
polynomial in j of degree b − m, so near-pandigital profiles are controlled by low-degree interpolation, but the binding
profiles of the optimum are far from pandigital. Stops here: no explicit γ found.

**Lower side, explicit extremal laws.** At D = 4 and 5 the extremal laws are explicit (Theorems A, C): pand plus a few
profiles with counts in {0, 1, 2, 3, 4}. At D = 5 this works because the constraint space splits into the moments of
the single integer statistic X = S2/2 (a two-point law on adjacent integers) and two linear knobs (S3, S4) that can be
set independently of X. From D = 6 on the constraints contain mixed moments (S2·S3, S2³, S3², …) that couple the knobs
to X; the LP supports at D = 8, 9 (`AGENDA/round2/LINE2-RESULT.md` §2; Table 1 runs) use 10–30 profiles with counts up to
5–8, and I did not find a parametrised family that matches them. Stops at D = 5.

**Prior work** was not searched (no web access in this assignment); the record names Peled, Yadin and Yehudayoff (2011)
for the two-label analogue [R: `EXPERIMENTS.md` MB.1, "Trust"], which I did not read.

**Real constraints:** not started, as the brief says, because the idealised gap at D* moved only on the lower side
(0.85 → 0.747).

**DEAD-ENDS paragraph (proposed).** *Lower bounds for the moment barrier through the worst-case agreement ratio (MB
Lemma 4).* Bounding each agreement probability of a word with a uniform permutation by its maximum over all words loses
all cancellation in the reproducing measure; with the best nodes the bound stalls at about e^(−0.62b)…e^(−0.66b)
(one-dimensional LP, b ≤ 80), against float-LP optima with ln M/b = −0.190 and −0.224 at D* for b = 30, 40 (not certificates; exact family
certificates give ln M/b ≥ −0.258 and −0.288 there; the asymptotic exponent is open). The same representer family with the exact maximum over
profiles is within a factor 2–13 of the truth at b ≤ 40 (exact certificates, `W2/p12/repmp*.txt`), losing about
e^(0.065b) at D*; a proof must control max_c Σ_j γ_j β_j e_j(c)/C(b, j) over all count profiles, not term by term.
(W2/P12, 2026-12-23.)

## 7. Files, commands, outputs

Scripts (all in `W2/p12/`, run on the M4 in `~/claude/w2-p12/` with `nice -n 19`; outputs copied back here):
- `d4check.py` (exact; imports `MB/momlp.py` unchanged): `python3 -I d4check.py 3 26` → `d4check.txt`.
- `d5check.py` (exact; same): `python3 -I d5check.py 5 40`, stopped by me after b = 29 → `d5check.txt` (b = 5…29).
- `patrows.c` (`cc -O2 -o patrows patrows.c -lm`) and `patdrv.py` (float HiGHS LP of M(b, D), venv `~/claude/w2-p12/venv`
  with numpy, scipy, highspy, mpmath installed there only): `python patdrv.py 21 8 9`, `25 8`, `30 5 7 9 10 11 12 13 15`,
  `40 9 11 13 15 17 19 21` (the last D stopped by me), `40 14` → `patdrv.txt` (b ≤ 30 and b = 40, D = 14: rerun into
  this file at the end; b = 40, other D: `run40.log`).
- `repmp.py` (the representer family, high-precision LP + exact certificate check): `python repmp.py 20 7 9`,
  `30 5 7 10 13` (column-generation batch 30), `40 14 17` (batch 150; the file now has 150) → `repmp20.txt`,
  `repmp30.txt`, `repmp40.txt`. The batch size affects only speed: every printed bound is checked exactly.
- `gconst.py` (Theorem B's constants, 60-digit decimal; ivory, under a second): output
  α* = 0.943172288328420966…, g = 0.497017866930674185…, H(0.8) = 0.500402423538187879…, g + H(0.8)/2 = 0.747219078699768125….
- Superseded, kept for the record (do not use their numbers): `repfam.py` (float LP of the same family: its values at
  b ≥ 30 were shown wrong by the exact check, e.g. it claimed M(40, 9) ≥ 0.21 > M(40, 9) = 0.0034), `repexact.py`,
  `repcg.py` (exact simplex: too slow at b = 30), `repcg2.py` (float LP after exact elimination: certificates far from
  optimal because of cancellation).

## 8. Rules

Followed: no subagents; on ivory only reading, writing and one sub-second constant computation (`gconst.py`); nothing
under `/tmp` or `/dev/shm` written by me; every computation on the M4 inside `~/claude/w2-p12/`, `nice -n 19`, one
process of mine at a time, long runs detached with a PID file (`run.pid`) and looked at with later calls; processes
stopped only by recorded PID; nothing pushed or sent; no model name in any file.

Not followed (all minor, listed for the record):
1. One launch on the M4 (the first `repcg.py` chain, PID 77638 with child 77640) was sent in the same batch of tool calls
   as its count, which printed 5; I read the count only afterwards and stopped both processes by PID about 10 s after
   the start. The next count printed 4 and the run was started again.
2. Before `d5check.py` the count I relied on was taken about a minute earlier (it printed 3), not in the call
   immediately before; the count right after printed 4 (including mine).
3. One `sleep 1` inside an ssh command on the M4 (after a `kill`), i.e. a one-second foreground sleep.
4. `gconst.py` ran on ivory under `nice -n 19 timeout 60 python3 -I`, not under the full wrapper of
   the machine rules (not published) (no `ionice -c3`, no `ulimit -v`); it is a 60-digit bisection that finishes in well under a
   second.
5. A debugging run of `repmp.py` (a sign bug in converting high-precision numbers to fractions) looped until its own
   500 s timeout on the M4 before I fixed the bug; it produced no result that is used.

Computations not run: `patdrv.py` at b = 50 (all D) and at b = 40, D = 21 (stopped); `d5check.py` for 30 ≤ b ≤ 40
(stopped after b = 29; Theorem C(b) covers b ≥ 30);
an exact (high-precision) evaluation of the monotone relaxation W; the family optimum at b = 40, D = 9; the real
constraints (not started, by the brief).

## 9. State at hand-back

Nothing of mine runs on the M4 or on ivory (checked with `ps` at 16:39 UTC, `date -u`). The M4 folder `~/claude/w2-p12/`
holds the scripts, the venv and the outputs (copies of all outputs are in `W2/p12/`).
