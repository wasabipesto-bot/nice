# PR 278, referee B: FIRST (written from the record alone, before the contributed argument)

Sources read: `paired-heads/TRANSFER.md` §§1 to 2.3; `EXPERIMENTS.md` C4.37; the assignment's statement names and
its formula B(n, H, M, L) = (π²/4)(n/H + 8M√(HL) + 36/√(HL)). Nothing of `contrib/lumen/fejer/` read yet.

## What §2.2's Fourier step states and needs

- Shell K ≤ |k|∞ < 2K, k = (u, v), 1 ≤ K ≤ 2D; frequencies with v ≠ 0 and t0 = −u/(3v) ∈ [1/4, 1] (closed). Then
  |u| = 3|v|t0 ≤ 3|v| and max(|u|,|v|) ≥ K give K/3 ≤ |v| < 2K and 3|v|/4 ≤ |u| ≤ 3|v|.
- Phase value X(u, v) = βu²/(3v) (β = R_*/N; the sign of the derivative −X is immaterial for ‖·‖). Resonance (3):
  ‖X‖ ≤ 2δ, δ = min(β, K^(−1/3)), closed (≤). Claimed: #{(u, v) in the shell, vertex in [1/4, 1], (3)} = O(K^(5/3)).
- Fourier regime only (the step offered): K ≥ 8000 and β > K^(−1/3), so 2δ = 2K^(−1/3). H0 = ⌊K^(1/3)/10⌋ ≥ 2.
  Need 2δ ≤ 1/(2H0): 1/(2H0) ≥ 5K^(−1/3) ≥ 2K^(−1/3). Holds with room 5/2.
- Per fixed v: count u, |u| ≤ 2K (a superset; overcounting allowed), of x_u = (β/(3v))u² with ‖x_u‖ ≤ 1/(2H0).
  As a quadratic in an index j = u + J, 0 ≤ j ≤ 2J (J = 2K, or 2K − 1 since |u| < 2K): x = a(r + j)², a = β/(3v),
  r = −J, n = 2J + 1. h-th coefficient sum A_h = Σ_u e(h x_u) has second derivative 2ha in j, |·| = h·L, L = 2β/(3|v|),
  so L ≍ β/K, between 2β/(3·2K) = β/(3K) and 2β/(3·K/3) = 2β/K.
- Needed bound per v: ≪ K/H0 + √(K H0 β) + √(K/(H0 β)) ≪ K^(2/3), which uses β ≤ 1 (the record: β ≤ b^(−5γi)) for the
  middle term (√(K·K^(1/3)·β) ≤ K^(2/3)) and β > K^(−1/3) for the last (√(K/(H0β)) ≲ √(20K)). Then × O(K) values of v.
  A finite replacement must contain: an exact count of indices (with multiplicity) within 1/(2H) of an integer, a
  bound with explicit constants, and the per-v bound with its hypotheses (a ≠ 0, H ≥ 1, M ≥ max(1, n − 1)).

## My own proof sketch, constants expected

F_H(x) = H^(−1)|Σ_{0≤a<H} e(ax)|² = Σ_{|h|<H} (1 − |h|/H) e(hx) = sin²(πHx)/(H sin²(πx)) (x ∉ Z; = H at integers).
For y = ‖x‖ ≤ 1/(2H): sin(πHy) ≥ 2Hy (Jordan, πHy ≤ π/2) and sin(πy) ≤ πy, so F_H(x) ≥ 4H/π², closed endpoint
included; at y = 0 the value is H ≥ 4H/π². No division needed if one argues from the polynomial form at integers.
Count: for any finite indexed family (x_i)_{i∈S}, T = {i : ‖x_i‖ ≤ 1/(2H)} (or any subset of it):
  |T| ≤ (π²/(4H)) Σ_{i∈S} F_H(x_i) = (π²/(4H²)) Σ_{|h|<H}(H − |h|) A_h   (real; A_{−h} = conj A_h)
      = (π²/(4H²)) (H|S| + 2 Re Σ_{1≤h<H}(H − h) A_h) ≤ (π²/(4H)) (|S| + 2 Σ_{1≤h<H} |A_h|).
Quadratic: second_derivative of C4.73 with μ = hL, C = 1, M ≥ max(1, n − 1): |A_h| ≤ 4M√(hL) + 9/√(hL).
Σ_{1≤h<H} √h ≤ H^(3/2) (exactly ≤ (2/3)H^(3/2) + ...), Σ_{1≤h<H} h^(−1/2) ≤ 2√H. So
2Σ|A_h| ≤ 8M√L·H^(3/2) + 36√H/√L, and |T| ≤ (π²/4)(n/H + 8M√(HL) + 36/√(HL)) = B(n, H, M, L). I expect the
constant 8 to have room (16/3 suffices) and 36 to be tight-ish only through 2√H − 1.

## Where it must fail if a hypothesis is dropped

- a = 0 (L = 0): every x = 0, count n; in Lean 1/√0 = 0 makes B = (π²/4)n/H < n for H ≥ 3: must be excluded.
- constant 4/π² raised: the kernel inequality fails at ‖x‖ = 1/(2H) for large H (F_H(1/(2H))·π²/(4H) → 1);
  for the |A_h|-forms, only on families with small |A_h| (complete progressions), and only for constants near 1.
- radius beyond 1/(2H): F_H(1/(2H)) > 4H/π² strictly, so small excess is ROOM at fixed H; failure needs large H.
- multiplicity H instead of H − h, the 2 dropped, the diagonal dropped: the weighted identity breaks; the |A_h| form
  may only show room. n/H dropped in B: fails when the sums are small but the count is about n/H (a progression with
  tiny a? the term 8M√(HL) is then small: e.g. L tiny forces 36/√(HL) huge, so expect room; test).
- M = n − 2: second_derivative's hypothesis M ≥ n − 1 broken; failure plausible only near tight cases.

## Degenerate cases to compute

H = 1 (empty h-sum; bound (π²/4)|S| ≥ |S|); the empty family (0 ≤ 0); repeated phases (indexed with multiplicity);
x exactly at ±1/(2H) (closed); x an integer; negative x; x with two nearest integers (‖x‖ = 1/2, only at H = 1);
T a proper subset of the hits; complete progressions x_i = i/n (A_h = 0 for 0 < h < n); strongly resonant quadratics
(a = 1/q small q, or a integer: all x_u integral, count = n; does B ≥ n then? with L = 2|a| ≥ 2, 8M√(HL) ≥ 8M√2 ≥ n).
Both signs of v in vertex_count (a < 0); an arbitrary subset of the u.

## Where I expect a formal statement to fall short

The radius condition 2δ ≤ 1/(2H) and the choice J, H are in the notes, not in Lean (the assignment says so); the
per-v bound in powers of K needs β ≤ 1 and |v| ≥ K/3, which are outside the statement; summing over v (§2.2's last
line) is not part of this pull request.
