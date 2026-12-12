# Audit A6 (conj6): independent rebuild and statement audit

Auditor: an Opus agent that did not write the package, working alone. Report written 2026-12-12 01:29 UTC.
Checkout: `eventeo:~/research/leanc/audit-a6/` (`conj6`, `digitsum-crude`, `weyl-top` from the ivory mirrors by
rsync, without `logs/`, `NOTES.md` of `conj6` and without `audit/`, `AUDIT.md` of the two dependencies; plus a fresh
clone `his-repo` of his repository). Nothing of the formalisers' directories, the other audit roots or `lean7` was
read or touched. Free space on eventeo before starting: 31 GB. Evidence: `LEAN610/conj6/audit/`.

## Verdict on the definition of done (LEAN610/README.md)

| item | verdict |
|---|---|
| 1. `theorem conj6_holds : Niceness.conj6`, his statement imported unchanged as a pinned dependency, byte-identical to a fresh clone | **met** |
| 2. clean `lake build` succeeds; no `sorry`/`admit`/new `axiom`/`native_decide`/`unsafe`/`implemented_by`/`extern`; axioms only `propext`, `Classical.choice`, `Quot.sound` | **met** |
| 3. fresh rebuild by a non-author in its own root; nothing redefines or shadows his names | **met** |
| 4. README: build, outline, constants, departures | **met** (accurate; two remarks in §7) |

I found no way to break the claim.

## 1. His statement, fresh

- `lakefile.toml`: `[[require]] name = "niceness-conjectures"`, `git = "https://github.com/danstoyell/nice_numbers_research"`,
  `rev = "7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c"`, `subDir = "conjectures/lean"`. `lake-manifest.json`: the same
  entry with `"type": "git"`, the same `url`, `rev`, `inputRev`, nothing local. The only path entries are `../weyl-top`
  and `../digitsum-crude`; all three packages pin Mathlib `v4.36.0` at the same revision `fc4f59e5…`. The manifest was
  unchanged by `lake exe cache get` (`cmp` against the mirror: identical).
- `lake exe cache get` (exit 0, `audit/cache-get.log`) logged `niceness-conjectures: fetching revision '7eb2feab…'
  from https://github.com/danstoyell/nice_numbers_research`. In `.lake/packages/niceness-conjectures`: `git remote -v`
  is that URL, `git rev-parse HEAD` is `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`. Mathlib cache: 9,116 files
  decompressed, none to download, no Mathlib file compiled.
- Independent clone: `git clone https://github.com/danstoyell/nice_numbers_research`, `git checkout 7eb2feab…`.
  `diff -r his-repo/conjectures/lean conj6/.lake/packages/niceness-conjectures/conjectures/lean`: **exit 0, empty**
  (`audit/diff-r.txt`).
- Upstream today: `origin/HEAD` = `8849265e55b1c16e12ea95b8facb6288210c9589` (2026-12-03, 11 commits after the pin).
  `git diff 7eb2feab origin/HEAD -- conjectures/lean/NicenessConjectures/Statements.lean
  conjectures/lean/NicenessConjectures/Basic.lean`: **empty** (`audit/git-diff-upstream.txt`, 0 bytes). Under
  `conjectures/lean/` only `README.md` changed (notes that 7 and 11 were proved by zeolite). `conjectures/README.md`
  changed in the sections of 7, 9, 11, 12 and a "Settled so far" line; **the section of conjecture 6 is untouched**
  (`audit/git-diff-upstream-readmes.txt`). Neither the Lean statement of `conj6`, nor any definition it uses, nor the
  prose of conjecture 6 has changed upstream since the pin.

## 2. Build

`nice -n 10 lake build` in `audit-a6/conj6`, 2026-12-12 01:21:51 to 01:24:50 UTC: **exit 0**, "Build completed
successfully (18305 jobs)" (`audit/build.log`). (A first attempt with `-j 3` was rejected by Lake as an unknown
option before doing anything; `audit/build-attempt0-badflag.log`.) Built from source: his `Basic`, `Machine`,
`Statements`; `WeylTop` (6 modules); `DigitSumCore.Basic`, `.Dist`, `.Fourier`; `Conj6` (14 incl. the root). No
Mathlib module was built. Warnings: 16 "imports `Mathlib` … designed for use with the module system" (harmless), 4
"automatically included section variable(s) unused" (`[DecidableEq ι]`, in `Phase` 3×, `Resonance` 1×; harmless
linter), 2 "exponent … exceeds the threshold 256, exponentiation operation was not evaluated" (`Phase.lean:201`
`b^309`, `Resonance.lean:227` `b^800`; the elaborator declined to evaluate a numeral, the kernel checked the
proofs). **No warning mentions `sorry`** (`grep -ci sorry build.log` = 0; `declaration uses` = 0). Last lines:

```
warning: Conj6/Phase.lean:201:19: exponent 309 exceeds the threshold 256, exponentiation operation was not evaluated, ...
⚠ [18297/18305] Built Conj6.Resonance (6.2s)
warning: Conj6/Resonance.lean:68:0: automatically included section variable(s) unused in theorem `Conj6.Res_congr`:
  [DecidableEq ι]
...
warning: Conj6/Resonance.lean:227:6: exponent 800 exceeds the threshold 256, exponentiation operation was not evaluated, ...
✔ [18299/18305] Built Conj6.Equi (8.5s)
✔ [18301/18305] Built Conj6.Main (15s)
✔ [18303/18305] Built Conj6 (4.7s)
Build completed successfully (18305 jobs).
EXIT=0
```

## 3. Forbidden constructs and shadowing (my own greps over `Conj6.lean`, `Check.lean`, `Conj6/*.lean`; 2,810 lines)

- `sorry`: 3 hits, none in code: `Bridge.lean:7` and `Main.lean:18` (docstrings "No `sorry`"), `Check.lean:25` (a
  comment "should print no `sorryAx`"; `Check.lean` is not part of the library). `axiom`: only the 33 `#print axioms`
  lines of `Check.lean`. `admit`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`,
  `mutual`, `termination_by`, `decreasing_by`, `ofReduceBool`, `private`, `export`: **no hit**.
- `instance`, `attribute`, `@[…]`, `notation`, `macro`, `syntax`, `elab`, `scoped`, any `Lean.`/`Meta`/`Elab` code:
  **no hit**. `local`: one hit, in a docstring (`Lead.lean:6`, "a local definition").
- `set_option`: `linter.unusedVariables false` once per module (12×) and `linter.constructorNameAsVariable false in`
  (6×, `ExpSum`): both only silence linters. `maxRecDepth 20000 in` on five declarations (`ExpSum.lean:147, 218, 281,
  346`, `Phase.lean:203`): it raises the elaborator's limit on recursion depth for that declaration only. It lets the
  elaborator and tactics go deeper before giving up; it does not touch the kernel, which re-checks every proof term
  independently, so it cannot make a false statement check (the worst it can do is let a legitimate elaboration
  finish). No `autoImplicit`, `maxHeartbeats`, `debug.*` or `pp.*`-in-code.
- `open Classical in`: 4 declarations (`Main.lean:119`, `Resonance.lean:82, 156, 161`); it only supplies decidability
  instances inside the package's own declarations.
- Namespaces: every module is `namespace Conj6 … end Conj6`. `open` lines: `Finset`, `WeylTop`. **No `namespace
  Niceness`, no `open Niceness`, no declaration whose name starts with `Niceness.`**; every `Niceness` occurrence is a
  use of his name written in full, all in `Bridge.lean` (plus the docstring and final line of `Main.lean`). Only
  `Bridge.lean` imports his package (`NicenessConjectures.Statements`; not `Lemmas`, not `Checks`, which is his one
  file with `native_decide`). `weyl-top` and `digitsum-crude` contain no `Niceness` at all.
- In Lean (`audit/Audit.lean`, output `audit/audit-out.txt`, exit 0; `audit/Audit2.lean`, `audit/audit2-out.txt`):
  - `#print axioms Conj6.conj6_holds`: **`[propext, Classical.choice, Quot.sound]`**; the same for `T6_holds`,
    `conj6_of_T6`, `theta_ok`. The package's `Check.lean`, run by me (`audit/check-out.txt`): all 33 listed theorems
    have the three standard axioms, except `root_spec` and `bonferroni4` with the subset `[propext, Quot.sound]`.
  - `#check @Conj6.conj6_holds`: **`Conj6.conj6_holds : Niceness.conj6`**. Meta check on the stored declaration: the
    type `==` `Expr.const ``Niceness.conj6 []` (**true**): it is the constant itself, not a restatement that unfolds
    to it. The proof term `==` `conj6_of_T6 T6_holds` (**true**). `T6_holds : Conj6.T6`, a closed `Prop`, no arguments.
  - Provenance (`getModuleIdxFor?`), walking the definitions from `Niceness.conj6` and unfolding every one of his:
    `Niceness.conj6` ← `NicenessConjectures.Statements`; `Admissible`, `I`, `lengthRoots`, `rootBound`, `len`,
    `distinctLetters`, `word` ← `NicenessConjectures.Basic`; everything else reached is core or Mathlib (`Nat.digits`,
    `List.toFinset`, `Finset.card/filter/range`, `Real.exp`, the real instances, `Nat.cast`).
  - Whole environment: 191 constants in `Niceness.*`, **0 declared outside a `NicenessConjectures.*` module**; 344
    constants declared in `Conj6.*` modules, **all** in namespace `Conj6`; **0** constants with `Niceness` as a non-root
    name component (so no `Conj6.Niceness.conj6` that could capture the name inside `namespace Conj6`).
  - `#print` of `Niceness.conj6`, `Admissible`, `I`, `lengthRoots`, `rootBound`, `len`, `distinctLetters`, `word`:
    identical to his source (below).

