# Audit (conj5b): independent rebuild and statement audit

Auditor: an Opus agent that did not write the package, working alone. Report written 2026-12-15 03:36 UTC
(module builds 03:23:34 to 03:30:30 UTC). Checkout `eventeo:~/research/leanc/audit-conj5b/`, from the ivory mirror
`F5B/conj5b/` by rsync. The formaliser's directory `~/research/leanc/conj5b/` was only read (`git ls-tree`,
`git show HEAD:<file>`, `git status`, `readlink -f` of its package links). Evidence: `F5B/conj5b/audit/`.

**Verdict: PASSED.** `F5B.conj5_holds : Niceness.conj5` is proved with `b₀ = 216`, on the three standard axioms;
`theoremA`/`theoremC` are the audited statements with `216` in place of `4096` and no other change; `theoremC`'s
proof is the audited proof with exactly three tokens changed; nothing vacuous.

## 1. Sources and dependencies

- Mirror vs formaliser head `22194c01a037…` (one commit, `git status` clean): the seven files common to both
  (`F5B.lean`, `F5B/{IC,Classes,Main}.lean`, `Check.lean`, `lakefile.toml`, `lake-manifest.json`) are **byte
  identical** (sha256, `audit/head-hashes.txt`). The head also has `.gitignore` and `lean-toolchain`
  (`leanprover/lean4:v4.36.0`, sha256 `582a63f8…` = conj5f's and knice's); the mirror has `NOTES.md` only. I
  took `lean-toolchain` from `conj5f` (same hash). Checkout hashes after the build are unchanged (manifest included).
- `.lake/packages`: a real directory of absolute links to the `readlink -f` targets of the formaliser's links.
  Each target is at its manifest revision with a clean tree (`audit/pkg-revs.txt`): mathlib `fc4f59e5…`, batteries,
  aesop, Qq, plausible, LeanSearchClient, importGraph, proofwidgets, Cli all match; the conjectures repository is at
  **`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`**, and its `conjectures/lean/` files (8: lakefile, manifest,
  `NicenessConjectures{,/Basic,/Checks,/Lemmas,/Machine,/Statements}.lean`) are sha256-identical to
  `../2026-11-external/dan-1130/conjectures/lean/`.
- Path dependencies: `conj5f` at `e9cebd48…` (the head audited in `F5/conj5/AUDIT.md`), clean; all 15
  `Conj5/*.lean` + `Conj5.lean` + `Check.lean` byte-identical to `F5/conj5/` (and its two `logs/*.lean` too);
  newest `.lean` 2026-12-12 17:25 UTC, before that audit's build (17:31 UTC). `knice` at `81d175f…` (the audited
  head), clean; all 14 `.lean` byte-identical to `PUSH24/V/knice/`; newest 07:39 UTC 12-12, before its audit
  (08:02 UTC). `weyl-top 4b8af12`, `digitsum-crude f92b3c0`, `conj10 ce2c67e`, `ladder 563008a`: clean.
  (`audit/dep-hashes-eventeo.txt`, `mirror-conj5.txt`, `mirror-knice.txt`.)
- **No dependency was rebuilt:** `lake build Conj5.Main KNice5.Classes NicenessConjectures.Statements --no-build`
  → "All targets up-to-date", exit 0, before building; the build logs show only `F5B.*` modules built; afterwards
  no file of `conj5f`, `knice`, `conj10`, `ladder`, `weyl-top`, `digitsum-crude` is newer than my checkout.

## 2. Build (one Lean process at a time, `nice -n 10`, foreground)

| step | exit | time (UTC) |
|---|---|---|
| `lake build F5B.IC` | 0 | 03:23:34–03:25:45 |
| `lake build F5B.Classes` | 0 | 03:25:49–03:27:24 |
| `lake build F5B.Main` | 0 | 03:27:28–03:29:35 |
| `lake build` (full) | 0, "Build completed successfully (18349 jobs)" | 03:29:39–03:30:30 |
| `lake env lean Audit.lean` | 0 | 03:31:19–03:31:30 |
| `lake env lean Check.lean` | 0 | 03:31:30–03:31:39 |

No log mentions `sorry`. Package warnings only: deprecated `if_neg` (IC:97), deprecated `push_neg` (Main:82),
unused `push_cast` (Main:209), all cosmetic. Logs: `audit/build-*.log`, `audit-out.txt`, `check-out.txt`.

## 3. Keyword scan (every `.lean` of the package and the lakefile; `audit/grep-hits.txt`)

No `sorry`, `admit`, `axiom` (other than `#print axioms` in `Check.lean`), `native_decide`, `decide`, `unsafe`,
`implemented_by`, `extern`, `opaque`, `partial`, `@[simp]`, `instance`, `notation`, `macro`/`syntax`/`elab`
commands, `attribute`, `local`, `private`. Hits: `set_option linter.unusedVariables false` (Classes:13, a linter,
harmless); `macroOf`/`MacroBounds` (Main:33, 214, 220: identifiers of conj5f, not the `macro` command);
`autoImplicit = false` in the lakefile (stricter). Harmless.

