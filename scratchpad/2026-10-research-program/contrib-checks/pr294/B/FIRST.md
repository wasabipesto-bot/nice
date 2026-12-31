# Pull request 294, referee B: FIRST.md (written 2026-12-31, after 05:59 UTC, before reading NOTES.md, the Lean proofs or check.py)

Sources read so far: the recorded text `contrib/lumen/paired-heads/TRANSFER.md` §§1 to 4, the entry C4.37, the
printouts of C4.80/C4.81 (`compile-2026-12-30e/REPORT.md`) and of `Lumen.Fejer.count` (C4.74, `compile-2026-12-30c/
logs/Check278.log` line 64), and the statements of 294 as the assignment quotes them. Nothing of the contribution.

## 1. What the two strip sentences of §2.4 state

Setting (§1): b integer, I = [1/2, 3/4), t = (j + ξ)/N ∈ I, any 0 ≤ ξ < 1, real N > 0; at step i with T ≤ i ≤ d:
m = ⌊ci⌋, R_* = b^(i−m), D = ⌈b^(m+γi)⌉, z(t) = R_*(t², t³) mod 1; "for b sufficiently large", 0 < c < 1/4,
100γ < min(c, 1 − 4c), z_* ≥ 3b/4 (irrelevant here), T ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d); "Constants may depend on
c, γ". "Averages are over grid points": probability = (number of grid points in I with the event)/(number of grid
points in I).

- (F) "the grid probability that either coordinate of z(t) lies within ρ of b^(−m)ℤ is O(b^(−γi/2))", ρ =
  b^(−m−γi/2). Event: ∃ v ∈ {1, 2}, ∃ a ∈ ℤ with |z_v(t) − a b^(−m)| ≤ ρ (closed: "These estimates include exact
  boundary hits"). Since b^m ∈ ℤ, b^(−m)ℤ is 1-periodic, so the distance from z_v mod 1 to it is the circle
  distance; with z_v ∈ [0, 1) one needs a ∈ {0, …, b^m} (a = b^m is the wrap-around at 1). Union over the two
  coordinates, counted once.
- (C) "probability O(b^(−γi)) for distance ≤ 4b^(−γi) to an integer": the same with b^(−m)ℤ replaced by ℤ and ρ
  by 4b^(−γi). Use in §3: G changes when either coordinate of R_*P crosses an integer, so again "either coordinate"
  (union), closed.
- Quantifiers: for every admissible (b large, i, d, N, ξ) the probability is ≤ C·b^(−γi/2) resp. C·b^(−γi), C
  allowed to depend on c, γ, and only "for b sufficiently large". A statement with an absolute C and an explicit
  finite hypothesis list met by the record's parameters is equal or stronger in every clause.
- A Lean statement must contain: both coordinates and their union; closed distances; a = 0 and a = B both allowed
  (or the circle distance); the denominator = count of the whole sample of I; R = level b i c; the record's B = b^m,
  δ = ρ for (F) and B = 1, δ = 4b^(−γi) for (C); an O-constant (any explicit one does); hypotheses implied by those
  of §1 for large b.

## 2. My own derivation from a single-mode bound and a one-variable Fejér count

Fejér count (C4.74, as printed): 0 < H, η ≤ 1/(2H): #{j ∈ s : ∃a, |x_j − a| ≤ η} ≤ (π²/(4H))(#s + 2Σ_{1≤h<H}
|Σ_{j∈s} e(h x_j)|). Apply to x_j = B·z_v(t_j) with B ∈ ℤ_{>0}: |z − a/B| ≤ δ ⟺ |Bz − a| ≤ Bδ, so η = Bδ. The
harmonic h of x is the character k = h·B·e_v (v = 1 or 2), |k|∞ = hB ≤ (H − 1)B. Needed: every such k in the box
where the single-mode bound |Σ_j e(k·z_j)| ≤ #s·ε holds, i.e. (H − 1)B ≤ L (here only axis frequencies are needed).

Mode bound from (4): g = e(k·z) is a trigonometric polynomial of coordinate degree |k|∞ ≤ 2D, sup norm 1, constant
coefficient 0 for k ≠ 0 (same g on every J), so |E_t e(k·z(t))| ≤ b^(−5γi): ε = b^(−5γi), L = 2D, the sum bound
is #s·ε (the normalised bound times the count; the empty sample gives 0 ≤ 0).

