# Pull request 294 (`contrib/lumen/boundary-strips/`, claim 293): referee B

Lean not compiled by me. Method B: `B/FIRST.md` (written before the notes, proofs and `check.py` were read), then own
programs (`B/hp.py`, `B/check_b.py`, output `B/out_all.txt`), run on the M4. Contributed scripts read, not run.

## Verdict

**PROVED AS STATED** (`strips`, `by_scale`, `fine`, `coarse`, and `record_modes`, `counted`, `both` on which they
rest), on my reading of the Lean sources and on every case computed; no error, no gap, no counterexample, no
hypothesis that nothing satisfies. `fine` and `coarse` ARE the two strip sentences below display (4) of C4.37 §2.4,
with the O(·) made explicit (9π², absolute) and the record's "b sufficiently large" replaced by the finite hypotheses
of `equation_two` (C4.80), which force b ≥ 500,010 and i ≥ 50,001. Both are given C4.81 (`equation_four`), hence
given C4.80 and C4.72 to C4.79. Nothing here decides conjecture 4, which is OPEN.

## 1. Proved as stated? (common question 1)

My derivation (FIRST.md §2, before reading the notes) is the contributed one: Fejér count of C4.74 on x_j = B·z_v,
harmonics k = hB·e_v (1 ≤ h < H), (H − 1)B ≤ L, η = Bδ ≤ 1/(2H), each harmonic sum ≤ #s·ε, union ≤ sum, H = ⌊Y/8⌋.
Re-derived step by step (exact, by hand and in `check_b.py`):
- `record_modes`: the family "the same character e(k·z) on every interval" is `Bounded` (|e| = 1, `unit_wave`);
  `spike_poly` needs k ∈ `box (L+1)`, and `box K` = [−(K−1), K−1]² (FSBase/SEShell source), so `box (2D+1)` is the
  closed |k|∞ ≤ 2D of `equation_four`; the target is Σ_J P_J·torusMean(poly(spike k)) = Σ_J P_J·spike k (0,0) = 0 by
  `mean_poly` (C4.81) since k ≠ 0; `unnormalize` turns |Σ/#s| ≤ ε into |Σ| ≤ #s·ε, the empty sample by cases (0 ≤ 0).
- `moment_le`, `sum_le`: e(h·B·z_v) = character(hB·e_v)(z); hB ≤ (H − 1)B ≤ L puts it in the box; #Ico 1 H = H − 1 ≤ H
  (one harmonic lost, harmless). `simplify_bound`: (π²/(4H))(S + 2H·Sε) = (π²S/4)(1/H + 2ε) ≤ (π²S/4)(16/Y + 2/Y) =
  (9/2)π²S/Y under Y ≤ 16H, ε ≤ 1/Y. `counted` = C4.74's `count` (printed: 0 < H, ρ ≤ 1/(2H), any s, f) at ρ = Bδ.
- `both`/`rescale`: |x − a/B| ≤ δ ⇒ |Bx − a| ≤ Bδ (multiply by B > 0); boundary ⊆ hits₁ ∪ hits₂, card of union ≤
  sum: simultaneous hits counted once on the left, twice on the right (an upper bound, correct direction).
- `length_bounds`/`strips`: H = ⌊Y/8⌋, Y ≥ 16 ⇒ H ≥ 2 > 0, 8H ≤ Y < 8H + 8 ≤ 16H; Bδ ≤ 4/Y ≤ 1/(2H) from 8H ≤ Y;
  (H − 1)B ≤ HB ≤ BY ≤ L. All exact.
- `by_scale`: Y = b^y ≥ 16 from y ≥ 4, b ≥ 2 (`large_G` at i = 1); B·b^y ≤ b^m·b^(γi) ≤ ⌈b^(m+γi)⌉ ≤ 2D (`cutoff_eq`);
  b^(−5γi) ≤ b^(−y) needs y ≤ 5γi (given y ≤ γi, γi ≥ 4); the division by #window (`probability_bound`, 0/0 = 0).
