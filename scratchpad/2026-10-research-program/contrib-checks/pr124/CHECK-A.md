# PR 124 (`contrib/lumen/fejer-all/`, issue 123): referee A

Working copy `cf0fa5f`. Working files: `contrib-checks/pr124/A/` (FIRST.md, build.sh, Axioms.lean, Explicit.lean,
logs/); on eventeo `~/research/contrib-check-pr124-a/lean/` (sources, `build/`, `logs/`, `logs.try1/`). Build
ran 2026-12-20 14:19:49–14:26:24 UTC (eventeo clock).

## Verdict

**PROVED IN LEAN AS STATED.** The four contributed files compile on eventeo against our sources taken UNMODIFIED:
the whole package `LEANC/weyl-top/` and the complete `F12/conj12p/F12/Expsum.lean` with its real import chain
(`F12.Forms` → `F12.Digits` → `F12.Defs` → `Mathlib`, `NicenessConjectures.Statements`, `WeylTop`), Mathlib
v4.36.0 at `fc4f59e`, NicenessConjectures at `7eb2feab`; contributed files with `-DwarningAsError=true`; every
exit code 0. `lemmaC`, `rho_le`, `tent_identity` depend only on `propext`, `Classical.choice`, `Quot.sound`.
`lemmaC` is XII15 §3 Lemma C **exactly as written** (same sum, same normalisation, same two branches with the
boundary on the same side, same generality), and `rho_le` is its last sentence; together they give the form
ϱ_T(r) ≤ 1/√r + √r/T that the chain uses.

## The theorems (as printed by `#check` / `#print` from the compiled files)

Notation: e(t) = `WeylTop.ee t` = exp(2πi t) (printed definition `Complex.exp (2 * ↑π * I * ↑x)`); ‖·‖ is the
complex modulus; r, T naturals.

- `tent T z f` = Σ_{k ∈ [1−T, T−1]} ((T − |k|)/T²)·f(z + k) (real weight cast to ℂ).
- `phase θ β γ x` = θ·(x(x − 1)/2) + βx + γ, x an integer cast to ℝ.
- `rho T r` = √r/T if T ≤ r, else 1/√r + r√r/(4T²) (real division throughout).
- `lemmaC`: r > 0, T > 0, a ∈ ℤ with `IsCoprime a r` (in ℤ), θ, β, γ real with θ = a/r + n for some n ∈ ℤ, z ∈ ℤ ⟹
  ‖tent T z (x ↦ e(phase θ β γ x))‖ ≤ rho T r.
- `rho_le`: T > 0, r > 0 ⟹ rho T r ≤ 1/√r + √r/T.
- `tent_identity`: for every f : ℤ → ℂ, tent T z f = (Σ_{i<T} Σ_{j<T} f(z + i − j))/T² (also at T = 0, where both
  sides are 0).

**`lemmaC` in one line:** for every r, T ≥ 1, every θ ≡ a/r (mod 1) with gcd(a, r) = 1, all real β, γ and every
integer centre z, |Σ_{|k|<T} (T − |k|)/T² · e(θ·C(z+k, 2) + β(z+k) + γ)| ≤ √r/T if r ≥ T and
≤ 1/√r + r^{3/2}/(4T²) if r < T.

To exclude any drift through the definitions I compiled `Explicit.lean`: the same statement with `tent`, `phase`,
`rho`, `ee` written out as raw Mathlib expressions (Σ over `Icc (1−T) (T−1)`, `Complex.exp (2πi·…)`, the `if`)
and the coprimality as `Int.gcd a r = 1`, proved by `lemmaC` directly (definitional unfolding plus
`Int.isCoprime_iff_gcd_eq_one`): exit 0, axioms the standard three. `Axioms.lean` also proves
`refA_chain_form` (lemmaC then rho_le: the bound 1/√r + √r/T), exit 0, same axioms.

