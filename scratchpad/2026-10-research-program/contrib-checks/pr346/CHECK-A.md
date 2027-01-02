# Check A of pull request 346 (`contrib/lumen/parent-phases/`, claim 345)

Referee A. Lean not compiled by me: the five modules were read as text, every line. The compile report of this
batch (`contrib-checks/compile-2027-01-01d/REPORT.md`) did not exist when these verdicts were written (only its
check files and hash lists were there); no comparison with printed statements was possible. My files:
`contrib-checks/pr346/A/` (`FIRST.md`, written before the proof was read; `check_a.py`; outputs
`out_control.txt`, `out_misc.txt`, `out_grid.txt`, all computed on the M4, standard library, nice 19, each run
under a minute).

## Verdict

**PROVED AS STATED** (by reading; subject to a clean compile): `Lumen.ParentPhases.pair`, and with it `estimate`,
`graph`, `correlation`, `powers`, `strip`, `falls`. No error, no gap. The statement is a per-pair input, not any
sentence of C4.38 §2.3, and at the first level (B = b) it covers only digit separations s − r ≤ b/(32|h|).
Two expectations of the assignments file are wrong: the statement says more than the trivial bound already from
B > 2560/(7π) ≈ 116.41 (integer record form: B = b = 128, or b = 12 at j = 2), well within computation (point
(ii)); and the constant 32 has large room (32 can be lowered to 169/45 ≈ 3.76 by the same argument, while at
constant 3 the statement fails; point (c)).

Statement that may be recorded: for reals b, B > 0, h ≠ 0, q ∈ {3/2, 2/3}, 0 ≤ r < s ≤ b, 32|h|(s − r) ≤ B,
B/8 ≤ A, A + n ≤ B (n a natural), m = bB:
|Σ_{j<n} e(h·m·((b(A+j)+s)/m)^q)·conj e(h·m·((b(A+j)+r)/m)^q)| ≤ 10B/(π|h|(s − r)), e(x) = exp(2πix), x^q the
real power. This is exactly what the notes (lines 11 to 19) and the assignments file state.

## 1. Proved as stated?

Followed line by line.
- `powers` (PPCurve): for (σ, q) = (1, 3/2) and (−1, 2/3), u = σq x^(q−1), v = σq(q−1)x^(q−2) are the first and
  second derivatives (`hasDerivAt_rpow_const`, x > 0 on [1/8, 1]). Bounds: from 1 ≤ x^z ≤ (1/8)^(−k) for
  −k ≤ z ≤ 0: q = 3/2, z = −1/2, k = 1: v = (3/4)x^(−1/2) ∈ [3/4, 6]; q = 2/3, z = −4/3, k = 2:
  v = (2/9)x^(−4/3) ∈ [2/9, 128/9]. Both in [1/5, 16] (2/9 ≥ 1/5 as 10 ≥ 9; 128/9 ≤ 16 as 128 ≤ 144). Antitone:
  positive constant σq(q−1) (1·(3/2)(1/2) = 3/4, (−1)(2/3)(−1/3) = 2/9) times x^(q−2), q − 2 < 0. Correct.
- `location`, `width`, `moves`, `along`, `slope_ratio` (PPMotion): coord = (t + r/b)/B ∈ [1/8, 1] when B/8 ≤ t,
  t + 1 ≤ B, 0 ≤ r ≤ b; coord(s) − coord(r) = (s − r)/(bB); chain rule with d coord/dt = 1/B gives speed
  h·b·u(coord) and bend (hb/B)·v(coord); mean value theorem for u on [x, y] ⊆ [1/8, 1]. Correct.
- `sep_bounds`, `inside`, `strip`, `falls` (PPStrip): sep = h(s − r)/B ∈ (0, 1/32]; for t ∈ [A, A + n − 1],
  t + 1 ≤ A + n ≤ B, so both coordinates in [1/8, 1]; speed(s) − speed(r) = h·b·w·(s − r)/(bB) = w·sep with
  w ∈ [1/5, 16]; hence ∈ [sep/5, 16 sep] ⊆ [sep/5, 1 − sep/5] since 16 sep + sep/5 ≤ 81/160 < 1. Its derivative is
  (hb/B)(v(coord s) − v(coord r)) ≤ 0 (v antitone, coord r < coord s). Correct.
