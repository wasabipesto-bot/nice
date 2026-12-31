# PR 294, referee A: FIRST (written from the record alone, before reading the contributed proofs)

Written 2026-12-31 after 05:59 UTC (`date -u` 05:59:08 at folder creation).

## The two sentences (C4.37 `TRANSFER.md` §2.4, the paragraph after display (4))

Setting (§1): integer b; I = [1/2, 3/4); grid t = (j + ξ)/N, j integer, 0 ≤ ξ < 1 (any shift), real N > 0;
c, γ fixed with 0 < c < 1/4, 100γ < min(c, 1 − 4c); T ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d), b "sufficiently large";
step parameters m = ⌊ci⌋, r = i − m, R_* = b^r, D = ⌈b^(m+γi)⌉; z(t) = R_*(t², t³) mod 1 on the two-torus;
"averages are over grid points" (the grid points of I, so the probability of an event is a count of grid points of
I in it divided by the count of all grid points of I). "Constants may depend on c, γ" (§1).

(S1, fine) With ρ = b^(−m−γi/2): for every such step i and every N, ξ in the range,
  #{grid t in I : dist_{R/Z}(z₁(t), b^(−m)Z) ≤ ρ  OR  dist_{R/Z}(z₂(t), b^(−m)Z) ≤ ρ} / #{grid t in I} ≤ C·b^(−γi/2),
  C = C(c, γ), for b ≥ b₀(c, γ). The union is over the two coordinates (a point hit in both counts once);
  "within ρ" and "These estimates include exact boundary hits": the closed strip, distance ≤ ρ.
(S2, coarse) "probability O(b^(−γi)) for distance ≤ 4b^(−γi) to an integer": the same with b^(−m)Z replaced by Z,
  ρ by 4b^(−γi), the bound C·b^(−γi). Read from its use in §3 (the test G depends on the first r digits of both
  powers, i.e. on ⌊R_* t²⌋ and ⌊R_* t³⌋, and changes only where a coordinate of R_*P crosses an integer) it is
  also the union over both coordinates, closed.

Distance to b^(−m)Z of a point of R/Z: of its fractional part x ∈ [0, 1), min over integers a of |x − a/b^m|;
a = 0 and a = b^m cover the wrap-around near 0 and near 1, and any integer a gives the same set.

## What a Lean statement must contain to be those sentences

- the sample = all j with (j + ξ)/N ∈ [1/2, 3/4), its own count as denominator (non-empty in the record's range:
  N ≥ b^(...) ≥ 4 gives at least one point; say where Lean allows the empty sample, 0/0 = 0);
- the point R·(t², t³) with R = b^(i−m) exactly (`level b i c`), each coordinate reduced mod 1 (or a distance
  that is invariant under integer shifts);
- the union over both coordinates; closed inequality ≤; all integers a admitted;
- B = b^m, δ = b^(−m−γi/2) for S1; B = 1, δ = 4b^(−γi) for S2;
- hypotheses no stronger than those of §1 (an explicit finite version of "b large" is acceptable and is
  stronger than the record only in being explicit), quantified over all ξ (any real is wider) and real N;
- a right side C·b^(−γi/2), resp. C·b^(−γi), with C absolute or depending on c, γ only; an explicit absolute
  constant is narrower in the good direction (stronger than O).

## Where a formal statement could fall short (to attack first)

1. One coordinate only, or a sum over the two coordinates bounded in place of the union (harmless upward, but
   a bound on each coordinate separately with "probability" of the union not stated would not be the sentence).
2. Open strips (exact hits lost) or a distance taken without the fractional part (no wrap-around: a coordinate
   near 1 with a = B excluded).
3. Denominator: a count of a different set (all j, or the samples of J), or division by N|I| instead of #sample.
4. The mode bound fed in: needs ε ≤ 1/Y from equation_four's b^(−5γi), and harmonics h·B up to the Fejér length
   inside the box |k|∞ ≤ 2D: B·H ≤ 2D needs b^m·b^(γi/2)/8 ≲ D, fine for S1, and for S2 trivially. If the
   harmonics run up to H·B with H ~ 1/(Bδ), the fine strip needs H·b^m ≈ b^(m+γi/2)/4 ≤ 2D: holds.
5. Hypotheses of equation_two (the range of C4.80) forced: b ≥ 500,010, i ≥ 50,001: no content at a reachable
   size; a hidden extra condition (e.g. y integer, γi ≥ some multiple) the record's range does not give.
6. The Fejér count of C4.74 needs η ≤ 1/(2H) with the closed test: the coarse strip has Bδ = 4/Y exactly, so the
   boundary case of the width condition is used there; any slack lost in rounding H = ⌊Y/8⌋ when Y is not a
   multiple of 8 must still leave Y ≤ 16H.
7. A real exponent y = γi/2 (γi need not be an integer): b^y must be the real power and Y ≥ 16 from y ≥ 4.
