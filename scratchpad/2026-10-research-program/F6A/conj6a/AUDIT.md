# AUDIT of `conj6a` (library `F6A`): independent rebuild and statement audit

Auditor: one Opus agent, alone, 2026-12-14 (21:25–21:40 UTC). Brief: `LEANC/BRIEF-AUDIT.md` with the director's
substitutions for `conj6a`. I did not write this proof and changed nothing in it. Evidence: `audit/`.

## Verdict

**Passed.** The mirror (= integration head `604cf0b`, byte for byte) rebuilds from scratch on a separate checkout,
module by module, every exit status 0, no `sorry` anywhere; `conj6_constructive`, `conj6_family` and the corollary
depend only on `[propext, Classical.choice, Quot.sound]`; the statements say what they claim through the pinned
definitions of the conjectures repository; `F6A.root` is a closed, computable function of k and equals the written
n_k (independent evaluation). The Lean theorem is **weaker than the written theorem** (k ≥ 36, not k ≥ 27; no
running-time statement) and **does not prove** the repository's `conj6` or `conj6constructive` (see Part 2).

## Part 1: rebuild

**Sources.** `audit/mirror.sha256` (mirror) = `audit/integration-head.sha256` (`git show 604cf0b:<file>` in the
formalisers' directory, read only) = `audit/eventeo-checkout.sha256` (my checkout
`eventeo:~/research/leanc/audit-conj6a/`, copied by rsync from the mirror; `NOTES.md`, `build.sh` not copied).

**Dependencies.** `.lake/packages` is a real directory of ten absolute symbolic links (`readlink -f` of each entry
of `conj5f/.lake/packages`). Every linked clone is at the manifest's revision with a clean tree (mathlib
`fc4f59e5…`, batteries, aesop, Qq, plausible, LeanSearchClient, importGraph, proofwidgets, Cli all as pinned).
`niceness-conjectures` → `conj10/.lake/packages/niceness-conjectures`, HEAD `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`,
clean; sha256 identical to the reference copies in `2026-11-external/dan-1130/…`:
`Statements.lean 4cea6a1a…b08646`, `Basic.lean eca15a04…883a32` (also `Machine.lean a1657185…084af`).
Nothing was downloaded; no `cache get`, no `update`. `lake build --no-build Mathlib NicenessConjectures.Statements`
reported all targets up to date before building (`NicenessConjectures.Checks` is stale in that clone but is not
imported by F6A).

**Builds** (Lean v4.36.0; `nice -n 10 timeout 1500`, one Lean process at a time; logs `audit/logs/`):

| target | exit | s |
|---|---|---|
| `F6A.Defs` | 0 | – |
| `F6A.Arith` | 0 | – |
| `F6A.Prefix` | 0 | 43 |
| `F6A.Params` | 0 | 87 |
| `F6A.Inj` | 0 | 38 |
| `F6A.Expand` | 0 | 40 |
| `F6A.Length` | 0 | 37 |
| `F6A.Count` | 0 | 57 |
| `F6A.Main` | 0 | 26 |
| `F6A` | 0 | 25 |
| `lake env lean Check.lean` | 0 | – |
| `lake env lean Audit.lean` | 0 | – |
| `lake env lean Audit2.lean` | 0 (second attempt; my first had a proof gap in my own lemma, fixed in my file) | – |

No log mentions `sorry`. Warnings are only: deprecated `if_pos`/`if_neg`/`if_true`, unused simp arguments,
unused variable names, and "imports `Mathlib` … module system" notices.

**Axioms** (`audit/logs/audit.log`): `conj6_constructive`, `conj6_family`, `theoremT`, `family_root`, `audit_cor`,
`audit_family_restatement`, `audit_fam_adm`: each `[propext, Classical.choice, Quot.sound]`.

**Step 3, by grep over the nine modules, `F6A.lean`, `Check.lean`:** no `sorry`, `admit`, `axiom`, `native_decide`,
`decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`, `private`, `notation`/`macro`/`syntax`/`elab`,
`attribute`, `@[…]` (so no `@[simp]`), `set_option`, `local`, `scoped`, `export`, `_root_`. Hits:
- `F6A/Defs.lean:153` `instance (k) : DecidablePred (selT1 k)`: **harmless**: decidability of the package's own
  filter predicate, defined by unfolding; it cannot change the meaning of any symbol of the statements.
- `noncomputable def` at `Prefix.lean:23` (`polyOf`), `Expand.lean:21` (`Apoly`), `Expand.lean:208` (`ex_cN`):
  **harmless**: polynomial bookkeeping inside proofs; none enters `root` or a main statement.
