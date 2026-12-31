# Pull request 294 (`boundary-strips`, claim 293): check A

Referee A (method A: the notes and the four Lean modules followed line by line, each statement set beside the
recorded sentence, every constant and inequality recomputed by hand and in exact rationals). Written 2026-12-31,
begun 05:59 UTC, verdicts written after 06:04 UTC (`date -u`). Lean not compiled by me. `FIRST.md` was written
from TRANSFER.md §§1–4 before the contributed proofs were read (`A/FIRST.md`). My programs: `A/check_a.py`,
outputs `A/check_a.out`, `A/check_a_large.out` (run on the M4, niced, one process, a few minutes in all).

## Verdict

**PROVED AS STATED** (given a clean compile, and given C4.80 and C4.81 as recorded): all seven end statements
`record_modes`, `counted`, `both`, `strips`, `by_scale`, `fine`, `coarse`, and the nine auxiliary ones. No error,
no gap, no counterexample, no hypothesis that the record's parameters fail. **`fine` and `coarse` are the record's
two strip sentences** of C4.37 §2.4 (the paragraph after display (4)), clause by clause, with an explicit absolute
constant 9π² in place of "O(·)" and no threshold beyond the conditions of §1 (with T = ⌈100/γ⌉, the record's own
example): in every clause equal or stronger, none narrower. The one limit is size: the range begins at
b ≥ 500,010, i ≥ 50,001, N ≥ 10^231,383, so nothing at a reachable size tests `fine`, `coarse` or `by_scale`.

The compile report `compile-2026-12-31/REPORT.md` did not exist at 06:04 UTC. Its logs did: `BSMode`, `BSCount`,
`BSUnion`, `BSRecord` exit 0 with warnings as errors. Their sha256 hashes match the working copy (I checked all
four). In `Check294.log` the sixteen theorems depend only on [propext, Classical.choice, Quot.sound]. Its
printouts of `modes`, `points`, `closeTo`, `boundary`, `probability`, `strips`, `by_scale`, `fine` and `coarse`
agree word for word with my reading below.

## Point (a): are `fine` and `coarse` the record's two sentences?

Record (S1): "the grid probability that either coordinate of z(t) lies within ρ of b^(−m)ℤ is O(b^(−γi/2))",
ρ = b^(−m−γi/2); (S2): "probability O(b^(−γi)) for distance ≤ 4b^(−γi) to an integer"; "These estimates include
exact boundary hits". Lean (as printed): `probability R N ξ B δ` = #`boundary`(window ξ N (1/2) (1/4),
points R N ξ, B, δ) / #window; `fine`: probability(level b i c, N, ξ, b^m, b^(−m−γi/2)) ≤ 9π²·b^(−γi/2);
`coarse`: probability(level b i c, N, ξ, 1, 4b^(−γi)) ≤ 9π²·b^(−γi).

| Clause | Record | Lean | Judgement |
|---|---|---|---|
| sample | grid t = (j+ξ)/N in I = [1/2, 3/4) | `window` = Ico ⌈N/2 − ξ⌉ ⌈3N/4 − ξ⌉ = the j with (j+ξ)/N in [1/2, 3/4) for N > 0 | equal |
| point | z(t) = R_*(t², t³) mod 1, R_* = b^(i−m) | `points` = (fract(Rt²), fract(Rt³)), R = `level b i c` = b^(i−⌊ci⌋) (natural subtraction; m ≤ i since c < 1/4) | equal |
| union | "either coordinate" | `boundary` filters j with closeTo on coord 1 OR coord 2; a double hit is one j | equal |
| strip | within ρ of b^(−m)ℤ on the circle | closeTo B δ x: ∃ a ∈ ℤ, \|x − a/B\| ≤ δ, x = fract | equal (below) |
| closed | exact hits included | ≤ | equal |
| width S1 | ρ = b^(−m−γi/2), grid b^(−m)ℤ | B = b^(splitIndex c i) = b^m, δ = b^(−m−γi/2) | equal |
| width S2 | ≤ 4b^(−γi) to an integer | B = 1, δ = 4b^(−γi) | equal |
| denominator | grid probability over I | count of the whole window | equal |
| bound | O(b^(−γi/2)), O(b^(−γi)), constant may depend on c, γ | 9π²·b^(−γi/2), 9π²·b^(−γi) | explicit absolute constant: stronger |
| range | b ≥ b₀(c, γ), T ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d), 0 ≤ ξ < 1 | b ≥ 2, ⌈100/γ⌉ ≤ i ≤ d ≤ ⌊b/10⌋, same N, any real ξ | no threshold; ξ wider; T fixed at the record's example |

