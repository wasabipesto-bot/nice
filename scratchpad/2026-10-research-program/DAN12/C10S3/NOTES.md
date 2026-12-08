# C10S3 notes (2026-12-08 06:17 UTC)

**Proved, with a gap at the lower end.** Theorem S₃ (`PROOF.md` §0): b = 2ᵏ, k ≥ k₀ = 15599, W_low(A, k) ≤ w ≤ b^A
(W_low ≈ 41636·k at A = 1, ≈ 4300A²k for large A):
|P(s₃ = s) − (b−1)ν(s)U_w(s)| ≤ ε·(b−1)ν(s)U_w(s) + 2b^{−1.2A−3/2}, ε ≤ 25(C+1)D/√w + 0.43w^{−1/3} for
|s − c_w| ≤ Cb√w, C ≤ 0.33√ln w, (C+1)D/√w ≤ 10⁻³; D = 311m₀ + 3⌈A⌉ + 5, m₀ = ⌈1.8A⌉ + 4. k₀ comes from the L¹
condition G ≤ b^{1/1164}, independent of A; W_low from the non-dyadic middle product.

**Changed against the sketch.** (1) No windows: the model is Σ_J χ_J at every θ, and the inversion is exact.
(2) No counting lemma: the edge average allows any conditional edge law, so ν(s) enters exactly. (3) C10S's Lemma U
is not uniform in b; Lemma U* fixes this and drops parity. (4) Off-J* model terms are bounded via the Dirichlet
kernel. (5) The brief's w₀(A) ≤ w is **not** reached: below W_low the sup-norm comparison fails on arcs like
α = 1/(b²−1) at θ = 1/(2(b−1)), every factor ≈ 2/π (§10). Corollary range: (3 ln N)^{1/A} ≤ b ≤ 2^{√(3 log₂N/c₃(A))}.

**Less than sure, most doubtful first.**
1. E_small carries a factor b (b − 1 model envelopes summed); Lemma 5.1* with per-position envelopes is brute-forced
   (`check.py` §3) but deserves a reader.
2. §10: the example is exact; that |Z(h)| is not small there is heuristic.
3. Arithmetic of §8.4–8.5, checked at extreme points only.
4. Lemma U* reuses C10S Lemma U (b), (c), (e) verbatim (b ≥ 64, N ≥ 4).

Housekeeping: a first `check.py` run hung (old cube root); the harness declined `pkill`, so it was left to its 30-min cap.