- `lakefile.toml`: `autoImplicit = false` (stricter than default).
- Namespace: every module is `namespace F6A`. A kernel-side scan in `Audit.lean` lists every constant declared by an
  `F6A.*` module: **1102 constants, none outside `F6A`**. So nothing in `Niceness`, and nothing shadows
  `Nat.digits`, `Finset.card`, `Finset.range`, `List.toFinset`, `Real.exp`.

## Part 2: statement audit

### The statements, as printed by Lean

```
F6A.conj6_constructive : ∀ (k : ℕ), 36 ≤ k → ¬4 ∣ k →
  F6A.root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (F6A.root k)
F6A.conj6_family : ∃ θ, 1 - Real.exp (-1) < θ ∧
  ∃ B, ∀ (b : ℕ), B ≤ b → b ∈ Niceness.powTwoFamily → ∃ n ∈ Niceness.I b, θ * ↑b ≤ ↑(Niceness.distinctLetters b n)
audit_cor : ∀ k : ℕ, 36 ≤ k → ¬ 4 ∣ k → ∃ n ∈ Niceness.I (2 ^ k), 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n
```
(`audit_cor` compiled in `audit/Audit.lean` from `conj6_constructive` with witness `root k`.)

### (ii) His definitions, literally (pinned `Basic.lean`)

- `I b = {n < b^((b−2)/5+1) : len b (n²) + len b (n³) = b}`, `len b x = (Nat.digits b x).length` (0 has length 0).
  For b = 2ᵏ ≥ 2 this is the usual digit count; the range cut is part of membership, and `conj6_constructive`
  proves membership including it.
- `distinctLetters b n = card ((Nat.digits b (n²) ++ Nat.digits b (n³)).toFinset)`: the number of distinct
  digit values of n² and n³, no leading zeros (Nat.digits has none). It is ≤ b for b ≥ 2.
- `powTwoFamily = {2ᵏ : k ≥ 3, 4 ∤ k}`; `Admissible b ⇔ b mod 5 ≠ 1 ∧ b mod 4 ≠ 3`. I proved in Lean
  `powTwoFamily ⊆ Admissible` (`audit/Audit2.lean`, `audit_fam_adm`).
- Natural arithmetic in the statements: `2 ^ k`, `3 * 2 ^ k ≤ 4 * D` are exact in ℕ; in `conj6_family` the cast
  ℕ → ℝ is the obvious one. Nothing degenerate.

**What `root` is.** `F6A.root k = c*·p²·b^(L−3) + (b^E − 1)/p + Σ_{ι=0}^{s} (H_ι + p·T_ι)·b^(E−ιm)` with b = 2ᵏ and
every parameter a closed `def` of k in `Defs.lean` (read in full): ℕ/ℤ arithmetic, `if` on residues of k, `Int.emod`,
`Nat.choose`, and `cstar k = Nat.findGreatest (c ↦ c⁵ ≤ 2^(k·t)) (2ᵏ)` — a **bounded** search (≤ 2ᵏ = b steps), so
`root` is closed and computable: no `Classical.choice`, no unbounded `Nat.find`, nothing noncomputable. Lean
`#eval` computes it (`root 5 = 2015363186`, `root 6`, `root 7` in full; `root 14, 15, 18, 19 mod 1e9+7`), and each
value equals my independent Python transcription (`audit/pyref.out`, `audit/logs/audit.log`). For k ≥ 36 a naive
`#eval` is slow only because of the b-step search (poly(b), but Lean proves no running time).

