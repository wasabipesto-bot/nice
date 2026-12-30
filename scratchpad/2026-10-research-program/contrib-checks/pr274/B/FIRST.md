# Referee B, pull request 274: the first estimate as the record states it (written before reading the proofs)

Sources read for this page: `TRANSFER.md` §1, §2.1 (first paragraph), §§2.2, 2.3; C4.37 in `EXPERIMENTS.md`;
the "End statements" of the contribution's `NOTES.md` (statements only, no proof, no Lean read yet).

## 1. The record's statement (C4.37, `TRANSFER.md` §2.1, first paragraph)

Notation of §1: grid t = (j + ξ)/N, j an integer, 0 ≤ ξ < 1, N > 0 real; R_* = b^r, β = R_*/N; frequency
k = (u, v) ∈ Z², z(t) = R_*·(t², t³) mod 1, so e(k·z(t)) = e(R_*(ut² + vt³)) exactly (k integral; no branch).
The summation variable is the integer j; the phase as a function of j is φ(j) = R_*(u·t² + v·t³), t = (j + ξ)/N,
with φ'(j) = β(2ut + 3vt²) and φ''(j) = (β/N)(2u + 6vt).

Statement: let φ be real on an interval I of the j-line, with φ' monotone on I and a + δ ≤ φ' ≤ a + 1 − δ there,
a ∈ Z, 0 < δ ≤ 1/2. Then |Σ_{j ∈ I ∩ Z} e(φ(j))| = O(1/δ), the constant absolute (independent of the length,
of a, of φ). Proof sketch: Δ_j = φ(j+1) − φ(j) = φ'(θ_j), θ_j ∈ (j, j+1) (mean value), so the Δ_j are monotone
and in the same strip; e(f_j) = (e(f_{j+1}) − e(f_j))/(e(Δ_j) − 1); sum by parts; sup and total variation of
1/(e(Δ) − 1) are O(1/δ); the last (unpaired) term costs 1.

## 2. The sharp constant I expect, and why

c(Δ) := 1/(e(Δ) − 1) = −(1 + i·cot πΔ)/2. With z_j = e(f_j), z_j = c_j(z_{j+1} − z_j) for j ≤ n − 2, so
S = Σ_{j<n} z_j = (1 + c_{n−2})z_{n−1} − c_0 z_0 − Σ_{1≤j≤n−2}(c_j − c_{j−1}) z_j  (n ≥ 2).
|1 + c| = |c| = 1/(2|sin πΔ|) ≤ B := 1/(2 sin πδ) on the strip; cot πΔ is monotone on (a, a+1), so the variation
Σ|c_j − c_{j−1}| = (1/2)|cot πΔ_{n−2} − cot πΔ_0| ≤ (1/2)(cot πδ − cot π(1−δ)) = cot πδ = q(δ).
Total: 2B + q(δ) = (1 + cos πδ)/sin πδ = cot(πδ/2) = q(δ/2), and q(δ/2) ≤ 2/(πδ) since tan x ≥ x on (0, π/2).
This is the classical Kuzmin–Landau constant; I expect it to be attained (so not improvable as a function of δ
alone). Expected extremal: increments δ (m times) then 1 − δ (m times) with δ = 1/(2m+1); at m = 1:
|2 + e(1/3)| = √3 = cot(π/6). To be checked for m up to 50.

## 3. Where the bound must fail

- No common strip: differences monotone but crossing an integer, e.g. Δ_j = (2j+1)/4: f_j = j²/4, terms 1, i, 1, i,
  …; 2m terms give |S|² = 2m², unbounded.
- No monotonicity: Δ alternating 1/4, 3/4 (both in [1/4, 3/4]): f mod 1 = 0, 1/4, 0, 1/4, …; |S|² = 2m² again.
- δ ≤ 0 or δ > 1/2 (empty strip): excluded by hypothesis; q(δ) in place of q(δ/2) must fail (the extremal family),
  and so must 1/(πδ) (q(δ/2) > 1/(πδ) for small δ, and the extremal attains q(δ/2)).

## 4. Lengths 0, 1, 2

n = 0: S = 0. n = 1: S = 1, hypotheses vacuous, bound q(δ/2) ≥ q(1/4) = 1 (equality at δ = 1/2, n = 1).
n = 2: |S| = 2|cos πΔ_0| ≤ 2 cos πδ ≤ q(δ/2) (sin 2x ≤ 1 ≤ 1 + cos x); monotonicity vacuous. The summation by parts
needs n ≥ 2; any formal statement must cover n ≤ 1 separately and must not ask anything of a difference with
index ≥ n − 1 or of a pair of differences beyond j + 2 < n.

## 5. What the record needs on the shifted grid

(i) §2.3 "Apply the first estimate of §2.1 elsewhere": on a piece of a partition interval J (length w, Nw + O(1)
points) where φ'' has constant sign (one side of t₀ = −u/(3v)) and φ'(j) stays at distance ≥ √(Λa)/N from Z,
with variation of φ' over J of O(βKw) = o(1) so the piece lies in one unit strip: the strip [a' + δ', a' + 1 − δ']
with δ' = √(Λa)/N (≤ 1/2 for large b since √Λ/N = o(1)), a' = ⌊φ'⌋ on the piece; bound O(1/δ') = O(N/√(Λa)).
(ii) §2.3, vertex intervals, "Off (3) the first estimate of §2.1, split at the vertex": φ' on J is within o(δ) of
its vertex value −βu²/(3v), which is at distance > 2δ from Z, δ = min(β, K^(−1/3)); so φ' is in a strip of width
≥ δ on J; split the points of J at t₀ into two consecutive runs, each on one side of t₀ (φ'' of one sign on the
open span of each run), each O(1/δ); together O(1/δ), normalised 1/(Nwδ).
So the formal statement must allow: any real ξ, any real N > 0, an arbitrary consecutive integer range (any start),
R = R_* ≥ 0 real, integers u, v of either sign, hypotheses only on the open span between the first and last sample
(no sample or derivative outside, since the pieces are cut by real-interval conditions), sign of 2u + 6vt allowed
to vanish at an end (t₀ may be a sample), and the strip on the derivative in the INDEX variable, β(2ut + 3vt²),
not on R_*(2ut + 3vt²) (a factor N would be wrong).

## 6. Where I expect a formal statement to fall short

Index ranges (a hypothesis on Δ_{n−1}, which does not exist, or monotonicity asked on all of N rather than on
j + 2 < n); n ≤ 1 handled by a vacuous or contradictory hypothesis; the strip in the wrong variable (t vs j); a
derivative needed at the endpoints or beyond the last sample; a one-signed condition that excludes the vertex
sample; R = 0 or the empty span making a hypothesis unsatisfiable (harmless) or vacuous (to be stated); the
extremal family proved with q(δ/2) but in a form different from the discrete theorem's hypotheses.
