FALSE (checked 2026-12-22, `CHECK.md`): for every D ≥ 5, M(b, D) ≤ 2/(b + 2) (exact, three-line proof), so no absolute γ gives M(b, D) ≥ e^(−γD) on b ≥ 8, D ≤ 2⌊(b−1)/5⌋; this refutes it for every b ≥ 16, where D* ≥ 5. PROVED and checked instead: M(b, D) ≥ e^(−0.85b) for every b ≥ 8 and D ≤ 2⌊(b−1)/5⌋, so the mass exceeds the model's b!/b^b by at least e^(0.15b)/(e√b). The shape (D/b)^(Θ(D)) holds only for 5 ≤ D ≤ b/4 and b large (b₀ not computed).

*Written 2026-12-22 07:14 UTC by the MB prover, alone; independently checked in `CHECK.md` (07:25 UTC) and revised to the checked state 2026-12-22 07:27 UTC; the pre-revision text is `PROOF-checked-2026-12-22.md`. Scripts and outputs are in this folder, and the runs are on the M4 (`~/claude/mb/`). Labels: [P] proved here; [C] checked by exact computation; [M] measured.*

## 0. Summary

Notation: k = D − 1, D* = 2⌊(b−1)/5⌋, U = the uniform model, "pand" = the profile (1^b).