## 4. Axioms and statements (`audit/Audit.lean`, my own file; output `audit/audit-out.txt`)

`#print axioms` of `F5B.conj5_holds`, `theoremA`, `theoremC`, `ic_of_216`, `des_ic_D216`, `class_big216`,
`class_core216`, `six_double`, `doubles`: each exactly **`[propext, Classical.choice, Quot.sound]`**.
`Check.lean` (theirs) prints the same nine lines.

### (a) `Niceness.conj5`, literally

From the pinned `Statements.lean`/`Basic.lean` (checked in Lean by `rfl` against the unfolded form):
`∃ b₀, ∀ b ≥ b₀, ∃ K, ∀ k ≥ K, (∃ n, |digits_b(n²)| + |digits_b(n³)| = kb ∧ n² + n³ ≡ k·⌊b(b−1)/2⌋ (mod b−1))
→ ∃ n, ∀ d < b, count of d in digits_b(n²) ++ digits_b(n³) = k`. In ordinary terms: for every large enough base,
every large enough k satisfying the two necessary conditions (total length kb; digit-sum congruence mod b−1)
has an n whose square and cube together use every digit 0…b−1 exactly k times. `Nat.digits` has no leading zeros,
`b(b−1)/2` is exact (b(b−1) even), and for b ≥ 216 none of the degenerate cases (base 0/1, `b − 1` underflow) arise.
`conj5_holds : Niceness.conj5 := ⟨216, F5B.theoremA⟩` proves it; it is `rfl`-equal (proof irrelevance) to
`Conj5.conj5_holds`, same proposition.

`theoremA`, printed:
```
F5B.theoremA   : ∀ (b : ℕ), 216 ≤ b → ∃ K, ∀ (k : ℕ), K ≤ k → Niceness.KFeasible b k → ∃ n, Niceness.KNice b k n
Conj5.theoremA : ∀ (b : ℕ), 4096 ≤ b → ∃ K, ∀ (k : ℕ), K ≤ k → Niceness.KFeasible b k → ∃ n, Niceness.KNice b k n
```
Token by token identical except `216`/`4096`. Same for `theoremC`
(`∀ {b}, 216 ≤ b → ∀ k, Conj5.KK b ≤ k → KFeasible b k → ∃ n, KNice b k n`, the same `Conj5.KK`). No other
difference. The new statement implies the old (compiled: `fun b hb => F5B.theoremA b (by omega)`), so it is
**stronger**, by the constant only.

### (b) `theoremC`'s proof vs the audited one (`audit/orig-theoremC.txt`, `new-theoremC.txt`, `diff`)

The proof bodies differ in exactly three places: `(hb : 4096 ≤ b)` → `(hb : 216 ≤ b)`;
`ic_of_large hb` → `ic_of_216 hb`; `KNice5.class_big hb hw5 (by omega)` → `class_big216 hb hw5 (by omega)`.
Other diff lines are outside the proof: namespace (`Conj5` → `F5B`, with `open Finset Conj5`), doc comments,
`theoremA` with `216` and the qualified `F5B.theoremC`, `conj5_holds` with `⟨216, F5B.theoremA⟩`. All 253
other proof lines are character-identical. Every other step therefore uses only `hb20 : 20 ≤ b` (derived by
`omega`) and audited conj5f/knice lemmas, as claimed (it compiles unchanged).

### (c) The restated lemmas, side by side

| new | old | hypothesis | conclusion |
|---|---|---|---|
| `ic_of_216` | `Conj5.ic_of_large` | `216 ≤ b` vs `4096 ≤ b` | **same** `Conj5.IC b` |
| `class_big216` | `KNice5.class_big` | `216 ≤ b` vs `4096 ≤ b`; `w % 5 ≠ 1`, `15 ≤ w` identical | **same** `∃ N₁ M w₂ w₃, KNice5.BigClass b w N₁ M w₂ w₃` (same structure, printed in full in `audit-out.txt`) |
| `des_ic_D216` | `Conj5.des_ic_D` | `216 ≤ b` vs `4096 ≤ b` | D ∈ [0.1198, 0.1203] vs [0.1199, 0.1201]: **wider** (weaker) conclusion; only `ic_of_216` uses it |
| `six_double` | `KNice5.six_triple` | `216 ≤ b`, `10u ≤ 22y` vs `4096 ≤ b`, `10u ≤ 33y` | same `u⁶ < S·b`; the `huy` hypothesis is *stronger* (ratio 2.2 vs 3.3), a different lemma, not a weakening |
| `doubles` | `KNice5.triples` | `216 ≤ b` vs `4096 ≤ b`, rest identical | ratios ≥ 2 instead of ≥ 3 (weaker conclusion, all `BigClass` needs) |
| `class_core216` | `KNice5.class_core_gen` | drops the `hg` gap hypothesis (discharged inside by knice `gaps`, b ≥ 64) and adds `216 ≤ b` | `2N₁ ≤ N₂` unconditionally instead of `(4096 ≤ b → 3N₁ ≤ N₂)`; rest identical |