Wrap-around. For an integer B ≥ 1 the set (1/B)ℤ is invariant under integer shifts, so for every real x,
min over integers a of |x − a/B| equals the distance in ℝ/ℤ from x to (1/B)ℤ/ℤ. Hence closeTo B δ x holds exactly
when that circle distance is at most δ. This holds for the fractional part and for x itself. Near 1 the hit
comes from a = B, near 0 from a = 0 or a negative a. Nothing extra is counted, and every wrap-around case is
covered. Checked exactly: part 3, 48,360 cases (B = 1..12, x on a rational mesh with exact hits a/B, δ = 0 and
exact ties), with 1,800 hits that arise only through a = B. (S2) does not say "either coordinate" in so many
words. From its use in §3 (G changes only where a coordinate of R_*P crosses an integer) it is the union. A bound
on the union implies the bound for each coordinate alone, so the Lean statement covers either reading. Nothing
the record assumes is missing: z_* plays no role, and c < 1/4 follows from 100γ < 1 − 4c. No assumption beyond the
record's range is added.

## The proof, step by step (re-derived)

1. **`spike_poly`, `unnormalize`, `record_modes`** (point (b)). For k in `box (L+1)` = [−L, L]² (C4.78:
   Icc(−(K−1), K−1)², K = L + 1), poly L (spike k) = character k. Its modulus is 1 by `unit_wave` (C4.72), so
   `Bounded cells (2D) (fun _ => spike k)` holds. `equation_four` (C4.81, with exactly the hypotheses of
   `equation_two`) gives ‖observed − target‖ ≤ b^(−5γi). By `mean_poly` (C4.81, a Lean theorem:
   torusMean(poly L a) = a(0,0)), target = Σ_i weight_i·spike k (0,0) = 0 for k ≠ 0. The on-paper identification
   of torusMean with the integral is therefore NOT used. observed = (Σ_{j∈window} character k (points j))/#window
   (the cell selector is irrelevant since the test is the same on every interval). `unnormalize` gives
   ‖Σ‖ ≤ #s·ε, and for an empty s both sides are 0. So `modes window points (2D) b^(−5γi)`: every nonzero k with
   |k|∞ ≤ 2D has |Σ_j e(k·z_j)| ≤ #s·b^(−5γi). This is the SUM bound, sound.
2. **`harmonic_mem`, `moment_le`.** For 0 < hB ≤ L the harmonic (hB, 0) or (0, hB) is a nonzero point of the
   box. wave(h·(B·z_v)) = character(harmonic v (hB))(z). So |moment| ≤ #s·ε.
3. **`sum_le`.** For h in Ico 1 H we have h ≤ H − 1, so hB ≤ (H − 1)B ≤ L. There are H − 1 terms, bounded by
   H·#s·ε (losing one term: room).
4. **`Fejer.count`** (C4.74, as in `fejer/FJCount.lean`). For 0 < H and ρ ≤ 1/(2H), with
   hits = {j ∈ s : ∃ z ∈ ℤ, |f_j − z| ≤ ρ} (closed),
   #hits ≤ π²/(4H)·(#s + 2Σ_{1≤h<H} |Σ_{j∈s} e(h f_j)|). It is applied with f_j = B·z_{v,j} and ρ = Bδ.
5. **`simplify_bound`.** π²/(4H)(S + 2H·Sε) = π²S/(4H) + π²Sε/2 = (π²S/4)(1/H + 2ε). Under Y ≤ 16H and ε ≤ 1/Y
   this is ≤ (π²S/4)(16/Y + 2/Y) = (π²S/4)(18/Y) = (9/2)π²S/Y. Exact over 120,000 cases (part 2), with equality
   at Y = 16H, ε = 1/Y. **`counted`**: steps 3–5 chain correctly, and the factor 2 is kept.
6. **`rescale`, `both`.** |x − a/B| ≤ δ implies |Bx − a| = B|x − a/B| ≤ Bδ. `boundary` ⊆ hits_1 ∪ hits_2, and
   #(union) ≤ #hits_1 + #hits_2 ≤ 2·(9/2)π²S/Y = 9π²S/Y. A simultaneous hit is counted once on the left side.
