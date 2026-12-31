# PR 298 (`finite-smoothing`, claim 297): referee A

Method A: notes and all seven Lean modules (383 lines) read line by line, every step re-derived by hand; own
program `A/a298.py` (output `A/a298.out`) on the M4, exact Fractions for nodes, offsets and distances, Decimal at
60 digits for the trigonometric values (error of every evaluated sum below 1e-40). `A/FIRST.md` was written before
the proofs were read. Lean not compiled by me. Compile report `compile-2026-12-31/REPORT.md` not present when my verdicts were written; its logs were (§10).

## Verdict

**PROVED AS STATED (on reading), for all eight end statements named in the hand-back and the lemmas behind them.**
No error, no gap, no hypothesis that the record's parameters fail. The statements are discrete counterparts of the
kernel facts of C4.37 §2.4 and §3 for a DIFFERENT object (a finite weighted sum over q fixed nodes), not those
facts about the record's convolution; whether §3 can be carried out with this object is not decided here.

| Statement | Verdict | Stands beside (C4.37) |
|---|---|---|
| `nonnegative` | proved, no hypothesis | F_D ≥ 0 behind "‖F‖∞ ≤ 2" (§3) |
| `mass_one` | proved, 0 < D ≤ q; sharp (fails at q = D − 1) | ∫F_D = 1 behind "‖F‖∞ ≤ 2" |
| `translation` | proved, constant 4π, 0 < D ≤ q, all real x, y | "‖∇F‖∞ ≪ D", ∫\|F_D′\| = O(D) (§3) |
| `tail_one` | proved (from `mass_one`) | trivial bound |
| `tail` | proved, constant 8, 0 < D ≤ q, ρ > 0, any real x | §2.4 "moves … by more than ρ with probability O(1/(Dρ))", ONE coordinate |
| `compatible` | proved, b ≥ 2 | none (choice of q) |
| `cutoff_width` | proved, b ≥ 2, any i, c, γ | Dρ ≥ b^(γi/2) behind "O(1/(Dρ)) = O(b^(−γi/2))" |
| `record_kernel` | proved, b ≥ 2, any i, c, γ, q ≥ D | the four at D = ⌈b^(m+γi)⌉, ρ = b^(−m−γi/2) |

## 1. The objects as written in the sources (`SMGrid` to `SMScale`, imports)

- `wave x` = exp(2πix) (C4.72); `block H x` = Σ_{a<H} e(ax); `kernel H x` = ‖block H x‖²/H (C4.74, `FJWave`):
  the record's F_H(x) = H^(−1)|Σ_{0≤a<H} e(ax)|² of §2.2 exactly (and `kernel 0` = 0 by Lean's division).
- `weight q D x j` = kernel D (x − j/q)/q = |B_D(x − j/q)|²/(Dq), j < q, x real: as the notes say.
- `Far ρ x`: ∀ z ∈ ℤ, ρ ≤ |x − z|, i.e. circle distance ≥ ρ, ties included (wider than the record's "more than ρ":
  the bound is on a larger set, so stronger). `outside q x ρ` = {j < q : Far ρ (x − j/q)}.
