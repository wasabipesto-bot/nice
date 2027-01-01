# PR 314, referee A: what is to be shown (written 06:04 UTC 2027-01-01, before NOTES.md was read)

Read before this file: the assignment chain, TRANSFER.md §§1 and 3, issue 313, the compile reports of 12-31b and
12-31c (printed statements of C4.88, C4.90, C4.91), and the five Lean sources of 314 (statements and the short
proof terms, which are part of the sources). NOTES.md, check.py, reproduce.sh: not yet read.

## The record's sentences offered for (C4.37 §3, third to sixth paragraph)

- H = ⌊b^(−γi)/β⌋ with β = R_*/N, R_* = b^(i−m), m = ⌊ci⌋; the record asserts H ≫ b^(4γi) and Hβ ≥ b^(−γi)/2.
- Display (6) and the two mode ranges: |k|∞ ≤ b^(m/3) (closed) gets the coefficient bound, total O(b^(2−2m/3));
  |k|∞ = K' > b^(m/3) (open) gets O(a + (1+βK')/(aβK'H)) = O(b^(−γi)) with a = b^(−γi); then Σ|F̂|² ≤ 4.
  Implied constants may depend on c, γ only, for b large. Every k in [−D, D]² must fall in exactly one range.

## What a finite, sampled Lean statement must contain to do that work

1. The record's floor H, with 0 < H, Hβ ≤ b^(−γi) (what C4.90's `on_sample` asks, with |β|), and the lower
   bounds C4.91's `saving` asks: N ≥ 8, β > 0, 16HβK ≤ N for every K up to D, aH ≥ 1, a²HβK ≥ 1.
2. Those from the record's hypotheses ALONE (b ≥ 2, 0 < c, γ > 0, 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10,
   N ≥ b^((1−c+6γ)d)), with no extra "b large" and no extra floor or ceiling assumption. The needed exponent
   facts: 5γi + i − m ≤ (1 − c + 6γ)d (so G^5·β ≤ 1 with G = b^(γi)) and 2G^7 ≤ b^(m/3).
3. A split of Σ_{k∈box(D+1)} |a_k|²ρ_k in which the LOW set is exactly the set of C4.88's low-sum bound
   (box(⌊b^(m/3)⌋ + 1), i.e. height ≤ b^(m/3)) and every other k of the box gets the `saving` bound, which needs
   K = height k ≥ 2G^7 (to have a²HβK ≥ 1 with a = G^(−3)); ρ_k ≤ 1 on the low set.
4. The transfer from `poly D a` (the object of C4.90) to `smooth q D f` (the smoothed difference test) by the
   equality of C4.88's `prepared_test`, used to rewrite smooth into poly, not the reverse; `Small`, `Regular`
   from the same conjunction.
5. The constants: 16π² (b^(−10γi) ≤ b^(−3γi), needs b ≥ 1), 833·(Σ|a|² ≤ 1), plus (1024π + 4) of `on_sample`.

## What would refute or weaken it; small exact tests

- A frequency with ⌊b^(m/3)⌋ < height ≤ something that gets neither bound; an H for which Hβ > b^(−γi);
  the sign of β; G^5β > 1 at d = i, γi = 100, ci just below an integer; a low set larger than C4.88's.
- Exact tests: the floor H and the three inequalities Hβ ≤ G⁻¹ < (H+1)β, H ≥ G³, HβK ≥ G⁶ (K ≥ 2G⁷) on
  rational G, β (both sides of integer transitions of G⁻¹/β); the exponent inequalities with exact rationals at
  their edges; membership of K = ⌊x⌋, ⌊x⌋ + 1 against x = b^(m/3) (integer and not); the split identity on
  random complex data with overlapping and gapped U; the constants.

## Where I expect it to be weakest

The boundary between the low set and the high set (point (a)); whether `Regular` of C4.90 is literally the
third component of `prepared_test`; that the end statement is a SAMPLED bound (ρ_k a mean over grid points,
not the integral of (6)) at b^(−3γi) with a range beginning at b ≥ 500,010, i ≥ 50,001 — no content at a
reachable size; and that nothing here touches the translation of the sample, (5) or (1).
