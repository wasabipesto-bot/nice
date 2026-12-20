# F12S, layer I: can Lean's kernel check the sinc/π ledgers? A feasibility study

Written 2026-12-20, from 16:33 UTC (first `date -u` on eventeo, 16:33:50) to 17:34 UTC (`date -u` 17:34:52 in the
call that wrote this file), by one designer, alone. It changes no file of `F12S/conj12s/`. All
Lean files are under `F12S/sketch/layerI/` and were compiled on eventeo in `~/research/f12s-layeri/`
(Lean v4.36.0, Mathlib v4.36.0 as built for `f12s-design5`; no `lake` command was run).

## The answer in short

**GO.** The rows can be checked by the kernel through a **proved checker**: a soundness theorem, proved once, says
"if a function on natural numbers returns `true` on (L, N, r, u₀), then the row's real-number inequality holds". Each
row is then closed by `decide +kernel`. That tactic is kernel evaluation with GMP-backed `Nat`, and the rows use only
`propext`, `Classical.choice`, `Quot.sound`. No `native_decide`, `implemented_by`, axiom or `sorry` is used.

* **Five real `c12_62` rows are proved** (table in §3): the smallest-margin case (1, 1, r = 1, u₀ = 0), at a ratio
  of 0.984061 to the origin term (1.6 % room), and four cases of other kinds: r = 5 with suppression, r = 24, the
  (1, 9) full-cost direction, and L = 2 with the wider window R₀ = 96. Each takes **25 to 29 s of wall time per
  compile, of which about 4.4 s is `import Mathlib`. The peak memory is 8.3 to 8.6 GB.** Each row includes the
  shared 4,096-term coefficient sums u and D₁ with their tails.
* **A `c12_55s` row was not proved.** Its statement compiles (`Row55s.lean`). The computational core of the
  'interior' row was evaluated by the kernel in **73.5 s at a 12.6 GB peak**, and its value reproduces the script
  (21,367 against 21,368 ppm). The soundness theorem for error bound (1) was not written (§3.3); I estimate it at
  2 legs.
* **Cost per ledger** (§4): `c12_62` takes 1 to 2.5 h of kernel time. `c12_64`, `c12_55s`, `c12_45` and `c12_69`
  take minutes to hours. `c12_63i` and `c12_67` take tens of hours. **`c12_68` (43,456 rows) takes about 180 to 480
  single-core hours**: it is an Anvil-sized batch, memory-bound at about 8 to 12 GB per process, unless the per-term
  cost is cut (§4.3).
* **Legs**: the evaluator for `c12_62` exists for one case (about 1,000 lines, built in this study). Checking all
  354 cases needs **2 more legs**: factor the shared sums out, then generate the cases and prove that they cover the
  ledger. Completing the ledger (the four direction rounds and the eight ±2 bounds) needs **2 to 3 more**. That is
  **about 7 to 8 legs from scratch**, against the kill threshold of 15.
* **Kill criteria**: a typical row takes 20 to 25 s of kernel time (the c12_55s probe 74 s), against the threshold
  of 10 minutes. The first ledger needs about 5 legs to its 354 cases (8 with its rounds), against the threshold of
  15. **Neither criterion is met, hence GO.**
* **Proof-producing arithmetic (`norm_num` per row) is a no-go for these ledgers.** It takes 137 ms for one sine
  enclosure (measured), and a `c12_62` row needs about 17,000 of them: about 40 min per row before any real-analysis
  glue. It is adequate only for `c12_32`/`c12_34`, which have a few dozen inequalities.

The evaluator discharges no hypothesis by itself. The analytic layers that reduce a field to its rows (the Fourier
argument, the tail lemmas, the bound H·H ≤ H₁·H₁ + (1 + .53kL)/M) stay separate work, as the requirement list says.

## 1. The rows as Lean propositions

### 1.1 `c12_62` (two-lifts `PROOF.md` §3, `check.py` `phases`): `Row62.lean`

One phase case (L, N, r, u₀) is the proposition `Case62 L N r u₀`:

