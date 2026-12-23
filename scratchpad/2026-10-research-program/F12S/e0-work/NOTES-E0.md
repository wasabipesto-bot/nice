# NOTES-E0: certified numeric evaluator, pilot (role E0)

Source of record: this directory (`src/` Lean, `scripts/` Python). Compiled on eventeo in `~/research/f12s-e0/`
(packages linked as in `~/research/f12s-design5/`), one file at a time through `run.py` (flock, nice 10,
timeout 900, `ulimit -v 10000000`, `lean -j1`; wall, CPU and peak RSS from `getrusage`).

## Interface (for builder B, leg 4: `R6Enc`, `R6EncSound`)

All in namespace `F12S.Eval`. Source of record `F12S/e0-work/src/`; compiled `.olean`s on eventeo in
`~/research/f12s-e0/build/` (Mathlib v4.36.0 packages as in `f12s-design5`; nothing of the `F12S` package is
imported). Grid `D = 2^64`: a `Nat` `n` means `n / D`. To reuse in `~/research/f12s-r6/`, copy the files under the
`R6` names (e.g. `EvalDefs` → part of `R6Enc`, the rest → `R6EncSound`) and change the imports; I did not write there.

**Mathlib-free (checker, no imports):** `EvalDefs.lean` (96 lines). Definitions: `D`, `piLoN piHiN piDen`
(314159265358979323846/10²⁰, …847/10²⁰), `cdiv`, `redN`, `xLo xHi : ℕ → ℕ → ℕ`, `pe8 pe10 po`, `sden`,
`sinLoX sinHiX : ℕ → ℕ → ℕ`, `absSinLoN absSinHiN : ℕ → ℕ → ℕ` (args `a b`, value ≈ D·|sin(πa/b)|),
`absSinLo absSinHi : ℤ → ℕ → ℕ`, `sumS (f : ℕ → ℕ) : ℕ → ℕ` (Σ_{j=1}^{n}), `sumB f lo d` (Σ over [lo, lo+2^d)),
`coefHi (wn wd hn hd j : ℕ) : ℕ` (≈ D²·|coef|, upper; this is the design's `coefU`), `checkS (N wn wd hn hd cn cd)`,
`checkB (lo d wn wd hn hd cn cd) : Bool`. `EvalRoot.lean` also holds Mathlib-free definitions (`rootLoOK rootHiOK
rootLoOKQ rootHiOKQ logUpOK logLoOK allS rootLo rootHi logLo logUp`): move them to the checker file if needed.

**Proved sound (import Mathlib modules; no sorry; axioms propext, Classical.choice, Quot.sound):**
```
-- EvalSin.lean
theorem pi_lo : ((piLoN : ℕ) : ℝ) / (piDen : ℕ) < π
theorem pi_hi : π < ((piHiN : ℕ) : ℝ) / (piDen : ℕ)
theorem sinX_sound {x : ℝ} (h0 : 0 ≤ x) (h2 : x ≤ 2) {l h : ℕ} (hl : (l : ℝ) ≤ x * (D : ℕ))
    (hh : x * (D : ℕ) ≤ h) : ((sinLoX l h : ℕ) : ℝ) ≤ (D : ℕ) * sin x ∧ (D : ℕ) * sin x ≤ ((sinHiX l h : ℕ) : ℝ)
-- EvalAbs.lean
theorem absSinN_sound (a b : ℕ) (hb : 0 < b) :
    ((absSinLoN a b : ℕ) : ℝ) / (D : ℕ) ≤ |sin (π * ((a : ℝ) / b))| ∧
      |sin (π * ((a : ℝ) / b))| ≤ ((absSinHiN a b : ℕ) : ℝ) / (D : ℕ)
theorem absSin_sound (a : ℤ) (b : ℕ) (hb : 0 < b) : (same with absSinLo/absSinHi a b, (a : ℝ))
theorem absSin_rat (q : ℚ) :
    ((absSinLo q.num q.den : ℕ) : ℝ) / (D : ℕ) ≤ |sin (π * q)| ∧ |sin (π * q)| ≤ ((absSinHi q.num q.den : ℕ) : ℝ) / (D : ℕ)
-- EvalSum.lean
theorem sumS_eq (f : ℕ → ℕ) (n : ℕ) : sumS f n = ∑ j ∈ Icc 1 n, f j
theorem sumB_eq (f : ℕ → ℕ) (lo d : ℕ) : sumB f lo d = ∑ j ∈ Ico lo (lo + 2 ^ d), f j
noncomputable def coefR (w h : ℝ) (j : ℕ) : ℝ := |sin (π * w * j)| * |sin (π * h * j)| / (π ^ 2 * h * (j : ℝ) ^ 2)
theorem coefHi_sound (wn wd hn hd j : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd) (hj : 0 < j) :
    coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j ≤ ((coefHi wn wd hn hd j : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2
theorem coefU_sound (wn wd hn hd : ℕ) (n : ℤ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd) (hn0 : n ≠ 0) :
    |Real.sin (π * ((wn : ℝ) / wd) * n) * Real.sin (π * ((hn : ℝ) / hd) * n) / (π ^ 2 * ((hn : ℝ) / hd) * (n : ℝ) ^ 2)|
      ≤ ((coefHi wn wd hn hd n.natAbs : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2
   -- = |coef (wn/wd) (hn/hd) n| after `simp [coef, hn0]` (R6Defs.coef)
theorem checkS_sound (N wn wd hn hd cn cd : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd) (hcd : 0 < cd)
    (h : checkS N wn wd hn hd cn cd = true) :
    ∑ j ∈ Icc 1 N, coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j ≤ (cn : ℝ) / cd
theorem checkB_sound (lo k wn wd hn hd cn cd : ℕ) (hlo : 0 < lo) … (h : checkB lo k wn wd hn hd cn cd = true) :
    ∑ j ∈ Ico lo (lo + 2 ^ k), coefR ((wn : ℝ) / wd) ((hn : ℝ) / hd) j ≤ (cn : ℝ) / cd
-- EvalRoot.lean  (k-th roots as rpow (k : ℝ)⁻¹; certificates on the grid D or rational u/v)
theorem rootLoOK_sound (k p q r : ℕ) (hk : 0 < k) (hq : 0 < q) (h : rootLoOK k p q r = true) :
    (r : ℝ) / (D : ℕ) ≤ ((p : ℝ) / q) ^ ((k : ℝ)⁻¹)
theorem rootHiOK_sound (k p q R : ℕ) (hk : 0 < k) (hq : 0 < q) (h : rootHiOK k p q R = true) :
    ((p : ℝ) / q) ^ ((k : ℝ)⁻¹) ≤ (R : ℝ) / (D : ℕ)
theorem rootLoOKQ_sound (k p q u v : ℕ) (hk : 0 < k) (hq : 0 < q) (hv : 0 < v) (h : rootLoOKQ k p q u v = true) :
    (u : ℝ) / v ≤ ((p : ℝ) / q) ^ ((k : ℝ)⁻¹)
theorem rootHiOKQ_sound (…same…) (h : rootHiOKQ k p q u v = true) : ((p : ℝ) / q) ^ ((k : ℝ)⁻¹) ≤ (u : ℝ) / v
theorem sqrtLo_sound (p q r : ℕ) (hq : 0 < q) (h : rootLoOK 2 p q r = true) : (r : ℝ) / (D : ℕ) ≤ Real.sqrt ((p : ℝ) / q)
theorem sqrtHi_sound (p q R : ℕ) (hq : 0 < q) (h : rootHiOK 2 p q R = true) : Real.sqrt ((p : ℝ) / q) ≤ (R : ℝ) / (D : ℕ)
theorem logUpOK_sound (m p q a : ℕ) (hm : 0 < m) (hp : 0 < p) (hq : 0 < q) (h : logUpOK m p q a = true) :
    Real.logb 2 ((p : ℝ) / q) ≤ (a : ℝ) / m
theorem logLoOK_sound (m p q a : ℕ) (hm : 0 < m) (hq : 0 < q) (h : logLoOK m p q a = true) :
    (a : ℝ) / m ≤ Real.logb 2 ((p : ℝ) / q)
theorem allS_sound (f : ℕ → Bool) (n : ℕ) (h : allS f n = true) : ∀ j, 1 ≤ j → j ≤ n → f j = true
```
Checks: `rootLoOK k p q r := r^k·q ≤ p·D^k`, `rootHiOK := p·D^k ≤ R^k·q`, `…Q` the same with `v` for `D`;
`logUpOK m p q a := p^m ≤ 2^a·q^m`, `logLoOK := 2^a·q^m ≤ p^m` (design: m = 256). Lower log certificates are for
a ≥ 0 only (`a : ℕ`), i.e. arguments ≥ 1. Sixth and fourth roots: `k = 6`, `k = 4`.

**How a row is stated and checked** (`Row4096.lean`, compiled):
```
theorem row4096 : ∑ j ∈ Icc (1 : ℕ) 4096, |sin (π * (1 / 7) * (j : ℝ))| * |sin (π * (3 / 1024) * (j : ℝ))| /
    (π ^ 2 * (3 / 1024) * (j : ℝ) ^ 2) ≤ 1206 / 1000 := by
  have := checkS_sound 4096 1 7 3 1024 1206 1000 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by decide +kernel)
  simpa [coefR] using this
```
A ledger checker (`check69`) should compute Nat upper bounds with `coefHi`, `absSinHiN`, the certificate checks, in
explicit `Nat.*` style, and its soundness reduces to the theorems above. Rules for the kernel: explicit `Nat.*`
applications; one rounding per polynomial; accumulators used once; Bool loops with the recursive call last.

**Cost and estimates** (one core of eventeo, `decide +kernel`): 0.44 ms per coefficient term (two |sin| upper
bounds and a quotient); 0.2 ms per |sin|; 38–55 µs per loop step; 75 µs per root check, 120 µs per log pair;
memory 0.04 MB per term inside one declaration (split at ≤ 65,536 terms; 16,384 keeps it at 1.4 GB). For rows made of
two 4,096-term sums (8,192 coefficient terms ≈ 3.6 s per row, no table reuse): 199 rows ≈ 12 min, 865 rows ≈
52 min, 43,456 rows ≈ 43 h. With the design's shared tables (24 × 4,096 coefficients once ≈ 45 s) the per-row cost
is the sum/step count, not the sines.

**Not done:** A.3 (sinc, D_T) dropped by the coordinator for this target; no lower bound of a signed sine; in-kernel
candidate computation for roots/logs in loops runs out of memory (use generator certificates; cause not isolated).

## Files (final compile 2026-12-23 16:00–16:02 UTC, `scripts/final-run.txt`)

| file | lines | sha256 (16) | exit | imports |
|---|---:|---|---:|---|
| `src/EvalDefs.lean` | 96 | 3f1abb0527f4359d | 0 | none |
| `src/EvalSin.lean` | 192 | 03197d2de52cc629 | 0 | EvalDefs, Mathlib Pi.Bounds, Trig.Series, SpecificLimits.Normed |
| `src/EvalAbs.lean` | 136 | f5980f507235ea65 | 0 | EvalSin |
| `src/EvalSum.lean` | 150 | d5a70e5422e870b7 | 0 | EvalAbs, BigOperators.Intervals |
| `src/EvalRoot.lean` | 165 | 9db91e411f1d916b | 0 | EvalSin, Pow.Real, Log.Base |
| `src/Row{64,512,4096,8192}.lean` | 16 each | | 0 | EvalSum |
| `src/Axioms.lean` | 28 | de657741d62ce621 | 0 | prints axioms of all main results |
| measurement files `M*`, `X*`, `RootEx`, `RootQ6`, `LogEx`, `MNeg` (MNeg must fail: exit 1) | | | 0 | |
Scripts: `scripts/run.py` (compile wrapper), `scripts/ref.py`, `scripts/ref2.py` (Python models of the grid).

## Measurements so far

Sum `Σ_{j=1}^{N} |sin(π j/7)|·|sin(3π j/1024)| / (π²·(3/1024)·j²) ≤ c`, c about 1 % above the true value
(true: N=64 0.947136, 512 1.169974, 4096 1.193895, 8192 1.195576; c = 0.957, 1.182, 1.206, 1.208).
Grid D = 2^64, `Nat` only, π from `pi_gt_d20/pi_lt_d20`, sin by the alternating Taylor partial sums
S₁₀ ≤ sin ≤ S₁₁ (degree 19/21) evaluated EXACTLY as integer polynomials over 21!·D²¹ and rounded once;
per-value enclosure width ≤ 5·10⁻¹⁶ (Python `scripts/ref2.py`). Proof of `check … = true` by `decide +kernel`.
Times are whole-file wall on eventeo (an empty file importing the defs: 0.4 s).

**Real statements through the PROVED evaluator** (`src/Row<N>.lean`: `∑ j ∈ Icc (1:ℕ) N, |sin(π·(1/7)·j)|·|sin(π·(3/1024)·j)|
/ (π²·(3/1024)·j²) ≤ c`, by `checkS_sound … (by decide +kernel)`), final run 2026-12-23 16:00–16:02 UTC (date -u),
all exit 0, axioms `propext, Classical.choice, Quot.sound`. Baseline (file importing `EvalSum`): 2.1 s, 2.65 GB.

| N | wall | over baseline | peak RSS | per term |
|---:|---:|---:|---:|---:|
| 64 | 2.4 s | 0.3 s | 2.66 GB | |
| 512 | 2.6 s | 0.5 s | 2.68 GB | |
| 4,096 | 4.0 s | 1.9 s | 2.81 GB | 0.46 ms |
| 8,192 | 5.7 s | 3.6 s | 2.96 GB | 0.44 ms |

Checker alone (`MB*`, file importing only the Mathlib-free `EvalDefs`, baseline 0.4 s / 442 MB):

| N | loop | wall | peak RSS | per term |
|---:|---|---:|---:|---:|

| N | loop | wall | peak RSS | per term |
|---:|---|---:|---:|---:|
| 64 | `sumS` / `sumB` | 0.4 / 0.4 s | 451 MB | |
| 512 | `sumS` / `sumB` | 0.6 / 0.6 s | 471 MB | |
| 4,096 | `sumS` / `sumB` | 2.0 / 2.0 s | 603 MB | 0.39 ms |
| 8,192 | `sumS` / `sumB` | 3.7 / 3.8 s | 750 MB | 0.40 ms |
| 65,536 in one declaration | `sumB` | 29.4 s | 2.89 GB | 0.44 ms |
| 65,536 as 4 declarations of 16,384 | `sumB` | 27.9 s | 1.40 GB | 0.42 ms |
| 4,096, c = 1.1938 (0.008 % below truth) | `sumB` | fails correctly ("is false"), exit 1 | | |

**Roots and logs** (baseline importing `EvalRoot`: 2.0 s):

| what | wall | over baseline | note |
|---|---:|---:|---|
| 4,096 root checks `rootLoOK 8 i 7 r`, r supplied | 2.3 s | 0.3 s | ≈ 75 µs per check |
| 4,096 pairs of log₂ checks at resolution 1/256 (a supplied) | 2.5 s | 0.5 s | ≈ 120 µs per pair |
| √2 to 2⁻⁶⁴ both sides, real statement (`RootEx`) | 2.2 s | 0.2 s | |
| 64 sixth-root pairs, rational certificates, candidates computed in the kernel | 3.1 s | 1.1 s | |
| 512 eighth-root pairs, candidates computed (Newton) | 14.3 s | 12.3 s | ≈ 12 ms per pair, 3.7 GB |
| 4,096 root pairs / 512 log pairs with candidates computed in the kernel | OOM | | `bad_alloc` at 5–6 GB |

So roots and logs must come as **certificates from the generator** (as DESIGN-ROUND6 §3.2 already says): checking
is cheap; computing candidates inside the kernel in a loop is not (cause not isolated; a single candidate is fine).

**First version (stub shape: Taylor terms by structural recursion, operator notation)** — 15:29–15:33 UTC:

| N | loop | proof | wall | peak RSS |
|---:|---|---|---:|---:|
| 64 | sumS / sumB | `decide +kernel` | 0.7 / 0.7 s | 474 MB |
| 512 | sumS / sumB | `decide +kernel` | 2.6 / 2.6 s | 654 MB |
| 4096 | sumS / sumB | `decide +kernel` | 18.2 / 18.8 s | 2.10 GB |
| 8192 | sumS / sumB | `decide +kernel` | 37.7 / 37.5 s | 3.75 GB |
| 64 / 512 | sumS | `by decide` | 1.1 / 6.2 s | |
| 64 / 512 | sumS | `by rfl` | 1.1 / 6.0 s | |
| 64 / 512 | sumS | `Eq.refl true` (term) | 1.0 / 6.3 s | |
| 8 | sumS | `simp [defs]` (literal simprocs) | ≈1.7 s over baseline (≈0.2 s/term) | |

**Profile (kernel, `decide +kernel`, per iteration):** structural `Nat` loop alone 38 µs (explicit `Nat.add`)
or 55 µs (`+`); `redN` 43 µs; `xHi` 18 µs explicit vs ≈ 150 µs with operators; one `|sin|` enclosure 245 µs
explicit vs 640 µs with operators (polynomial) vs ≈ 2.2 ms (term-by-term Taylor recursion).

**Findings.** (1) `decide +kernel` is the method: `decide`/`rfl`/`Eq.refl` cost ≈ 2.3× (the elaborator
evaluates too); `simp`/`norm_num` evaluation is ≈ 500× slower per term. (2) Loop shape does not matter
(structural recursion on `Nat` fuel = binary splitting); the kernel handles depth 8,192 without trouble.
(3) What matters is the number of kernel reduction steps per term, not the size of the numbers: write
arithmetic as explicit `Nat.*` applications (each operator costs an instance unfolding, ≈ 15–20 µs) and
evaluate polynomials as exact big-integer expressions with one rounding instead of iterated rounded steps.
(4) Memory grows ≈ 0.04 MB per term within one declaration; separate declarations release it.
(5) A loop accumulator must enter each step once and be passed on only after a `match` has chosen the branch:
`cond (… r …) (r + t) r` passed unevaluated grows the kernel term exponentially (5.7 GB, `bad_alloc`).
A Bool loop must have its recursive call in tail position (`and (f (n+1)) (allS f n)`): the other order hits
"(kernel) deep recursion" at 4,096. `Nat.log2` is accelerated (2^3000 instant). No sharing of identical `|sin|`
evaluations between two loops in one declaration (measured: the second loop costs as much as the first).