7. **`length_bounds`, `strips`** (point (d)). For H = ⌊Y/8⌋ and Y ≥ 16: H ≥ 2 > 0; 8H ≤ Y; Y < 8H + 8 ≤ 16H.
   Then Bδ ≤ 4/Y ≤ 4/(8H) = 1/(2H), and (H − 1)B ≤ HB ≤ BY ≤ L (using H ≤ Y). Exact on 388,997 rational Y in
   [16, 400] (part 1).
8. **`by_scale`** (point (e)). Y = b^y ≥ 16 follows from y ≥ 4 and b ≥ 2 (`large_G` at i = 1). Then
   B·b^y ≤ b^m·b^(γi) ≤ ⌈b^m b^(γi)⌉ = D ≤ 2D (`cutoff_eq`, real powers). ε = b^(−5γi) ≤ b^(−y) needs only y ≤ 5γi,
   which holds since y ≤ γi and γi > 0. The division by #window: `probability_bound`, also for an empty window
   (0/0 = 0 ≤ bound).
9. **`fine`.** From ⌈100/γ⌉ ≤ i we get γi ≥ 100, so y = γi/2 ≥ 50 ≥ 4 and y ≤ γi. Bδ = b^m·b^(−m−γi/2) =
   b^(−γi/2) ≤ 4b^(−γi/2): a quarter of the permitted width. **`coarse`.** y = γi ≥ 100,
   B = 1 ≤ b^m, Bδ = 4b^(−γi) = 4/b^y exactly: the permitted width.

The exponents are exact: −γi/2 and −γi, as the record states. The constant 9π² = 2·(9/2)π² is exact for the
argument as written.

## Hypotheses stronger than needed (room, not defects)