- `meshSize b m D` = (2D + 1)b^m. `Saving.splitIndex c i` = ⌊ci⌋₊ (natural floor: 0 when ci < 0, = ⌊ci⌋ for the
  record's c > 0); `Saving.cutoff b i c γ` = ⌈b^(m+γi)⌉₊ (real power, natural ceiling) (C4.80, `FSBase`).
- No sample grid, no phase, no frequency set occurs in 298: the common questions on the record's grid, phase and
  frequencies have no object here. The q nodes j/q are on the circle, unrelated to the sample t = (j + ξ)/N.

## 2. Finite Parseval (point b): `basis`, `values`, `orthogonal`, `coefficient`, `squares`, `block_values`, `block_sum`

`orthogonal`: Σ_{j<q} e(−aj/q)·conj e(−a′j/q) = Σ_j e(j(a′ − a)/q) (`cross`) = `block q ((a′−a)/q)`; for a ≠ a′,
a, a′ < D ≤ q gives 0 < |a′ − a| ≤ D − 1 < q, so `block_zero` (C4.81: B_q(a/q) = 0 for 0 < |a| < q; its proof uses
only `chord_block` and sin(πa/q) ≠ 0, re-derived) applies; for a = a′ the sum is q. `coefficient` and `squares`:
Σ_j |Σ_{a<D} c_a e(−aj/q)|² = q Σ_a |c_a|² for any complex c (expand, swap, orthogonality). `block_values`:
B_D(x − j/q) = Σ_a e(ax)e(−aj/q), i.e. c_a = e(ax), |c_a| = 1, so `block_sum`: Σ_j |B_D(x − j/q)|² = Dq for every
real x. `mass_one`: divide by Dq (D > 0, q ≥ D > 0). Re-derived; sound.

Own exact form: |B_D(t)|² = Σ_{|k|<D}(D − |k|)e(kt), and Σ_{j<q} e(−kj/q) = q·[q | k], so
Σ_j w_j(x) = Σ_{|k|<D, q|k} (1 − |k|/D)e(kx). For q ≥ D only k = 0 survives (mass one). **Sharpness at q = D − 1
(D ≥ 2): k ∈ {0, ±q}, mass = 1 + 2cos(2π(D − 1)x)/D; at x = 0 it is 1 + 2/D**, confirming the notes (whose
argument "the two endpoint columns coincide": B_D(−j/q) = q[j = 0] + 1, Σ = D² + D − 2 = (D + 2)(D − 1), mass
(D + 2)/D, re-derived). So D ≤ q is necessary for `mass_one` at x = 0, not just convenient. Numerically: P3.

## 3. Translation (point c): `diff_wave`, `difference`, `cs`, `norm_comparison`, `movement`, `translation`

- `diff_wave`: e(ax) − e(ay) = (e(a(x − y)) − 1)e(ay); |e(θ) − 1| = 2|sin πθ| ≤ 2π|θ|: ≤ 2πa|x − y|. Sound.
- `difference`: B_D(x − j/q) − B_D(y − j/q) = Σ_a (e(ax) − e(ay))e(−aj/q), Parseval: = q Σ_{a<D} |e(ax) − e(ay)|²
  ≤ q·D·(2πD|x − y|)² (each a < D bounded by D). Sound.
- `cs`: Σ_j |B_D(u − j/q)|·|ΔB_j| ≤ (Dq)^(1/2)·(qD(2πD|x − y|)²)^(1/2) = Dq·2πD|x − y|, for u = x and u = y.
- `norm_comparison`: ||u|² − |v|²| = (|u| + |v|)·||u| − |v|| ≤ (|u| + |v|)|u − v|. `movement`: the sum of the two
  `cs` bounds: 4πD|x − y|·Dq. `translation`: divide by Dq: **Σ_j |w_j(x) − w_j(y)| ≤ 4πD|x − y|.**
- Constant: 4π = 2 (two Cauchy–Schwarz terms) × 2π (`diff_wave`). Re-derived. Room: keeping Σ_{a<D} a² =
  (D − 1)D(2D − 1)/6 instead of D³ gives 4πD|x − y|·((D − 1)(2D − 1)/(6D²))^(1/2) < (4π/√3)D|x − y|, the
  continuous constant of FIRST.md; measured ratios are far lower still (P2, P4).
- All real x, y, on the line; the weights are 1-periodic in x, so for x − y ∈ ℤ the left side is 0. The bound is
  trivial once 4πD|x − y| ≥ 2 (left side ≤ 2 by `mass_one`).

## 4. Tail (point d): `interior`, `sine`, `short_block`, `chord`, `chord_sq`, `chord_sum`, `swap_bound`, `dominate`, `raw_tail`, `tail_units`, `tail`

- `interior`: `Far ρ x` at z = ⌊x⌋ and ⌊x⌋ + 1 gives ρ ≤ {x} ≤ 1 − ρ (C4.72's `Inside`), hence ρ ≤ 1/2.
- `sine`: Jordan (Mathlib `mul_abs_le_abs_sin`, |θ| ≤ π/2 ⇒ (2/π)|θ| ≤ |sin θ|) at θ = πρ: 2ρ ≤ sin πρ; C4.72's
  `sine_floor` (sin πδ ≤ sin πx on `Inside δ x`): ≤ |sin π{x}|. Sound.
- `short_block`: B_H(x) = B_H({x}) (`block_shift`); |B_H|·|sin π{x}| = |sin πH{x}| ≤ 1 (`chord_block`), so
  |B_H|·2ρ ≤ 1 ≤ Hρ: **|B_H(x)| ≤ H/2 when dist(x, ℤ) ≥ ρ and Hρ ≥ 1.** (`hr` is implied by `hh`: redundant.)
- `chord_sq`: |e(θ) − 1|² = 2 − 2Re e(θ). `chord_sum`: Σ_{a<H}|e(ax) − 1|² = 2H − 2Re B_H(x) ≥ 2H − H = H.
- `chord`/`swap_bound`: |B_D||e(ax) − 1| = |B_D||B_a||e(x) − 1| = |B_a||e(Dx) − 1| ≤ 2|B_a| (both from
  |e(nθ) − 1| = |B_n(θ)||e(θ) − 1|); squared: ≤ 4|B_a|². No hypothesis; holds for a = 0 (both sides 0).
- `dominate`: **H|B_D(x)|² ≤ 4Σ_{a<H}|B_a(x)|²** under `Far ρ x`, Hρ ≥ 1, any D. Re-derived; tested (P2).
- `raw_tail`: sum over `outside`, extend to all j < q (nonnegative terms), swap, Σ_j |B_a(x − j/q)|² = aq by
  `block_sum` for a ≤ q (needs H ≤ q; a < H), aq ≤ Hq: (Σ_outside |B_D|²)·H ≤ 4H²q. `tail_units`: divide by DqH:
  tail ≤ 4H/D (D ≤ q is used only for q > 0 here; H ≤ q is the real condition).
- `tail`, three cases: (i) Dρ ≥ 1, ρ ≤ 1: H = ⌈1/ρ⌉, H ≤ D (since 1/ρ ≤ D), so H ≤ q; Hρ ≥ 1; Hρ < 1 + ρ ≤ 2, so
  4H/D ≤ 8/(Dρ). (ii) ρ > 1: `outside` empty (`interior` forces ρ ≤ 1/2). (iii) Dρ < 1: tail ≤ 1 (`tail_one`)
  < 8/(Dρ). **Constant 8 = 4 (`swap_bound`) × 2 (Hρ < 1 + ρ ≤ 2).** Re-derived. Room: case (ii) holds for
  ρ > 1/2, so (i) may assume ρ ≤ 1/2 and Hρ < 3/2: the same proof gives 6/(Dρ); asymptotically 4(1 + ρ)/(Dρ).
  The continuous tail is ≤ 1/(2Dρ) (F_D(s) ≤ 1/(4Ds²)); measured discrete ratios: P2, P4.
- Ties at distance exactly ρ are in `outside` (≥): the statement bounds the larger set. Exact node hits (x − j/q ∈ ℤ)
  are never far for ρ > 0. D = 1: weights 1/q, tail ≤ 1 and ≤ 8/ρ, both true.

## 5. Record scale (point e): `compatible`, `cutoff_width`, `record_kernel`

- `cutoff_width`: D = ⌈b^(m+γi)⌉₊ ≥ b^(m+γi), ρ = b^(−m−γi/2) > 0, b^(m+γi)·b^(−m−γi/2) = b^(γi/2) (`rpow_add`,
  b > 0). Holds for every real c, γ and natural i. D ≥ 1 always (ceiling of a positive real), so `hd` in
  `record_kernel` is sound; for ci < 0 `splitIndex` is 0 (not ⌊ci⌋ < 0): outside the record's c > 0, harmless.
- `record_kernel`: the four statements at D = cutoff, q ≥ D, ρ = b^(−m−γi/2); tail ≤ 8/(Dρ) ≤ 8b^(−γi/2). Sound.
- `compatible`: b^m | (2D + 1)b^m and 2D < (2D + 1)b^m (b ≥ 2 used for b^m ≥ 1). With q = meshSize, q > 2D ≥ D,
  so q meets `record_kernel` (not stated as one theorem; one line). For the record's later use the nodes j/q then
  refine the b^(−m) cells exactly (each cell holds 2D + 1 nodes).
- **Size.** Unlike `equation_two`/`equation_four` (range from b ≥ 500,010, i ≥ 50,001), `record_kernel` carries NO
  hypothesis of the record's range: it holds for all b ≥ 2, all i, c, γ. Its tail bound is below 1 iff
  b^(γi/2) > 8; in the record's range γi ≥ 100 gives ≤ 8·2^(−50). It has content at reachable sizes (e.g. b = 10,
  i = 20, c = 1/5, γ = 3/10: m = 4, D = 10^10, Dρ = 10^3, tail ≤ 0.008, with q ≥ 10^10 nodes), but those
  parameters are not in the record's range; at the record's parameters the same limit as C4.80/C4.81 holds for
  everything downstream that also needs (2) or (4).

## 6. Point (a): what it is and what it is not

- `tail` stands beside §2.4: "Convolution with F_D ⊗ F_D moves either coordinate by more than ρ with probability
  O(1/(Dρ)) = O(b^(−γi/2)), by integrating F_D(x) ≪ 1/(D‖x‖²)". 298 gives ONE coordinate, a finite sum of
  weights over far NODES at an arbitrary point x, constant 8, ties included. The union over two coordinates
  (16/(Dρ)) and the product weights are not in 298 (offered in 300). It is not "integrating F_D" and not the
  convolution's tail measure; the route (`dominate`) avoids F_D ≪ 1/(D‖x‖²) altogether.
- `mass_one` (+ `nonnegative`) stands beside the facts F_D ≥ 0, ∫F_D = 1 behind "‖F‖∞ ≤ 2" (§3): for
  F(x) = Σ_j w_j(x)f(j/q), |F| ≤ sup|f|. Exact (no quadrature): the identity is finite Parseval on q ≥ D nodes.
- `translation` stands beside §3: "‖∇F‖∞ ≪ D … the derivative of F_D has integral of its absolute value O(D)".
  298 gives an ℓ¹ Lipschitz bound of the weight vector in the evaluation point, not a derivative bound; it yields
  |F(x) − F(y)| ≤ 4πD·sup|f|·|x − y|, which is the form §3 uses (freezing t, the Taylor error).
- NOT in 298: the convolution f * (F_D ⊗ F_D) (a different function: the node sum samples f at j/q); the
  two-dimensional product; that the smoothed function is a trigonometric polynomial of coordinate degree < D
  (true for the node sum, since each F_D(x − j/q) is one, but not stated); its coefficients (they are
  F̂_D(k) × the q-point discrete coefficients of the samples of f, aliased, NOT f̂(k): the record's "smoothing does
  not increase any coefficient" and the bound |f̂(k)| ≪ |k|b^(1−m) would have to be re-proved for these);
  Σ|F̂|² ≤ 4; the change in the expectation; §2.4's smoothed strip indicator ("majorizes half the indicator",
  integral O(b^m ρ)) and its use of (4). **Whether the rest of §3 can be carried out with this object is NOT
  decided here.** The notes say the same ("It establishes the one-dimensional weights only").

## 7. Point (f): dependence

Used, by name: C4.72 (`first-derivative`): `wave`, `unit_wave`, `wave_add`, `wave_int`, `Inside`, `sine_pos`,
`strip_self`, `sine_floor` (all hypotheses met: δ = ρ > 0, ρ ≤ 1/2 from `interior`). C4.74 (`fejer`): `block`,
`kernel`, `block_shift`, `chord_norm`, `chord_block` (`FJWave`), `cross` (`FJExpansion`); no hypotheses.
C4.81: `PolyTest.block_zero` (0 ≠ a, |a| < q; met by 0 < |a′ − a| < D ≤ q). C4.80: the DEFINITIONS `splitIndex`,
`cutoff` only. Nothing of C4.73, C4.75 to C4.79 is used, and neither `equation_two` nor `equation_four` (nor any
theorem of C4.80). `block_zero`'s proof uses `chord_block` and Mathlib only. **Every statement of 298 would stand,
mathematically, if `equation_two` and `equation_four` were withdrawn**; only the build depends on them, because
`SMGrid` imports `PTOrtho`, which imports `FSRecord` (the whole chain C4.72 to C4.80 must compile).

## 8. The nine common questions

1. Proved as stated: all 28 theorems (count: 5 + 4 + 4 + 5 + 4 + 3 + 3; 6 definitions) followed line by line;
   no error, gap or counterexample. Scan of rule 5 over the seven files: no hit. Lean not compiled by me.
2. Object: no grid, phase or frequency set of the record occurs (one line, §1). The kernel is the record's F_H
   with its normalisation; `Far` is circle distance with ≥.
3. Hypotheses: `nonnegative` none; `mass_one`, `translation`, `tail_one` 0 < D, D ≤ q (`tail_one`: any real ρ);
   `tail` 0 < D, D ≤ q, 0 < ρ; `compatible`, `cutoff_width` 2 ≤ b; `record_kernel` 2 ≤ b, cutoff ≤ q; lemmas:
   `short_block`/`dominate` 0 < ρ, `Far ρ x`, 1 ≤ Hρ; `raw_tail` 0 < ρ, 1 ≤ Hρ, H ≤ q; `tail_units` adds 0 < D ≤ q.
   Jointly satisfiable (D = q = 1). The record's choices meet them for every b ≥ 2 (D ≥ 1 from the ceiling, ρ > 0;
   q is not a record object, any q ≥ D, e.g. `meshSize`).