- `estimate` (PPTest): n = 0 separately (cost ≥ 0). For n > 0, `first_derivative` of C4.72 with step 1, a = 0,
  δ = sep/5 (0 < δ ≤ 1/160 ≤ 1/2), F the phase difference (derivative on the closed span, continuity from it),
  strip and antitonicity on the open span: |Σ| ≤ cot(πδ/2) ≤ 2/(πδ) = 10B/(πh(s − r)). `point A 1 j = A + j`.
  Correct.
- `reflect`, `corr_product`, `reverse_mode`, `graph`, `correlation`, `exact_phase`, `pair` (PPTest, PPRecord):
  conj e(x) = e(−x); corr = Σ e(φ_s) conj e(φ_r); phase is linear in h, so corr(−h) = conj corr(h), equal norms;
  q = 2/3 is run with g = −x^q and mode h, which is corr(x^q) at −h; `correlation` takes Span with |h| and
  splits h ≥ 0 / h ≤ 0; `exact_phase`: coord b B r t = (bt + r)/(bB). Correct.

## 2. The record's object?

e(x) = exp(2πix) (`wave` of C4.72). Phase h·m·g((bA + r)/m) with m = b^(j+1) when B = b^j: exactly the record's
m g((bA + r)/m) (line 183) times the mode h; q = 2/3 is u^(2/3) itself (the minus sign is internal to the proof).
Parents: consecutive A, A + 1, …, A + n − 1 (step 1), as the record's consecutive integer parents. The product
e(hφ_s)·conj e(hφ_r) is the off-diagonal term of |Σ_r w_r e(hφ_r)|². The pair r > s is the conjugate (not stated
in Lean; trivial). Unnormalised sum. Same object; not the record's statement (see §7).

## 3. Hypotheses (as I read the Lean text; not as printed by a compiler)

`pair (w : Span b B |h| r s A n) (hq : q = 3/2 ∨ q = 2/3)`; Span fields: base 0 < b; scale 0 < B; mode 0 < |h|;
left 0 ≤ r; right s ≤ b; ordered r < s; short 32·|h|·(s − r) ≤ B; lo B/8 ≤ A; hi A + n ≤ B; all of b, B, h, r,
s, A real, n natural. They hold together (e.g. b = B = 128, h = 1, r = 0, s = 4, A = 16, n = 112); none is
vacuous. The record's choice (lines 175 to 190: B = b^j, j ≥ 1 fixed, A = ⌊b^j F⌋, digits r ∈ {0, …, b − 1},
fixed integer h ≠ 0): base, scale, mode, left, right, ordered hold; **short** holds for every digit pair only when
b^j ≥ 32|h|(b − 1), i.e. for j ≥ 2 and b ≥ 32|h|; at j = 1 only for s − r ≤ b/(32|h|); **lo/hi**: the fast
indices (F = t² ∈ [1/4, 4/9), F = t³ ∈ [8/27, 0.9703)) and the right slow piece (t² ∈ [4/9, 0.9801)) lie inside
[B/8, B); on the left slow piece S = t³ starts at exactly 1/8, so the first slow parent ⌊b^j/8⌋ is below B/8 when
8 ∤ b^j: one parent per level, which the notes (lines 24 to 26) charge at unit cost per pair (one parent among
about b^j: negligible against o(b^(j+2)) in a mean square; correct, but on paper, not in Lean).

## 4. Constants re-derived

- g″ bounds: Lean's [1/5, 16] follows from [3/4, 6] and [2/9, 128/9] (crude x^(−4/3) ≤ 64); the true ranges on
  [1/8, 1] are [3/4, (3/4)√8 ≈ 2.1213] and [2/9, 32/9 ≈ 3.5556] (my samples of derivative/z: [0.222222,
  3.555547], `out_grid.txt`).
- sep ≤ 1/32 from short; strip: 16z ≤ 1 − z/5 ⇔ z ≤ 5/81, so the proof needs only (81/5)|h|(s − r) ≤ B.
- KL constant: 2/(πδ) with δ = z/5 gives 10/(πz) = 10B/(π|h|(s − r)); cot(πδ/2) ≤ 2/(πδ) is C4.72's
  `first_difference`, taken as given.