- `strips`: BY ≤ L is used only through (H − 1)B ≤ L with H = ⌊Y/8⌋, so about BY/8 ≤ L would do (8× room). The
  bound Y ≤ 16H is loose: for Y ≥ 16, H ≥ 2 and Y < 8H + 8 ≤ 12H (part 1: max Y/H = 11.9995, supremum 12). The
  same argument therefore gives (π²/2)(12 + 2)/Y = 7π²/Y, and 6π²/Y + π²ε. **The constant 9π² has room down to
  7π²** (about 6π² at the record's ε = b^(−5γi)).
- `by_scale`: ε ≤ b^(−y) needs y ≤ 5γi. y ≤ γi is needed only for B·b^y ≤ 2D when B = b^m. For B = 1 (coarse)
  far larger y would pass the cutoff.
- `fine`: the strip may be four times wider (Bδ ≤ 4b^(−γi/2)) with the same bound.
- The record hypotheses come in through `equation_four`. By the C4.80 compile report, its saving does not use
  c > 0 or 100γ < c, and `joint` needs only 36γ ≤ 1 − 4c, γi ≥ 4 and d ≤ b. A version of 294 through `joint`
  could be stated more widely. I did not check this in Lean, and it is not claimed.

## Point (f): against the record's route

The record convolves the indicator of the doubled strips with F_D ⊗ F_D, applies (4) once to that
two-dimensional test and uses its integral O(b^m ρ). The contribution uses a one-variable Fejér majorant of
length H = ⌊Y/8⌋ in the rescaled coordinate B·z_v. Its frequencies are the single characters (hB, 0) or (0, hB),
1 ≤ h < H. Each is bounded by (4) applied to that one character (mean zero), which gives b^(−5γi) per mode, and
then a union bound over the coordinates. It needs no 2D smoothing and no Fourier tail of F_D, and it never
identifies the mean with an integral. **As a statement it is the record's statement**: equal in every clause,
stronger in the constant (absolute, explicit) and in the threshold (none beyond §1), wider in ξ.

## Point (g): size and content

γ < 1/500 always, since 100γ < min(c, 1 − 4c) ≤ 1/5. So i ≥ ⌈100/γ⌉ ≥ 50,001 and b ≥ 10d ≥ 500,010. The least
case is c = 1/5, γ = 100/50001, i = d = 50,001, b = 500,010, m = 10,000, γi = 100 (exact; part 6). There N ≥
b^(203004/5) ≈ 10^231,383, the fine bound is 9π²·b^(−50) ≈ 10^(−283.0) and the coarse bound ≈ 10^(−567.9). Inside
its range each bound is below 1 (b^y ≥ b^4), so the statements are not vacuous mathematically. No computation
reaches them. My computations test the generic `strips` with its mode bound computed, not assumed:
- part 4 and part 7: 312 product samples {(u/n + α, v/n + β)}, n = L + 1, with every nonzero mode in the box
  vanishing exactly (geometric sums, since n > L), so ε = 0. B = 1, 2, 3, 5; Y from 16 to 400, including
  non-integers and 23.9; the maximal width Bδ = 4/Y and a quarter of it; shifts that put points exactly on
  strip edges. The union count is at most 9π²#s/Y in every case, with π² replaced by a lower bound. The 120
  cases with 9π²/Y < 1 (Y ≥ 89) are informative. The largest ratio count·Y/(π²#s) is 1.80 (B = 1, Y = 400),
  against 9.
- part 5: four curve samples (20,000 points each, modes computed in double precision with error < 4·10⁻¹⁵ per
  normalised sum). There ε ≤ 1/Y holds in one case only (ε = 0.0193, Y = 20). The bound holds in all four, but
  9π²/Y ≥ 1 there, so these cases are not informative. I report them as such.

## The nine common questions

1. **Proved as stated?** Yes, all sixteen theorems, by reading every line of the Lean statements and proofs
   (steps 1–9 above). No step is only asserted.
2. **The record's object?** Yes: e(x) = exp(2πix) (`wave`), the same grid and shift, the same window [1/2, 3/4),
   R = b^(i−m), the closed box |k|∞ ≤ 2D (inclusive cutoff), the union of the closed circle strips, and the
   whole-sample normalisation (point (a)).
3. **Hypotheses as Lean prints them** (`fine`, `coarse`, `by_scale`, `record_modes`): 2 ≤ b, 0 < c, 0 < γ,
   100γ < min c (1 − 4c), ⌈100/γ⌉₊ ≤ i, i ≤ d, d ≤ b/10 (ℕ), b^((1 − c + 6γ)d) ≤ N, any ξ. `by_scale` adds
   0 < B ≤ b^m, 4 ≤ y ≤ γi and Bδ ≤ 4/b^y. `strips` takes `modes s z L ε`, 0 < B, 16 ≤ Y, BY ≤ L, Bδ ≤ 4/Y and
   0 ≤ ε ≤ 1/Y. They hold together (part 6). They are §1's conditions ("100γ < min(c, 1 − 4c)", "T ≤ d ≤ b/10",
   "N ≥ b^((1−c+6γ)d)", "Take for example T = ⌈100/γ⌉"), and "b sufficiently large" is not needed.
4. **Constants**: 9π² re-derived (step 5); room down to 7π². B·b^y ≤ 2D, ε ≤ b^(−y) and Y ≥ 16 re-derived
   (steps 7–9).
5. **Claim 293's rules**: exact exponents −γi/2 and −γi: met. Uniform absolute constant: met (9π²). Explicit
   finite conditions met by the paper's parameters: met. Rounded kernel length: met (H = ⌊Y/8⌋,
   `length_bounds`). Positive and highest harmonic after rescaling: met (`harmonic_mem`: 0 < hB ≤ L). Inclusive
   frequency cutoff: met (`box (L+1)`, (H − 1)B ≤ L). Both coordinates and their union: met. Arbitrary shifts:
   met (any real ξ). Unequal counts: met (one test on every interval, whole-sample denominator; C4.81 handles
   unequal interval counts). Exact hits, equality at boundaries, wrap-around: met (closed ≤, Bδ = 4/Y at
   equality in `coarse`, a = 0 and a = B; my part 3 and part 4). Invalid degree or width: these are hypotheses
   in Lean, and `check.py` probes them (read, not run). Direct counts against Fejér bounds on small rational
   grids: my parts 4, 5 and 7 (against the final bound). No stop condition occurs: no harmonic leaves the box,
   no boundary case fails, normalisation costs no grid factor (`unnormalize` is exact), and no stronger exponent
   gap is needed (b^(−5γi) against b^(−γi/2) and b^(−γi)). Scope: it does not claim the convolution step, (5)
   or the transfer, as the rule requires.