| statement | status |
|---|---|
| Target: M(b, D) ≥ e^(−γD) for an absolute γ on the whole range | **false** (Th. 1) |
| M(b, D) ≤ 2/(b+2) for all D ≥ 5 | [P], exact; the LP value is within 0.5–6 % of it at D = 5 |
| M(b, 2k+1) ≤ 1/‖G_k‖² (the Christoffel bound at pand) | [P]; within a factor 0.48–1 of the LP at every measured (b, D) with D ≥ 5 |
| M(b, k+1) ≥ 1/V(b, k), where V is a one-dimensional polynomial LP | [P] |
| M(b, D) ≥ e^(−0.85b) for all 1 ≤ D ≤ D*, b ≥ 8 | [P] (analytic for b ≥ 358; the checker's exact rational verification for 8 ≤ b ≤ 460, `check/th6.txt`) |
| Shape: (D/b)^(c₂D) ≤ M ≤ (D/b)^(c₁D) for 5 ≤ D ≤ b/4, b ≥ b₀ (b₀ not computed); false at D = 3, 4 | [P] via Th. 1, 4, 7; the constants ¼ and ½ hold only when D/ln b → ∞ |
| M(b, 3) = (b−1)/b exactly; M(b, 1) = M(b, 2) = 1 | [P] |
| M(b, 4) bounded below by an absolute constant | **not proved** (measured 0.46–0.47 for 11 ≤ b ≤ 15) |
| Word level (D − 1 ≤ b): agreement on S_D ⇔ the S_b × S_b symmetrisation is (D−1)-wise uniform; it is implied by (D−1)-wise uniformity, strictly weaker, and has the same extremal value M | [P] |

For 5 ≤ D ≤ b/4 and b large the decay is (D/b)^(Θ(D)), not e^(−Θ(D)); at D = 3, 4 it is not of that form (M(b, 3) = (b−1)/b, M(b, 4) ≈ 0.46). In particular the LINE2 remark that "M depends almost only on D" holds only for D ≤ 4. At D = 5 the exact LP value falls from 0.145 (b = 11) to 0.0615 (b = 30) [C], in step with 2/(b+2).

## 1. Setting, and the word-level meaning (item 2, corollary part)

Words w ∈ [b]^b, U uniform. A function on words has *Efron–Stein degree ≤ k* if it is a sum of functions each depending on at most k coordinates. Write L_k for the space of such functions, and f^{=S}, f^{=s}, f^{≤k} for the Efron–Stein components under U.

**Lemma 1 [P].** Assume D − 1 ≤ b throughout. (a) Every P ∈ S_D, viewed as a function of w, lies in L_{D−1}.
(b) For a law Q on words, the following are equivalent:
- (i) E_Q P = E_U P for every P ∈ S_D;
- (ii) for a uniform ordered (D−1)-tuple of distinct positions drawn independently of w ~ Q, the set partition ("equality pattern") that w induces on the tuple has the law it has under U;
- (iii) the average of Q over S_b(labels) × S_b(positions) is (D−1)-wise uniform, meaning every D−1 positions carry iid uniform digits.

(c) (D−1)-wise uniformity of Q implies (i). The converse fails for every D ≥ 2.
(d) M(b, D) = max Q(w is a permutation) over (D−1)-wise uniform laws Q on words.

*Proof.* (a) F_μ(c(w)) = Σ over ordered |μ|-tuples of distinct positions of the indicator that the tuple's equality pattern is the fixed set partition with ordered blocks of sizes μ. Each term depends on |μ| ≤ D − 1 positions.

(b) By the same identity, E_Q F_μ = (b)_{|μ|} · P_Q(pattern of a random |μ|-tuple = π_μ). By exchangeability within the tuple, the pattern law of a random (D−1)-tuple is fixed by the numbers P(pattern = π_μ) with |μ| = D − 1, and it determines the smaller ones by marginalising. So (i) ⇔ (ii). The symmetrised law Q̄ has the same pattern law as Q, and is position-exchangeable and label-symmetric. A label-symmetric law on [b]^{D−1} is determined by its pattern law, and U's pattern law is that of the uniform law. So (ii) ⇔ (iii).

(c) The forward direction is (a) together with the fact that a (D−1)-wise uniform law agrees with U on L_{D−1}. Counterexample to the converse: w_1 ≡ 0 and w_2, …, w_b iid uniform. Its profile law equals U's, because relabelling maps it to U, so (i) holds for every D. Yet it is not even 1-wise uniform.

(d) Q̄ in (iii) has Q̄(perm) = Q(perm), and every (D−1)-wise uniform law satisfies (i). ∎

So the H4 class is *strictly weaker* than "every set of fewer than D positions carries exactly uniform joint digits", but it has the same pandigital extremum. Every bound below is therefore also a bound for (D−1)-wise independent uniform digits.

## 2. The counterexample

**Theorem 1 [P].** For every b ≥ 2 and D ≥ 5, M(b, D) ≤ 2/(b+2).

*Proof.* Let X = Σ_a C(c_a, 2), the number of unordered pairs of positions carrying equal digits. X is a symmetric polynomial of degree 2 in the counts. Under U the C(b,2) pair indicators have mean 1/b and are pairwise independent: two pairs sharing a position are independent because the shared digit is uniform. So E X = (b−1)/2 and Var X = C(b,2)(1/b)(1−1/b) = (b−1)²/(2b).

For s > 0 take P = (X − s)²/s². Then P ∈ S_5 ⊆ S_D, P ≥ 0, and P(pand) = 1 because X(pand) = 0. Choosing s = E X + Var X / E X gives E_U P = Var X / E[X²] = (1/(2b))/(1/(2b) + 1/4) = 2/(b+2). By duality M(b, D) ≤ E_U P. ∎

Consequence: for any γ, the target fails at D = 5 for every b > 2e^(5γ) − 2 with D* ≥ 5. So it is a refutation for b ≥ 16, the range where D = 5 is allowed; for 8 ≤ b ≤ 15 (D* ≤ 4) Theorem 1 says nothing. [C] E X, Var X and the value 2/(b+2) are exact against the profile law for 8 ≤ b ≤ 30. Every LP value with D ≥ 5 in `AGENDA/round2/out` and `MB/out_lp` lies below the bound (`checks.py a`, output `ca.txt`). At D = 5 the ratio LP/(2/(b+2)) runs 0.94 to 0.995.

## 3. Upper bound: the Christoffel function at pand (item 2)

Let g = dPerm/dU = (b^b/b!)·1[w is a permutation], and G_k = g^{≤k}.

**Lemma 2 [P].**
(a) G_k(w) = Σ_{t=0}^{k} (−1)^{k−t} C(b−t−1, k−t) (b^t/(b)_t) e_t(c(w)), where e_t is the elementary symmetric polynomial of the counts. So G_k ∈ S_{k+1}.
(b) G_k(pand) = ‖G_k‖² = Σ_{s≤k} w_s, where w_s = ‖g^{=s}‖² = C(b,s)·a_s ≥ 0, a_s = Σ_t C(s,t)(−1)^{s−t} b^t/(b)_t = E[(Y−1)^s], and Y = b/X with X ~ Gamma(b+1, 1). This holds for s ≤ b.
(c) Σ_s w_s ρ^s = E_π[(1−ρ)^{b−F}(1−ρ+ρb)^F], where F is the number of fixed points of a uniform permutation.

*Proof.*
(a) E[g | w_T] = (b^t/(b)_t)·1[w_T injective]. Inclusion–exclusion over S ⊇ T with |S| ≤ k uses Σ_{j≤m}(−1)^j C(n,j) = (−1)^m C(n−1, m). The number of injective t-subsets is e_t(c).
(b) G_k(pand) = E_Perm G_k = E_U[g G_k] = ‖G_k‖². Next, w_S = E_Perm g^{=S} equals Σ_{T⊆S}(−1)^{|S∖T|} b^t/(b)_t. Finally b^t/(b)_t = E[(b/X)^t], since E X^{−t} = (b−t)!/b!.
(c) E[g T_ρ g], with the noise kernel ∏_i(1 − ρ + ρb·1[w_i = w′_i]), evaluated on two independent uniform permutations. ∎

**Theorem 2 [P].** For 2k + 1 ≤ D: M(b, D) ≤ 1/‖G_k‖² ≤ 1/w_k.

*Proof.* P = (G_k/G_k(pand))² lies in S_{2k+1}, is ≥ 0, equals 1 at pand, and has E_U P = 1/‖G_k‖². ∎

At k = 2 this is Theorem 1, since G_2 is affine in X. [C] Over all 50 exact LP values, M_LP · ‖G_k‖² lies between 0.46 and 1.00; for D ≥ 5 it lies between 0.48 and 0.995 (`cc.txt`). This answers the coordinator's "1/K" question: it is computed, and it is tight to within a factor of about 2.

**Theorem 4 (closed form) [P].** For even k ≤ b and any y > 0, with t = b/(1+y):
w_k ≥ C(b,k)·y^k·e^{−t} t^{b+1}/(b+1)!.

The proof uses (Y−1)^k ≥ y^k·1[Y ≥ 1+y] together with P(Gamma(b+1) ≤ t) = P(Poisson(t) ≥ b+1) ≥ e^{−t}t^{b+1}/(b+1)!. Taking y = √(k/(2b)), and using C(b,k) ≥ (b/k)^k and Stirling, gives

  **M(b, D) ≤ 2e·√(b+1)·(2ek/b)^{k/2}, with k = 2⌊(D−1)/4⌋ ≥ 2**, i.e. −ln M ≥ (D/4)·ln(b/(eD))·(1 − o(1)) − ½ ln b.

Optimising y at k ≈ 0.2b gives M(b, D*) ≤ e^{−0.312b + O(ln b)} asymptotically. That exponent is the saddle value H(0.2) + 0.2 ln y − 1/(1+y) − ln(1+y) + 1 at y = √0.2/(1 − √0.2); it was evaluated in floating point, not in interval arithmetic. [C] The Gamma-tail bound is below the exact w_k at b ∈ {20, 40, 80, 160} for several k (`cc.txt`). The closed form is valid against every LP value but vacuous for b ≤ 25 (`closed.py`).

## 4. Lower bounds (item 1)

**Lemma 3 (agreement representation) [P].** Let ν be a signed measure on {0, …, b} with Σ_a ν(a) p(a) = p(b) for every polynomial p of degree ≤ k. Let A(w, σ) = #{i : w_i = σ_i}, let β = Bin(b, 1/b), and set

  φ(w) = Σ_a ν(a)·P_σ(A(w,σ) = a)/β(a), with σ a uniform permutation.

Then E_U[Pφ] = P(pand) for every P ∈ L_k that is symmetric under labels and positions, in particular every P ∈ S_{k+1}.

*Proof.* Let K_s(a) = [z^s](1+(b−1)z)^a(1−z)^{b−a}, the Krawtchouk polynomials, of exact degree s in a. For fixed σ, K_s(A(w,σ)) = Σ_{|S|=s} ∏_{i∈S}(b·1[w_i = σ_i] − 1) is the level-s reproducing kernel at σ, so E_w[P(w)·K_s(A(w,σ))] = P^{=s}(σ). Under w ~ U, A ~ β, and E_β[K_s K_t] = δ_{st}·K_s(b). Hence Λ := ν/β = Σ_s τ_s K_s with τ_s = Σ_a ν(a)K_s(a)/K_s(b), and τ_s = 1 for s ≤ k by the reproduction property. So E_w[P(w)·Λ(A(w,σ))] = P(σ), and averaging over σ gives P(pand). ∎

**Lemma 4 [P].** For a < b and every word w: P_σ(A(w,σ) = a)/β(a) ≤ ρ_a := b^b/((b)_a (b−1)^{b−a}).

*Proof.* P(A ≥ a) ≤ E C(A, a) = e_a(c)/(b)_a ≤ C(b,a)/(b)_a = 1/a!. Here the a chosen labels sit at a uniform injective a-tuple of positions, which must land in the labels' disjoint blocks, and the last step is Maclaurin's inequality with Σc = b. Then divide by β(a). ∎

**Theorem 5 [P].** M(b, k+1) ≥ 1/V(b, k), where V(b, k) = min{Σ_a ν(a)⁺ρ_a : ν on {0, …, b−1} reproduces degree-≤k polynomials at b}. Equivalently, V = max{p(b) : deg p ≤ k, 0 ≤ p(a) ≤ ρ_a for a = 0, …, b−1}. In particular, for any nodes a_0 < … < a_k ≤ b − 1 with Lagrange weights ℓ_i(b), V ≤ Σ_{ℓ_i(b)>0} ℓ_i(b)·ρ_{a_i}.

*Proof.* Let P ∈ S_{k+1}, P ≥ 0, P(pand) ≥ 1. Then 1 ≤ E_U[Pφ] ≤ (max φ)·E_U P. By Lemma 4, max φ ≤ Σ ν(a)⁺ρ_a, because the ratios P_σ(A = a)/β(a) are ≥ 0. ∎

(The primal law this certifies has density 1 + ε(g − φ̃) for the matching φ̃; it is not needed.)

**Theorem 6 (the corollary range) [P].** For every b ≥ 8 and 1 ≤ D ≤ D*: M(b, D) ≥ M(b, D*) ≥ e^{−0.85b}. Hence M(b, D*)/(b!/b^b) ≥ e^{0.15b}/(e√b).

*Proof.* M is nonincreasing in D. Take k = D* − 1 ∈ [0.4b − 3, 0.4b − 1.4] and nodes a_i = 2i (i = 0, …, k; 2k ≤ b − 1). With x = b/2:
- ℓ_i(b) = (−1)^{k−i} C(k,i)·(x)_{k+1}/(k!(x−i)).
- V ≤ V_2 := Σ_{i≡k (2)} C(k,i)·(x)_{k+1}/(k!(x−i))·ρ_{2i}.

Bounds used:
- ρ_a ≤ e^{8/7}·e^{b f(a/b)} with f(θ) = (1−θ)ln(1−θ) + θ. This is a Riemann-sum bound, plus (b/(b−1))^b ≤ e^{8/7} for b ≥ 8.
- f(θ)/θ is increasing and 2i/b ≤ 0.8, so b·f(2i/b) ≤ 1.1952810·i, where f(0.8)/0.8 = 0.5976405. Hence Σ_i C(k,i)e^{bf(2i/b)} ≤ (1 + e^{1.195281})^k = 4.30449^k ≤ 4.3047^k ≤ e^{0.5838830b}.
- (x)_{k+1}/k! ≤ (k+1)·C(⌈b/2⌉, k+1).
- x − i ≥ 0.1b + 1.4.
- For b ≥ 400, (k+1)/⌈b/2⌉ ≥ 0.788, so C(⌈b/2⌉, k+1) ≤ e^{((b+1)/2)·H(0.788)} with H(0.788) ≤ 0.5166.

Together: ln V_2 ≤ (0.5838830 + 0.2583)b + 2.79 ≤ 0.8422b + 2.79 ≤ 0.85b, with margin 0.0078b − 2.79 ≥ 0 for b ≥ 358 (so for all b ≥ 400). [C] For 8 ≤ b ≤ 460 the checker verified V_2 ≤ 2.3396^b < e^{0.85b} in exact rationals (`check/th6.txt`; maximum ln V_2/b = 0.7343), which overlaps the analytic range. (My own `checks.py d` / `cd.txt` went to b = 2000 but used floating point above b = 200; it is consistent and no longer needed.) Finally b! ≤ e√b(b/e)^b. ∎

**Theorem 7 (small D) [P].** For 1 ≤ k ≤ b/4:

  M(b, k+1) ≥ (k/b)^{k/2}·15.17^{−k}/6.28, i.e. −ln M(b, D) ≤ (D−1)·[½ ln(b/(D−1)) + 2.72] + 1.84.

*Proof.* Use nodes a_i = ih with h = ⌊√(b/k)⌋ ≥ 2 and x = b/h ∈ [√(bk), 1.5√(bk)]. Then θ = hk/b ≤ √(k/b) ≤ ½ and f(θ) ≤ θ². By convexity b·f(ih/b) ≤ i, so the node sum is ≤ (1+e)^k. Also x − k ≥ x/2 and k! ≥ (k/e)^k. Together V ≤ 2e^{8/7}·(1.5e(1+e))^k·(b/k)^{k/2}. ∎

[C] Th. 7 is valid against every LP value but vacuous numerically there (`closed.py`).

So, with Th. 1 for 5 ≤ D ≤ 8 and Th. 4 for D ≥ 9: (D/b)^{c₂D} ≤ M(b, D) ≤ (D/b)^{c₁D} for 5 ≤ D ≤ b/4 and b ≥ b₀, with absolute c₁, c₂ > 0 (b₀ not computed). It is false at D = 3, 4. The constants ¼ (Th. 4) and ½ (Th. 7) apply only when D/ln b → ∞, because Th. 4 loses ½·ln b; for fixed D the proved exponent of b is about ⌊D/4⌋ − ½ (1 for D ≤ 8, via Th. 1).

**Small D exactly [P].** M(b, D) ≤ (b)_{D−1}/b^{D−1} by P = e_{D−1}(c)/C(b, D−1). At D = 3 this is attained by the law "uniform permutation word with probability (b−1)/b, constant word with uniform label with probability 1/b", which is 2-wise uniform. So M(b, 3) = (b−1)/b. [C] This matches the LP's 0.875 to 0.933 for b = 8 to 15.

## 5. Checks done (item 3)

All runs used exact rationals unless stated otherwise.
- `checks.py a`: Theorem 1's moments for 8 ≤ b ≤ 30, and the bound against every LP value with D ≥ 5.
- `checks.py b`: Lemma 3's identity E_U[F_μ φ] = F_μ(pand) for every |μ| ≤ k at (b, k) = (9, 2), (10, 3), (12, 4), (13, 5); Lemma 4's ρ-bound on every profile; max φ ≤ V. Here max φ is 4.8 to 5.9 times below V, so Lemma 4 is the lossy step.
- `checks.py c`: Theorem 2 against all 50 LP values, and Theorem 4's Gamma-tail bound against the exact w_k.
- `checks.py d`: Theorem 6 for 8 ≤ b ≤ 2000, floating point above 200; superseded by the checker's exact sweep 8 ≤ b ≤ 460 (`check/th6.txt`).
- `vlp.py` (`v30/40/50/80.txt`): the LP-optimal V gives ln V/b = 0.62, 0.63, 0.63, 0.64 at k = D* − 1 for b = 30, 40, 50, 80. That is a better constant than the 0.744 from nodes 2i, still with Lemma 4's loss.
- New exact LP values (`out_lp/`, momlp.py): M(30, 5) = 443/7200 = 0.0615, against 2/32 = 0.0625. The runs b = 40, D = 5 and b = 30, D = 9 had not finished after about 4 minutes; I stopped them by PID, so they have no output.
- `gk.py`: the plain truncation G_k has its maximum far from pand. The maximum sits at (b), (b/2, b/2) and similar profiles, with ratio up to 256, so 1/max G_k is a useless lower bound. That failure is why Lemma 3 uses a reproducing measure ν instead.

## 6. Not proved / open

- **The constants at D\*.** Proved: e^{−0.85b} ≤ M(b, D*), and ≤ e^{−0.31b+O(ln b)} asymptotically (§3, saddle evaluation in floats). The exact LP at b ≤ 25 gives about e^{−0.16b}, and the asymptotic exponent is unknown. The weakest step is Lemma 4, which bounds the agreement-law ratio by its worst case over all words.
- **D = 4.** I did not prove that M(b, 4) is bounded below by a constant. The data say 0.46–0.47, and no degree-3 certificate kills it.
- **The ¼ against ½ gap** in the (D/b)^{cD} shape.
- **Scope.** Everything is in the simplified label-symmetric model of LINE2 §1: no leading-digit, digit-sum or square/cube split. The +blocks variant is not treated.
- **Prior work.** The two-label analogue (Peled–Yadin–Yehudayoff) was not consulted, since I had no web access. Theorem 2 has the shape of their upper bound, a level-≤k/2 mass of the planted density in place of the binomial tail. Whether their quadrature-perturbation lower bound transfers and closes the gap is open.

## Changes after the check
1. The shape statement is narrowed to 5 ≤ D ≤ b/4 and b large (b₀ not computed). It is false at D = 3, 4. The constants ¼ and ½ apply only when D/ln b → ∞.
2. Th. 6 rounding is corrected (f(0.8)/0.8 = 0.5976405; 0.4·ln 4.3047 = 0.5838830), and the margin is restated as 0.0078b − 2.79 ≥ 0 for b ≥ 358. The finite range now cites the checker's exact verification for 8 ≤ b ≤ 460 (`check/th6.txt`) in place of my floating-point sweep.
3. Th. 1 is stated as a refutation for b ≥ 16, and Lemma 1 assumes D − 1 ≤ b; the first line states the checked verdict.