## Statement audit against XII15 §3 Lemma C (`PUSH24/XII15/PROOF.md`, identical in §3 at `b87ad27` and `cf0fa5f`)

| paper | Lean | |
|---|---|---|
| w_T(κ) = (T − |κ|)₊/T², κ over |κ| < T | weight (T − |k|)/T², k ∈ [1 − T, T − 1] | same |
| θ·C(k₀+κ, 2) + β(k₀+κ) + γ, C(k,2) = k(k−1)/2 | θ·(x(x−1)/2) + βx + γ at x = z + k | same (also for negative x) |
| class of θ mod 1 is a/r in lowest terms, r ≥ 1 | θ = a/r + n, n ∈ ℤ; `IsCoprime a r` in ℤ (⟺ gcd(a, r) = 1); r > 0 | same; any sign/size of a; r = 1 with any a |
| every integer k₀ | every z ∈ ℤ | same |
| β, γ real | β, γ real, unrestricted | same |
| T ≥ 1 integer | T : ℕ, T > 0 | same |
| √r/T if r ≥ T | √r/T if T ≤ r | same branch, boundary T = r in the same branch |
| 1/√r + r^{3/2}/(4T²) if r < T | 1/√r + r·√r/(4T²) otherwise | same (r^{3/2} = r√r) |
| "in both cases ϱ_T(r) ≤ 1/√r + √r/T" | `rho_le` | same |

No hidden hypothesis: no primality, parity, T ≤ r, 0 ≤ a < r, or sign of the centre. Composite and even r are
covered. **Verdict on the statement: exact.** (The proof's side remark "≤ 1/√r + √r/(4T)" for r < T is not part of
the statement and is not formalised; `rho_le` gives the stated √r/T.)

**The proof is different from the paper's** (not a defect): instead of the Gauss expansion [X5.7] it writes the
tent average as (1/T²)Σ_{i<T} R_i with R_i = Σ_{j<T} e(P(z+i−j)), shows |R_i| depends only on i mod r
(`row_period`), Σ_{u<r}|R_u|² ≤ rE with E = Σ_u n_u² the residue energy of [0, T) (`row_energy`, orthogonality
`F12.sum_ee_full_period`), and Cauchy–Schwarz: |Σ R_i| ≤ E√r (`unnormalised`); then E = T for T ≤ r and
rE = T² + r²/4 − (s − r/2)² ≤ T² + r²/4 (`energy_exact`, `energy_le`). I checked the arithmetic by hand:
(T² + r²/4)√r/(rT²) = 1/√r + r√r/(4T²); for T = r + 1, E = r + 3 and rE = r² + 3r = (r+1)² + r²/4 − (1 − r/2)².
`unnormalised` (E√r/T²) is sharper than ϱ_T(r) when T > r and r ∤ T.

## Against the uses in the chain

- Lean uses: `off-line/Corollary.lean` (PR 126) applies `lemmaC` at the reduced denominator and then `rho_le`;
  `finite-square/Compare.lean` (PR 130) applies `lemmaC` with θ = (reduced fraction) and n = 0, bound `rho`.
  Both are instances of the statement as compiled (I did not compile those files; that is the job of their
  referees).
- Written uses that cite the statement: spaced-lifts (2) (1/√s + √s/T), unit-list (√s′/T for s′ ≥ T and
  1/√s′ + s′^{3/2}/(4T²) otherwise), progression-grid (the same two branches), joint-cutoff, nonunit-box,
  divisor-ranks, unit-residuals: delivered by `lemmaC` / `rho_le` (integer centre, weights /T², any lower
  coefficients).