6. **Contributed controls** (`check.py`, read, not run). It counts 3·4·2·2 × 2·4·2 = 768 shifted-curve cases
   and 3·3·2 = 18 product cases, which agree with the notes by reading. The 256 uneven and 535 nonempty cases
   are not reproduced: my samples are my own. Its curve cases test `Fejer.count` with the actual moments, not the
   9π² statement. Its product cases test the final bound at Y ≥ 128, as my parts 4 and 7 do independently.
   `reproduce.sh` (read) builds C4.72 to C4.81 and 294 and prints an audit. Under `GET_CACHE=1` it offers
   `lake exe cache get`. Nothing in it does more than build and compute.
7. **Differences from the recorded text**: constant 9π² for O(·): explicit constant (stronger). No threshold in
   b: wider (stronger). ξ any real against 0 ≤ ξ < 1: wider. T fixed as ⌈100/γ⌉: the record's own example, so
   narrower only if another T were chosen. (S2)'s union: equal under the reading above, and stronger if (S2)
   means one coordinate. The route (Fejér counts on single harmonics, not the convolution): not part of the
   statement. **No difference marked "error".**
8. **The record may state:** "The two strip estimates of C4.37 §2.4 are proved in Lean (`fine`, `coarse`, given
   C4.81 and C4.80). For integers b ≥ 2, reals c, γ > 0 with 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, real
   N ≥ b^((1−c+6γ)d) and any real shift, with m = ⌊ci⌋ and R = b^(i−m): among the sample points t = (j + ξ)/N in
   [1/2, 3/4), the share at which at least one coordinate of (Rt², Rt³) mod 1 is at circle distance ≤ b^(−m−γi/2)
   from b^(−m)ℤ is at most 9π²·b^(−γi/2). The share at distance ≤ 4b^(−γi) from ℤ is at most 9π²·b^(−γi). Strips
   are closed. The proof counts single harmonics with a one-variable Fejér kernel, not the record's convolution.
   The range begins at b ≥ 500,010, i ≥ 50,001: no content at a reachable size." **It must not state:** the
   convolution step of §2.4 or §3 (the F_D ⊗ F_D tail), (5), (1), the transfer estimate, the identification of the
   Riemann-sum mean with the integral (not needed here, and still not in Lean), any threshold of (1), or anything
   about conjecture 4, which stays OPEN.
9. **Anything that should stop the recording:** nothing found. Scan of the four Lean files for `#eval`,
   `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
   `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: no hit. Nothing suspicious in `NOTES.md`, `check.py` or
   `reproduce.sh`.

## Dependence on C4.72 to C4.81

Used directly:
- C4.81 (`PTTest`): `equation_four` (all hypotheses of `equation_two`; `Bounded` met by a single character),
  `mean_poly`, `poly`, `character`, `torus`, `curve`, `observed`, `target`, `Bounded`.
- C4.80: `splitIndex`, `level`, `cutoff`, `cells`, `cutoff_eq`, `large_G` (and `equation_two` inside
  `equation_four`).
- C4.74: `Fejer.count` (hypotheses 0 < H and ρ ≤ 1/(2H)), `hits`, `moment`, `Near` (closed).
- C4.72: `wave`, `unit_wave`. C4.76: `window`, `sample`. C4.78: `box`. C4.77: `weight`, inside `target`.

C4.73, C4.75 and C4.79 enter only through `equation_two`. **Without `equation_four`** (C4.81 withdrawn), these
would still stand: `harmonic_mem`, `moment_le`, `sum_le`, `simplify_bound`, `counted`, `rescale`, `both`,
`length_bounds`, `strips`, `probability_bound` and `unnormalize` (generic, with `modes` as a hypothesis; they
rest on C4.74's `count` and the definitions). `record_modes`, `by_scale`, `fine` and `coarse` would fall.

## What changes in target B

After 294, of C4.37 §2.4 its display (4) for polynomial tests and both strip estimates are in Lean. Still
written and not in Lean: the convolution step of §3 (claimed separately: 298, 300), the stability clause (296),
(5) with the rest of §3, (1), the identification of the mean with the integral, and every threshold.

## What I did not check, and rule notes

I did not compile Lean, and I did not run `check.py`. The curve tests at sizes where 9π²/Y < 1 were out of
reach in pure Python. No breach of the machine rules: on ivory, one Python edit of a few lines under
`timeout 20` and `nice -n 19`; on the M4, two foreground runs (each under 3 min, busy count 0 before each), the
empty error files deleted there. I did not read `pr294/B/` or `CHECK-B.md`.
