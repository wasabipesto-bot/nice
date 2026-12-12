# Audit A (conj10): independent rebuild and statement audit

Auditor: an Opus agent that did not write the package, working alone. Report written 2026-12-12 00:20 UTC.
Checkout: `eventeo:~/research/leanc/audit-a10/` (`conj10`, `digitsum-crude`, `weyl-top` from the ivory mirrors by
rsync, without `NOTES.md`/`logs` of `conj10` and without `audit/`, `AUDIT.md` of the two dependencies; plus a fresh
clone `nice_numbers_research` of his repository). Nothing of the formalisers' directories was read or touched.
Free space on eventeo before starting: 31 GB. Artifacts: `LEAN610/conj10/audit/`.

## Verdict on the definition of done (LEAN610/README.md)

| item | verdict |
|---|---|
| 1. `theorem conj10_holds : Niceness.conj10`, his statement imported unchanged as a pinned dependency, byte-identical to a fresh clone | **met** |
| 2. clean `lake build` succeeds; no `sorry`/`admit`/new `axiom`/`native_decide`/`unsafe`/`implemented_by`/`extern`; axioms only `propext`, `Classical.choice`, `Quot.sound` | **met** |
| 3. fresh rebuild by a non-author in its own root; nothing redefines or shadows his names | **met** |
| 4. README: build, outline, constants, departures | **met** (accurate; one remark below) |

I found no way to break the claim.

## 1. His statement, fresh

- `lakefile.toml`: `[[require]] name = "niceness-conjectures"`, `git = "https://github.com/danstoyell/nice_numbers_research"`,
  `rev = "7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c"`, `subDir = "conjectures/lean"`. `lake-manifest.json`: the same
  entry, `"type": "git"`, the same `url`, `rev` and `inputRev`, nothing local. The other two path entries are
  `../weyl-top` and `../digitsum-crude` (the audited packages). The manifest was unchanged by `lake exe cache get`
  (`diff` against the mirror: identical).
- `lake exe cache get` (exit 0, `audit/cache-get.log`) logged `niceness-conjectures: fetching revision
  '7eb2feab…' from https://github.com/danstoyell/nice_numbers_research`. In `.lake/packages/niceness-conjectures`:
  `git remote -v` is that URL, `git rev-parse HEAD` is `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`. The Mathlib cache
  covered everything (9,116 files decompressed, none downloaded, no Mathlib file compiled).
- Independent clone: `git clone https://github.com/danstoyell/nice_numbers_research`, `git checkout 7eb2feab…`
  (commit of 2026-12-01T19:05:05-08:00). `diff -r nice_numbers_research/conjectures/lean
  conj10/.lake/packages/niceness-conjectures/conjectures/lean`: **exit 0, empty output** (`audit/diff-r.txt`).
