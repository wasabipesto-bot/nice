# Pull request 278 (`contrib/lumen/fejer/`, claim 277), referee A

Written 2026-12-30, started 17:51 UTC (`date -u`). Method A: every line of the seven Lean modules read, the notes'
proof followed, every constant re-derived by hand, small exact cases run with my own programs (`A/own_checks.py`,
`A/own_checks2.py`, outputs `A/*.out`; a few seconds on ivory under `nice -n 19`, `timeout 20`; nothing on the M4).
`A/FIRST.md` was written before any contributed proof was read. **Lean not compiled by me.** The compile report
(`compile-2026-12-30c/REPORT.md`) did not exist when these verdicts were written (17:54 UTC), so I could not
compare my reading with the statements as Lean prints them. Every verdict below is conditional on a clean compile.

## Verdict

**PROVED AS STATED** for all five end statements (`weighted`, `count_subset`, `count`, `quadratic_count`,
`vertex_count`), on my reading of the sources, given C4.73 (`Second.second_derivative`) and, through it, C4.72.
I found no error, no gap, no counterexample and no hypothesis that nothing satisfies. The constants are exactly
the ones I derived in `FIRST.md`. In one place there is room: 8 where 16/3 would do.
This is the Fourier step of C4.37 §2.2 for ONE fixed v, and nothing more. The substitution that gives the record's
"≪ K^(2/3) per v" (J = 2K, H = ⌊K^(1/3)/10⌋, the radius) is in the notes only, not in Lean. It is right, and it
also needs two written sentences of §2.2: |v| ≍ K and β ≤ 1. The sum over v, the regime β ≤ K^(−1/3) and
bounded K are not part of this pull request.

## The statements as I read them (namespace `Lumen.Fejer`; e = `KL.wave`, e(x) = exp(2πix))

- `block H x` = Σ_{a<H} e(ax); `kernel H x` = ‖block‖²/H, which is F_H in the record's normalisation (division by
  H only, where H = 0 is harmless); `Near ρ x` holds when some integer z has |x − z| ≤ ρ (closed).
  `moment s f h` = A_h = Σ_{i∈s} e(h·f_i); `hits s f ρ` = the i ∈ s with `Near ρ (f i)`.
- `kernel_lower`: if 0 < H and `Near (1/(2H)) x`, then (4/π²)H ≤ F_H(x). The `kernel_int` lemma gives F_H(z) = H.
- `weighted`: if 0 < H, t ⊆ s and every i ∈ t is `Near (1/(2H))`, then
  |t|·(4/π²)·H·H ≤ |s|·H + 2Σ_{h∈[1,H)}(H − h)·Re A_h.
- `count_subset` has the same hypotheses: |t| ≤ π²/(4H)·(|s| + 2Σ_{h∈[1,H)}|A_h|).
  `count`: for 0 < H and ρ ≤ 1/(2H), the same bound holds for |hits s f ρ|.
- `quadratic_count`: a ≠ 0, 0 < H, ρ ≤ 1/(2H), 1 ≤ M, (n −ℕ 1) ≤ M, r real. Then the j < n with
  `Near ρ (a(r+j)²)` number at most `cost n H M (2|a|)`. Here cost(n,H,M,L) = (π²/4)(n/H + 8M√(HL) + 36/√(HL)).
- `vertex_count`: 0 < J, 0 < β, v ∈ ℤ∖{0}, 0 < H, ρ ≤ 1/(2H), and s a Finset of integers with |u| ≤ J and
  `Near ρ (βu²/(3v))` for each u ∈ s. Then |s| ≤ cost(2J+1, H, 2J, 2β/(3|v|)).

## 1. Proved as stated? (point by point)

**(a) The kernel.** I derived it myself. Multiplying the geometric sum by e(x) − 1 gives `chord_block`,
‖D_H(x)‖·|sin πx| = |sin πHx|, with no division anywhere, so integers are allowed. `chord_norm` gives
|e(x) − 1| = 2|sin πx|.
Proof of `block_lower`: if x is an integer, D_H = H ≥ (2/π)H. Otherwise translate by the witness z
(`block_shift`, any integer z, so negative translates are included); y = πH(x − z) has |y| ≤ π/2 since
|x − z| ≤ 1/(2H), closed; Jordan, (2/π)|y| ≤ |sin y|, with |sin π(x−z)| ≤ π|x − z|, gives
(2/π)H·π|x−z| ≤ ‖D_H‖·π|x−z|; cancel the positive π|x−z|.
Squaring and dividing by H gives F_H ≥ 4H/π². Both closed endpoints ±1/(2H) are included. H = 1 is included:
there F_1 ≡ 1 ≥ 4/π², and every real is `Near (1/2)`. The normalisation H^(−1)|Σ|² is the record's.
Checks (floats, error < 10^(−12)): the ratio F_H(1/(2H))/(4H/π²) is > 1 for every H I tried; at H = 10^5 it is 1 + 8.2·10^(−11).
So 4/π² cannot be raised uniformly in H. F_H is nonincreasing on [0, 1/(2H)] (H ≤ 40), and F_H = H at integers.
**Sound.**

