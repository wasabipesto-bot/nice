# PR 116 (`contrib/lumen/quadratic-inverse/`, issue 115): referee A

Working copy `b87ad27`. Working files: `contrib-checks/pr116/A/` (FIRST.md, build.sh, Axioms.lean); on eventeo
`~/research/contrib-check-pr116-a/lean/` (sources, `build/`, `logs/`). Build ran 2026-12-20 05:17:15–05:18:35 UTC.

## Verdict

**PROVED IN LEAN AS STATED.** All four contributed files compile on eventeo against `WeylTop.Basic` and
`WeylTop.VanDerCorput` taken UNMODIFIED from our package `LEANC/weyl-top/` (Mathlib v4.36.0 at `fc4f59e`, the
contribution's pin), the contributed files with `-DwarningAsError=true`, every exit code 0. Each of the five
public theorems depends only on `propext`, `Classical.choice`, `Quot.sound`. `spacing` is equation (2) of C10.3
§2 (with zero tolerance additionally allowed), and `c10_3_eq3` is equation (3) of C10.3 §2 exactly: same
hypotheses, same single q for both coefficients, same constants 32, 2⁸, 2¹², threshold 2¹⁴/d⁴. It is the form
C10.3 §3 uses.

## The five theorems (as printed by `#check` from the compiled files)

Notation: ‖t‖ = `WeylTop.distInt t` = |t − round t|; e(t) = `WeylTop.ee t` = exp(2πi t); |·| of a complex
sum is Lean's norm; Σ_{x<N} is `Finset.range N` (x = 0, …, N − 1); N, M, H, q are naturals, A, B, β, d, η, ε real.

1. `spacing`: 0 < η ≤ 1, 0 ≤ ε ≤ η/32, H ≥ 16/η, and #{1 ≤ i ≤ H : ‖iβ‖ ≤ ε} ≥ ηH ⟹ ∃ q, 1 ≤ q ≤ 8/η,
   ‖qβ‖ ≤ 16ε/(ηH).
2. `leading`: N ≤ M, 0 < d ≤ 1, M ≥ 512/d⁴, |Σ_{x<N} e(Ax² + Bx)| ≥ dM ⟹ ∃ q, 1 ≤ q ≤ 32/d², q ≤ M,
   ‖2qA‖ ≤ 256/(d⁴M²).
3. `linear_transfer`: for every q ≤ M (q = 0 allowed, then trivial), N ≤ M, d > 0, M > 0 and the same
   lower bound on the sum ⟹ ‖2qB‖ ≤ q/(dM) + 12M‖2qA‖.
4. `quadratic_inverse`: hypotheses of `leading` ⟹ ∃ one q, 1 ≤ q ≤ 32/d², ‖2qA‖ ≤ 256/(d⁴M²) and
   ‖2qB‖ ≤ 3104/(d⁴M).
5. `c10_3_eq3`: as 4 with M ≥ 2¹⁴/d⁴ ⟹ ∃ one q, 1 ≤ q ≤ 32/d², ‖2qA‖ ≤ 2⁸/(d⁴M²), ‖2qB‖ ≤ 2¹²/(d⁴M).

The printed definitions: `WeylTop.ee x = Complex.exp (2 * π * I * x)`, `WeylTop.distInt x = |x − round x|`.
Mathlib's `round` rounds halves up; at a half-integer |x − round x| = 1/2 either way, and `distInt_le` (in the
unmodified Basic) gives minimality over all integers, so `distInt` is exactly ‖·‖. `ee` is exactly e(·).

## Scan

All four files read in full. Search for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
`extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque` (also `set_option`,
`attribute`, `instance`): no hit except the word `axioms` in the files' own `#print axioms` commands (one per
public theorem). Imports: `WeylTop.VanDerCorput` (Spacing, Prefix), `Spacing` (Leading), `Leading`, `Prefix`
(Inverse). One `private noncomputable def weight` (a complex-valued weight, ordinary definition). Private
helper theorems: `pack`, `first_return`, `count_returns`, `many_shifts`, `upper_chord`, `abel`, `boundary`,
`variation`, `weighted_bound`; none is an assumption, all are proved in the files.

## Compile (eventeo, unmodified dependencies)

