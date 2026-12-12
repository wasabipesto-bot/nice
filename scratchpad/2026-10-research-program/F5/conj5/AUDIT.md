# Audit (conj5): independent rebuild and statement audit

Auditor: an Opus agent that did not write the package, working alone. Report written 2026-12-12 17:45 UTC
(build 17:31:59 to 17:40:04 UTC). Checkout: `eventeo:~/research/leanc/audit-conj5/` (from the ivory mirror
`F5/conj5/` by rsync, without `NOTES.md`, `logs/`, `audit/`). The integration repository `~/research/leanc/conj5f/`
was only read (head, `git status`, file hashes). Evidence: `F5/conj5/audit/`.

## Verdict

**`Conj5.conj5_holds : Niceness.conj5` is a machine-checked proof, using only `propext`, `Classical.choice`,
`Quot.sound`, of conjecture 5 exactly as stated in the pinned upstream file `NicenessConjectures/Statements.lean`;
no ERROR, no GAP.**

REMARKs only (below): the auto-generated equation lemmas `Niceness.len.eq_1` (in `Conj5.Sites`) and
`Niceness.word.eq_1` (in `KNice5.Feasible`) live outside the conjectures' modules (Lean creates them on first
unfolding; no redefinition); `irreducible_def` (M0, V0, KK) produces `opaque` wrappers, harmless (safe, valued,
no axiom); compiler-only `_unsafe_rec` / `ctorIdx._impl` helpers exist (not in any proof term); the Lean b₀ is 4096,
the written proof's is 216 (the claim says 4096, so not a gap); K(b) is an explicit definition but contains
`Classical.epsilon` choices, so it is a definite but not computable number.

## 1. The type of the final theorem

From `audit/audit-out.txt` (my file `audit/Audit.lean`, run as `lake env lean Audit.lean` in the checkout, exit 0):

```
Conj5.conj5_holds : Niceness.conj5
def Niceness.conj5 : Prop :=
∃ b₀, ∀ (b : ℕ), b₀ ≤ b → ∃ K, ∀ (k : ℕ), K ≤ k → Niceness.KFeasible b k → ∃ n, Niceness.KNice b k n
def Niceness.KNice := fun b k n => ∀ d < b, List.count d (Niceness.word b 2 3 n) = k
def Niceness.KFeasible := fun b k =>
  ∃ n, Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = k * b ∧ n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1]
def Niceness.word := fun b e₁ e₂ n => b.digits (n ^ e₁) ++ b.digits (n ^ e₂)
def Niceness.len := fun b x => (b.digits x).length
```

`example : Niceness.conj5 := Conj5.conj5_holds` elaborates. Declaring modules (`Environment.getModuleIdxFor?`):
`conj5`, `KNice`, `KFeasible` in `NicenessConjectures.Statements`; `word`, `len`, `dig` in
`NicenessConjectures.Basic`; `Nat.digits` in `Mathlib.Data.Nat.Digits.Defs`; `Nat.ModEq` in `Mathlib.Data.Nat.ModEq`;
`List.count` in `Init.Data.List.Basic`. A scan of every constant with prefix `Niceness` in the environment finds
exactly two declared outside `NicenessConjectures.*`: `Niceness.len.eq_1` (in `Conj5.Sites`) and
`Niceness.word.eq_1` (in `KNice5.Feasible`) — **REMARK**: Lean's lazily generated equation lemmas of the imported
definitions, restating them; harmless.

Forbidden-construct scan over `Conj5.lean`, `Conj5/*.lean`, `Check.lean` (`audit/grep-hits.txt`):