**(b) The expansion and the count.** `row` gives e(Hx)·conj(D_H) = Σ_{a<H} e((H−a)x) = Σ_{h=1}^{H} e(hx); I
checked this by reflecting the index. `norm_step` is |e(Hx) + D_H|² = 1 + |D_H|² + 2Re(e(Hx)·conj D_H), which is
the `normSq_add` identity. `weight_step` is Σ_{h=1}^{H}(H+1−h)b_h = Σ_{h=1}^{H−1}(H−h)b_h + Σ_{h=1}^{H}b_h; I
checked it at h < H and at h = H. The induction on H from 1 gives
|D_H|² = H + 2Σ_{1≤h<H}(H − h)·Re e(hx). In this formula:
- the diagonal is H;
- each frequency h has multiplicity H − h in each of its two orientations, and the conjugate orientation gives
  the factor 2Re.

My own count of ordered pairs (a, a′) with a − a′ = ±h (H ≤ 80) gives H on the diagonal and H − h for each
orientation.

`total` sums the identity over s, swapping the two finite sums. `weighted` puts the kernel lower bound on t and
then uses t ⊆ s with nonnegative terms. `count_subset` uses Re A_h ≤ |A_h|, 0 ≤ H − h ≤ H and division by
(4/π²)H² > 0. The arithmetic: π²/(4H)·(|s| + 2Σ)·(4/π²)H² = H|s| + 2HΣ. I checked it.
Repeated phases at distinct indices count separately (s is a Finset of indices); an index with two nearest
integers counts once (`Near` is existential); the empty family gives 0 ≤ 0; T is any subset of the hits; at H = 1
the h-sum is empty and the bound is π²|s|/4.

Own runs: 288 families with both endpoints, points just inside and just outside, repeats, negatives, the empty
family and H = 1, 2, 3, 4, 5, 8, 13, 32. The summed expansion agrees with Σ|D_H|² to within 10^(−7) relative
(float error at most 10^(−12)). All bounds hold; the largest hits/bound is 0.44. On complete progressions
A_h = 0 for 1 ≤ h < H, and the bound π²|S|/(4H) holds. **Sound.**

**(c) `quadratic_count`.** `quadratic_moment` applies C4.73 `second_derivative` with:
- F(x) = h·a·x², g = F′ = 2ha·x and constant F″ = 2ha;
- μ = h·(2|a|) > 0 (h ≥ 1 and a ≠ 0), C = 1 (`le_rfl`), M and r as given;
- continuity from differentiability everywhere, and μ ≤ |F″| ≤ 1·μ with equality.

The samples are F(point r 1 j) = F(r + j) = h·a(r+j)², which is h·x_j. This is exactly the statement
printed in `compile-2026-12-30b/REPORT.md` §276, hypothesis by hypothesis. It gives
|A_h| ≤ 4M√(hL) + 9/√(hL), with L = 2|a|.

`sum_bound` (FJSums), over h ∈ [1, H):
- Σ 4M√(hL) ≤ (H − 1)·4M√(HL) ≤ H·4M√(HL); this needs M ≥ 0, which follows from M ≥ 1.
- Σ 9/√(hL) = (9/√L)·Σ h^(−1/2). By the telescoping step 1/√(i+1) ≤ 2√(i+1) − 2√i, which is equivalent to
  2√(i(i+1)) ≤ 2i + 1 (AM–GM, checked), this is ≤ (9/√L)·2√(H−1) ≤ 18√H/√L = H·18/√(HL).

Then π²/(4H)·(n + 2H(4M√(HL) + 18/√(HL))) = (π²/4)(n/H + 8M√(HL) + 36/√(HL)), which is `cost`. I checked this
identity by hand. Every step is an inequality between explicit quantities, so the bound holds however small or
large √(HL) is: √(HL) > 0 always, because H ≥ 1 and a ≠ 0. There is room: Σ√h ≤ (2/3)H^(3/2) gives 16/3 in place
of 8.
n = 0: no hits, positive bound; n = 1, 2: M ≥ 1 suffices; a < 0 enters only through |a|; the mutant M = n − 2
is excluded by `hn` for n ≥ 3.