- Observed sharpness: largest |S_n|/bound over every case I ran is 0.2437 (q = 2/3; for q = 3/2 at most 0.0981).
  The constant 10 could be lowered about fourfold on my data; room, not a defect.

## 5. The rules of claim 345 (issue 345, read with a read-only `gh issue view`)

- "Stop or narrow if a derivative modulo one can approach an integer under the stated small-separation
  condition": met; the derivative stays in [z/5, 1 − z/5] on the whole span; its distance to 0 is proportional to
  z = |h|(s − r)/B, which is exactly the price in the bound O(B/(|h||r − s|)) the claim aimed at.
- "the inverse graph fails": met (both x^(3/2) and x^(2/3), in both slow and fast units, with the same domain).
- "the bound requires j ≥ 2 or constants growing with depth": met (B any positive real, B = b allowed, constant
  10 fixed). At j = 1 the range of separations is limited by short (see §3); the notes say so only implicitly.
- "replaces the true curved phases by a tangent without paying the error": met (exact phases; `exact_phase`).
- Checks asked: adjacent and limiting offsets, both graphs, both signs: in `check.py` (reproduced, §6). "Controls
  for the diagonal": the diagonal control sums exp(0) 56 times and tests nothing of `pair` (r < s excludes the
  diagonal); vacuous. "relaxing the strip": only by dropping shortness entirely (control (c)); the notes say
  themselves that 32 is not tested for optimality.

## 6. The contributed controls (`check.py`, read, not run)

Reproduced with my own code (`check_a.py grid`, 12 s): **416** checkpoint sums (52 (h, r, s) cases per base
and scale × 2 powers × 4 checkpoints, after the set of pairs collapses where gap = 1 or gap = b) and **869,912**
derivative samples (2(B − A) − 1 per case, t in half steps up to B − 1); 0 samples outside [z/5, 16z] or
increasing; largest ratio at the checkpoints **0.232563** (notes: "about 0.233"), over every n on the same grid
0.238284. Phases in 60-digit Decimal, reduced mod 1 before double cos/sin; error of each |S_n| below 5·10⁻⁸.
Control (c) reproduced exactly (`out_control.txt`): coordinates 4/25 = (2/5)², 1681/10000 = (41/100)²,
derivative 150, bound 1000/(8100π) < 10/243 < 1 = |S_1|.

## 7. Differences from the recorded text

- **narrower**: `pair` is none of the sentences of §2.3; it bounds one pair (r, s) of digit columns along the
  parents, with no weights, no maximum over digit intervals, no phase intervals, no exceptional set.
- **narrower**: separations s − r ≤ B/(32|h|); at j = 1 (B = b) only a 1/(32|h|) part of the digit range; pairs
  at larger separation are not bounded.
- **narrower**: domain [1/8, 1] through B/8 ≤ A, A + n ≤ B; one slow parent at the left end of I charged on paper.
- **wider**: all of b, B, h, r, s, A real; s = b allowed; any B > 0 (also B < b, B not a power of b); q fixed
  to the two record powers; no linearisation, so the curvature error of order one at j = 1 (record line 218) does
  not arise.
- **explicit constant**: 10 (with room; §4).

## 8. What the record may state, and must not

May: "Lean (`Lumen.ParentPhases.pair`, given C4.72): for reals b, B > 0, h ≠ 0, q ∈ {3/2, 2/3},
0 ≤ r < s ≤ b, 32|h|(s − r) ≤ B, B/8 ≤ A, A + n ≤ B, m = bB, the correlation along n consecutive parents of the
digit columns r and s of e(h m x^q) is at most 10B/(π|h|(s − r))." Must not: that (3) or any sentence of §2.3 is
in Lean; that digit pairs at separation above B/(32|h|) are covered (at j = 1 most are not); any weighted,
maximal, interval or exceptional-set statement; anything about conjecture 4, which is OPEN.

## 9. Anything that should stop the recording

Nothing, subject to a clean compile and to the printed statement matching §3. Nothing suspicious in the files:
`reproduce.sh` compiles the KL and PP modules, writes an audit file into a `mktemp -d` folder, offers
`lake exe cache get` under `GET_CACHE=1` and runs `check.py`; `check.py` only computes.