```lean
def Case62 (L N r u : ℕ) : Prop :=
  ∀ uR D1R KR : ℝ, 0 ≤ uR → uR ≤ uU → 0 ≤ D1R → D1R ≤ D1U → 0 ≤ KR → KR ≤ KU →
    lhs62 L N r u uR D1R KR < wR * aR ^ 2
```

with, over Mathlib's `Real` (`Real.sin`, `Real.pi`, `Real.sqrt`), M = 10⁹:

* a = 1/2 − 1/M, T₀ = M/20 − 3, Y₀ = 2a/3, v = 1 − Y₀, Y = 1/(2π²a²), w = .08499, h = .015009;
* `xR n = |sin(π w n) sin(π h n)| / (π² h n²)`, the trapezoid coefficient;
* the **closed forms of the three series**: `uU = Σ_{n<4096} 2·xR(n+1) + 2/(π²h·4096)`,
  `D1U = Σ 2√(n+1)·xR(n+1) + 4/(π²h·64)` and `KU = 2Y(Σ_{j<64} 1/((j+1)√(j+1)) + 1/4)`. The hypotheses
  `uR ≤ uU` etc. are **the analytic tail lemmas, left as stated hypotheses** (the infinite series u, D₁, K are bounded
  by their closed forms);
* `H1 t = 2 sin²(πt/2)/(π²t²)` (1/2 at 0), the tent transform at a = 1/2;
* `Pz = (i − R₀)·d + v₀`, with d = r/gcd(k,r), v₀ = (k u₀ mod r)/gcd(k,r), R₀ = max(64, 32L+32);
* `qR` is the charge (10): 1 at full cost (P = 0, the three exceptional digit families through
  H₀ = lcm(r, σ|P|), or Δ ≤ 0), else min(1, (M/2T₀)² σ² d² r L³ / (M − r y² N³));
* `inner62 = (H1(P/d)·H1(kL − P/d) + (1 + .53kL)/M) · qR/√d`, with 0 at (k, j) = (0, 0);
* `lhs62 = C + D·√(r·max(L,N)) + tail + Σ_{k<33} wt(k) Σ_{i<2R₀+1} inner62`, where C and D are the §2 cost terms
  in u, D₁, K, `tail = Y/(πNL²32²) + (w+u)·2/(3π⁴a²(R₀ − 32L − 1)³)`, and wt(0) = w, wt(k) = 2·xR(kN).

This is the exact inequality the script tests, with real sines and π in place of its mesh table. What this layer
leaves to the analytic one is that the ledger row implies the paper's statement (7)/(10). That needs three things:
the series tails; the replacement of H(·)H(·) at a = 1/2 − 1/M by H₁·H₁ + (1 + .53kL)/M; and the k > 32, |j| > R₀
tail, whose closed form appears in `tail62`.

### 1.2 `c12_55s` (divisor-ranks `PROOF.md` §1 (1) and §5.3; `bounds.py` `cost`/`test`): `Row55s.lean` (compiled, not proved)

`Row d Q d₋ w h p c f μ` says that for all values of the seven series u, u₁, v, v₁, C, b₀, b₁ (nonnegative and
bounded by their closed forms `uU`, `u1U`, `CU`, `b0U`, `b1U`, which are the analytic hypotheses), with
a = dQ²/M, A = a^{1/4}, V = (a²80³/4)^{1/6}, U = min(V, (a³80⁶/27)^{1/8}) and M = 9·10¹²:

  A²[u₁(1−p)+v₁w] + √(M/d₋)·(w+u)(1−p+v)/(fM−1) + 2A[C + 2(b₀u₁+b₁u)] + Uuv + (V−U)u(b₂+2b₀) < μ.

