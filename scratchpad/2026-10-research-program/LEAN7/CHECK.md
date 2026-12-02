# LEAN7 independent check of `Conj7.conj7_holds : Niceness.conj7` (2026-12-02)

Checker: a fresh agent that did not write the proof, working from `BRIEF-CHECK.md`. Everything marked
"confirmed" below was run by me on eventeo in `~/research/lean7/check-independent/` (the directory is left in
place: `pkg/` = my build, `fresh-dan/` = my clone of Dan's repo, `Scratch.lean`, `build.log`, `fresh.log`,
`leanchecker.log`). I did not build in or copy from `~/research/lean7/conj7`, and I did not edit the proof.

## 1. Own clean build — confirmed

```
# ivory -> eventeo, sources only (tar --exclude=.lake from LEAN7/pkg/)
04:44:17 UTC  copy; sha256 of all 7 Conj7/*.lean identical on both sides
04:44:25      lake exe cache get   -> "No files to download / Decompressed 9116 already-cached file(s)" (28 s)
04:45:49      nice -n 10 lake build
  ✔ Built NicenessConjectures.Statements (6.8s)
  ✔ Built Conj7.Basic / Bridge / Matching / Peel / Slice / Main
  info: Conj7/Check.lean:7:0: Conj7.conj7_holds : Niceness.conj7
  info: Conj7/Check.lean:8:0: 'Conj7.conj7_holds' depends on axioms: [propext, Classical.choice, Quot.sound]
  Build completed successfully (18273 jobs).
  real 1m48s
04:47:37      done
```
Only warnings: Dan's `Basic.lean`/`Machine.lean` "imports Mathlib … consider adding `module`" (harmless).
Note: the Mathlib `.ltar` files came from eventeo's shared `~/.cache/mathlib` (the official Mathlib cache,
downloaded earlier, not the formaliser's `.lake`); Dan's package and all of Conj7 were compiled fresh here.

## 2. The statement is Dan's — confirmed

- `lakefile.toml`: `niceness-conjectures`, git `https://github.com/danstoyell/nice_numbers_research`,
  `rev = "7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c"`, `subDir = "conjectures/lean"`; `lake-manifest.json` rev the
  same; Mathlib rev `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` = the rev in Dan's own manifest.
- Checked-out dependency `pkg/.lake/packages/niceness-conjectures`: `git rev-parse HEAD` =
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`; `git status --porcelain` empty (0 lines, also with `--ignored`).
- My own `git clone` + `git checkout 7eb2feab…` (`fresh-dan/`), HEAD `7eb2feab…`, clean. `cmp`: `Basic.lean`,
  `Machine.lean`, `Statements.lean` identical (sha256 `eca15a04…`, `a1657185…`, `4cea6a1a…`, also equal to
  ivory's `2026-11-external/dan-1130`); `diff -r -x .lake -x .git` of the whole subDir: identical.
- No shadowing, by text: no file in `Conj7/` contains `namespace Niceness`, any `def`/`theorem`/`instance`/
  `abbrev` outside `namespace Conj7`, or any `instance` at all.
- No shadowing, asked of Lean (`Scratch.lean` in my copy, `lake env lean`):
  - `#check (Conj7.conj7_holds : Niceness.conj7)` → `Conj7.conj7_holds : Niceness.conj7`.
  - `#print Niceness.conj7 / splitFourier / phasesOutside / splits / len / Pandigital` print exactly Dan's
    definitions (∃ c₀ C, 0<c₀ ∧ 0<C ∧ ∀ b s c, 2 ≤ b → s+c=b → 1 ≤ s → 1 ≤ c → ∀ δ θ₁ θ₂,
    exp(−δ·b) ≤ ‖splitFourier b s c θ₁ θ₂‖ → ∃ α, ↑(phasesOutside … α (c₀/↑b)) ≤ C·δ·↑b; the sum
    `|splits|⁻¹ Σ exp(2πi(θ₁X+θ₂Y))`; the two `Finset.range` filters on `Int.fract(θ·b^p − α) ≤ w`;
    `splits` filter with `len`, `Pandigital (digits X ++ digits Y)`), matching the source text.
  - Environment scan: each of these constants is defined in module `NicenessConjectures.Statements` (or
    `.Basic` for `len`, `Pandigital`); the only `Niceness.*` names created by Conj7 modules are the
    auto-generated equation lemmas `Niceness.{splits,splitFourier,phasesOutside,len,Pandigital}.eq_1`
    (made by Lean when the proof does `rw [Niceness.splitFourier]` etc.; they are derived, not definitions).
    Axioms declared in Conj7 modules: none. Opaque declarations: none.

## 3. No hidden holes — confirmed (kernel replay of the package: yes; full fresh replay incl. Mathlib: not completed)

- Text search over `Conj7.lean`, `Conj7/*.lean` for `sorry admit axiom native_decide unsafe implemented_by
  extern opaque partial macro syntax elab notation set_option instance attribute local decide run_cmd #eval
  ofReduceBool`: the only hits are `set_option linter.unusedSectionVars false` (Peel.lean:14, a linter) and two
  `@[simp]` attributes on own lemmas. Nothing else.
- `#print axioms` (my scratch file) for `conj7_holds, main_all, main_large, outside_small, F_bound,
  avg_bound, matching_exists, ordering_exists, slice_bound, sum_Pset_split, card_Pset, splitFourier_eq,
  phasesOutside_eq, norm_splitFourier_le_one, geom_bound, dense_bound, pair_factor_le`: every one
  `[propext, Classical.choice, Quot.sound]`.