- `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `Lean.ofReduceBool`,
  `macro`/`syntax`/`elab`/`notation` as commands, `attribute [-instance]`, `@[simp]`, `local`, `scoped` notation,
  `export`: **0 hits** as code (the word "macro" occurs 58 times as the name of the `Macro` module and its
  structures; "partial" and "local" only in comments).
- `namespace`: only `Conj5` and sub-namespaces (`Arith`, `Fm`, `Ex`, `SwAux`, `Lifts`, `Strings`, `Switch`,
  `SitesAux`). **No `namespace Niceness`, no `open Niceness`.** `open` only `Finset`, `MvPolynomial`,
  `scoped Pointwise`, and the package's own `SitesAux`, `Fm`, `SwAux`.
- `set_option`: 3, all `linter.unusedSectionVars false` (Sites.lean:121, 808; Expansion.lean:1616). Harmless. The
  lakefile sets `autoImplicit = false` (stricter).
- `instance`: 1, `Macro.lean:177`, `Decidable (flt s s')` via `Classical.dec` for a package-local predicate. Harmless.
- `decide`: 22, all the Bool-valued function `decide (p)` inside definitions or `decide_eq_true_eq` rewrites; **no
  `by decide` tactic** anywhere.
- `irreducible_def`: 3 (`M0`, `V0`, `KK` in Main.lean). REMARK: Mathlib's macro, producing an `opaque` wrapper
  (safe, with a value) and the equation `KK_def`; no axiom (confirmed by the axiom walk below).

Environment scan (metaprogram `#package_scan`: all 4,204 constants of modules `Conj5.*`, `KNice5.*`,
`NicenessConjectures.*`; 3,706 in `Conj5.*`): no `axiom`; flagged only `Conj5.liftOf._unsafe_rec` and
`Conj5.Var.ctorIdx._impl` / `Niceness.RAM.Instr.ctorIdx._impl` (compiler auxiliaries Lean generates for a recursive
def and an inductive's constructor index; the `implemented_by` on `ctorIdx` affects compiled code only, never the
kernel), and the three `irreducible_def` opaque wrappers. **REMARK**, harmless.

## 2. The dependency is the upstream one

- Pinned clone (`conj10/.lake/packages/niceness-conjectures`, linked into the checkout): HEAD
  **`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`**, `git status` clean, remote
  `https://github.com/danstoyell/nice_numbers_research`. The lakefile and manifest of the package name the same
  URL, rev and `subDir = "conjectures/lean"`.
- Independent clone on ivory `2026-11-external/dan-1130/` (origin the same GitHub URL): **same commit**
  `7eb2feab…` (Dan Stoyell, 2026-12-01 19:05 −0800), clean. All six `.lean` files of `conjectures/lean`
  (`NicenessConjectures.lean`, `Basic`, `Checks`, `Lemmas`, `Machine`, `Statements`) plus `lakefile.toml`,
  `lean-toolchain`, `lake-manifest.json`: **identical sha256** (`audit/pinned-dep-hashes.txt`).
- After the build no file of the pinned clone, `knice`, `weyl-top`, `digitsum-crude`, `conj10`, `ladder` is newer
  than my pre-build stamp (`find -L … -newer`, excluding `.git`): 0 files.

## 3. Independent rebuild

- Mirror vs integration: integration head **`e9cebd48df37…`** ("AFFINE: count_affine proved; Expansion has no
  sorry"), `git status --short` empty; all 21 tracked files have **identical sha256** with my copy of the mirror
  (`audit/mirror-hashes.txt`, `audit/integ-hashes.txt`).
- `.lake/packages`: a real directory of ten absolute links = `readlink -f` of `knice/.lake/packages/*` (Mathlib
  etc. → `digitsum-crude`'s, Mathlib HEAD `fc4f59e5…` clean = manifest rev; `niceness-conjectures` → `conj10`'s
  pinned clone). Path dependencies `../knice` (HEAD `81d175f`, the audited head), `../weyl-top` (`4b8af12`),
  `../digitsum-crude` (`f92b3c0`), `../conj10` (`ce2c67e`), `../ladder` (`563008a`), all clean. No `lake update`,
  no cache download.
- `nice -n 10 lake build`: **exit 0**, "Build completed successfully (18342 jobs)" (`audit/build.log`). Compiled:
  exactly the 15 `Conj5.*` modules and the root (`Expansion` 150 s, the longest); no Mathlib or dependency file.
  **`grep -ci sorry build.log` = 0**, no `error` line. Warning classes: unused simp arguments (76), deprecations
  (`if_neg`, `if_pos`, `MvPolynomial.coeff_add`, `if_true`, `push_neg`, `if_false`, `dif_pos`, `dif_neg`,
  `monomial_mul`, `Set.mem_setOf_eq`), unused-tactic linter, unused variables, unused section variables, "imports
  `Mathlib` … module system" (14). None affects meaning.
- `lake env lean Check.lean`: exit 0, 79 lines, every one a subset of `[propext, Classical.choice, Quot.sound]`
  (`dd_pos`: `[propext, Quot.sound]`, `p_dvd_dd`: `[propext]`).
- My `Audit.lean`: `#print axioms` on all 104 statements of the NOTES table plus `theoremA/C`, `conj5_holds`:
  every one ⊆ `[propext, Classical.choice, Quot.sound]` (`twoP_mul_ups`: `[propext, Quot.sound]`). Verbatim:
  `'Conj5.conj5_holds' depends on axioms: [propext, Classical.choice, Quot.sound]` (same for `theoremA`,
  `theoremC`).
- **All axioms anywhere:** the environment declares 12 axioms (`Classical.choice`, `Quot.sound`, `propext`,
  `sorryAx`, and the compiler's `Quot.lcInv`, `isScalarObj`, `lcAny`, `lcCast`, `lcErased`, `lcProof`,
  `lcUnreachable`, `lcVoid`), all in `Init.*`; none in Mathlib, the dependencies or the package. My own transitive
  walk over the bodies of all 4,204 package constants (not using Lean's precomputed per-olean axiom table) reaches
  exactly **`[propext, Classical.choice, Quot.sound]`**; the same walk from `conj5_holds` alone gives the same.

## 4. Vacuity and meaning

- **Plain mathematics.** `KNice b k n`: in the base-b digit strings of n² and n³ (no leading zeros, concatenated)
  every digit 0, …, b−1 occurs exactly k times. `KFeasible b k`: some n has ℓ(n²)+ℓ(n³) = kb and
  n²+n³ ≡ k·b(b−1)/2 (mod b−1). **`theoremC`**: for every b ≥ 4096, every k ≥ K(b) with `KFeasible b k`, some n is
  k-nice in base b. **`theoremA`**: for every b ≥ 4096 there is K with the same property (K := K(b)).
  `conj5_holds = ⟨4096, theoremA⟩`. K(b) = `KK b` is an **explicit definition** (`KK_def`:
  5(m+1)(V₀+P) + 5·Σ_{r<b−1} T_r + 5·j_max + 5), but V₀ and T_r involve `Classical.epsilon` choices (`liftsOf`, `Eof`),
  so it is a definite, non-computable number.
- **Not vacuous.** Proved in `Audit.lean` from `knice`'s audited `feasible_iff_six`: `KFeasible b (10j)` for every
  b ≥ 4096 and every j (`audit_feasible`), hence for every b ≥ 4096 and every K there are k ≥ K, k ≥ 1, and n with
  `KNice b k n` (`audit_infinitely_many`); a k-nice n with k ≥ 1 is nonzero (`audit_nonzero`); and the feasibility
  hypothesis is not trivially true (`¬ KFeasible 4096 1`, `audit_infeasible`). All three axiom-clean.
- **No hidden hypothesis.** `theoremC`'s only hypotheses are `4096 ≤ b`, `KK b ≤ k`, `KFeasible b k`; `theoremA`
  supplies them for every b ≥ 4096. Nothing on primality of b−1 or parity of b is assumed: inside the proof IC(b)
  comes from `ic_of_large (hb : 4096 ≤ b)`, the residue r := n₀ mod (b−1) from the feasibility witness, and the
  length class from `KNice5.class_big` (b ≥ 4096); the case split on b in `dd b` (d = p or p/2) is internal.
- **Versus the written proof (REMARK).** PROOF Theorem A has b₀ = 216 via Proposition IC for b ≥ 216; Lean proves
  IC only for b ≥ 4096 and so b₀ = 4096 (weaker threshold, still exactly `conj5`). Theorem B (b = p+1, p ≥ 19
  prime) and Theorem C for 20 ≤ b < 4096 are not formalised.

## 5. The errata

- **E1** `upF_lift` (Macro.lean:1708): the package's statement carries the added hypothesis
  `hL : L (μ .Y % m) ≤ L (μ .Y % m - 1) + 4 * (b - 1)` (the repaired form); its one use (Lifts.lean:263) supplies
  it. The blueprint's false form is not in the package.
- **E2** `RootOk` (Expansion.lean:47) has the fifth field `hch : Chamber b (PP b) (Theta …) V x`; `topSite_mem`
  (Expansion.lean:199) takes `hA : 1 ≤ H.Atop`; `siteList_ok` (Expansion.lean:1436) uses
  `topSite_mem h.hH.hAtop1 hj`. `RootOk` is built once, in `theoremC` (Main.lean, `hroot`):
  `⟨hm8, hMB, hHok, chamber_sep hb20 hch hxpos, hch⟩`, where the chamber point `hch` (and positivity `hxpos`) come
  from `solve_round`, and `hAtop1` from `HighOk` with A ≥ N₁ ≥ 1. So the strengthened `RootOk` is inhabited where used.
- No false statement can remain: every theorem of the package is proved without `sorryAx` (axiom walk over all
  constants), so a wrong-but-proved lemma is impossible short of a kernel bug; unused lemmas do not touch the claim.

## 6. Anything else

Nothing that makes me hesitate. The final theorem's type is the imported `Niceness.conj5`, unfolded only through
upstream, byte-identical definitions; the package cannot have altered them (no `Niceness` declarations besides
the two automatic equation lemmas, no notation or instance touching ℕ, lists, digits or `Nat.ModEq`).

## Not checked

- The Lean kernel, the compiler toolchain (v4.36.0), Mathlib (`fc4f59e5`) and the reused Mathlib/dependency oleans
  are trusted (built by others; I did not recompile them, as instructed). My axiom walk reads the environment those
  oleans load.
- Whether `Niceness.conj5` as Dan Stoyell wrote it in Lean is the intended mathematics of his conjecture 5 is
  outside the audit (it is the formal statement taken as given).
- The written proof (`PUSH24/V2/PROOF.md`), the blueprint and the errata's counterexamples were not checked; they
  are not evidence for the Lean claim. The intermediate statements were not compared with the blueprint one by one.