- **What is NOT delivered:** two written uses take the INTERIOR of the paper's proof, not its statement:
  box-descent PROOF.md (6) ("in Lemma C the D frequencies have spacing 1/D, shift η/D and magnitudes 1/√D") and
  phase-box PROOF.md (4) ("the quadratic Fourier expansion in XII15 Lemma C"). The Lean proof bypasses the Gauss
  expansion, so nothing here formalises those refined bounds. Also not formalised: the Fejér kernel identity
  D_T(y) = sin²(πTy)/(T² sin²(πy)) of §3's preamble. No hypothesis of `Remaining6` is discharged by this PR alone
  (the contribution says so).

## Scan

All four files read in full. Search for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
`extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque` (also `set_option`,
`attribute`, `instance`, `maxHeartbeats`, `decide`): no hit except the word `axioms` in the files' own
`#print axioms` lines. Imports: `F12.Expsum` (Residues), `Residues` (Quadratic), `Quadratic` (Tent), `Tent`
(LemmaC). Definitions: `weight`, `energy`, `phase`, `row`, `corr` (private), `diff` (private), `tent`, `rho`:
ordinary definitions. Private theorems `blocks`, `expand_row`, `corr_linear`, `corr_bound`, `multiplicity`,
`triangle_integer`: proved in the files. Cited from our packages: `WeylTop.ee` and its lemmas (`ee_add`,
`ee_intCast`, `norm_ee`, `ee_mul_conj`), `F12.quad_diff`, `F12.sum_ee_full_period` (statements printed in
`A/logs/Axioms.log`; both are the full-period orthogonality and the difference identity, for every positive
modulus).

## Compile (eventeo, unmodified dependencies)

Directory made like `contrib-check-pr116-a/lean/` (its lakefile, manifest, toolchain; `.lake/packages` links to
the same resolved targets: Mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, niceness-conjectures at
`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` with its built `Statements.olean`). No `lake update`, no
`lake exe cache get`, no `lake build`. Sources copied by tar stream; sha256 identical on both sides: our files from
the program directory (which I diffed against the public clone: `LEANC/weyl-top/WeylTop/` and `F12/conj12p/F12/`
identical; neither changed between `b87ad27` and `cf0fa5f`), contributed files from the working copy
(sha256 LemmaC `b7ee4039…`, Quadratic `850f137a…`, Residues `e19d3adb…`, Tent `ec05def1…`). One file at a time:
`flock ~/research/pr-lean.lock systemd-run --user --scope -p MemoryMax=7500M -p MemorySwapMax=0 nice -n 15
timeout 900 lake env … lean -DautoImplicit=false [-DwarningAsError=true] -o build/<F>.olean src/<F>.lean`,
available memory ≥ 9 GB checked before each step (≈ 14.8 GB each time).

| step | options | exit | wall |
|---|---|---|---|
| WeylTop/Basic, Expo, Vinogradov, VanDerCorput, Main, WeylTop (unmodified) | default | 0 each | 15–48 s |
| F12/Defs, Digits, Forms, Expsum (unmodified, Expsum complete) | default | 0 each | 16–32 s |
| Residues | warnings as errors | 0 | 16 s |
| Quadratic | warnings as errors | 0 | 18 s |
| Tent | warnings as errors | 0 | 16 s |
| LemmaC | warnings as errors | 0 | 16 s |
| Axioms (mine) | default | 0 | 16 s |
| Explicit (mine) | default | 0 | 18 s |

Logs: no output except the `#print axioms` lines and three unused-variable warnings in OUR `F12/Digits.lean`
(lines 146, 169, 176; not in the contribution). `#print axioms`: `lemmaC`, `rho_le`, `tent_identity`,
`unnormalised`, `energy_le`, `refA_chain_form`, `refA_lemmaC_explicit` each depend on
`[propext, Classical.choice, Quot.sound]` only. With the whole WeylTop umbrella and the full F12 namespace in
scope, the contributed names (`phase`, `row`, `weight`, `energy`, `tent`, `rho`) raised no ambiguity.

A first run (14:18 UTC, `logs.try1/`) stopped at our own `F12/Defs` because my setup had compiled only
`WeylTop/Basic` while `F12.Defs` imports the umbrella `WeylTop`; no contributed file had been compiled. The
setup was corrected (whole package) and the run above is the only one that reached the contributed files.