Own runs: 1,080 cases with a ∈ {1/1000, −3/7, 5/2, −1/65536, 7, 1/3}, three shifts, n ∈ {0,1,2,3,10,57},
H ∈ {1,2,3,5,16}, M = max(1,n−1) and that value + 2, and ρ ∈ {1/(2H), 1/(4H)}. Hits are exact. The largest
|A_h|/(4M√(hL) + 9/√(hL)) is 0.176 and the largest hits/cost is 0.050. Fully resonant samples (β = 15, v = ±5,
so x_u = ±u²) hit at every u: for J = 21, 43 hits against costs 1341 to 4712. **Sound.**

**(d) `vertex_count`.** The set s embeds in the hits of Icc(−J, J). `interval_hits` is a bijection u ↦ u + J
(through `toNat`, inverse j ↦ j − J), and quadratic(β/(3v), −J, j) = β(j − J)²/(3v) = vertex β v u. So
a = β/(3v) ≠ 0 (β > 0, v ≠ 0), r = −J, n = 2J + 1, and M = 2J ≥ 1 with ↑(2J+1−1) = 2J ≤ M. Also
L = 2|a| = 2β/(3|v|), which holds for either sign of v (`abs_div`, `abs_of_pos hb`). The set s is arbitrary.
**Sound.**

## 2. Is the object the record's object?