- `fine`: ⌈100/γ⌉ ≤ i gives γi ≥ 100, so y = γi/2 ∈ [4, γi]; B = b^m, δ = b^(−m−γi/2): Bδ = b^(−γi/2) ≤ 4b^(−γi/2).
  `coarse`: B = 1 ≤ b^m, y = γi, Bδ = 4b^(−γi) = 4/b^y (equality). Right sides 9π²b^(−γi/2), 9π²b^(−γi).
- Computed (exact rationals for positions, shifts, widths, distances; sums at 70 digits, error < 10⁻⁶⁰):
  T1 C4.74's `count` at its edge η = 1/(2H) on 24 shifted curve samples (R ∈ {8, 11/3, 1000/7, 4096}, N ∈ {64, 601/3},
  ξ ∈ {0, −4/3, 85/2}, unequal interval counts), B ∈ {1, 2, 3, 5}, H ∈ {1, 2, 5, 8}, both coordinates: 768 cases,
  0 failures, largest hits/bound 0.495. T2 the generic `strips` on five shifted curve samples (#s = 6,000 to 12,000; R up to 2^20, N non-integer in two, ξ ∈ {0, −4/3, 1/2, 85/2, 7/11}) with ε COMPUTED as the largest normalised nonzero mode in |k|∞ ≤ L (L = 16, 24, 32; ε = 0.023 to 0.036), Y = min(L/B, 1/ε) = L/B, δ at the equality Bδ = 4/Y: 14 cases with all hypotheses met, 0 failures, largest count·Y/(π²·#s) = 1.380 (R = 2^20, L = 24); 4 cases (B = 2 with L/B < 16) fail the hypotheses (the output line mislabels them as ε > 1/16). T3 product lattices (q × q, q > L = ⌈BY⌉, every nonzero box mode
  exactly 0, ε = 0), B ∈ {1, 2, 3, 5}, 9 values of Y from 16 to 257/2 (incl. 23.999 and 88.83), the width at equality
  Bδ = 4/Y, 100 shifts each incl. points at distance exactly δ: 108 cases, 0 failures, **largest count·Y/(π²·#s) =
  1.753** (B = 2, Y = 257/2, q = 258); the product formula and the vanishing modes confirmed by enumeration at 70
  digits on three cases. T4 5,366 rank-one lattices z = (a/q, ga/q), q ≤ 899, with no nonzero mode in the box (B = 1, Y ∈ {16, 20, 24}): 0 failures, largest count·Y/(π²·#s) = 1.419 (Y = 24, q = 840, g = 28).
- What the computations test and what not: the generic `strips` and C4.74's `count` on samples with the mode bound
  computed or exactly zero, and the degenerate cases; NOT `equation_four` (C4.81) and NOT `fine`/`coarse` at their
  own sizes: the range begins at b ≥ 500,010, i ≥ 50,001, so b^(−γi/2) ≤ 500010^(−50); those two are checked by
  reading and by exact integer arithmetic at the smallest admissible parameters (b = 500010, i = d = 50001,
  γ = 100/50001, c = 1/5, m = 10000, γi = 100: B·Y = b^10050 ≤ 2D = 2b^10100 for `fine`, b^100 ≤ 2D for `coarse`).

## 2. The record's object? (2; point (a); point (f))

From TRANSFER.md §2.4 alone (FIRST.md §1): (F) "the grid probability that either coordinate of z(t) lies within ρ of
b^(−m)ℤ is O(b^(−γi/2))", ρ = b^(−m−γi/2); (C) "probability O(b^(−γi)) for distance ≤ 4b^(−γi) to an integer";
"These estimates include exact boundary hits"; constants may depend on c, γ; b sufficiently large; T ≤ i ≤ d.
Clause by clause against `fine`/`coarse`:
- "either coordinate": `boundary` is a filter with ∨: the union, each sample point once. Equal.
- "within ρ of b^(−m)ℤ": `closeTo (b^m) ρ` of the fractional part (`points` = `torus`), a ∈ ℤ unrestricted, so a = 0
  and a = B are both available: z near 1 is caught through a = B (probe 3 of D), and nothing extra is counted, since
  for z ∈ [0, 1) |z − a/B| ≤ δ for some integer a is exactly circle distance ≤ δ to b^(−m)ℤ (b^(−m)ℤ is 1-periodic). Equal.
- "distance ≤ 4b^(−γi) to an integer": B = 1, δ = 4b^(−γi), both coordinates (the use in §3 is "each coordinate"). Equal.
- closed: ≤ in `closeTo`; exact hits counted (D: the open variant loses probes 1 to 5). Equal.
- "grid probability": #boundary/#window over the whole sample of I, one denominator; R = `level b i c` = R_*. Equal.
- constant: O(·) → 9π², absolute: **explicit constant**, stronger. No threshold beyond the listed hypotheses.
- hypotheses: those of `equation_two`: b ≥ 2, c, γ > 0, 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ ⌊b/10⌋,
  N ≥ b^((1−c+6γ)d), any real ξ. The record's §1 gives all of them with T = ⌈100/γ⌉ (its "for example"): **narrower**
  only in i ≥ ⌈100/γ⌉ where the record allows any fixed T (as in C4.80/C4.81); **wider** in ξ (any real, the record
  0 ≤ ξ < 1) and in having no "b sufficiently large" and no z_* condition.
- route (f): the record majorises the doubled strip by a smoothed indicator and applies (4) to it; 294 applies (4) to
  single characters and counts with a one-variable Fejér kernel. As statements, (F) and (C) are equal in every clause
  above except the constant (explicit) and the i-range (narrower as stated); the convolution tail "moves either
  coordinate by more than ρ with probability O(1/(Dρ))" (the first sentence of that paragraph) is NOT proved here.

## 3. Hypotheses (3)

As Lean has them (source; compare with the compile log when it exists): `strips`: `modes s z L ε`, 0 < B, 16 ≤ Y,
B·Y ≤ L, B·δ ≤ 4/Y, 0 ≤ ε, ε ≤ 1/Y. `by_scale`: the eight of `equation_two`, ξ, 0 < B, B ≤ b^(splitIndex c i),
4 ≤ y, y ≤ γ·i, B·δ ≤ 4/b^y. `fine`, `coarse`: the eight and ξ. They hold together (the parameters above; N real
exists). Stronger than needed (room, not defects): B·Y ≤ L (the argument needs (⌊Y/8⌋ − 1)B ≤ L, about BY/8);
`modes` on the whole box (only the axis multiples hB·e_v are used); Y ≥ 16 (Y ≥ 8 makes length_bounds hold);
B ≤ b^m in `by_scale` (B ≤ 2b^m at y = γi, B ≤ 2b^(m+γi−y) in general, M8); y ≤ γi (the box needs y ≤ γi + log_b 2
for B = b^m; the ε side allows y ≤ 5γi; for B = 1 both allow y up to 5γi = 500 at the smallest parameters, M9);
`fine` uses a quarter of the permitted width (Bδ = 1/Y, 4/Y allowed); of the hypotheses of `equation_two`, `fine`
and `coarse` themselves use only γi ≥ 8 (resp. 4) beyond what `equation_four` needs.

## 4. Constants and mutants (4)

Mutants that must fail, fail; the others are reported as room (`B/out_all.txt`, lines M1 to M10).
- **Harmonic outside the box** (M1): Y = 100, L = 100, B = 101, the 101 × 101 lattice: every nonzero mode with
  |k|∞ ≤ 100 is exactly 0, all 10,201 points are exact hits, bound 9π²·#s/Y = 9061.2: **fails**. One step outside
  ((H − 1)B = L + 1) lattices reach only 1.758·π²#s/Y: cannot fail there (room); at L = Y = 100 the first B for which
  a 101-lattice beats the bound is B = 101, while the argument needs B ≤ 9 and `strips` asks B ≤ 1.
- **Bδ just above 1/(2H)** (M2): F_H(1/(2H)) = 1/(H sin²(π/(2H))) > 4H/π², so the kernel step holds up to
  η·2H = 1.121 (H = 2), 1.049 (3), 1.017 (5), 1.0029 (12), 1.00004 (100): room that vanishes as H grows. C4.74's
  `count` itself fails on lattices (moments 1..H−1 exactly 0) from η·2H ≈ 1.67 (H = 5, 50) and 1.71 (H = 12). In
  `strips` the slack of the constant absorbs it: cannot fail there.
- **Y just below 16** (M3): for 8 ≤ Y < 16, H = 1 still meets 0 < H, Y ≤ 16H, 8H ≤ Y (so Y ≥ 8 would do); for Y < 8,
  H = 0 and C4.74's 0 < H fails. The conclusion is trivially true for every Y ≤ 9π² = 88.83 (right side ≥ #s):
  cannot fail. **`strips` says nothing for Y ≤ 9π²**; `fine`/`coarse` have Y = b^(γi/2) ≥ 2^50.
- **H = ⌊Y/4⌋** (M4): Bδ ≤ 1/(2H) fails at the width 4/Y for every integer Y in [16, 2000); on the lattice q = H at
  η = 1/H the Fejér bound π²#s/(4H) is beaten by 3#s/H: the step fails. **H = ⌊Y/16⌋**: Y ≤ 16H fails for 1860 of
  1984 integer Y (all non-multiples of 16); the argument then gives 17π², not 9π².
- **The constant 9π² lowered** (M5): the same argument (H = ⌊Y/8⌋, ε = 1/Y) gives sup_Y (π²/2)(Y/H + 2(H−1)/H) =
  6.5π² (approached as Y → 24 from below; 5π² for large Y; with ε = 0: 6π², tending to 4π²). Largest ratio
  count·Y/(π²·#s) seen: 1.753 on vanishing-mode product lattices (T3), 1.419 on rank-one lattices (T4), 1.380
  on curve samples (T2). So the proof allows 6.5π², and nothing I computed comes above 1.76π² (two coordinates of a
  lattice of spacing about 1/(BY) give about 2·9/Y): room, not an error.
- **Open strips** (D): the open variant loses the five probes at distance exactly δ (|z − a/B| = δ, including
  z = 1 − δ through a = B and a point at distance δ in both coordinates): the record includes them; Lean is closed.
- **One coordinate only** (D): probe 4 (hit only in the second coordinate) is lost; the union is the record's event.
- **B > b^m in `by_scale`** (M8, exact integers at b = 500010, γi = 100, m = 10000): B·b^y ≤ 2D holds for B up to
  2b^m at y = γi and up to 2b^(m+50) at y = 50: room factor 2 at least, cannot fail at B = b^m + 1.
- **y > γi** (M9): with B = b^m the box condition holds up to y = γi + log_b 2 = 100.053; with B = 1 and the ε side,
  up to 5γi = 500. Room: the coarse sentence could be stated with b^(−y) for any y ≤ min(5γi, m + γi).
- **ε = b^(−γi/4) in `fine`** (M10, i.e. ε ≤ Y^(−1/2) in `strips`): Y = 10⁴, B = 1, L = 10⁴: the 10001² lattice
  plus 1,010,303 points at (0, 0): every nonzero box mode equals 0.01000·#s = Y^(−1/2)·#s, the count is 0.01158·#s
  > 9π²/Y = 0.00888: **fails** (needs Y > (9π²)² ≈ 7890; b^(γi/2) ≥ 2^50 is far above). This refutes the generic
  statement with the weaker ε, not anything about the curve.

## 5. The claim's rules (issue 293), one by one

- Exact exponents −γi/2 and −γi: **met** (`fine`: b^(−(γi/2)); `coarse`: b^(−(γi))).
- A uniform absolute constant: **met** (9π², no dependence on b, c, γ, i, N, ξ).
- Explicit finite conditions met by the paper's parameters: **met** (those of `equation_two`; the record's §1 with
  T = ⌈100/γ⌉).
- Rounded kernel length: **met** (H = ⌊Y/8⌋, `length_bounds`; M3, M4). Positive and highest harmonic after rescaling:
  **met** (h·B, 1 ≤ h ≤ H − 1; (H − 1)B ≤ L; M1). Inclusive frequency cutoff: **met** (`box (L+1)` = |k|∞ ≤ L, the
  same box as C4.81's `box (2D+1)`). Both coordinates and their union: **met** (`both`; D). Arbitrary shifts: **met**
  (any real ξ; T1 with ξ = −4/3, 85/2). Unequal counts: immaterial here (one character on every interval; C4.81
  handles unequal intervals); not tested separately by me.
- Exact hits, equality at boundaries, wraparound, a deliberately invalid degree or width: **met** (D; T1 at
  η = 1/(2H); T3 at Bδ = 4/Y; `coarse` at Bδ = 4/Y exactly; M1, M4, M10).
- Direct counts on small rational grids against the Fejér bounds: **met** (T1, T3, T4).
- Stop or narrow: no required harmonic leaves the box ((H − 1)B < BY/8 ≤ L); no boundary case fails; normalisation
  costs no grid factor (`unnormalize` multiplies by #s exactly, the denominator is the sample count); no stronger
  exponent gap (ε = b^(−5γi) ≤ b^(−y) needs only y ≤ 5γi). **Not triggered.**
- Scope ("not the convolution step, (5) or the full transfer"): the Lean claims none of these. **Met.**

## 6. The contributed controls (`check.py`, read, not run)

Not reproduced number by number; its case counts re-derived by arithmetic: 768 = 48 samples (M ∈ {1, 3, 5} × 4
shifts × 2 R × 2 N) × 16 (B ∈ {1, 3} × 4 Y × 2 widths); 18 = 3 B × 3 Y × 2 widths. Its 256 uneven samples and 535
non-empty unions depend on its own sample choice and are not reproduced (my T1 also has 768 cases: a coincidence,
a different set). What it tests: its 768 shifted cases check C4.74's `count` with the actual moments (not the
hypothesis of `strips`, as the notes say); only its 18 product tests check the final 9π²/Y, with ε = 0. Floats at
tolerance 10⁻⁹ for the sums (mine: 70 digits). Its `distance` uses a ∈ {0, …, B}, correct for fractional parts.
`reproduce.sh` (read): builds the 62 modules with warnings as errors and prints the statements; it offers
`lake exe cache get` under `GET_CACHE` (our compile must not use it). Nothing in either file does more than compute
and compile; nothing addressed to a reader or an agent.

## 7. Differences from the recorded text

- explicit constant: 9π² for O(·) in both sentences; no "b sufficiently large".
- narrower: i ≥ ⌈100/γ⌉ (the record's example T); the tail sentence of the convolution not proved.
- wider: any real shift ξ; any real N meeting the bound.
- error: none.

## 8. What the record may state, and what not

May state (given a clean compile): **the two strip estimates below display (4) of C4.37 §2.4 are in Lean
(`Lumen.Strips.fine`, `coarse`; given C4.81 and through it C4.80 and C4.72 to C4.79): for integers b ≥ 2, reals c,
γ > 0 with 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ ⌊b/10⌋, real N ≥ b^((1−c+6γ)d) and any real shift, with
m = ⌊ci⌋ and R_* = b^(i−m), the share of the samples t of [1/2, 3/4) for which some coordinate of (R_*t², R_*t³) mod 1
lies within b^(−m−γi/2) of b^(−m)ℤ is at most 9π²·b^(−γi/2), and the share for which some coordinate lies within
4b^(−γi) of ℤ is at most 9π²·b^(−γi) (closed strips, the union over the two coordinates, the whole sample as
denominator); generically (`strips`), for any finite sample whose nonzero modes in |k|∞ ≤ L are at most #s·ε,
16 ≤ Y, BY ≤ L, Bδ ≤ 4/Y and 0 ≤ ε ≤ 1/Y, the union of the closed δ-strips around (1/B)ℤ has at most 9π²#s/Y points.**
Must not state: the convolution tail of §2.4 ("moves either coordinate by more than ρ with probability O(1/(Dρ))"),
the smoothing of §3, (5), (1), the stable variant of §1/§4, the identification of the Riemann-sum mean with the
integral, a threshold of (1), content at a reachable size (the range begins at b ≥ 500,010, i ≥ 50,001), anything
on conjecture 4 beyond OPEN. After it, of C4.37 §2.4 the strip sentences are in Lean; the convolution sentence and
§3, (5), (1) and the thresholds are not.

## 9. Anything that should stop the recording

Nothing in the mathematics. The recording waits on the compile (Lean not compiled by me): exit codes, the 16
theorems on the three standard axioms, and the printed statements of `strips`, `by_scale`, `fine`, `coarse` matching
the sources I read. Scan of the four sources for the brief's rule-5 words: no hit.

## Dependence (C4.72 to C4.81)

- C4.81 (`Lumen.PolyTest`): definitions `character`, `poly`, `torus`, `curve`, `observed`, `target`, `Bounded`;
  theorems `equation_four` (in `record_modes`, with the eight hypotheses of `equation_two` exactly as `by_scale` takes
  them and `Bounded (cells) (2·cutoff) (fun _ => spike k)`) and `mean_poly` (unconditional).
- C4.80 (`Lumen.Saving`): `splitIndex`, `level`, `cutoff`, `cells`, `width` (inside `equation_four`), `cutoff_eq`
  (b ≥ 2), `large_G` (b ≥ 2, 4 ≤ γi, used at i = 1, γ = y); `equation_two` only through `equation_four`.
- C4.74 (`Lumen.Fejer`): `Near`, `hits`, `moment`, `count` (0 < H, ρ ≤ 1/(2H)), at H = ⌊Y/8⌋, ρ = Bδ.
- C4.78: `box`, `mem_box`, `height`. C4.76: `window`, `sample`. C4.72: `wave`, `unit_wave`. C4.73, C4.75, C4.77,
  C4.79: only inside the proofs of `equation_four` and `count`.
- Standing without the theorems of C4.80 and C4.81: `modes`, `harmonic_mem`, `moment_le`, `sum_le`, `simplify_bound`,
  `counted`, `rescale`, `both`, `length_bounds`, `strips`, `probability_bound` (they use definitions of C4.81/C4.78
  and `count` of C4.74 only). Needing `equation_four`: `record_modes`, `by_scale`, `fine`, `coarse`.

## Compile report

`contrib-checks/compile-2026-12-31/REPORT.md` existed when my verdicts were written (read after FIRST.md and after
my reading of the sources): four modules and `Check294` exit 0 with warnings as errors, 16 theorems on the three
standard axioms; the printed `modes`, `points`, `closeTo`, `boundary`, `probability`, `record_modes`, `counted`,
`strips`, `by_scale`, `fine`, `coarse` in `logs/Check294.log` are exactly the statements I read in the sources and
used above (hash of BSMode e14a529e… equal to my own). No difference from my reading.

## Slips of my own

- My first foreground run on the M4 stopped on an import error (the script's own folder is not on the path under
  `-I`); the error was read with the home path masked and its file deleted there; fixed by an explicit path line.
- I looked at the folder of the detached run once about a minute after its start, before it was due (its first
  parts had already finished); the one look when due came after that.
- The double-precision search for the largest box mode in T2 is not at 50 digits: it carries a stated rigorous
  error allowance and only its maximising mode is recomputed at 70 digits (agreement asserted).