Per coordinate: #hits_v ≤ (π²/(4H))(#s + 2(H − 1)#s ε) ≤ (π²/4)#s(1/H + 2ε). Union: ≤ (π²/2)#s(1/H + 2ε).
With Bδ ≤ 4/Y and H = ⌊Y/8⌋ (Y ≥ 16 makes H ≥ 2 > 0): 1/(2H) ≥ 4/Y ≥ η; 1/H ≤ 16/Y crudely (in fact Y/H < 12 for
Y ≥ 16); with ε ≤ 1/Y: union ≤ (π²/2)(16 + 2)#s/Y = 9π²#s/Y. That is the contributed constant. Sharper with the
same H: sup over Y ≥ 16 of (π²/2)(Y/H + 2(H − 1)/H) = (π²/2)(12 + 1) = 6.5π² (approached as Y → 24 from below, not
attained). Harmonic range: (H − 1)B < BY/8, so BY/8 ≤ L would suffice (BY ≤ L is 8 times stronger than needed).

Instances: (F) B = b^m, δ = ρ: Bδ = b^(−γi/2) =: 1/Y' . Taking Y = b^(γi/2) gives Bδ = 1/Y ≤ 4/Y (a quarter of the
allowed width: room factor 4); BY = b^(m+γi/2) ≤ D ≤ 2D; ε = b^(−5γi) ≤ b^(−γi/2); Y ≥ 16 needs γi ≥ 8 (b ≥ 2).
Result ≤ 9π² b^(−γi/2): absolute constant, no threshold beyond γi ≥ 8. (C) B = 1, δ = 4b^(−γi), Y = b^(γi):
Bδ = 4/Y exactly (boundary of the hypothesis); BY = b^(γi) ≤ 2D; ε ≤ b^(−γi). Result ≤ 9π² b^(−γi). Expected
verdict: both record sentences with constant 9π² (stronger than O(·): absolute, no "b large").

## 3. Hypotheses without which it must fail (planned mutants)

- A harmonic outside the box: modes beyond L are uncontrolled. Example: one coordinate on the lattice (1/q)ℤ with
  q = L + 1 has all modes 0 < |k| ≤ L zero but the mode q equal to #s; with B = q every point is an exact hit.
- η > 1/(2H): the kernel lower bound F_H ≥ 4H/π² fails beyond 1/(2H); the count inequality can fail.
- ε large (ε = b^(−γi/4) in (F)): 2(H − 1)ε ≫ 1; a sample with a point mass p at (0, 0) plus a lattice whose box
  modes vanish has every box mode exactly p·#s, so ε = p, and #hits ≥ p·#s > 9π²#s/Y once p > 9π²/Y.
- Y < 16: H = ⌊Y/8⌋ may be 1 (no harmonics) or 0 (H > 0 fails).
- Open strips: miss exact hits (the record includes them). One coordinate only: undercounts the union.
- B > b^m in by_scale: BY can exceed 2D. y > γi: ε = b^(−5γi) is still ≤ b^(−y) up to y ≤ 5γi, but BY ≤ 2D fails
  once b^(m+y) > 2D, i.e. y > γi + log_b 2 roughly: so y ≤ γi is near the box edge, the ε side has room to 5γi.

## 4. Degenerate cases

Exact hits |z − a/B| = δ (counted); z = 0 and z near 1 (a = 0, a = B); both coordinates hit at once (counted once,
union ≤ sum); empty sample (0 ≤ 0; probability 0/0 = 0 in Lean; the record's sample is non-empty: a Grid has no
empty window); B = 1 (strips around integers, the (C) case); δ < 0 (no hits); ε = 0 (exact cancellation samples).

## 5. Where a proof of this shape is weakest

(i) whether the harmonic box is |k|∞ ≤ L closed and matches C4.81's `box (L+1)`; (ii) the passage from the
normalised (4) to the unnormalised sum, and the target being 0 (torusMean of a single character); (iii) the
fractional part vs the real coordinate (torus applies fract; closeTo with a ∈ ℤ handles wrap); (iv) rounding of
H = ⌊Y/8⌋ at small Y; (v) Bδ ≤ 1/(2H) at equality; (vi) Lean's real power b^y with real y in by_scale; (vii) that
equation_four's `Bounded` needs |poly| ≤ 1 for EVERY interval index i < cells: one character on every interval.
