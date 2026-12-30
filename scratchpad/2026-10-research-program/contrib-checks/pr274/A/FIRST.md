# Pull request 274, referee A: what I expect before reading the proofs

Written 2026-12-30 (11:58 UTC by `date -u`), after reading the record (C4.37 entry, `TRANSFER.md` §1, §2.1 to §2.3)
and the assignment's summary of the claim; no Lean proof and no part of `NOTES.md` read yet.

## The record's first estimate (C4.37, `TRANSFER.md` §2.1, first paragraph), with its quantifiers

For every integer a, every 0 < δ ≤ 1/2, every interval I of the summation variable x (here the grid index j, unit step)
and every real phase φ on I that is differentiable with φ′ monotone on I and a + δ ≤ φ′(x) ≤ a + 1 − δ for x in I:
|Σ_{integers x in I} e(φ(x))| ≤ C/δ with C absolute (independent of the length, of a, of the starting phase).
Proof sketch of the record: the differences Δ_x = φ(x+1) − φ(x) are monotone in the same strip (mean value theorem);
1/(e(Δ) − 1) = −1/2 − (i/2)cot(πΔ); summation by parts; sup and total variation of that coefficient are O(1/δ);
the last, unpaired term O(1).

Constant I expect: with w_x = (1 + i·cot(π(Δ_x − a)))/2 = −1/(e(Δ_x) − 1), one has z_x = w_x(z_x − z_(x+1)) and
S = w_0z_0 + Σ_(x=1)^(n−2)(w_x − w_(x−1))z_x + (1 − w_(n−2))z_(n−1); |w_0| = |1 − w_(n−2)| ≤ 1/(2 sin πδ); the
variation is (1/2)|cot πx_(n−2) − cot πx_0| ≤ cot(πδ) by monotonicity; total 1/sin(πδ) + cot(πδ) = cot(πδ/2)
≤ 2/(πδ). So the classical sharp Kuzmin–Landau constant cot(πδ/2), with the unpaired term absorbed. Cases: n = 0
(S = 0), n = 1 (|S| = 1 ≤ cot(π/4)), n = 2 (|1 + e(Δ)| = 2|cos πΔ| ≤ 2cos πδ ≤ cot(πδ/2)).

## Where the record applies it (§§2.2, 2.3)

Phase in the index j: k·z(t_j) ≡ R_*(u t_j² + v t_j³) mod 1, t_j = (j + ξ)/N, d/dj = β(2ut + 3vt²), β = R_*/N,
d²/dj² = (R_*/N²)(2u + 6vt). (i) §2.3 piece bound: on a piece where the second derivative has constant sign and
the derivative stays at distance ≥ √(Λa)/N from every integer, δ = √(Λa)/N = o(1). (ii) Vertex intervals: the
derivative stays within o(δ) of −βu²/(3v); off (3) it is in one strip with δ = min(β, K^(−1/3)); split at
t₀ = −u/(3v), monotone on each side. Both uses need: a run of consecutive integers j; a common integer a; δ ≤ 1/2;
monotonicity only on each side of the vertex; the strip on the derivative in j (not in t).

## Where a formal statement could fall short

1. The strip or the monotonicity stated on the derivative in t rather than in the index (a factor 1/N).
2. Hypotheses on index ranges that miss one consecutive pair (differences for j + 1 < n, monotonicity for j + 2 < n),
   or a derivative needed at an endpoint or beyond the last sample (the record's pieces end at a sample).
3. A strict sign of 2u + 6vt required on a closed span: then a side whose last sample IS the vertex, or a vertex
   strictly between two samples, would not be covered; one sign on the open span is what the split needs.
4. A bound depending on n or a; the constant cot(πδ) in place of cot(πδ/2) (wrong for n = 1 at δ = 1/2? no: 1 ≤ 1;
   but sharpness fails), or the strip boundaries a + δ, a + 1 − δ excluded.
5. Degenerate hypotheses (R ≥ 0 with R = 0, N > 0 not integer, negative grid offset) mis-stated; an
   identification of e with a complex exponential with a different sign or 2π convention.
6. The equality case: δ = 1/(2m + 1), 2m + 1 terms; I expect exact equality cot(πδ/2), checkable numerically.