## Point (i): which sentence, and what is not given

`pair` formalises no sentence of C4.38 §2.3 by itself. It stands where the record's lines 194 to 218 stand ((3):
the mean square over the slope α of max_{J'} |Σ_{r∈J'} w_r e(hαr)|, then "the actual phase minus α(t)r has
variation O(1)… summation by parts"): it is the off-diagonal entry of the Gram sum
Σ_A |Σ_r w_r e(h m g((bA+r)/m))|² = Σ_{r,s} w_r w_s corr(r, s), computed at the exact curved phase. What it does
not give: the weights and the mask (none), the maximum over J' (none), the passage to intervals of the circle and
the Fejér step (lines 224 to 234), the exceptional set (no exceptions at all: it is uniform in A, and the mask is
not yet present, so the order "mask before exceptions, interval after" does not arise), pairs beyond the
shortness range. Ranges: reals; every B > 0; parents with coordinates in [1/8, 1]. The error is absolute,
10B/(π|h|(s − r)) per pair, against the trivial n ≤ 7B/8. Against §2.3: for fixed J' inside the shortness range
the Gram sum gives n|J'| + (20B/(π|h|))·|J'|·(1 + ln|J'|), a mean square of order b log b per parent for
|J'| ≤ b, i.e. **more** than (3) (a rate, no measure argument) where it applies (j ≥ 2, b ≥ 32|h|), and
**less** at j = 1, where a full digit interval must be split into at least 32|h| pieces: whether the maximum over
J' and the weights are delivered is for pull request 348, not this one.

## Point (ii): from which size more than trivial

Nontrivial iff n > 10B/(π|h|(s − r)) = 10/(πz) with n ≤ B − A ≤ 7B/8 and z ≤ 1/32: this needs
|h|(s − r) > 80/(7π) ≈ 3.638 and B > 2560/(7π) ≈ 116.41. Exact instances (`out_control.txt`): B = 117,
s − r = 117/32, n = 102 (bound 320/π ≈ 101.859); record form with integers: (b, j) = (128, 1), h = 1, s − r = 4,
n ∈ [102, 112]; (12, 2), B = 144, s − r = 4, n ∈ [115, 126]; also (2, 7), h = 2, s − r = 2. **The coordinator's
expectation "nowhere within reach of a computation" is wrong for this statement**; the gain over trivial is at
most the factor 7πB/2560 (attained at z = 1/32, n = 7B/8).

## Point (iii): tests of the statement itself (hypotheses hold at these sizes)

`out_misc.txt`, `out_control.txt`, `out_grid.txt`: every partial sum n = 0, …, n_max for 15 extra cases × both
powers (h ∈ {±1, 1/2, −17/10, ±3, 2, 7/3}; B/b ∈ {1/4, 1, 20, 150, b, b²}; r, s at 0 and b, adjacent, non-integer
r = 1/4, s = 3/2, s − r = b; A = B/8 non-integer (12.5), A = 13.37, 125.37, 563, A above B/8), plus the 52-case
grid and the three threshold cases: no failure; largest ratio 0.2437 (B = 150b, h = 2, s − r = b, q = 2/3).

## Point (iv)

The hypotheses hold together (§3) and none is vacuous; mode excludes h = 0; n = 0 gives 0 ≤ bound, n = 1 gives
1 ≤ bound (bound ≥ 320/π).

## (a) `pair` derived on paper

Done in §1. Phase difference f(t) = h b B (g(x_s) − g(x_r)), x_r = (t + r/b)/B; f′(t) = h b (g′(x_s) − g′(x_r)),
x_s − x_r = (s − r)/(bB), so f′ = w·z with w = g″(ξ) ∈ [1/5, 16], z = h(s − r)/B (h > 0 after `correlation`);
16z ≤ 1 − z/5 as z ≤ 1/32; f″ ≤ 0 as g″ is antitone. Arguments: lower end (A + r/b)/B ≥ A/B ≥ 1/8; upper end
(A + n − 1 + s/b)/B ≤ (B − 1 + 1)/B = 1 (s = b included). C4.72 form used: `Lumen.KL.first_derivative`
(0 < δ ≤ 1/2, step > 0, continuity on [r, point r h (n − 1)], derivative and strip [a + δ, a + 1 − δ] for
step·g on the open span, monotone or antitone g there; conclusion ≤ q(δ/2) ≤ 2/(πδ)), applied with step 1,
a = 0, δ = z/5: as the notes name it.

## (b) The ranges

Reals cover the record's integers (integer parents A + j, digits r, s, integer h, B = b^j) with nothing lost
except what §3 names (shortness at j = 1; the one slow parent at 1/8). j = 1 is included: no linearisation is
made, so the record's "curvature error of order one" does not enter. The record needs A of the form ⌊b^j F⌋ and
the digit interval may change with the parent: `pair` needs one (r, s) for a run of consecutive parents; the
restriction to a parent-dependent digit interval is left to the use (pull request 348). Signs: h < 0 by
`reverse_mode` (corr(−h) = conj corr(h)); q = 2/3 through g = −x^(2/3) with mode h ↔ x^(2/3) at −h; the
conjugation in `pair` is on the r-column, matching corr = Σ e(φ_s − φ_r). n = 0, 1: §(iv).

## (c) The shortness

Control recomputed exactly (§6): without shortness the statement fails at n = 1. Room: the proof with its own
constants needs only (81/5)|h|(s − r) ≤ B; with the true g″ extremes (upper 32/9, lower 2/9 ≥ 1/5) the same KL
step needs (32/9 + 1/5)|h|(s − r) = (169/45)|h|(s − r) ≤ B, about 3.76. At constant 3 the statement fails:
b = B = 3000, h = 1, r = 0, s = 1000, A = 375, q = 2/3: |S_n| = 21.46 against bound 9.549 (first failing n = 52;
the derivative crosses 1 near the left end); constants 4 and 6 hold on the same case (`out_misc.txt`, "low").

## (d) My own sums against the bound

§(iii) and §6: largest ratio 0.2437 over every case and every n; 0.238284 on the notes' grid over every n.

## (e) The notes' counts

416 sums and 869,912 slope samples reproduced exactly (§6), in 12 s; no cut.

## (f) The rules of claim 345

§5: all four met; the diagonal control is vacuous; the strip-relaxation control is the weakest possible one.

## Mutants (all six run; `out_misc.txt`)

| Mutant | Result |
|---|---|
| 16 in place of 32 | holds (max ratio 0.2395): **room**; the Lean proof breaks (16z ≤ 1 − z/5 fails at z = 1/16), the statement does not (§(c)) |
| B/16 ≤ A | holds (max ratio 0.2245): **room** (g″ at 1/16 is at most (2/9)·16^(4/3) ≈ 8.96, still inside the strip) |
| q = 1 | **fails**: every term is e(h(s − r)) = 1 at b = B = 128, h = 1, (0, 4), A = 16: |S_112| = 112 > 1280/(4π) (π > 2.8572 suffices), first at n = 102 |
| q = 2 | holds (max ratio 0.0503): **room**; g″ = 2 is constant, in [1/5, 16] and antitone, so `Curved` holds and the Lean proof itself covers it |
| bound 5B/(π|h|(s − r)) | holds on all 15 extra cases (largest ratio 0.4875 against the half bound): **room** |
| s ≤ 2b | holds (max ratio 0.2372): **room** (coordinates exceed 1 by at most 1/B, g″ stays bounded there) |

## Statements used from earlier links

C4.72 only (`KLMean`, `KLCoefficient`: `wave`, `wave_add`, `point`, `between`, `first_derivative`, whose
constant comes from `first_difference`), taken as given; Mathlib's `hasDerivAt_rpow_const`, the mean value
theorem and `antitoneOn_of_deriv_nonpos`. If C4.72 were withdrawn: `estimate`, `graph`, `correlation` and `pair`
fall; `powers`, the PPMotion lemmas, `sep_bounds`, `inside`, `strip`, `falls`, `reflect`, `corr_product`,
`reverse_mode` and `exact_phase` stand (they use only the definitions `wave`, `point`, `between` and `wave_add`).

## Lean scan

No hit for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`,
`syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque` (nor `set_option`, `attribute`) in the five
modules. Lean not compiled by me.

## Not checked

The compiled statements (no compile report yet); C4.72 itself (taken as given). Rule breaches of my own: none.
