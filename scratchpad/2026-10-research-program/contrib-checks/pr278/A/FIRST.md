# PR 278, referee A: first notes (written before reading any contributed proof; 2026-12-30 17:51 UTC)

## What the record's §2.2 (C4.37, `paired-heads/TRANSFER.md`) needs from a Fourier step

Objects (record §1, §2.2): β = R_*/N > 0 (in the record β ≤ b^(−5γi) < 1); a dyadic shell K ≤ |k|_∞ < 2K,
k = (u, v) integers, 1 ≤ K ≤ 2D; counted: v ≠ 0, t₀ = −u/(3v) ∈ [1/4, 1] (closed), and (3)
‖βu²/(3v)‖ ≤ 2δ (closed), δ = min(β, K^(−1/3)). Claim: the number of such (u, v) is O(K^(5/3)), uniformly.
Under the vertex condition |u| = 3|v||t₀| ≤ 3|v|, so K ≤ max(|u|,|v|) gives |v| ≥ K/3; and |v| < 2K, |u| < 2K.

The Fourier step (record, K ≥ 8000 and β > K^(−1/3)): for each fixed v,
 for all finite families (x_u)_{|u| ≤ 2K}, x_u = βu²/(3v),
 #{u : ‖x_u‖ ≤ 2δ} ≤ (const/H₀)·Σ_u F_{H₀}(x_u), F_H(x) = H^(−1)|Σ_{0≤a<H} e(ax)|², H₀ = ⌊K^(1/3)/10⌋,
 then expand F_H = Σ_{|h|<H}(1 − |h|/H)e(hx), bound each Σ_u e(h x_u) by the second-derivative estimate
 (second derivative in u of h·βu²/(3v) is 2hβ/(3v), magnitude ≍ hβ/K), sum over 1 ≤ h < H₀,
 per v: ≪ K/H₀ + √(K H₀ β) + √(K/(H₀β)) ≪ K^(2/3); then sum over the O(K) values of v.

A finite statement replacing it must contain: (i) a kernel lower bound F_H(x) ≥ c·H for ‖x‖ ≤ 1/(2H), CLOSED at
both ends, valid at H = 1 and at integers x (no closed form with a zero denominator); (ii) the expansion with
diagonal H·|S| and multiplicities H − h (two orientations of each off-diagonal pair give 2Re); (iii) the
quadratic-sum bound for every 1 ≤ h < H with a constant uniform in h and in the shift; (iv) the radius condition
2δ ≤ 1/(2H) (closed), and the count over a SUPERSET (all |u| ≤ 2K) majorising the shell/vertex set.

## Constants I expect (own derivation)

Kernel: for |x| ≤ 1/(2H), x ≠ 0: |Σ_{a<H} e(ax)| = |sin πHx|/|sin πx| ≥ (2H|x|)/(π|x|) = 2H/π (Jordan: sin y ≥ 2y/π
on [0, π/2]; sin y ≤ y), so F_H(x) ≥ 4H/π²; at x ∈ Z, F_H = H ≥ 4H/π². Translation-invariant by integers. So
1_{‖x‖≤1/(2H)} ≤ (π²/(4H)) F_H(x), and since H·F_H(x) = H + 2Re Σ_{h=1}^{H−1}(H−h)e(hx):
(4H²/π²)|T| ≤ H|S| + 2Σ(H−h)Re A_h ≤ H(|S| + 2Σ_{h<H}|A_h|), i.e. |T| ≤ (π²/(4H))(|S| + 2Σ_{1≤h<H}|A_h|).
(Using H − h ≤ H loses nothing in order; using (H−h)/H, Σ(1−h/H)√h ≤ (4/15)H^(3/2), would give a better constant.)

Quadratic: A_h = Σ_{j<n} e(h a (r + j)²); F(x) = h a x², F'' = 2ha constant, so C4.73 `second_derivative` with
μ = 2h|a| = hL (L = 2|a|), C = 1, M ≥ max(1, n − 1): |A_h| ≤ 4M√(hL) + 9/√(hL). Summing 1 ≤ h ≤ H − 1:
Σ√h ≤ (2/3)H^(3/2) (≤ H^(3/2) crude), Σ h^(−1/2) ≤ 2√(H−1) − 1 < 2√H. So
(π²/(4H))(n + 2Σ|A_h|) ≤ (π²/4)(n/H + (16/3)M√(HL) + 36/√(HL)), so the notes' 8M√(HL) has room (16/3 → 8).
Note 9·2·2 = 36: exactly the constant, so the h^(−1/2) sum must be bounded by 2√H with nothing lost; check.
H = 1: the sum is empty, bound π²n/4 ≥ n: OK (|T| ≤ n trivially only because π²/4 > 1).

Vertex: x_u = βu²/(3v) = a(r + j)² with a = β/(3v), r = −J, j = u + J, n = 2J + 1, M = 2J (= n − 1 ≥ 1 for J ≥ 1),
L = 2|a| = 2β/(3|v|). Intended: J = 2K, H = ⌊K^(1/3)/10⌋, K/3 ≤ |v| < 2K. Then
HL ≤ (K^(1/3)/10)(2β/K) = βK^(−2/3)/5 and, for K ≥ 8000 (K^(1/3) ≥ 20, H ≥ K^(1/3)/20), HL ≥ βK^(−2/3)/60:
 n/H ≤ 20(4K + 1)/K^(1/3) ≈ 80K^(2/3); 8M√(HL) ≤ 32K·√(β/5)K^(−1/3) ≈ 14.4√β K^(2/3);
 36/√(HL) ≤ 36√60·K^(1/3)/√β ≤ 279 K^(1/2) when β > K^(−1/3).
Per v: O(K^(2/3)) PROVIDED β is bounded (the middle term grows like √β; the record has β < 1). Summed over
|v| < 2K: O(K^(5/3)). Radius: 2δ ≤ 2K^(−1/3) ≤ 1/(2H) iff 4H ≤ K^(1/3): true.

## Where a formal statement could fall short

1. Kernel at the closed endpoints ±1/(2H) and at x ∈ Z (a closed-form sin ratio divides by zero); H = 1; negative x.
2. Count of hits: `Near` defined with a strict inequality, or "the nearest integer" (ties), or counting distinct
   VALUES instead of indices (repeated phases); T must be any subset of the hits.
3. Expansion: diagonal |S|·H, multiplicity H − h, both orientations (2Re), not Σ_h over h < H off by one.
4. `quadratic_count`: the application of C4.73 needs μ > 0 (so a ≠ 0, h ≥ 1), C ≥ 1, M ≥ 1 and M ≥ n − 1; the
   sum over h must not use a bound that fails at H = 1, 2; the factor of M (n − 1 vs n); √(HL) tiny/huge.
5. `vertex_count`: the set of u must be arbitrary (subset of |u| ≤ J); either sign of v (a < 0); the hits counted
   are u, not pairs; does the statement assume the radius inequality ρ ≤ 1/(2H) or derive it from K (expected: input).
6. The intended use (J = 2K, H = ⌊K^(1/3)/10⌋, radius) will be written, not Lean; the sum over v, the regime
   β ≤ K^(−1/3) and bounded K are NOT here (they are pull request 280's).