The two that `theoremC` consumes (`ic_of_216`, `class_big216`) have the same conclusion as the lemma they replace
and a hypothesis weaker only in the constant; compiled: each implies the old lemma by `omega` on `b`. The other
four are helpers with deliberately different statements (as NOTES says); all are proved, none is assumed.

### (d) Vacuity

`theoremC`'s hypotheses are jointly satisfiable at b = 216: `Conj5.KK 216` is some natural number, and
`KFeasible 216 k` holds for **every k ≥ 1 with k ≢ 1 (mod 5)**: the target `k·23220 ≡ 0 (mod 215)`
(23220 = 108·215), any n ≡ 0 (mod 215) has n² + n³ ≡ 0, and the class of roots with length sum 216k = 5K+2+i
(i ≤ 3) is an interval of length ≥ b (knice `ClassData.hbM`), so it contains a multiple of 215. Exact Python
(`audit/feasible216.py`, output `feasible216-out.txt`) exhibits the witness (least multiple of 215 in the class)
for every k ≤ 25 with k ≢ 1 (mod 5) (k = 2: K = 86, i = 0; … k = 25: K = 1079, i = 3). k ≡ 1 (mod 5) is
infeasible (216k ≡ 1 mod 5, no root, knice `len_sum_mod5`), which the statement correctly allows. So feasible
k ≥ `KK 216` exist and the conclusion (a k-nice n) is not trivial. No lemma is proved from contradictory
hypotheses: `ic_of_216`, `class_big216`, `doubles`, `six_double` have hypotheses all met at b = 216 (e.g.
`six_double` with u = y = 0, S = 1; `doubles` with the real cube/square roots as `theoremC` uses them).

### (e) Numerical margins, recomputed (exact `Fraction`, `audit/margins.py`, output `margins-out.txt`)

- `hinv1`: (107/108)y ≤ 1/b ⇔ 107b ≤ 108(b−2) ⇔ **b ≥ 216 — exact equality at 216** (23112 = 23112); monotone.
- `hη`: 6/(b−1) ≤ 6/215 ⇔ b ≥ 216, equality at 216; monotone.
- σ(216) = 3/5365 ≈ 1/1788 ≤ 1/1700; σ nonincreasing in b.
- D: the bracket `[(b−1)σ, (b−1)σ + σ/64]` stays inside [0.1198, 0.1203] for every b ∈ [216, 4095]
  (lowest 0.119889 at 217, highest 0.120232 at 216); the true D(216) = 0.1202324; from σ ≤ 1/1700 alone the
  proof's derivation gives [0.119882, 0.120244] ⊂ [0.1198, 0.1203].
- Q/y ∈ [1.89776, 2.08372] ⊂ [1.89, 2.09]. c = 0: A*₀ ≥ 1.1118 y ≥ y/2; A′₀ ≥ 7.58 y ≥ y.
- c ≠ 0: Ā_c ≥ 0.94888 y; A′_c ≥ 0.57329 y ≥ 0.555 y (Lean uses A*_c ≤ y). **Tightest step:**
  0.555 − (1/20)(67/64) = 3217/6400 = **0.50265625 ≥ 0.5**, a fixed rational, confirmed (0.53 %).
- Worst corner of the input bounds keeping A*_c = (1 − A*₀)y (the formaliser's ratio): **1.1217 at b = 216**,
  minimum over [216, 4095] at 216, 1.0594 at 200. NOTES reports 1.1196 and 1.0569: mine is about 0.2 % higher,
  likely a slightly different corner choice; both well above 1, and the Lean chain does not depend on it.
- Ratio 2: (2.2)⁶ = 113.379904 < 216 (smallest integer b: **114**); `six_double` needs 113379904·S ≤ 10⁶·S·b;
  the `10·2X ≤ 22(X−1)` step needs X ≥ 11 (X₁ ≥ 4b from `gaps`); `doubles` t3 needs 8b² ≤ (b−1)³ (b ≥ 11);
  `gaps` needs b ≥ 64.
- **Is 216 the true limit of this proof?** With the constants as written, yes: `hinv1` and `hη` are equalities at
  216, so the lemmas as stated cannot be lowered without changing 107/108 and 6/215. With those two constants
  re-chosen per b (same chain, same input lemmas, `A*_c ≤ y`), my computation closes the IC chain from **b = 206**
  and for every b up to 4095; keeping the (1 − A*₀) factor it closes from about 188. The class part would go
  down to the knice `gaps` limit (b ≥ 64) with ratio 2 needing only b ≥ 114 in this form. Not claimed; reported only.

## 5. What I could not check

The audited lemmas of `conj5f`/`knice` were not re-audited (byte identity and unchanged heads only). I did not
compute `Conj5.KK 216` (irreducible, astronomically large); non-vacuity rests on feasibility for all k ≢ 1 (mod 5)
as argued above. No machine of mine is left running (no Lean/lake process of mine on eventeo; on ivory one
Python run was stopped by me after exceeding the five-second rule, its rewrite ran in under a second).