4. Constants re-derived: 4π (§3), 8 (§4), 1 (mass), Dρ ≥ b^(γi/2) (§5). Room: 4π → 4π/√3; 8 → 6.
5. Claim's rules: §9.
6. Controls (`check.py`, read, not run): counts reproduced by my own enumeration exactly: 120 offset cases, 40 with q = D, 600 translations, 691 tails, 218 ties, 45 nonempty far sets
   with 8/(Dρ) < 1, 7 aliases (P1). Its
   floating comparisons (tolerance 1e-9) are replaced by my 60-digit evaluation of the same cases: P2.
7. Differences from the record: object (finite node sum, not convolution) — different object, not an error;
   `tail` one coordinate — narrower; ties in the tail (≥ vs "more than") — wider (stronger); explicit constants
   8 and 4π — explicit constant; Lipschitz in place of gradient — different form, sufficient for the uses in §3;
   q ≥ D — a hypothesis the record has no counterpart for (the record has no nodes).
8. Record sentence: §10.
9. Nothing that should stop the recording (§10).

## 9. Rules of claim 297, one by one

Positivity: met (no hypothesis). Both sides of zero, arbitrary real offsets: met (x, y ∈ ℝ; tested negative x).
D = 1: met (0 < D). Tight grid lengths: met (q = D allowed; tested). Deliberate alias below the usable length:
excluded by hypothesis, and q = D − 1 shown to fail on paper (§2) and numerically (P3); not a Lean statement.
Exact node hits: met (real x; tested x = 0, x = 1/q). ρ at a distance tie: met (≥; tested at every tie radius).
Translations crossing the period: met (line distance; tested h = 1, 5/2). Small grids directly: P2 to P4.
Absolute constants independent of q, D: met (4π, 8). Loss linear in D, inverse first power of ρ: met. Multiple
of b^m in the paper's range: met (`compatible`; q = meshSize ≥ D). No extra power or logarithm, no node-aligned
restriction, no quadrature for a discontinuous indicator: met (none is used; mass one is Parseval for a
trigonometric polynomial of degree D − 1 < q). Scope (kernel estimates only, two-torus, (5), (1) separate): met by
the notes' own scope paragraph.