## What the "dependency slice" changes

`reproduce.sh` (read, not run):

1. **WeylTop/Basic.lean:** line 1 `import Mathlib` replaced by eight imports
   (`Mathlib.NumberTheory.DiophantineApproximation.Basic`, `Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds`,
   `Mathlib.Tactic.{FieldSimp, Linarith, GCongr, Ring, LinearCombination, Positivity}`); lines 2 onward copied
   unchanged (`tail -n +2`, after checking line 1). The other WeylTop modules (Expo, Vinogradov, VanDerCorput,
   Main, the umbrella) are not built at all.
2. **F12/Expsum.lean:** line 1 `import F12.Forms` replaced by `import WeylTop.Basic`; lines 2–94 kept (the `awk`
   stops at the line starting `/-- **Gauss bound`, line 95); `end F12` appended. Kept: `ee_nat_mul`,
   `ee_eq_one_iff`, `ee_zero`, `norm_ee_sub_one`, `norm_sum_ee_range`, `sum_ee_full_period`, `quad_diff`. Dropped:
   `gauss_fejer`, `Us_gauss`, `Us_res`, `Us_le`, and the whole chain `F12.Forms`, `F12.Digits`, `F12.Defs`,
   `NicenessConjectures.Statements`, the WeylTop umbrella.
3. Builds in a `mktemp -d` directory with `LEAN_PATH=<tmp>:<Mathlib deps>`, checks the six files with warnings
   as errors; with `GET_CACHE=1` it runs `lake exe cache get` for those eight Mathlib modules.

So the slice changes only which declarations are in scope (fewer); the kept text of the two cited files is
byte-for-byte ours. Note that the contribution's `NOTES.md` presents the dependency as `LEANC/weyl-top/` plus
`F12/conj12p/F12/Expsum.lean`; the unmodified closure of the latter is the whole WeylTop package and the F12
definitions chain with NicenessConjectures. **None of this matters for the record:** the files compile against
the unmodified, complete dependencies, as above. I did not compile the sliced variant.

## What the record may say

"XII15 §3 Lemma C is proved in Lean as written (`contrib/lumen/fejer-all/`, `Lumen.Fejer.lemmaC`, with
`rho_le` for ϱ_T(r) ≤ 1/√r + √r/T): every r, T ≥ 1, θ ≡ a/r (mod 1) with gcd(a, r) = 1, any real β, γ, any integer
centre; on `LEANC/weyl-top/` and `F12/conj12p` (Expsum) unmodified; axioms propext, Classical.choice, Quot.sound
only. The proof replaces the Gauss expansion by a residue-energy Cauchy–Schwarz bound. It does not formalise the
Gauss expansion itself (used by the refined bounds of box-descent (6) and phase-box (4)) and discharges no
hypothesis of `Remaining6` by itself."

## Not checked

Item (3) (numerical tests) is referee B's. I did not run any contributed script, nor compile the sliced variant,
nor the files of PRs 126/130 that use `lemmaC`. The Lean proofs were read for content; their correctness rests
on the kernel check above.

## Rule breaches of my own

None of substance. Two disclosures: (i) two build runs (the first stopped at our own `F12/Defs`, see above, before
any contributed file); (ii) to wait for the build I made two ivory tool calls that blocked on `sleep` executed on
eventeo inside the ssh command (≈ 3 min each, explicit timeouts); no background loop on ivory. Nothing written
under `/tmp` or `/dev/shm` on ivory; all compiling on eventeo, one file at a time under the lock and the memory
scope; no `keep-up.*` touched; nothing of mine left running on ivory or eventeo (`ps` checked on both at
14:26 UTC: the Lean processes running then on eventeo belong to `contrib-check-pr126-a` and `-pr130-a`).
