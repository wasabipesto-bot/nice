CLAIMS 1, 2, 4, 5, 6 PROVED AS STATED; CLAIM 3 PROVED ONLY WITH A NARROWER STATEMENT (FALSE AS WORDED FOR D = 3, 4); NO ERROR THAT CHANGES A RESULT.

*Independent check of `MB/PROOF.md`, written 2026-12-22 07:25 UTC by a checker working alone, with no subagents, no web access and no outside model. Own code and outputs are in `MB/check/`. Runs: the light ones on ivory under the IVORY-RULES wrapper; the LPs and the Theorem 6 sweep on the M4 (`~/claude/mb-check/`, `nice -n 19`, at most two processes). Nothing of mine is left running on either host. I read the prover's scripts only after my own results existed.*

Own code, written from the LINE2 §1 definitions:
- `mylp.py`: an exact rational revised simplex (two phases, Bland's rule). It uses a basis independent of the prover's: products of power sums p_ν(c) = ∏ Σ_a c_a^{ν_j}, |ν| ≤ D − 1. The profile law is computed from word counts. Every run checks a primal q exactly (q ≥ 0, every constraint met) and a dual y exactly (P = Σ y_ν p_ν ≥ 1[pand] on every profile, E_U P = optimum). Output: `own_lp.txt`.
- `bounds.py`: Lemma 2 exactly, by two routes; Lemmas 3 and 4 on profiles, plus a brute-force permutation check; Theorem 6 exactly; constants in 50-digit decimal; a table of every bound against every LP value. Outputs: `lemmas_asym.txt`, `th6.txt`, `table.txt`.
- `extra.py`: the Theorem 1 certificate and the D = 3 law (`extra.txt`).
- `th4.py`: the Theorem 4 closed form against the exact w_k (`th4.txt`).

**LP reproduction.** I computed 19 exact values of M(b, D), each with both certificates verified:
- D = 3 at b = 8, 10, 12, 15, 20: the value is (b − 1)/b in every case.
- D = 4 at b = 11, 13, 15.
- D = 5 at b = 11, 14, 17, 20, 25, 30. For example M(25, 5) = 24/325 (new) and M(30, 5) = 443/7200.
- D = 7 at b = 16, 20; D = 8 at b = 22, 25; D = 9 at b = 21.

17 of these coincide with values in `AGENDA/round2/out` or `MB/out_lp`. All agree: 13 exactly, and 4 to all 7 printed digits, since the file truncates those fractions. Nothing disagrees.

## Claim 1: M(b, D) ≤ 2/(b + 2) for D ≥ 5 — PROVED AS STATED (b ≥ 2)

Re-derived. Let X = Σ C(c_a, 2) = (p_2 − b)/2, which has degree 2. Under U:
- E X = (b − 1)/2.
- The pair indicators are pairwise independent: two pairs that share a position are independent because the shared digit is uniform. So Var X = (b − 1)²/(2b).

For s > 0, min_s E(X − s)²/s² = Var X/E X², attained at s = E X + Var X/E X. Its value is (1/(2b))/(1/(2b) + 1/4) = 2/(b + 2). The polynomial P = (X − s)²/s² has degree 4, so P ∈ S_5. It is ≥ 0, and P(pand) = 1. Weak LP duality gives the bound.

Exact check (`extra.txt`), for b = 4…18 on the profile law: E X, Var X, and E_U P = 2/(b + 2) all hold. Against every LP value with D ≥ 5 (32 values) there are no violations. At D = 5 the ratio M/(2/(b + 2)) runs from 0.940 to 0.997; the 0.997 is the new value at b = 25.

The refutation of LINE2 §4 is valid. D* ≥ 5 exactly when b ≥ 16, and there 2/(b + 2) < e^{−5γ} for b > 2e^{5γ} − 2.

## Claim 2: M(b, D) ≥ e^{−0.85b}, b ≥ 8, D ≤ D* — PROVED AS STATED

**Lemma 3, re-derived.** For fixed σ, K_s(A(w, σ)) = Σ_{|S|=s} ∏_{i∈S} (b·1[w_i = σ_i] − 1). This holds because ∏(1 + zχ_i) = (1 + (b − 1)z)^A (1 − z)^{b−A}, and b·1[x = y] − 1 is the one-coordinate kernel for mean-zero functions. Further:
- E_β K_s K_t = δ_{st} C(b, s)(b − 1)^s = δ_{st} K_s(b).
- τ_s = 1 for s ≤ k.
- For P ∈ L_k, E_w[P Λ(A)] = Σ_{s≤k} P^{=s}(σ) = P(σ).

It then suffices that P is constant on permutation words, which every label-symmetric P is.

**Lemma 4, re-derived.**
- P(A = a) ≤ E C(A, a) = e_a(c)/(b)_a.
- e_a(c) ≤ C(b, a) by Maclaurin with Σc = b.
- So P(A = a) ≤ 1/a!, and dividing by β(a) gives ρ_a exactly.

**Theorem 5.** E[Pφ] ≤ E[Pφ⁺] ≤ max φ⁺ · E P, with P ≥ 0 on every profile from dual feasibility; LP strong duality finishes the step. The dual form of V and the Lagrange-node bound are correct.

**The worst-case-over-words step (Lemma 4 inside Theorem 5).** It is sound but lossy. Exactly, with nodes 2i, V_2/max φ is 8.2, 6.9, 6.4, 6.3, 5.3, 4.8 at (b, k) = (9, 2), (10, 3), (11, 3), (12, 4), (13, 5), (14, 3).

**Exact checks** (`lemmas_asym.txt`):
- E_U[p_ν φ] = p_ν(pand) for all |ν| ≤ k; the identity fails at degree k + 1, as it should.
- The agreement-law formula and the ρ_a bound, by enumerating all 720 permutations against every profile at b = 6.

**Theorem 6, analytic part (b ≥ 400).** I re-derived every line:
- The Lagrange weights at nodes 2i.
- (b/(b−1))^b ≤ e^{8/7} for b ≥ 8.
- The Riemann bound ln(b^a/(b)_a) ≤ b·f(a/b).
- f(θ)/θ is increasing, since f is convex with f(0) = 0.
- 2k ≤ 0.8b − 2.
- (x)_{k+1}/k! ≤ (k + 1)·C(⌈b/2⌉, k + 1).
- x − i ≥ 0.1b + 1.4.
- (k + 1)/⌈b/2⌉ ≥ (0.8b − 4)/(b + 1) ≥ 0.788 at b ≥ 400, with H decreasing on (½, 1).
- (k + 1)/(0.1b + 1.4) < 4.

The total is ln V_2 ≤ 0.8422b + 2.79 ≤ 0.85b for b ≥ 358.

Two rounding slips, both harmless:
- f(0.8)/0.8 = 0.5976405, so 2·f(0.8)/0.8 = 1.1952810, not ≤ 1.19528. Still 1 + e^{1.195281} = 4.30449 ≤ 4.3047.
- 0.4·ln 4.3047 = 0.5838830 > 0.58388. With 4.3045 the bound holds, and the final margin 0.0078b − 2.79 absorbs either slip.

Other constants (50-digit decimal): H(0.788) = 0.516594 ≤ 0.5166, e^{0.85} = 2.3396469.

**Range 8 ≤ b < 400.** The file's computation used floating point for 200 < b ≤ 2000. I replaced it with an exact rational check of V_2(b) ≤ (2.3396)^b < e^{0.85b} for every 8 ≤ b ≤ 460, which overlaps the analytic range (`th6.txt`). The maximum of ln V_2/b over that range is 0.7343. The prover's floating-point values (0.7439 maximum to b = 2000) are consistent, but they are no longer needed.

The corollary uses b! ≤ e√b(b/e)^b, which is correct.

**Against the LP data.** M ≥ 1/V_2 at every (b, D) with 2(D − 1) ≤ b − 1, with margin factors of 2.9 to 10⁴. M ≥ e^{−0.85b} at every D ≤ D*.

## Claim 3: the shape M(b, D) = (D/b)^{Θ(D)} for D ≤ b/4 — PROVED WITH A NARROWER STATEMENT

**As worded it is false for D = 3, 4.** M(b, 3) = (b − 1)/b → 1, and M(b, 4) ≈ 0.46–0.47 in the data. Neither is (D/b)^{cD} with c > 0 bounded away from 0 as b grows. The table row "−ln M between about (D/4)·ln(b/D) and …" fails there for the same reason.

**What is proved, re-derived and checked:**

1. *Th. 4 closed form* (b ≥ 8, D ≥ 5, k = 2⌊(D−1)/4⌋):

   −ln M ≥ (k/2)·ln(b/(2ek)) − ln(2e√(b+1)).

   My proof of the closed form uses Robbins' bound on (b+1)!, and ln(1/u) ≤ (1/u − u)/2 to get (b+1)(1 − u + ln u) ≥ −(1 + (b+1)y)²/(2b(1+y)) ≥ −0.32k − 0.53 ≥ −k/2 − ln 2. It is exact-checked against w_k for every even k ≤ b, 2 ≤ b ≤ 60 and b = 100, 150, with no violation; the smallest margin is 4.5 nats for b ≥ 8 (`th4.txt`).

2. *Th. 7* (b ≥ 5, 1 ≤ D − 1 ≤ b/4):

   −ln M ≤ (D−1)[½ ln(b/(D−1)) + 2.72] + 1.84.

   The ingredients all check:
   - h = ⌊√(b/k)⌋ ≥ 2/3 · √(b/k).
   - f(θ) ≤ θ² for θ ≤ ½.
   - b·f(ih/b) ≤ i.
   - x ≥ 2k.
   - 1.5e(1+e) = 15.161 ≤ 15.17 and 2e^{8/7} = 6.2714 ≤ 6.28.

   The e^{8/7} step needs b ≥ 5: (4/3)^4 = 3.16 > e^{8/7}.

From 1, 2 and Th. 1, the narrower statement holds: (D/b)^{c₂D} ≤ M ≤ (D/b)^{c₁D} for 5 ≤ D ≤ b/4 and b ≥ b₀, with absolute c₁, c₂ > 0:
- Th. 1 covers D ≤ 8.
- Th. 4 covers D ≥ 9, with k ≥ 5D/18.
- My sketch gives c₁ ≈ 1/40. I did not compute b₀.

The file's "constant between ¼ and ½ up to e^{O(D)}" holds only when D/ln b → ∞. Th. 4 carries a −½ ln b loss, which is not e^{O(D)} for bounded D. For fixed D the proved exponent of b is about ⌊D/4⌋ − ½, or 1 for D ≤ 8 via Th. 1. That is not D/4.

## Claim 4: M(b, 2k+1) ≤ 1/‖G_k‖², and the asymptotic value at D* — PROVED AS STATED

**Lemma 2, re-derived.**
- (a) E[g | w_T] = (b^t/(b)_t)·1[w_T injective]. Inclusion–exclusion uses Σ_{j≤m} (−1)^j C(n, j) = (−1)^m C(n−1, m).
- (b) G_k(pand) = E_Perm G_k = ⟨g, G_k⟩. In addition, b^t/(b)_t = E(b/X)^t with X ~ Γ(b+1).
- (c) The noise-operator identity.

**Exact checks:**
- The w_s from formula (b) equal the coefficients of the fixed-point generating function (c) for every s, at b = 8, 9, 11, 13.
- Formula (a) satisfies E_U[G_k P] = P(pand) for every power-sum product of degree ≤ k ≤ 4.
- G_k(pand) = ‖G_k‖².

**Theorem 2.** P = (G_k/G_k(pand))² has degree 2k < D, P ≥ 0, and G_k(pand) ≥ w_0 = 1. Against all 50 LP values there is no violation. M·‖G_k‖² lies in [0.46, 1.00] overall, and in [0.484, 0.997] for D ≥ 5.

**The asymptotic value.** The Gamma-tail bound is valid for any y > 0 and even k. P(Γ(b+1) ≤ t) ≥ P(Poisson(t) = b + 1). The saddle is at y = √κ/(1 − √κ). At κ = 0.2, y = 0.809017, and the exponent in 50-digit decimal is **0.3124453** ≥ 0.312. So M(b, D*) ≤ e^{−0.3124b + O(ln b)}. Replacing κ by k/b = 0.2 − O(1/b) costs O(1) in the exponent. This is an upper bound only.

[M] Exact ln‖G_k‖²/b at D* is 0.2632, 0.2861, 0.2984, 0.3050 for b = 100, 200, 400, 800. That is consistent with 0.3124 being the true limit of the exponent.

## Claim 5: M(b, 3) = (b − 1)/b — PROVED AS STATED (b ≥ 2)

**Upper bound.** e_2(c)/C(b, 2) counts the fraction of position pairs with distinct digits. It is ≥ 0, equals 1 at pand, and has E_U = (b − 1)/b.

**Lower bound.** The mixture takes a uniform permutation word with probability (b−1)/b and a uniform constant word with probability 1/b. It is 2-wise uniform: for x ≠ y, P(w_i = x, w_j = y) = 1/b², and the same holds for x = y. So it is feasible by Lemma 1(c).

**Exact checks.** The profile law (b−1)/b on (1^b) plus 1/b on (b) meets every constraint of degree ≤ 2, for b = 4…18. My LP gives (b−1)/b at b = 8, 10, 12, 15, 20, with certificates.

## Claim 6: the word-level statement — PROVED AS STATED (implicitly D − 1 ≤ b)

**(a)** F_μ(c(w)) counts ordered |μ|-tuples of distinct positions whose equality pattern is a fixed set partition of type μ. Each term depends on |μ| ≤ D − 1 positions.

**(b) (i) ⇔ (ii).** For a uniform random tuple, P(pattern = π) depends only on the type of π, by exchangeability. The D − 1 level determines the lower levels by marginalising, which needs D − 1 ≤ b.

**(b) (ii) ⇔ (iii).** A label-invariant law is constant on S_b-orbits. The orbits of [b]^{D−1} are exactly the pattern classes.

**(c)** The counterexample w_1 ≡ 0 holds. Relabelling by the transposition (0 w_1) maps U to it and preserves every label-symmetric statistic, yet w_1 is not uniform.

**(d)** Q̄(perm) = Q(perm). So the extremal values over the two classes coincide.

## Prover's scripts (read after my results)

- `checks.py` agrees with my results.
- Part b uses the LP-optimal ν from `vlp.py`, not the nodes 2i. That is why its V/max φ ratios (4.8–5.9) differ from mine (4.8–8.2). This is not a disagreement.
- Part d is exact only to b = 200 and uses floating point above that. My exact sweep to b = 460 covers the gap.
- No LP value disagrees.

## Not checked

- The LP-optimal V values in `vlp.py`/`v30–v80.txt` (ln V/b ≈ 0.62–0.64).
- `gk.py`'s claim about the maximum of G_k.
- The "M(b, 4) not proved bounded below" remark, beyond seeing 0.46–0.47 in my own LP.
- The +blocks variant.
- Any prior literature (Peled–Yadin–Yehudayoff), since I had no web access.
- The explicit b₀ in the Claim 3 narrowing, which is only sketched.
- The asymptotic "(1 − o(1))" phrasing in §3 of the file, beyond the closed form itself.
