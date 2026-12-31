# PR 312, referee A: FIRST (written before reading the contributed proofs; from TRANSFER.md §§1–4 and the assignment)

**The sentence stood beside.** C4.37 §3, sixth paragraph (after display (6)): "For K′ = |k|∞ > b^(m/3) set
a = b^(−γi). The part of I where |(k·P′)′(t)| < aK′ has length O(a), since 2u + 6vt either stays large or has slope
of order K′. On the at most two remaining intervals change variables to βk·P′(t). The range has length O(βK′) and the
periodic squared mean in (6) has integral 1/H per period. Each integral average is therefore
O(a + (1 + βK′)/(aβK′H)) = O(b^(−γi)). Here Hβ ≥ b^(−γi)/2 and m ≥ 100γi − 1."

**What it says, with quantifiers.** Parameters of §1: c, γ fixed with 100γ < min(c, 1 − 4c); b large; T ≤ i ≤ d ≤ b/10;
N ≥ b^((1−c+6γ)d); m = ⌊ci⌋, r = i − m, R_* = b^r, β = R_*/N (so β ≤ b^(−5γi)), D = ⌈b^(m+γi)⌉, H = ⌊b^(−γi)/β⌋
(so H ≥ b^(4γi)/2 roughly, and Hβ ∈ (b^(−γi)/2, b^(−γi)]). For EVERY k = (u, v) in the box of display (6)
(|k|∞ ≤ D, the degree of F) with K′ = |k|∞ > b^(m/3):
  (1/|I|)·∫_I |H^(−1)·Σ_{h<H} e(hβ(2ut + 3vt²))|² dt ≤ C·b^(−γi),
with C absolute (at most depending on nothing; "O" here hides absolute constants: 1/|I| = 4, the length bound of the
small-slope set, the two intervals), uniformly in k, ξ, N and the other parameters, for b large. Then, with
Σ|F̂(k)|² ≤ 4, the high modes contribute ≤ 4C·b^(−γi) to (6). Its proof is a CONTINUOUS change of variables
y = βk·P′(t) on I minus a set of length O(a); the integrand is a 1-periodic Fejér-type function of y with mean 1/H.
Phase: e(x) = exp(2πix), P(t) = (t², t³), k·P′(t) = 2ut + 3vt², derivative 2u + 6vt.

**What a Lean statement would have to contain to BE this paragraph.** A bound for the normalised integral over
[1/2, 3/4) (Lebesgue/interval integral, divided by 1/4) of |p_k(t)|², p_k as in C4.89, for every integer pair
with b^(m/3) < |k|∞ ≤ D, at H = ⌊b^(−γi)/β⌋, β = R_*/N, under the hypotheses of `equation_two` (C4.80), with an
explicit constant; and for its use in (6), the sum Σ_k |a_k|²·(that average) over the high modes.

**Where a statement on the SAMPLE falls short or differs (expected).**
- It bounds ρ_k = (1/#W)·Σ_{t_j ∈ sample} |p_k(t_j)|², a Riemann sum, not the integral. It can only replace the
  sixth paragraph if the route of the record is also changed upstream: the record passes from the sample to the
  integral in the fourth paragraph ("Unfreeze t with continuous uniform measure on each J … Replacing Pr(J) by w/|I|
  costs O(1/(Nw))"). A sampled bound fits a sampled form of (6) (PR 310's Σ_k|a_k|²·ρ_k), not (6) itself.
- A discrete method (van der Corput type sums in the index j at each lag h) needs a no-aliasing/step condition: the
  per-step phase increment hβ(2u + 6vt)/N must stay below 1/2 or so, i.e. something like 16HβK ≤ N. The record
  has no such condition (the integral sees no step). Expected to hold at the record's parameters: HβK ≤ b^(−γi)·D
  ≈ b^m while N ≥ b^((1−c+6γ)i) and m ≤ ci < i/4; to be checked on paper.
- The shape will differ: a discrete lag argument gives ρ ≤ 1/H + C/√(HβK) (square-root saving per lag) rather
  than O(a + (1+βK′)/(aβK′H)); at a = b^(−γi) it needs aH ≥ 1 and a²HβK ≥ 1 to give O(a), i.e. HβK ≥ b^(2γi):
  from Hβ ≥ b^(−γi)/2 and K > b^(m/3), true once m/3 > 3γi + log_b 2, which m ≥ 100γi − 1 gives for large i.
- Weakest points to attack: the case split on the sign/size of 2u + 6vt (a stationary point inside [1/2, 3/4)
  when −u/(3v) ∈ [1/2, 3/4)); the derivative range of diameter ≤ 1 needed by a second-derivative lemma; the window
  count (#W vs N/4) and the reindexing to consecutive integers; the lag weights H − ℓ; whether ρ is normalised by
  #W (Lean division) the same way as 310's `response`; ℓ = 0 and H = 1; K in the hypothesis versus K′ = |k|∞
  (here max(|u|, |v|) is the same quantity).
- Not expected: the sum over frequencies, the low modes, (6), (5), the translation of the sample.