## 10. What the record may state, and what not

May state: "In Lean (C4.72, C4.74 definitions and identities, `block_zero` of C4.81, the definitions `splitIndex`
and `cutoff` of C4.80; no theorem of C4.80): for integers 1 ≤ D ≤ q and every real x, y, ρ > 0, the weights
w_j(x) = F_D(x − j/q)/q (j < q, F_D(t) = D^(−1)|Σ_{a<D} e(at)|²) are nonnegative, sum to one, satisfy
Σ_j |w_j(x) − w_j(y)| ≤ 4πD|x − y| and put mass at most min(1, 8/(Dρ)) on the nodes at circle distance ≥ ρ from
x; at D = ⌈b^(m+γi)⌉, ρ = b^(−m−γi/2) (b ≥ 2, any i, c, γ, q ≥ D) the tail is at most 8b^(−γi/2); q = (2D + 1)b^m
is an admissible multiple of b^m. These are one-dimensional discrete counterparts of the kernel facts used in
C4.37 §2.4 (tail) and §3 (‖F‖∞ ≤ 2, ‖∇F‖∞ ≪ D) for a finite node sum, not for the record's convolution."
Must not state: that §3's first step, the record's convolution, the strip estimates, (5), (1) or the transfer
estimate is in Lean; that the smoothed function's polynomial structure or coefficients are proved; anything about
conjecture 4, which stays OPEN.

