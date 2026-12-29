# PR 230, referee B: the step, from the record, before reading the proofs (written 2026-12-28 23:56 UTC)

**The step.** O §6 (6) and C4.44 §3.3 apply (2) of O §3.4 at (i, l = h = n+1) and at (i−1, l = n), to every
member of the signed potential V_i(t) = Σ_{H∈𝓗, σ=±1} exp(σ·t·(H_i − u_i)), and charge the total absolute error
2ε_{i−1}. So the record needs: for every prime p above a threshold, every R prime to p in the row's range
(O: p⁶ ≤ R ≤ p⁷, R1 to R² ≤ p^15; C4.37: R ≤ p⁹ at A = 9; C4.44: p⁶ ≤ R ≤ p^A, A = O((log log p)^(1/10))), every root
class, EVERY depth d₀ = ⌈p^(2/5)⌉ ≤ i ≤ s (s = ⌊⌊(b+3)/5⌋/2⌋ in O, C4.37; s = b/10 in C4.44), both l ∈ {n, n+1},
every temperature used (t_i = p^(1/4)(1+K/b)^(s−i), i ≤ s, so t ≤ e^(K s/b)·p^(1/4); O §6: 0 < t ≤ C_*·p^(1/4);
C4.44: t ≤ p^0.26), with m = ⌊i/100⌋ (O) or ⌊i/(100(A+1))⌋ (C4.37, C4.44):
Σ_{H,σ} |Δ_{H,σ}(i,l,t)| ≤ p^(−i/(1000N)), N = 1 resp. A+1, where Δ is (weighted score on the original roots) −
(same on the path with the top l pairs refreshed in their two independent classes mod R^l), the score being
F_cutoff · exp(σt(H_i − u_i)); the family: O §4 (R bins, R^n ordinary, R^(n+1) narrow classes, deadlines all ≥ i),
plus in C4.44 every bin at every deadline 0..s and ≤ b^40 extra tests of length ≤ 3. H_i = mass of tuples whose
coordinate q lies in S_min(i,j_q) (nonzero, unused in the first min(i,j_q) pairs); O's δ uses centre λ_i^a
(tuples with a repeat count zero); C4.44 uses u_i = w·∏_q λ_min(i,j_q); λ_j = 1 − 2j/b.

**What refutes it.** A family member that is not a `Test` (e.g. a law whose H needs renormalisation, a centre not
of the two forms); more slots than the type provides (bins × deadlines counted as R·s instead of R(s+1), one sign);
a depth of the record below the Lean cutoff (i between ⌈p^(2/5)⌉ and something larger; i − 1 = d₀ at the first
step of (6)); a temperature of the record above p^0.26 (t_i at i = 0 or small i is the largest: e^(K/10) or e^(K/2)
times p^(1/4)); a threshold on log p that the growing regime of C4.44 does not reach (needs 10000·N·D ≪ log p with
D ~ (A+1)·A³: (A+1)^5 = O(X^(1/2)), X = log log p — fine asymptotically, but only if `sufficient`'s hypotheses are
consequences of (1) of C4.44); the hypothesis 2i ≤ b failing at depths the record uses (it should not: s ≈ b/10).

**Small exact cases.** Count of the index set for small (p, R, n, s); the centres and |u| ≤ 1 on a grid with the
empty tuple, deadline zero, w = 0; the arithmetic chain (b^(n+46) ≤ p^D, 2000·N·D ≤ i from i ≥ p^(2/5) and
log p ≥ 10000·N·D, the budget (L·100^i·e^(2|t|))^(2000N) ≤ p^(3i)) at the thresholds and below; the block recursion;
`term` evaluated exactly at tiny (p, R, i) against my own CRT build (the rates themselves vacuous there).

**Where I expect it to be weakest.** (1) The deadline range 0..s with s ≤ b against 2i ≤ b and min(i, d_q): deadlines
above i are harmless, but the type may count R·(s+1) bins with s a free parameter not tied to the record's s.
(2) The temperature: K "fixed" (O) or exp(O(n²)) (C4.44) against K ≤ log p/100; t_i at depth i < s and the sign
convention t ≥ 0. (3) The first depth of (6): (2) at i − 1 = d₀ needs the Lean depth hypothesis at d₀ itself.
(4) Whether `term`'s H counts tuples with internal repeats (O requires distinct letters) — the universality over
`Test` makes this harmless only if atoms on repeated tuples can be given weight zero while the centre stays λ^a.
(5) `sufficient`: whether its hypotheses (Y^10 ≤ M·X, (640100+4096C)^5·M³ ≤ X², K ≤ exp(C·n²)) follow from
C4.44 (1) for FIXED M, C, and whether the conclusion includes log p ≥ 10000·N·D AND K ≤ log p/100.