**Lean root vs the written n_k** (`audit/eval_root.py` → `audit/eval_root.out`; written side implemented from
PROOF.md §1 only: 𝒥(k) searched, canonical window b/216 ≤ m³ < 512b/27, least residues by modular inverse, nint by
exact fractions, c* by integer 5th root; I did not use the formalisers' `f6a_lib.py`):
- k = 5, 6, 7: the written construction is undefined (it needs k ≥ 9); k = 9, 10, 11, 13, 17, 21: no canonical member.
  There `root` is still a total function (j = 0 or s = 0: only the head and the (b^E − 1)/p term); it happens to lie
  in I_b at k = 5…13 with D far below 3b/4 (e.g. k = 5: D = 21 of 32). Irrelevant to the theorem (k ≥ 36).
- **Every admissible 14 ≤ k ≤ 420 with a canonical member (303 values): all parameters agree** (j, m, F, s, E, V, J,
  D*, v₀, v₂, h, z, a, c, c*, and every (H_ι, T_ι, exponent) for s ≤ 30000, otherwise 207 sampled ι incl. 0, 1, 2,
  3, s−2, s−1, s). **Full integers equal** at k = 14, 15, 18, 19.
- For all k: the closed form `jj k = 4⌊k/12⌋ − (0,1,2)` and the canonical j both increase by 4 when k increases
  by 12 (𝒥 is a class of k − j mod 4; the window scales with b, i.e. 3j by 12), so agreement on one period
  (22 ≤ k ≤ 33) gives agreement for every k ≥ 22; the other parameters are the same formulas.
- The written algorithm outputs the canonical member when 4G ≥ 3b and a searched fallback otherwise; the written
  theorem says the first branch is taken for k ≥ 27, so for k ≥ 36 the written n_k is the canonical member, = `root k`.

**Non-vacuity.** The hypotheses hold for k = 37, 38, 39, 41, 42, … (infinitely many). The conclusion is not trivially
true: D ≤ b and roots with D ≪ 3b/4 exist (k = 14: root ∈ I_b with D/b = 0.236); not trivially false: 3b ≤ 4b.
`conj6_family`'s θ = 3/4 > 1 − 1/e ≈ 0.632 is proved (`theta_ok`); its threshold B = 2³⁶ is a real lower bound
and the family above it is infinite.

### (i) Against the repository's statements

**`conj6`** (∃θ > 1−1/e, ∃B, every admissible b ≥ B has n ∈ I_b with θb ≤ D). `conj6_family` is its text verbatim
(Lean prints both; my own transcription `audit_family_restatement` type-checks against it) with exactly one
clause changed, `Admissible b` → `b ∈ powTwoFamily`; θ and B are existential as in his, witnessed 3/4 and 2³⁶ inside
the proof. Since powTwoFamily ⊆ Admissible (proved), `conj6 ⇒ conj6_family`: **weaker** than conj6. It says
nothing about admissible b that are not powers of two; **conj6 is not proved.**

**`conj6constructive`** (exists in the pinned file: ∃ RAM program p, ∃ C, k, ∀ b ∈ powTwoFamily, p on input [b] halts
within cost C·b^k with cell 0 in I_b and 3b ≤ 4·D). Clause by clause:
1. *A program in his logarithmic-cost RAM model*: **not given** (`root` is a Lean function, not a `RAM.Program`).
2. *Cost ≤ C·b^k*: **not given** (no running-time statement; the written poly(b) claim is not formalised).
3. *Every b ∈ ℬ*, i.e. every k ≥ 3, 4 ∤ k: **not given**: only k ≥ 36. For k ∈ {3,5,6,7,9,10,11,14,15,18,21,22,23,25,26}
   no 3b/4 root is known at all (PROOF §8), so this clause is open even outside Lean.
4. *Post-condition (output ∈ I_b and 3b ≤ 4D)*: **given exactly**, for the explicit function `root`, for every
   b = 2ᵏ ∈ ℬ with k ≥ 36; `conj6_constructive`'s conclusion is literally his post-condition with `t.mem 0 := root k`.
So: **not comparable / does not imply** `conj6constructive`; it establishes its correctness clause on the tail
k ≥ 36 for one explicit computable candidate.

### (iii) Against the written theorem (PROOF.md: k ≥ 27, n_k ∈ I_b, 4D(n_k) ≥ 3b, n_k computable in poly(b))

- Same root (above); same conclusion (I_b membership, 4D ≥ 3b): **equivalent** where both apply.
- Range: Lean k ≥ 36, written k ≥ 27. **Weaker**: the admissible k = 27, 29, 30, 31, 33, 34, 35 are not in Lean (in the
  written proof, k = 27 and 29–35 are finite computations outside Lean). Conversely Lean proves k = 37, 38, 39, 41 by
  a general argument where the written proof used the computed lane bound (no difference in the statement).
- "Computed in poly(b) bit operations": **not formalised** (Lean only shows `root` is a computable closed form).
- Departures (BLUEPRINT §9, D-1…D-9): D-2 replaces the window search for j by a closed form, **same value** (checked
  above); D-1 and D-3…D-9 change only the proof (4/5 packing, windows 12/8, injectivity by size, cuts). The root is
  unchanged.

## What I could not check
- No proof that the written n_k is computable in poly(b) (outside the scope of Lean here). The full-integer comparison
  was done only for k ≤ 19; above that, structured comparison (parameters and coefficients) up to k = 420 plus the
  period-12 argument.
- I did not read the 4,500 lines of proofs; the kernel and the axiom lists are the evidence for them.

Nothing of mine is left running on ivory or eventeo (checked with `ps` at the end); `keep-up.w51` untouched.