Nothing should stop the recording.

Compile logs (`compile-2026-12-31/logs/SM*.log`, `Check298.log`; REPORT.md not yet written when read): the seven
modules and `Check298` exit 0 with warnings as errors; 28 axiom lines, all [propext, Classical.choice,
Quot.sound]; the printed `weight`, `Far`, `outside`, `mass_one`, `translation`, `tail_one`, `tail`,
`tail_units`, `raw_tail`, `cutoff_width`, `record_kernel` agree with my reading of the sources (§1, §8.3).

## 11. Recomputation (`A/a298.py`, `A/a298.out`)

Run on the M4, 2026-12-31, under two minutes (started 06:03, marker seen 06:04 UTC), 33,418 trigonometric evaluations (output copied as `A/a298.out`).
- P1: the contributed control counts, re-enumerated exactly (above).
- P2 (the same 120 offset cases at 60 digits, closed form |B_D|² = sin²(πDt)/sin²(πt) cross-checked against the
  cosine form, max difference 2.2e-59): max |mass − 1| = 2.6e-59; min weight 0 (exact zeros at nodes, q = D);
  translations (h = 1, −1/(1000q), 1/(2q), −1/3, 5/2): no failure, max Σ|Δw|/(D|h|) = 3.4089 (4π = 12.566);
  tails at the fixed radii and at EVERY tie radius: no failure, max tail·Dρ = 0.5000 (reached where Dρ < 1);
  pointwise comparison H|B_D|² ≤ 4Σ_{a<H}|B_a|², H = ⌈1/ρ⌉ ≤ 70, q ≤ 33, at every far node: 12,145 cases,
  no failure.
- P3: q = D − 1, 35 cases (D = 2 to 23, x = 0, 1/7, −3/11, 1/(4q), 5/2): mass − (1 + 2cos(2π(D − 1)x)/D) at
  most 6e-59; x = 0 gives 1 + 2/D in all.
- P4: D ∈ {8, 32, 64}, q ∈ {D, 2D + 1, 4D}, 24 offsets across one mesh cell, h = 1/(10^6 q): max translation
  ratio 3.4099 (D = q = 64, x = 1/128; below 4π/√3 = 7.2552); max tail·Dρ over all tie radii 0.5000.
So the constants 4π and 8 have room of about 3.7 and 16 on what was tested; the tests cannot fail the
theorems' statements (they are proved), they test my reading of the objects.

Not checked: the Lean elaboration (compile separate); Mathlib's `mul_abs_le_abs_sin` taken as named.
Rule breaches of my own: one remote command contained a two-second `sleep` inside the ssh call used to read the
PID after starting the detached run; no other.