## 4. What his statement says (his definitions, read literally)

```
conj6 := ∃ θ, 1 - Real.exp (-1) < θ ∧ ∃ B, ∀ b : ℕ, B ≤ b → Admissible b →
           ∃ n ∈ I b, θ * ↑b ≤ ↑(distinctLetters b n)
Admissible b := b % 5 ≠ 1 ∧ b % 4 ≠ 3
I b := lengthRoots b 2 3 = {n ∈ range (b ^ rootBound b 2 3) | len b (n^2) + len b (n^3) = b}
rootBound b e₁ e₂ := (b - 2) / (e₁ + e₂) + 1
len b x := (Nat.digits b x).length
distinctLetters b n := (word b 2 3 n).toFinset.card
word b e₁ e₂ n := Nat.digits b (n^e₁) ++ Nat.digits b (n^e₂)
```

In ordinary mathematics: let ℓ(x) be the number of base-b digits of x without leading zeros (ℓ(0) = 0). Then

- I_b = {n < b^{⌊(b−2)/5⌋+1} : ℓ(n²) + ℓ(n³) = b}. The cut-off loses nothing for b ≥ 2 (the package reproves this,
  `Bridge.mem_I`, from ℓ(nᵉ) ≥ e(ℓ(n)−1)+1); n = 0 is excluded since ℓ(0) = 0 ≠ b.
- distinctLetters(b, n) = the number of distinct values among the base-b digits of n² and of n³, each written
  without leading zeros (no padding), counted once each. For n ∈ I_b it is at most b (b digits in all, each < b).
- `conj6`: **∃ θ ∈ ℝ with θ > 1 − e⁻¹, ∃ B ∈ ℕ, such that for every b ≥ B with b ≢ 1 (mod 5) and b ≢ 3 (mod 4)
  there is n with ℓ(n²) + ℓ(n³) = b and #{distinct digits of n², n³} ≥ θ·b** (real product θ·b, ℕ cast to ℝ).