- Upstream today: `origin/HEAD` = `8849265e55b1c16e12ea95b8facb6288210c9589` (2026-12-03). `git diff 7eb2feab
  origin/HEAD -- conjectures/lean/NicenessConjectures/Statements.lean conjectures/lean/NicenessConjectures/Basic.lean`:
  **empty** (`audit/git-diff-upstream.txt`). Under `conjectures/` only two files changed since the pin:
  `conjectures/README.md` and `conjectures/lean/README.md` (notes that conjectures 7 and 11 were proved by zeolite,
  Zelenskii's values for 9 and filters for 12; `audit/git-diff-upstream-conjectures.txt`). **Neither the Lean
  statement of `conj10` nor any definition it uses, nor the prose of conjecture 10, has changed upstream.**

## 2. Build

`nice -n 10 lake build` in `audit-a10/conj10`, 2026-12-12 00:14:49 to 00:18:58 UTC: **exit 0**,
"Build completed successfully (18327 jobs)" (`audit/build.log`). Built from source: his 4 modules, `WeylTop` (6),
`DigitSumCore`/`DigitSumCrude` (the modules needed), `Conj10` (12); Mathlib only replayed from the cache.
14 warnings: 10 "imports `Mathlib` … designed for use with the module system" (harmless) and 4 "exponent … exceeds
the threshold 256, exponentiation operation was not evaluated" at `Params.lean:88, 142, 160` and `Main.lean:159`
(a note that the elaborator did not evaluate `2^1227`, `b^1013`, `b^1396`, `2^80000`; harmless: the kernel checked
the proofs). **No warning mentions `sorry`** (`grep -ci sorry build.log` = 0). Last lines:

```
✔ [18319/18327] Built DigitSumCrude.Params (32s)
⚠ [18321/18327] Built Conj10.Params (6.6s)
warning: Conj10/Params.lean:88:60: exponent 1227 exceeds the threshold 256, ...
warning: Conj10/Params.lean:142:20: exponent 1013 exceeds the threshold 256, ...
warning: Conj10/Params.lean:160:20: exponent 1396 exceeds the threshold 256, ...
⚠ [18323/18327] Built Conj10.Main (7.9s)
warning: Conj10/Main.lean:159:53: exponent 80000 exceeds the threshold 256, ...
✔ [18325/18327] Built Conj10 (4.6s)
Build completed successfully (18327 jobs).
```

## 3. Forbidden constructs and shadowing (my own greps over `Conj10.lean` and `Conj10/*.lean`)

- `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`: **no hit** (whole-word
  grep). `partial`: one hit, in a docstring (`Weyl2.lean:257`, "a large partial quadratic sum"), not the keyword.
- `set_option`: only `set_option linter.unusedVariables false`, once per module (11×). It silences the unused-variable
  linter; it changes nothing that is checked.
- Declarations that could change meaning: one `instance (b N₁ : ℕ) : DecidablePred (Cong b N₁)` (`Basic.lean:44`), for
  the package's own predicate `Conj10.Cong`. Harmless: it is about a `Conj10` name, and in any case his statement is
  elaborated in his own module and stored as a closed term in his `.olean`; nothing downstream can change it. No
  `attribute`, `notation`, `infix…`, `macro`, `syntax`, `elab`, `scoped`, `local`, `@[…]` anywhere.
- Namespaces: every module is `namespace Conj10 … end Conj10` (plus `section compare` in `Compare`). The only `open`
  is `open Finset WeylTop DigitSum`. **No `namespace Niceness`, no `open Niceness`, no declaration whose name starts
  with `Niceness.`**; every occurrence of `Niceness` is a use of one of his names written in full. Only `Bridge.lean`
  imports his package (`NicenessConjectures.Statements`, `NicenessConjectures.Lemmas`; not `Checks`, which is the one
  file of his that uses `native_decide`). The dependencies `weyl-top` and `digitsum-crude` contain no `Niceness` at all.
- In Lean (`audit/Audit.lean`, output `audit/audit-out.txt`, exit 0):
  - `#print axioms Conj10.conj10_holds`: **`[propext, Classical.choice, Quot.sound]`** (same for `main10`).
    `Check.lean` of the package, run by me: the same three for all 26 theorems it lists (`lens_arith`: a subset).
  - `#check @Conj10.conj10_holds`: **`Conj10.conj10_holds : Niceness.conj10`** (also with `pp.fullNames`). A meta
    check on the stored type: `Lean.Expr.const `Niceness.conj10 []`, i.e. the type is literally the constant, not a
    restatement that merely unfolds to it.
  - `getModuleIdxFor?`: `Niceness.conj10`, `Niceness.lowHalfCount` are declared in `NicenessConjectures.Statements`;
    `Niceness.powTwoFamily`, `A`, `I`, `sieveRoots`, `lengthRoots`, `rootBound`, `DigitSumOK`, `word`, `len` in
    `NicenessConjectures.Basic`. Over the whole environment: 227 constants in `Niceness.*`, **0 declared outside a
    `NicenessConjectures.*` module**; **0** constants whose name contains `.Niceness.` inside another namespace (so no
    `Conj10.Niceness.conj10` or similar that could capture the name inside `namespace Conj10`).
  - `#print` of `Niceness.conj10` and every definition it unfolds to: identical to his source (quoted in §4).

## 4. What his statement says (his definitions, read literally)

`#print` output (abridged to the definitions):

```
conj10 := ∃ c, 0 < c ∧ ∃ B, ∀ b ∈ powTwoFamily, B ≤ b →
            c * ↑(A b).card / √↑b ≤ ↑{n ∈ A b | lowHalfCount b n = b / 2}.card
powTwoFamily := {b | ∃ k, 3 ≤ k ∧ ¬4 ∣ k ∧ b = 2 ^ k}
A b := sieveRoots b 2 3 = (lengthRoots b 2 3).filter (DigitSumOK b 2 3)
I b := lengthRoots b 2 3 = {n ∈ range (b ^ rootBound b 2 3) | len b (n^2) + len b (n^3) = b}
rootBound b e₁ e₂ := (b - 2) / (e₁ + e₂) + 1
DigitSumOK b e₁ e₂ n := n^e₁ + n^e₂ ≡ b * (b - 1) / 2 [MOD b - 1]
lowHalfCount b n := (word b 2 3 n).countP (fun d => decide (d < b / 2))
word b e₁ e₂ n := Nat.digits b (n^e₁) ++ Nat.digits b (n^e₂)
len b x := (Nat.digits b x).length
```

In ordinary mathematics. Let ℬ = {2ᵏ : k ≥ 3, 4 ∤ k}. For b ∈ ℬ let ℓ(x) be the number of base-b digits of x
without leading zeros (ℓ(0) = 0). Then

- I_b = {n < b^{⌊(b−2)/5⌋+1} : ℓ(n²) + ℓ(n³) = b}. The cut-off loses nothing (his `mem_lengthRoots`, used in the
  bridge); n = 0 is excluded since ℓ(0) = 0 ≠ b.
- A_b = {n ∈ I_b : n² + n³ ≡ b(b−1)/2 (mod b−1)}. b(b−1)/2 is an exact natural division; for even b it equals
  (b/2)(b−1) ≡ 0, so A_b = {n ∈ I_b : (b−1) | n² + n³} (the package proves exactly this, `digitSumOK_iff`).
- lowHalfCount(b, n) = the number of digits, with multiplicity, of n² and of n³ (each written without leading
  zeros) that are < b/2; b/2 is natural division, exact for even b.
- `conj10`: there are a real c > 0 and a natural B such that for every b ∈ ℬ with b ≥ B,

  **c · |A_b| / √b ≤ #{n ∈ A_b : lowHalfCount(b, n) = b/2}**,

  with real division and the real square root of b (b ≥ 8, so √b > 0 and nothing degenerates).

Since n ∈ I_b has exactly b output digits, "lowHalfCount = b/2" says exactly half of the b output digits lie in the
lower half of the alphabet. **Comparison with his prose** (`conjectures/README.md` at the pin, §10: "For all
sufficiently large b ∈ ℬ, at least c·|A_b|/√b roots have exactly b/2 output digits below b/2, for an absolute
c > 0"): they agree. The prose says "roots" without saying "in A_b"; the Lean statement (and its docstring) counts
roots in A_b, which is the stronger reading (a count in A_b is at most the count in I_b). "Output digits" = the digits
of n² and n³, as in `word`. "Absolute c" = ∃ c before ∃ B. No difference that matters.

The proof takes c = 1/8 and B = 2^80000. Note that 2^80000 itself is not in ℬ (4 | 80000): the theorem covers
b = 2ᵏ with k ≥ 80001, 4 ∤ k (checked in `Audit.lean`: 2^80001, 2^80002 ∈ ℬ). This is what "for all sufficiently
large b" asks.

**Non-vacuity.** `Conj10.card_cong_lower : 64 ≤ b → Setup b w₂ w₃ N₁ M → M ≤ 2b·#{t < M : Cong b N₁ t}` with
`Setup.hM : 1 ≤ M` (indeed `s2` forces M ≥ b²), and in `conj10_holds` `hcardA : (A b).card = #{t < M : Cong b N₁ t}`.
So |A_b| ≥ M/(2b) ≥ b/2 > 0 for every b concerned: the left side c·|A_b|/√b is strictly positive and the theorem
forces at least one (in fact at least |A_b|/(8√b)) balanced root. The statement is not of the empty form
c·0/√b ≤ 0.

**Toy checks of his definitions** (Lean, in `Audit.lean`, against my own Python computation): b = 8: `I 8` =
[16, …, 22] (7 elements, `decide +kernel` proves card = 7), `A 8 = {20, 21}` (`decide +kernel`), the balanced subset
`{21}` (`decide +kernel`); `rootBound 8 2 3 = 2`. By hand: 21² = 441 = (671)₈, 21³ = 9261 = (22055)₈, `word 8 2 3 21`
= [1,7,6,5,5,0,2,2] (proved by `simp`), digits < 4: 1, 0, 2, 2, so `lowHalfCount 8 21 = 4` (proved by `simp`);
19² = (551)₈, 19³ = (15313)₈, `lowHalfCount 8 19 = 5` (proved by `simp`). (`decide +kernel` is kernel reduction,
not `native_decide`; these checks are in my file, not in the package.)

## 5. The package's main theorem and the bridge

`Conj10.main10 {b k w₂ w₃ N₁ M} (hk : 80000 ≤ k) (hb : b = 2^k) (S : Setup b w₂ w₃ N₁ M)` asserts: if w₂ + w₃ = b,
b ≤ 3w₂, b ≤ 3w₃, 1 ≤ M, N₁ ≤ M + 1, n² < b^{w₂} and n³ < b^{w₃} for N₁ ≤ n < N₁ + M, b^{w₂} ≤ b²M² and
b^{w₃} ≤ b²M³, then among the n = N₁ + t, t < M, with (b−1) | n² + n³, at least a fraction 1/(8√b) have exactly
b/2 of the w₂ low digits of n² and the w₃ low digits of n³ (zeros included up to those lengths) below b/2.

`conj10_holds` has no hypotheses; its proof (`Main.lean:154–192`) chooses c = 1/8, B = 2^80000, takes b = 2ᵏ ∈ ℬ
with b ≥ B (so k ≥ 80000, b % 5 ≠ 1 by `two_pow_mod_five`), obtains from `I_structure` an interval
I_b = [N₁, N₁+M) with `Setup` and the exact lengths ℓ(n²) = ⌊(2b+3)/5⌋, ℓ(n³) = b − ⌊(2b+3)/5⌋ for every n in it,
rewrites A_b through `digitSumOK_iff`, shifts both counts to t < M (`card_filter_shift`), identifies
`lowHalfCount` with the package's count through `lowHalfCount_eq` (this is where the exact lengths matter:
`Nat.digits` has no padding), and closes with `main10`. Nothing is assumed: every step is a proved lemma, and the
axioms are the standard three.

## 6. The package README (read last)

Accurate. Checked: no `sorry`/`native_decide`/added axiom; the axioms line; toolchain and Mathlib version; the pinned
dependency; "only `Bridge` imports his package"; nothing in `Niceness`; the four expected exponent warnings (exactly
the ones I saw); c = 1/8, B = 2^80000; the description of `main10` and `Setup` (matches the `#check` field by field);
the bridge description (`I_structure` needs b ≥ 64 and b mod 5 ≠ 1); the module line counts (all eleven match
`wc -l`). Remark: "On the build machine `.lake/packages` links to `../digitsum-crude/.lake/packages`" describes the
formalisers' machine, not a clean checkout; a clean checkout (mine) fetches the dependencies with
`lake exe cache get` and builds without that link. Not an error.

## Cleanup

At 2026-12-12 00:21:48 UTC I removed the three `.lake` directories of my checkout (the clone of his repository
is kept); free space on eventeo's `/` afterwards: 31 GB. The hold file `keep-up.lean610` was left in place.

## What I did not check

- The mathematics of the 2,670 lines beyond what the kernel checks: I relied on the build and `#print axioms` for
  correctness, and did not compare the departures D1–D8 or the constants of `Params` with `BLUEPRINT-10.md` or
  `DAN12/C10/PROOF.md` (they do not bear on whether his statement is proved).
- The README's derivation of k ≥ 80000 from (k+5)^3200 ≤ 2ᵏ (not needed for the claim; plausible: 80005^3200 ≈ 2^52100).
- Toy cases beyond b = 8 (b = 32 needs a search to 32⁷ by his definition of the range; not attempted).
- That the Lean kernel and Mathlib are themselves sound (standard trust base).