- Phase: the 2π convention is the same (C4.72's `wave`).
- The quantity in (3) is βu²/(3v). The record writes the derivative as −βu²/(3v); the distance to ℤ is
  symmetric, so the set (3) is the same.
- (3) has ≤ (`Near` is closed). The radius is any ρ ≤ 1/(2H), and the record's 2δ fits only through the
  written substitution (§(e)).
- Frequencies: Lean counts any set of integers u with |u| ≤ J for one integer v ≠ 0. It imposes neither the shell
  nor the vertex condition −u/(3v) ∈ [1/4, 1], so it is a majorant of the record's set at that v, and the notes say
  so. The record's own instruction is "sum over the full interval |u| ≤ 2K" (§2.2).
- Normalisation: these are plain counts, with no average. F_H = H^(−1)|D_H|², as in the record.
- The grid and the shift t = (j + ξ)/N do not enter. The identity "the index derivative at the inflection is
  −βu²/(3v)" is NOT proved here; it belongs to the near-vertex step.

## 3. Hypotheses (as read; the Lean printout was not yet available)

- `count`: 0 < H; ρ ≤ 1/(2H).
- `count_subset` and `weighted`: 0 < H; t ⊆ s; every i ∈ t is `Near (1/(2H)) (f i)`.
- `quadratic_count`: a ≠ 0; 0 < H; ρ ≤ 1/(2H); 1 ≤ M; ↑(n−1) ≤ M.
- `vertex_count`: 0 < J; 0 < β; v ≠ 0; 0 < H; ρ ≤ 1/(2H); every u ∈ s has |u| ≤ J and `Near ρ (vertex β v u)`.

They can hold together (the notes' example below). The record's choices: β > 0 from §1 (β = R_*/N); v ≠ 0 from
§2.2; J = 2K from §2.2 ("full interval |u| ≤ 2K"; the shell gives |u| ≤ 2K − 1); H = ⌊K^(1/3)/10⌋ ≥ 1 from §2.2
(needs K ≥ 1000); ρ = 2δ = 2K^(−1/3) (regime β > K^(−1/3)) ≤ 1/(2H) iff 64H³ ≤ K, true as 1000H³ ≤ K. In writing
only (§(e)), not in Lean.

## 4. Constants re-derived (by hand, in exact arithmetic where possible)

- 4/π²: Jordan's inequality plus sin y ≤ y. It is asymptotically sharp at the endpoint (above).
- Diagonal H, multiplicities H − h, factor 2: by the induction above and by my own exact pair count.
- π²/(4H): 1/((4/π²)H²) times H.
- 8 = 2·4: the first sum is bounded by H·max. 16/3 would suffice: room.
- 36 = 2·9·2: the reciprocal sum is bounded by 2√H. This bound is tight up to lower order, so there is no room.
- The notes' example (β = 3/32, v = 4096, |u| ≤ 8192, H = 16, ρ = 1/32): L = 1/65536, HL = 1/4096, so
  cost = (π²/4)(16385/16 + 8·16384/64 + 36·64) = (π²/4)·5376.0625 = 13,264.903. Recomputed, and 1,147 exact hits
  are reproduced.

## 5. Rules of claim 277, one by one

All **met**: the 2π convention; the normalisation at integers (F_H = H); both closed endpoints ±1/(2H); H = 1;
negative translates (any integer z); repeated samples (indices, not values); the empty family; the diagonal
H·|S| separately; both off-diagonal orientations (2Re); multiplicities H − h; the 1/H scale after normalisation;
direct complex sums, which I tested, with cancellation on complete progressions and fully resonant quadratic
samples (`A/own_checks*.out`). No stop condition applies: the endpoint constant holds; no zero denominator is
used at an integer (`chord_block` is multiplicative, the kernel divides only by H > 0); no factor growing with H is
lost (weights (H − h)/H ≤ 1; the h-sum loses only 8 against 16/3). No claim of the shell estimate, transfer or a
conjecture result (the notes' "Limits"): met.

## 6. The contributed controls (`check.py`, read, not run)

Reproduced with my own code:
- the example's 1,147 hits and 13,264.903;
- 43 hits for β = 15, v = ±5, J = 21;
- vanishing moments on a complete progression;
- the H = 1 wraparound. With its list z ± {0, r − ε, r, r + ε} plus z + r twice, I derived by hand 8 hits
  (10 at H = 1) at ρ = r and 4 (6 at H = 1) at ρ = r − ε, as it asserts.

Not reproduced number by number: its totals of 121 families, 20,702 samples, 1,043 integers and 272 endpoint
hits. It uses floats with tolerance 2·10^(−9) (and 10^(−7) on bounds), and none of it enters a proof.
`reproduce.sh` writes into a temporary directory under the system temp folder and offers `lake exe cache get`
under `GET_CACHE`. It was not run. Nothing in either script does more than compile and compute.

## 7. Differences from the recorded text (§2.2)

- "F_H(x) ≫ H for ‖x‖ ≤ 1/(2H)" becomes F_H ≥ (4/π²)H, closed: **explicit constant**.
- "majorant coefficients O(1/H₀)" becomes (H − h)/H² ≤ 1/H, giving π²/(4H)·(|S| + 2Σ|A_h|): **explicit constant**.
- "second derivative ≍ hβ/K" becomes exactly 2hβ/(3|v|), with no use of |v| ≍ K: **explicit constant** (and
  wider: any v ≠ 0, β > 0).
- "Σ_{h≤H₀} h^(−1/2) ≪ √H₀" becomes 2√H: **explicit constant**.
- Per-v count K/H₀ + √(KH₀β) + √(K/(H₀β)) becomes the three terms of `cost` with J, H, ρ as inputs: **explicit
  constant**. The deduction of ≪ K^(2/3) is **narrower** (written, not Lean).
- Any set of u with |u| ≤ J, any integer J ≥ 1, any real β > 0 and any v ≠ 0: **wider**.
- The sum over v, the regime β ≤ K^(−1/3), bounded K, and |v| ≍ |u| ≍ K: not here, so **narrower**.
- No **error**.

## (e) The intended use (notes, last paragraph of "End statements": written only, not Lean)

- For integer K ≥ 8000 we have K^(1/3) ≥ 20, so H = ⌊K^(1/3)/10⌋ ≥ 2. Exactly: 1000H³ ≤ K. K = 7999 gives
  H = 1 and K = 8000, 8001 give H = 2.
- 4H ≤ K^(1/3), i.e. 64H³ ≤ K, gives 2δ = 2K^(−1/3) ≤ 1/(2H). The radius condition is right.
- J = 2K majorises the shell's |u| < 2K.

All three substitutions are right.
Per v, under §2.2's written facts K/3 ≤ |v| < 2K (from the vertex condition: |u| = 3|v||t₀| ≤ 3|v|, so K ≤ |v|
or K ≤ |u| ≤ 3|v|), β ∈ (K^(−1/3), 1] (β ≤ b^(−5γi) < 1, from §1), and L = 2β/(3|v|) ∈ (β/(3K), 2β/K]:
- n/H ≤ (4K + 1)/H, about 40–51·K^(2/3);
- 8M√(HL) ≤ 16√(2HβK) ≤ 7.2√β·K^(2/3);
- 36/√(HL) ≤ 36√(3|v|/(2Hβ)) ≤ 36√(60)·K^(1/3)/√β < 279·K^(1/2).

Over dyadic K = 2^l, 13 ≤ l ≤ 60, with H computed in exact integers, the worst case of each term gives a total of at
most **250·K^(2/3) per v** (π²/4 included; the largest is 249.8 at K = 2^14). The limit is about 117·K^(2/3).
Over the fewer than 4K values of v this is O(K^(5/3)), which is what §2.2 needs from the Fourier regime. The
middle term grows like √β, so the per-v K^(2/3) needs β bounded. The record has β < 1 (§1), so this is met.

## Which statements of C4.72 and C4.73 are used

- **C4.73**: `Lumen.Second.second_derivative` only, once, in `quadratic_moment`, with F = h·a·x², μ = 2h|a|, C = 1,
  the caller's M (1 ≤ M, ↑(n−1) ≤ M) and r. Its other statements are not used.
- **C4.72**: no theorem of C4.72 is applied directly. The modules use its definitions `wave` (KLCoefficient),
  `point` and `between` (KLMean, through the statement of `second_derivative`), and its lemmas `wave_int`,
  `wave_add` and `unit_wave`. Through C4.73, `first_difference` is used transitively (C4.73's `middle`).
- **If C4.73 were withdrawn**: FJWave, FJLower, FJExpansion, FJCount and FJSums stand (`weighted`,
  `count_subset`, `count`, `kernel_lower`, `sum_bound` and `reciprocal_sum` need only KLCoefficient), while
  `quadratic_moment`, `quadratic_count` and `vertex_count` fall. `interval_hits` falls only as a module, because
  its file imports FJQuadratic; mathematically it needs only the definition `quadratic`.

## The Lean files

There are seven modules, 403 lines, read in full. The scan of brief rule 5 (`#eval`, `run_cmd`, IO, `unsafe`,
`initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`,
`opaque`) found **no hit**.

Imports: FJWave imports KLCoefficient, and FJQuadratic imports SDTest; this agrees with the assignment.

Lean not compiled by me. The tactic steps I could not judge by reading alone are left to the compile, which
decides them: `positivity` for μ = h(2|a|) > 0 from `hh`/`ha`, the `linarith only` with squared square roots
in `reciprocal_sum`, the `field_simp; ring` closures, and the `let`-bound F under `rw`. Mathematically each of
these is correct (re-derived above).

## 8. What the record may state

> In Lean (pull request 278, given C4.73 and through it C4.72): for H ≥ 1 and ρ ≤ 1/(2H), at most
> (π²/(4H))(|S| + 2Σ_{1≤h<H}|A_h|) members of a finite family of real phases lie within ρ of an integer; for
> samples a(r+j)², 0 ≤ j < n, a ≠ 0, M ≥ max(1, n−1), at most (π²/4)(n/H + 8M√(2H|a|) + 36/√(2H|a|)). Hence,
> for one integer v ≠ 0, integers J ≥ 1 and real β > 0, the integers u with |u| ≤ J and ‖βu²/(3v)‖ ≤ ρ number at
> most (π²/4)((2J+1)/H + 16J√(2Hβ/(3|v|)) + 36/√(2Hβ/(3|v|))): the Fourier step of C4.37 §2.2 for one fixed v.

The substitution J = 2K, H = ⌊K^(1/3)/10⌋ with 2δ ≤ 1/(2H) is right and gives ≤ 250K^(2/3) per v for K ≥ 8192
dyadic, K/3 ≤ |v| < 2K and K^(−1/3) < β ≤ 1. This is written only.

**It must not state:** the per-v K^(2/3) bound or the K^(5/3) count of §2.2 as Lean; the regime β ≤ K^(−1/3) or
the bounded shells; the vertex identity for the derivative; §2.3, (1), (2), (5) or the transfer estimate; anything
on conjecture 4 beyond "open".

## 9. Anything that should stop the recording

Nothing mathematical. The only outstanding item is procedural: a clean compile, which was not available to me.
If the compile prints a statement that differs from my reading in §1 (in particular the closed `Near`, ↑(n−1) ≤ M
with natural subtraction, or `cost`), this report must be re-read against it.

## Rule breaches of my own

None that I know of. Nothing was run on the M4. Two short Python runs on ivory (`nice -n 19`, `ionice -c3`,
`timeout 20`, load 0.13 and 0.08 before them) wrote only into `A/`. No contributed script was run.