Directory made like `contrib-check-pr46-a/lean/` (its lakefile, manifest, toolchain copied; `.lake/packages`
links to the same resolved targets; Mathlib there is at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`). No
`lake update`, no `lake exe cache get`, no `lake build`. One file at a time, each as
`flock ~/research/pr-lean.lock systemd-run --user --scope -p MemoryMax=7500M -p MemorySwapMax=0 nice -n 15
timeout 900 lake env … lean [-DwarningAsError=true] -o build/<F>.olean src/<F>.lean`, available memory ≥ 9 GB
checked before each step (it was ≈ 15 GB). Dependencies copied by tar stream from the program directory's
`LEANC/weyl-top/WeylTop/`; the copies are byte-identical (sha256 `17e58b49…` Basic, `322cdc25…` VanDerCorput);
the program-directory package is identical to the public clone's `LEANC/weyl-top/WeylTop/`, and the public
clone's `LEANC/weyl-top/` has no diff between the cited revision `f6eefa85…` and `b87ad27`. Contributed files
byte-identical to the working copy (sha256 checked on both sides).

| step | options | exit | wall |
|---|---|---|---|
| WeylTop/Basic (unmodified, `import Mathlib`) | default | 0 | 35 s |
| WeylTop/VanDerCorput (unmodified) | default | 0 | 6 s |
| Spacing | warnings as errors | 0 | 7 s |
| Leading | warnings as errors | 0 | 8 s |
| Prefix | warnings as errors | 0 | 6 s |
| Inverse | warnings as errors | 0 | 6 s |
| Axioms (mine: `#check`, `#print` of the definitions, `#print axioms` of the five) | default | 0 | 5 s |

Logs: no output except the expected `#print axioms` lines; no warning, no error, no `sorry`.
`#print axioms` (my file and the files' own): each of `spacing`, `leading`, `linear_transfer`,
`quadratic_inverse`, `c10_3_eq3` depends on `[propext, Classical.choice, Quot.sound]` only.

## What the "narrowed import" changes

`reproduce.sh` (read, not run) makes a temporary copy of `WeylTop/Basic.lean` whose first line `import Mathlib`
is replaced by eight imports (`Mathlib.NumberTheory.DiophantineApproximation.Basic`,
`…Analysis.SpecialFunctions.Trigonometric.Bounds`, `Mathlib.Tactic.{FieldSimp, Linarith, GCongr, Ring,
LinearCombination, Positivity}`); it checks that line 1 is exactly `import Mathlib` and copies lines 2 onward
unchanged (`tail -n +2`). `VanDerCorput.lean` is copied unchanged. So it changes only which Mathlib modules are
in scope while Basic is elaborated; definitions, statements and proofs are textually the same, and a smaller
import can only remove declarations, not alter the meaning of the ones used. The script also runs
`lake exe cache get` for those modules when `GET_CACHE=1`, and builds in a `mktemp -d` directory. **None of this
matters for the record:** the four files compile against the unmodified `Basic.lean` (full `import Mathlib`),
as above. I did not compile the narrowed variant (not needed).

## Statement audit against C10.3 §2 (`contrib/lumen/half-353/PROOF.md`)

**(2).** Written: ‖lβ‖ ≤ ε at ≥ ηH integers 1 ≤ l ≤ H, 0 < η ≤ 1, H ≥ 16/η, 0 < ε ≤ η/32 ⟹ some 1 ≤ q ≤ 8/η
with ‖qβ‖ ≤ 16ε/(ηH). `spacing` has exactly these hypotheses except ε ≥ 0 in place of ε > 0 (a strengthening;
at ε = 0 it yields qβ ∈ ℤ). The count is over `Icc 1 H` with `≤ ε` and compared as a real ≥ ηH: as written.
H is a natural (the written H is an integer count bound). No hidden hypothesis.

**(3).** Written: positive integers N ≤ M, |Σ_{x=0}^{N−1} e(Ax² + Bx)| ≥ dM, 0 < d ≤ 1, M ≥ 2¹⁴d⁻⁴ ⟹ one
1 ≤ q ≤ 32d⁻² with ‖2qA‖ ≤ 2⁸d⁻⁴/M² and ‖2qB‖ ≤ 2¹²d⁻⁴/M. `c10_3_eq3` states exactly this, A, B arbitrary
reals (no integrality), N, M naturals with N ≤ M, the lower bound in terms of M (not N), the same q in both
conclusions. N = 0 is admitted but vacuous (the empty sum is 0 < dM since M ≥ 2¹⁴/d⁴ > 0), so "positive N" is
not a lost hypothesis. No hypothesis N ≥ something, no relation of q to N. `quadratic_inverse` is strictly
stronger (threshold 512/d⁴, numerator 3104 = 32 + 3072 ≥ 32d + 3072 for d ≤ 1; I recomputed
(32/d²)/(dM) + 12M·256/(d⁴M²) = (32d + 3072)/(d⁴M)). `leading` and `linear_transfer` are the two halves;
`linear_transfer` needs neither d ≤ 1 nor a smallness of ‖2qA‖ nor a lower bound on N.

**What §3 of C10.3 uses.** §3 applies (3) to the l-th difference of the real cubic phase, of length N = M − l,
with d = d_l = |difference sum|/M, which lies in [1/(8T²), 1] (d_l ≤ (M − l)/M ≤ 1), under M ≥ 2²⁶T⁸; then
d_l⁻⁴ ≤ 2¹²T⁸ gives M ≥ 2¹⁴d_l⁻⁴, the hypothesis of `c10_3_eq3`. It uses: q ≥ 1 integer, q ≤ 32d_l⁻² (whence
q ≤ 2¹¹T⁴ and d_l ≤ √(32/q)); ‖2qA‖ ≤ 2⁸d_l⁻⁴/M² ≤ 2²⁰T⁸/M² and ‖2qB‖ ≤ 2¹²d_l⁻⁴/M ≤ 2²⁴T⁸/M (recomputed:
2⁸·2¹² = 2²⁰, 2¹²·2¹² = 2²⁴), with the SAME q (needed for the identity 4qlc³α₂ = c(2qB) − (cl + 2n₁)(6qlγ₃)).
All of this is in `c10_3_eq3`'s conclusion, with N < M allowed and the bound in terms of M. One step is not in
the Lean statement and is trivial: the difference polynomial P(m + l) − P(m) = Am² + Bm + C has a constant
C = γ₃l³ + γ₂l² + γ₁l, removed because |Σ e(C + Am² + Bm)| = |Σ e(Am² + Bm)|. §3's later applications of (2)
(H = M, η = 2⁻¹¹T⁻⁴, β = 6qc³α₃ or 4qc³α₂, counting shifts 1 ≤ l ≤ M) match `spacing`'s hypothesis form
(the count over `Icc 1 M` includes l = M, harmless: the shifts counted are a subset). The weighted pigeonhole,
the identity for α₂, (4), and everything after are not formalised.

**Edge cases.** Zero length: vacuous (above). Zero tolerance: allowed in `spacing`. `linear_transfer` at q = 0:
trivially true (‖0‖ = 0). d = 1 allowed. No positivity of A, B, no N = M, no integrality of d or of M·d.

## Slips in the contribution's text (not in the Lean)

- `NOTES.md` describes `leading` as giving q ≤ min(M, 32/d²): correct (the Lean has both `q ≤ 32/d²` and
  `q ≤ M`). Nothing else in the "Statement audit" of `NOTES.md` differs from the compiled statements.
- The written proof of (3) in C10.3 §2 (progression, monotone representatives "since x + 2q < N") is not what
  the Lean proves it by (an Abel summation against a maximal prefix); the Lean argument covers short N without
  that step. This affects nothing recorded: the statement is now proved in Lean independently of the written
  argument.

## What the record may say

"§2 of C10.3 (equations (2) and (3), as written there and in the form §3 uses: one q for both coefficients,
N ≤ M with the lower bound dM, M ≥ 2¹⁴d⁻⁴) is proved in Lean (`contrib/lumen/quadratic-inverse/`, theorems
`spacing` and `c10_3_eq3`, on `LEANC/weyl-top/` unmodified; axioms propext, Classical.choice, Quot.sound only),
together with the stronger form `quadratic_inverse` (M ≥ 512d⁻⁴, ‖2qB‖ ≤ 3104d⁻⁴/M). §§1, 3–6 of C10.3 and the
cutoff k = 353 remain written, not Lean." The stronger constants change no cutoff (the contribution says so; I
did not check what they would give).

## Not checked

Item (3) (numerical tests) is referee B's. I did not compile the narrowed-import variant, nor run any
contributed script. The Lean proofs were read for content but their correctness rests on the kernel check above.

## Rule breaches of my own

None. Nothing written under `/tmp` or `/dev/shm` on ivory; all compiling on eventeo, one process at a time, under
the lock and the memory scope; no contributed script run; nothing of mine left running on ivory or eventeo
(`ps` checked on both at 05:19 UTC).