**Comparison with his prose** (`conjectures/README.md` at the pin, §6: "There is a fixed θ > 1 − 1/e ≈ 0.632 such
that, for every sufficiently large admissible b, some n ∈ I_b uses at least θb distinct digit values across n² and
n³"; Notation: "I_b is the set of roots with the right total length", "Admissible bases. b ≢ 1 (mod 5) and
b ≢ 3 (mod 4)"): **they agree clause by clause.** "Fixed θ" = ∃ θ before ∃ B; "distinct digit values across n² and
n³" = `distinctLetters` (values, not positions; without padding, which is the natural reading of "digits of n²").

**Content, not vacuity.** `distinctLetters` cannot exceed what the prose means: it is the cardinality of a set of
digit values of n² and n³, bounded by b, so θ·b ≤ distinctLetters with θ > 0.632 is a real constraint (a uniform root
in I_b reaches only ≈ (1 − 1/e)b, his README's "typical coverage"). I_b contains exactly the prose's roots, no more.
Admissible bases are not eventually empty (e.g. b ≡ 0 mod 20). The quantifier "∃ n ∈ I b" requires an actual root;
the theorem cannot be satisfied by a degenerate witness.

**θ and B.** The package takes **θ = 633/1000, B = 2^100** (the bridge passes `max B 2` with B = 2^100 from
`T6_holds`). `1 − Real.exp (-1) < 633/1000` is **proved inside the package**: `Conj6.theta_ok` (`Bridge.lean:95`),
from Mathlib's `Real.exp_one_lt_d9` (e < 2.7182818286), giving e⁻¹ > 0.367, so 1 − e⁻¹ < 0.633; axioms standard.
(1 − 1/e = 0.6321205588…, python check.) The margin over 1 − 1/e is 0.00088.

**Toy checks of his definitions** (in `Audit.lean`, all proved by `decide`, `simp` or `norm_num`, no
`native_decide`):
`rootBound 10 2 3 = 2`; `Admissible 10`, `¬ Admissible 11` (11 ≡ 1 mod 5), `¬ Admissible 7` (7 ≡ 3 mod 4);
`Nat.digits 10 (69²) = [1,6,7,4]`, `Nat.digits 10 (69³) = [9,0,5,8,2,3]`, `word 10 2 3 69 = [1,6,7,4,9,0,5,8,2,3]`,
**`distinctLetters 10 69 = 10`, `69 ∈ I 10`**. By hand: 47² = 2209, 47³ = 103823 (4 + 6 digits), letters
{0,1,2,3,8,9}: **`distinctLetters 10 47 = 6`, `47 ∈ I 10`** (proved); 50² = 2500, 50³ = 125000: letters {0,1,2,5},
**`distinctLetters 10 50 = 4`** (the repeated zeros count once; proved); 46² = 2116, 46³ = 97336 (4 + 5 digits):
**`46 ∉ I 10`** (proved). By evaluation (`#eval`, not a proof): |I 10| = 53 (n = 47…99), the only n ∈ I 10 with
10 distinct letters is 69, and the maximum over I 10 is 10.

## 5. The package's main theorem and the bridge

`Conj6.T6` (`Bridge.lean:15`), in ordinary mathematics: **there is B such that for every b ≥ B with b mod 5 ≠ 1
there are n, ℓ₂, ℓ₃ with ℓ₂ + ℓ₃ = b, b^{ℓ₂} ≤ b·n² < b·b^{ℓ₂}, b^{ℓ₃} ≤ b·n³ < b·b^{ℓ₃} (so n² has exactly ℓ₂ and n³
exactly ℓ₃ digits), and sets of positions P₂ ⊆ [0, ℓ₂), P₃ ⊆ [0, ℓ₃) with 633·b ≤ 1000·|{⌊n²/bⁱ⌋ mod b : i ∈ P₂} ∪
{⌊n³/bⁱ⌋ mod b : i ∈ P₃}|.** It is stated in natural numbers only and uses no definition of the package.

The bridge `conj6_of_T6 : T6 → Niceness.conj6` (proved, standard axioms): θ = 633/1000 with `theta_ok`; B' = max B 2;
from the two inequalities `len_eq` gives `len b (n²) = ℓ₂`, `len b (n³) = ℓ₃`, so `mem_I` puts n in `I b`; a digit at
a position below the length is a member of `Nat.digits` (`digit_mem_digits`, via `Nat.getD_digits`), so the counted
set is a subset of `(word b 2 3 n).toFinset` and its card is ≤ `distinctLetters b n` (`card_le_distinctLetters`); then
cast to ℝ. Only `hadm.1` (b mod 5 ≠ 1) of `Admissible` is used: T6 covers more bases than his statement asks
(stronger). `conj6_holds` is literally `conj6_of_T6 T6_holds`; `T6_holds` has no arguments; nothing is assumed.

The three statements of `Main`/`Params` written by formalisers rather than the design are proved theorems with
explicit hypotheses discharged inside `T6_holds` (which itself has none):
- `good_spec (hb : 2^100 ≤ b) (h5 : b % 5 ≠ 1)`: λ ≤ L − 1, and every good position (e, t) has e ∈ {2, 3},
  s + λ ≤ t, room of κ + 2 below the top of the eᵗʰ power's free range, t < b, and t ∈ P₂ (e = 2) or P₃ (e = 3); and
  every position of P₂ is < 2L − 1, of P₃ < 3L − 2 (pure arithmetic in b and ⌊log₂ b⌋, proved by `omega`).
- `root_spec`: for n₀ = c₀·b^{L−1} + a with a < b^s and a ≡ −1 (mod b): gcd(n₀, b) = 1, n₀ ≡ a (mod b^λ), and for every
  x < b^T the root n₀ + x·b^s stays in [c₀·b^{L−1}, (c₀+1)·b^{L−1}).
- `count_ge`: for the root n(x) = c₀·b^{L−1} + a + x·b^s, the number of controlled values (digits of a², a³ at
  positions λ ≤ i < s) plus the number of other values hit at some good position of n(x)²/n(x)³ is at most the
  T6 count of distinct digits of n(x)², n(x)³ at positions P₂, P₃.
All three: axioms standard (`root_spec` a subset). The mathematics of the equidistribution half was not re-checked by
me (the kernel checked it).

## 6. The equidistribution half

The README says plainly, in its section "Departures from the written proof", that **"The equidistribution half is a
different proof from the written one (D2–D4): it was designed for this formalisation and checked independently on
paper (`LEAN610/BLUEPRINT-6-CHECK.md`) before it was formalised"**, and lists D1–D4 and what each replaces.

## 7. The package README (read last)

Accurate. Checked against what I saw: no `sorry`/`native_decide`/added axiom; the axioms line for `conj6_holds` and
`T6_holds`; toolchain and Mathlib version; the pinned dependency (URL, rev, `subDir`); "only `Bridge` imports his
package"; nothing in `Niceness`, no `open Niceness`; `conj6_holds` is `conj6_of_T6 T6_holds`; the expected warnings
(exactly the ones I saw); **θ = 633/1000, B = 2^100**; the description of `T6` (matches the `#print` clause by clause,
including that the count over P₂, P₃ is a lower bound for `distinctLetters`); "his `Admissible b` adds b mod 4 ≠ 3,
which is not used"; reuse: `WeylTop` (imported by `ExpSum`) and `DigitSumCore` only (`Digits`, `Fourier`, `ExpSum`
import `DigitSumCore.Basic/Fourier/Dist`; `DigitSumCrude` is not imported and was not built); each named reused
lemma (`invTop`, `linear_sum_bound`, `sum_ee_div`, `norm_geom_ee_le`, `distInt_rat_ge`, `distInt_eq_abs`, `digit_lt`)
occurs in the sources; the module line counts (all thirteen match `wc -l`; 2,756 lines in the 13 modules, 2,769 with
`Conj6.lean`); **`conj6constructive` is stated as not addressed**.

Remarks (not errors):
- The opening paragraph says the package "formalises the written proof `DAN12/C6/PROOF.md`, following the design";
  read alone, that overstates it, since half of the proof is the new argument of BLUEPRINT-6 §4. The section
  "Departures" corrects it plainly. A public version could say "proves conjecture 6 by the argument of
  BLUEPRINT-6, whose digit half follows PROOF.md and whose equidistribution half is new" in the first paragraph.
- The build section describes the formalisers' machine (`.lake/packages` linked); a clean checkout (mine) needs
  `lake exe cache get` first, which the README does not mention.

## Cleanup

At 2026-12-12 01:29:43 UTC I removed exactly `audit-a6/conj6/.lake`, `audit-a6/digitsum-crude/.lake`,
`audit-a6/weyl-top/.lake` (no process of mine was running); the clone `audit-a6/his-repo` and the logs are kept.
Free space on eventeo's `/` afterwards: 31 GB. The hold file `keep-up.lean610` was left in place.

## What I did not check

- The mathematics of the 2,760 lines beyond what the kernel checks (I relied on the build and `#print axioms`), and
  whether the new equidistribution argument matches BLUEPRINT-6 §4 or its check.
- Toy cases of `I b` beyond b = 10 (no evaluation for large b is possible; T6 only starts at b = 2^100, so no
  instance of the theorem itself can be computed).
- That the Lean kernel and Mathlib are sound (the standard trust base).