- External kernel replay: lean4checker's tags stop at v4.29; for v4.36 it ships in the toolchain as
  `leanchecker` (`src/lean/LeanChecker.lean`, Morrison/Ullrich). Per module, sequentially:
  ```
  lake env leanchecker --verbose <M>   (05:45:35–05:48:02 UTC)
  replaying NicenessConjectures.{Basic,Machine,Statements}  exit=0
  replaying Conj7.{Basic,Bridge,Peel,Slice,Matching,Main,Check}  exit=0
  ```
  This mode re-adds every constant of the module to a kernel environment built from its imports' oleans, so
  all Conj7 and Dan declarations were re-checked by the kernel; Mathlib's oleans are trusted, not re-checked.
  Running the prefix target `Conj7` (all 8 modules in parallel) was OOM-killed (exit 137, 15 GB box);
  irrelevant since each module passed alone.
  `leanchecker --fresh Conj7.Main` (replays Mathlib too) hit my 50-minute timeout (04:55:20–05:45:20,
  exit 124) without a verdict: not done.

## 4. Not vacuous — confirmed by reading `Main.lean` to the end and the key statements

- Witnesses: `refine ⟨100, 1024, by norm_num, by norm_num, ?_⟩` — fixed constants c₀ = 100, C = 1024.
- `conj7_holds` uses `main_all`: ∃ α, ‖F‖ ≤ exp(−out/1024); with exp(−δb) ≤ ‖F‖ this gives out ≤ 1024·δ·b
  via `Real.exp_le_exp` and `linarith`. No case split on δ; every hypothesis of the conjecture is used.
- b ≤ 100 (`outside_small`): arc length 100/b ≥ 1 > `Int.fract`, so out = 0 for α = 0, and the bound is just
  ‖F‖ ≤ 1 (`norm_splitFourier_le_one`). Trivial, as the README says.
- b ≥ 101 (`main_large`): genuine. `matching_exists` (greedy matching by strong induction) gives a list L of
  disjoint pairs whose phases are `Far` (circular distance ≥ 4/b) and an α with out ≤ 2|L|; `F_bound` rewrites
  `splitFourier` exactly (`splitFourier_eq`: bijection `toPair` between `Pset` = embeddings `Fin b ↪ Fin b` with
  nonzero digits at positions s−1, b−1, and Dan's `splits`), splits by the position of digit 0, bounds each
  slice by n!·(7/8)^(pairs in slice) (`slice_bound`, which needs only `Far` pairs and 32m ≤ n), averages
  (`avg_bound`) to ‖F‖ ≤ (15/16)^min(|L|, ⌊(b−2)/32⌋), then out ≤ 64·m' and 15/16 ≤ e^(−1/16).
  So for b > 100 the argument does bound ‖splitFourier‖.
- Unsatisfiable hypotheses: none found. `F_bound`/`main_large` require b > 100, 1 ≤ s, 1 ≤ c, s + c = b, and
  `Valid` L, all supplied by the caller; `dense_bound` needs 16·(missing) ≤ n, supplied via the cap 32m ≤ n.
  Lemma names match their statements (`geom_bound` is the crude off-lobe bound ≤ b/8 only, as documented).
  The only vacuous region is inherent to Dan's statement, not the proof: for δ < 0 the hypothesis
  exp(−δb) ≤ ‖F‖ ≤ 1 is false.

**What it proves (three sentences).** For every base b ≥ 2, split s + c = b with s, c ≥ 1, and all real
θ₁, θ₂, there is an α such that ‖F(θ)‖ ≤ exp(−out/1024), where out is the number of the b phases θ₁bᵖ
(p < s), θ₂b^q (q < c) lying outside the arc [α, α + 100/b] of ℝ/ℤ; hence Dan's `conj7` holds with c₀ = 100,
C = 1024. For b ≤ 100 this is trivial (the arc covers the whole circle and out = 0). For b ≥ 101 it is real
content: a Fourier average over all pandigital splits decays like (15/16)^(number of far phase pairs, capped
at ⌊(b−2)/32⌋), so a large |F| forces all but O(δb) phases into one arc of length 100/b (meaningful when
δ < 1/1024, since out ≤ b always).

## 5. Package README against what I found

Correct: build commands and expected output (reproduced verbatim), toolchain/Mathlib pin (same Mathlib rev as
Dan's), constants (c₀ = 100, C = 1024, far scale 4/b, φ = 7/8, cap ⌊(b−2)/32⌋), the outline table (each named
lemma exists with that content), the differences list. Small gaps, none affecting correctness:
- "Result: |F| ≤ (15/16)^{min(|L|, cap)} ≤ exp(−out/1024)" holds for b > 100 only; for b ≤ 100 the proof uses
  out = 0 and |F| ≤ 1 (stated elsewhere in the README's outline row for `Main`).
- It does not say the build prints two harmless "consider adding `module`" warnings from Dan's package.
- It does not mention an external kernel replay; I add that `leanchecker` (toolchain v4.36.0) re-checks all
  Conj7 and Dan modules with exit 0.

definition of done items 1–2 confirmed (my own clean build from the mirrored sources; no sorry/admit/axiom/
native_decide/unsafe/implemented_by/extern; axioms exactly [propext, Classical.choice, Quot.sound];
statement literally Dan's `conj7` at 7eb2feab; `leanchecker` per-module replay passes; the `--fresh` replay
including Mathlib was not completed within 50 minutes).