Here b₂ is the exact maximum of y_l over 1 ≤ l ≤ 40. `CU` uses the script's central maximum
max_{0≤i≤25}(i²+n²)^{1/4}·yy_i, where yy₂₅ = 1/(25π) stands for every |l| ≥ 25 (an analytic lemma: y_l ≤ 1/(πl)
and (l²+n²)^{1/4}/l decreasing). `b0U` and `b1U` are the 50 positive blocks of 80 after the central 40, plus the
integral tails from t = 4040. The rows are `interior := Row 7 1 7 .50 .09 .43 .05 .00002 (.50 − .43)` and
`cross := Row 7 8 7 .06 .024 .03 .02 .00002 .03`. The other five rows are written the same way from the §5.3 table.

## 2. Mechanisms compared

**What Mathlib v4.36.0 offers** (checked by `#check` in compiled files): `Real.pi_gt_d20`/`Real.pi_lt_d20`, which
give 20 digits of π (Machin's formula is not needed); `Real.hasSum_sin` with `Antitone.tendsto_le_alternating_series`,
which make the degree-17 Taylor sum an upper bound of sin on [0, 2] (proved here in 30 lines); `Real.sin_bound`
(only |x| ≤ 1, degree 3, too weak) and `Complex.exp_bound'` (general, unused); `Real.sin_add_nat_mul_pi` and
`Real.sin_pi_sub` for the reduction. No interval-arithmetic library exists in it.

**Kernel arithmetic** (measured, `Speed*.lean`): `Nat` add, mul, div, mod, gcd, pow, ble and log2 run on GMP.
Structural recursion costs about 50 µs per step, and each arithmetic operation through the `HMul`/`HAdd` instances
adds about 13 µs (explicit `Nat.mul` halves a loop's cost). Raw `Nat.rec` with an accumulator hits "deep recursion" at
10⁵. **`Rat` in the kernel fails** (deep recursion on a 1,000-step loop): the checker must work in `Nat`, with
fractions as pairs and upward rounding by ceiling division.

| | (a) proved checker + `decide +kernel` | (b) proof-producing (`norm_num`, `positivity`, `nlinarith` per row) | (c) certificate-carrying checker |
|---|---|---|---|
| proved once | sin enclosure, H₁ bound, charge, sums, common part, the row theorem (≈ 1,000 lines for `c12_62`) | the same analytic facts as lemmas | as (a), plus "certificate ⇒ bound" lemmas (b^k ≥ x·S^k ⇒ x^{1/k} ≤ b/S; z ≥ each element ⇒ z ≥ max) |
| per row | one kernel evaluation: 7–11 s for the phase sum, plus 18 s for the shared sums unless factored out | ≈ 17,000 sine enclosures at 137 ms each (measured) plus the real-analysis glue per term: ≥ 40 min | the kernel only verifies inequalities; roots, maxima and argmax come from untrusted Python as literals |
| verdict | **chosen**: measured, standard axioms | no-go above a few dozen terms; fine for `c12_32`/`c12_34` | **recommended inside (a)** for the `c12_55s` family (roots, block maxima, the 4096×26 central maximum) and for `c12_68`'s precomputed tables |

The (a) design in detail:

* **π**: Mathlib's 20 digits, kept as two exact numerals; the low one is used in denominators.
* **|sin(πn/q)|**: reduced to sin(πs/q) with s = min(n mod q, q − n mod q) ≤ q/2, then bounded by the degree-17
  Taylor sum with the high π in the positive terms and the low π in the negative ones. The result is an exact
  fraction (`sinU`, about 45 GMP operations, error about 10⁻¹⁴); there is no mesh and no table.
* **H₁ and the trapezoid coefficients**: fractions built from `sinU` and the low π.
* **Square roots**: Newton's method in `Nat` with a *checked fallback* (`sqrtLo n := if s·s ≤ n then max 1 s else 1`,
  `sqrtUp` similarly). No proof about the algorithm is needed.
* **Each term**: rounded up at scale S⁴ = 10⁴⁸ by ceiling division. Sums are accumulator loops with a proved
  `sumTo_eq`. The final test is one `Nat` comparison against w a².

## 3. Validation by doing

### 3.1 Files

All under `F12S/sketch/layerI/`. The sha256 prefixes are those of the final versions.

| file | lines | role | sha256 |
|---|---:|---|---|
| `LayerSin.lean` | 186 | Taylor bound of sin, π brackets, `sinU`, `abs_sin_le_sinU` | `6dc6ae9b9179` |
| `Base.lean` | 158 | `cdiv`, `sumTo`, checked square roots, `H1`, `hatQ`, `H1_le` | `c421ff9b5bc0` |
| `C62Check.lean` | 84 | the `Nat` checker `check62` (no proofs) | `4f34848e3a81` |
| `Row62.lean` | 570 | the real statement `Case62`, the soundness theorem `row62`, `case62_of_check` | `42bbb85b9718` |
| `R62_*.lean` | 8 each | the five rows | below |
| `C55sProbe.lean`, `K55.lean` | 78, 7 | `c12_55s` cost probe (kernel evaluation, **no soundness**) | `5d73bd645e1c` |
| `Row55s.lean` | 58 | `c12_55s` row statement (compiled, not proved) | `833d0701c017` |
| `Speed.lean`, `Speed2.lean`, `KSqrt.lean`, `KCommon.lean`, `NormNumProbe.lean` | — | measurements | — |
| `compile.sh` | — | the compile wrapper: lock, `nice -n 10`, `timeout 900`, `date -u` inside the lock, peak RSS | — |

`compile.sh` runs `flock ~/research/pr-lean.lock nice -n 10 python3 …`, which runs
`timeout 900 lean -o build/F.olean src/F.lean` and prints the UTC start and end from inside the lock, the wall
seconds, and `ru_maxrss` of the child. eventeo has no `/usr/bin/time`.

### 3.2 The five rows (each file: one `decide +kernel` lemma, one `Case62` theorem, `#print axioms`)

| row (L, N, r, u₀) | kind | ratio to w a² (ppm; author / ref. A) | lines | wall time (UTC, inside lock) | peak RSS | axioms |
|---|---|---|---:|---|---:|---|
| (1, 1, 1, 0) | **smallest margin**, 1.6 % | 984,061 (989,243 / [983,530, 983,770]) | 8 | 25.1 s (17:18:22.76–17:18:47.81) | 8.33 GB | propext, Classical.choice, Quot.sound |
| (1, 4, 5, 2) | r = 5, suppression (10) active | 771,020 (771,811) | 8 | 25.5 s (17:19:01.53–17:19:27.00) | 8.35 GB | same |
| (2, 1, 1, 0) | L = 2, R₀ = 96 (6,369 terms) | 66,175 (66,257) | 8 | 28.5 s (17:19:32.52–17:20:01.03) | 8.64 GB | same |
| (1, 9, 1, 0) | exceptional direction, full cost | 945,771 (945,951) | 8 | 25.4 s (17:20:05.83–17:20:31.26) | 8.31 GB | same |
| (1, 1, 24, 23) | r = 24, d varies with k | 480,558 (not tabulated) | 8 | 27.3 s (17:26:07.93–17:26:35.20) | 8.36 GB | same |

* **Wall time** includes `import Mathlib`, which takes about 4.4 s and 6.5 GB on its own (`Probe` compile 4.3 s,
  6,489 MB). The kernel part is about 21 to 24 s per row; elaborating the `Case62` theorem takes milliseconds.
* **Serial kernel split** (`KSqrt.lean` with `Elab.async false`, 17:24:41–17:25:23): the phase sum alone takes
  7.15 s (L = 1, 4,257 terms, 1.7 ms per term) and 11.1 s (L = 2, 6,369 terms). The shared u takes 3.07 s and the
  shared D₁ 15.4 s, of which about 3 ms per term is the checked square root. K takes 0.15 s.
* **The soundness proof itself** (`Row62.lean`) compiles in 55 s. Together with `LayerSin` (16.5 s) and `Base`
  (6.2 s), that is a one-off cost.
* The author's ratios are tighter-or-equal in every case, as expected with exact sines instead of a mesh. On
  (1, 1, 1, 0) mine sits above referee A's interval (983,770) and below the author's (989,243).

**Engineering findings that a builder needs:**

1. **Do not discharge `1 ≤ L` side goals with `norm_num` in the application of the soundness theorem.** It made the
   elaborator evaluate the 6,000-term sum and fail with "maximum recursion depth". Pass `(by decide)` and explicit
   arguments (`@case62_of_check 2 1 1 0 chk …`).
2. **Wrap the row in a definition (`Case62`).** Two separately elaborated copies of
   `lhs62 2 1 1 0 … < …` took 15 s of `isDefEq` (the elaborator unfolded the Finset sums down to `Real.rec`), and a
   linter added another 30 s.
3. **`decide +kernel` must run in a separate lemma** (`chk_…`), not inline as an argument.
4. **Memory**: 8.3 to 8.6 GB per row compile on a 15 GB machine. One compile at a time on eventeo; a Mathlib-free
   checker module would save about 6 GB.

### 3.3 The `c12_55s` row: what was done, and what stopped it

`C55sProbe.lean` implements `cost` of `bounds.py` as a `Nat` upper bound. It uses the same `sinU`; the central
maximum takes one fourth root per n of max_i yy_i⁴(i²+n²) (squares instead of 106,496 fourth roots); k-th roots use
bisection. Its value for 'interior' is 21,367 ppm (the script gives 21,368) and for 'cross' 22,541 (script 22,542).
`K55.lean` proves `check55 … = true` for 'interior' by `decide +kernel`: **73.5 s of type checking, 78.2 s wall
(17:29:38–17:30:56), 12.6 GB peak, axioms `[propext]`.** No soundness theorem exists for this checker, so this is a
cost measurement, not a proved row.

**What stopped it**: time only, no technical obstacle. The missing soundness proof needs four pieces: k-th roots via
`Real.rpow` with checked certificates; Finset maxima bounded elementwise; the central maximum under the 1/(25π)
lemma; and the cast algebra of (1). That is about 400 to 500 lines, **2 legs**. Memory (12.6 GB of 15) means the
`c12_55s` family should move to a Mathlib-free checker module before it is built.

## 4. Extrapolation and verdict

### 4.1 Cost per ledger

Rows are from the requirement list; times per row are measured for `c12_62` and `c12_55s`, otherwise scaled from
1.7 ms per phase term and 4.5 ms per coefficient term (two sines).

| field | rows | time per row | kernel total |
|---|---:|---|---|
| `c12_62` | 354 (+ 4 rounds, 8 ±2 bounds) | 25 s as built; 8–12 s with the shared sums factored out (measured) | **2.5 h; 0.8–1.2 h factored** |
| `c12_64` | 865 + DP | ≈ 7 s (25 × 161 terms, ≈ `c12_62` L = 1) + 18 s shared once | ≈ 1.7 h |
| `c12_63i` | 19,720 + 2,826 | ≈ 8–12 s ("as `c12_62`") | ≈ 50–75 h |
| `c12_55s` | 7 | ≈ 75 s (probe, measured) | ≈ 9 min |
| `c12_45` | 3 + 9 rectangles | ≈ 75 s | ≈ 15 min |
| `c12_39` | (q, \|t\|) pairs, q ≤ 143, \|t\| ≤ 700, stop at first failure | 144-term sum ≈ 0.3–0.7 s | ≤ 40 h in the worst case (indicative) |
| `c12_67` | 2,666 + 7 | 8,192 products ≈ 15–40 s (indicative) | ≈ 11–30 h |
| `c12_68` | 43,456 | as `c12_67` | **≈ 180–480 h single core** |
| `c12_69` | 199 (+ 6,416 integer cases, `decide`-sized) | as `c12_67` | ≈ 1–2 h |

Every row fits in one compile well under ten minutes. The large totals are batches of independent files: they
parallelise perfectly, but each process needs about 8 to 12 GB.

### 4.2 Legs to `c12_62`'s 354 cases

| step | legs |
|---|---:|
| done in this study: `LayerSin` + `Base` + `C62Check` + `Row62` (≈ 1,000 lines, generic in (L, N, r, u₀)) | (≈ 3) |
| factor the shared sums out (prove `uN = literal` once; checker takes literals) and generate and run the 354 case files (1–2.5 h kernel) | 1 |
| coverage theorem: ∀ direction (L, N) of the ten, r ≤ cap, u₀ < r coprime, `Case62 L N r u₀` (finite enumeration over the 354 lemmas) | 1 |
| **subtotal to "354 cases kernel-checked"** | **≈ 5** |
| the four direction rounds (caps; the same ingredients plus √gcd(k, r)) and the eight ±2 progression bounds (two more trapezoid norms) | 2–3 |
| **whole `c12_62` ledger** | **≈ 7–8** |

### 4.3 The largest ledger, `c12_68`

43,456 rows at about 15 to 40 s each is about 180 to 480 single-core hours, which needs a batch on Anvil (the
user's spare units; 8 to 12 GB per process). Three measured levers would cut it by an estimated 3 to 10×:

* explicit `Nat.mul`/`Nat.add` in the hot loop (measured 2× on a loop);
* a Mathlib-free checker module (about 6 GB less per process);
* coefficient tables computed once and proved equal to literals, then consumed sequentially rather than recomputed
  per row.

Proof-producing tactics are out for it (§2). The row size of `c12_68` and `c12_67` was not measured here; the
requirement list read those proofs only in part.

### 4.4 Verdict against the kill criteria

* **Typical row**: 20 to 25 s of kernel time for `c12_62` (measured, five rows); 74 s for the `c12_55s` probe.
  The threshold is about 10 minutes. **Not met.**
* **Legs for the first ledger**: about 5 to its 354 cases, about 8 with its rounds. The threshold is about 15.
  **Not met.**
* **GO**, with mechanism (a), plus certificates (c) for roots and maxima.

### 4.5 What I could not determine

* **The `c12_55s` soundness**: not written (§3.3), so no `c12_55s` row is proved.
* **Row sizes of the fields read only in part** (`c12_63i`, `c12_67`, `c12_68`, `c12_69`, `c12_39`): the totals
  above are scaled, not measured.
* **Memory at scale**: whether the 12.6 GB of the `c12_55s` probe grows with larger rows.
* **The direction rounds of `c12_62`**: not built.
* **The analytic layers** (tails, the H-product replacement, the Fourier reduction) are untouched, by design.

## Rule log

* Lean compiled only on eventeo, in `~/research/f12s-layeri/` (its `lakefile.toml`, `lake-manifest.json`,
  `lean-toolchain` and `leanpath.txt` copied from `f12s-design5`), one file at a time. Each compile ran under
  `flock ~/research/pr-lean.lock`, `nice -n 10` and `timeout 900`, with UTC times from inside the lock in each
  compile's output; the first compile started 16:34:37 UTC and the last 17:32:42 UTC. The longest single compile
  was 78.2 s.
* No `lake` command was run (no `lake update`, no `lake exe cache get`, no build of Mathlib). No `pkill` or
  `pgrep -f` was used, and `~/research/keep-up.*` was not touched.
* On ivory: reading and writing files, plus small file-editing snippets. Nothing was written under `/tmp` or
  `/dev/shm`, and no compilation or computation ran there. The contributed scripts were read, not run: the probe was
  checked against the numbers they print in `PROOF.md`.
* No file of `F12S/conj12s/` was changed. Nothing was pushed. No `native_decide`, `implemented_by`, axiom or `sorry`
  appears in the proved files (`LayerSin`, `Base`, `C62Check`, `Row62`, `R62_*`). `Row55s.lean` contains
  definitions only, and `C55sProbe`/`K55` are a measurement.
* Left on eventeo: `~/research/f12s-layeri/` (sources, `build/` with 22 files, logs). At the end nothing of mine
  was running on eventeo or ivory.
