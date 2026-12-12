# Audit (ladder): independent rebuild and statement audit

Auditor: an Opus agent that did not write the package, working alone. Report written 2026-12-12 03:53 UTC
(build 03:49:21 to 03:50:30 UTC). Checkout: `eventeo:~/research/leanc/audit-ladder/` (from the ivory mirror
`PUSH24/L/ladder/` by rsync, without `NOTES.md`, `logs/`, `audit/`). The integration repository
`~/research/leanc/ladder/` was only read (hashes, `git status`). Artifacts: `PUSH24/L/ladder/audit/`.

## Verdict

**Every claimed theorem is proved, with the standard three axioms only, through the imported, pinned definitions.
No ERROR.** Four GAPs of wording (the claim needs a qualifier; the Lean statements are true as stated):

- **GAP 1** (`Even.lean:360`, `conj10_even`): the type is "∃ c > 0, ∃ B, ∀ even b with b mod 5 ≠ 1 and b ≥ B";
  c = 1/8 and B = 2^80000 are the proof's witnesses, not part of the statement. The statement with explicit
  c = 1/8, b ≥ 2^80000 is `main10_even`, which is in convenient terms (Setup intervals), not through `Niceness.A`.
- **GAP 2** (`MainJ.lean:129, 164, 175`, `mainJ_r`, `mainJ`, `mainJ_lower`): "|A|" there is not the conjectures'
  `A_b` but #{t < M : (b−1) ∣ (N₁+t)² + (N₁+t)³} for an arbitrary interval satisfying `Conj10.Setup`; the "output
  digits" are the w₂ lowest digits of n² and the w₃ lowest of n³, zero-padded. b need not be even; for odd b this
  congruence set is disjoint from the conjectures' A_b. The link to A_b is `theoremJ_A` (lower bound only).
- **GAP 3** (`MainJ.lean:199`, `theoremJ_A`): besides b mod 5 ≠ 1 it assumes **2 ∣ b** (and m ∣ b, m ≥ 2,
  (m(⌊log₂ b⌋+5))^447 ≤ b). The claim's "for b mod 5 ≠ 1" omits evenness. Only the lower bound is stated through
  `Niceness.A`; the two-sided estimate is not.
- **GAP 4** (claim 2's constants): D = (37548(m+4)+2)(⌊log₂ b⌋+1) is `mainJ`'s (r = 446). `mainJ_r` has
  D = (84(m+4)(r+1)+2)(⌊log₂ b⌋+1) under (m(⌊log₂ b⌋+5))^(446(r+1)) ≤ b^r, 1 ≤ r ≤ 446.

## 1. Rebuild

- Mirror vs integration head: the integration repository is at `563008a40322f4a61abfc68f131e410a1a6082ff`,
  `git status --short` empty; all 16 tracked files (`.gitignore`, `Check.lean`, `Ladder.lean`, `lakefile.toml`,
  `lake-manifest.json`, `lean-toolchain`, the ten `Ladder/*.lean`) have **identical sha256** in my copy of the
  mirror (`audit/ladder-head.sha`, `audit/audit-copy.sha`). The mirror's extra files (`NOTES.md`, `logs/`) are
  untracked hand-over notes.
- Dependencies as `lakefile.toml` names them: path `../weyl-top` (HEAD `4b8af12`), `../digitsum-crude`
  (`f92b3c0`), `../conj10` (`ce2c67e`), all `git status` clean; `.lake/packages` set up as `ladder` does: nine
  absolute links to `digitsum-crude/.lake/packages/<x>` (Mathlib at `fc4f59e5…`, clean) and
  `niceness-conjectures` → `conj10/.lake/packages/niceness-conjectures`: `git rev-parse HEAD` =
  **`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`**, remote `https://github.com/danstoyell/nice_numbers_research`,
  `git status` clean (`audit/deps.txt`). `lakefile.toml` and `lake-manifest.json` pin that rev with
  `subDir = "conjectures/lean"`, `type git`. No `lake update`, no `lake exe cache get`. After the build no file
  under the `.lake` of `conj10`, `weyl-top`, `digitsum-crude`, the conjectures' clone or Mathlib was newer than my
  checkout (`find -newer`: 0 each).
- `nice -n 10 lake build`: **exit 0**, "Build completed successfully (18350 jobs)" (`audit/build.log`). Only the
  eleven `Ladder` targets were built; everything else replayed (no Mathlib or dependency file compiled).
  Warnings: "exponent N exceeds the threshold 256" (Ladder: `Even` 21, 29, 61, 114, 131; `ParamsJ` 83, 126, 156,
  551; `MainJ` 171, 181, 206; plus replayed ones of `Conj10`), "imports `Mathlib` … module system" (`Multi` and
  replayed dependency files). Both harmless (elaborator notes; the kernel checks the proofs). **`grep -ci sorry
  build.log` = 0.** Last lines:

```
⚠ [18344/18350] Built Ladder.ParamsJ (10s)
warning: Ladder/ParamsJ.lean:551:48: exponent 455 exceeds the threshold 256, ...
⚠ [18346/18350] Built Ladder.MainJ (7.2s)
warning: Ladder/MainJ.lean:171:2: exponent 446 exceeds the threshold 256, ...
warning: Ladder/MainJ.lean:181:4: exponent 446 exceeds the threshold 256, ...
warning: Ladder/MainJ.lean:206:4: exponent 446 exceeds the threshold 256, ...
✔ [18348/18350] Built Ladder (4.0s)
Build completed successfully (18350 jobs).
```

- `lake env lean Check.lean`: exit 0, 66 `#print axioms` lines: 65 print `[propext, Classical.choice,
  Quot.sound]`, `Ladder.blk_lt` prints `[propext]` (a subset). No `sorryAx` (`audit/check-out.txt`).
- My file `audit/Audit.lean` (`lake env lean Audit.lean`: exit 0, `audit/audit-out.txt`), verbatim:

```
'Ladder.conj10_even' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ladder.main10_even' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ladder.mainJ_r' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ladder.mainJ' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ladder.mainJ_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ladder.theoremJ_A' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ladder.inversionJ' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ladder.compareL' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ladder.loc_blk' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## 2. Forbidden constructs (my greps over `Ladder.lean`, `Check.lean`, `Ladder/*.lean`)

- `sorry`: four hits, all in module docstrings (`Loc.lean:7`, `Multi.lean:6`, `Transfer3.lean:7`, `MainJ.lean:9`:
  the stale S0 sentence "`sorry` where not yet proved"); no `sorry` token in code (and none in the build log).
  REMARK: the docstrings are stale, nothing else.
- `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`, `notation`,
  `infix*`, `prefix`, `postfix`, `macro`, `macro_rules`, `syntax`, `elab`, `scoped`, `local`, `attribute`, `@[…]`
  (so no `@[simp]`): **no hit**.
- `set_option`: `linter.unusedVariables false` once per module (10×); `maxRecDepth 20000 in` at `Even.lean:133,
  145, 177` (`DE_lin`, `DE_quad`, `DE_facts`). Both allowed.
- `instance`: one, `CountJ.lean:32`, `DecidablePred (Bal b m w₂ w₃ N₁)` by `inferInstanceAs`. Harmless: a
  decidability instance for the package's own predicate (any two `Decidable` instances are equal; the filtered
  set does not depend on it). `theoremJ_A` does not use `Bal` in its statement.
- `decide`: as a tactic only in `Transfer3.lean:17` (`expo3`: four equalities of small numbers `expA 3 = 31` …),
  small. In `MainJ.lean:204, 221, 228` `decide` is the `Bool` coercion inside `countP`, not a tactic.
- `Niceness`: no `namespace Niceness`, no `open Niceness`; every occurrence is a fully written use of an imported
  name (`Even.lean:361–377`, `MainJ.lean:115–231`). In Lean: 227 constants `Niceness.*`, **0 declared outside a
  `NicenessConjectures.*` module**; **0** names containing `.Niceness.` or `Ladder.Niceness`. The statements use
  `Niceness.A` (`NicenessConjectures.Basic`), `Niceness.lowHalfCount` (`.Statements`), `Niceness.word` (`.Basic`).

## 3. The statements, in plain mathematics

Imported definitions (`#print` output, `audit/audit-out.txt`): for a base b, ℓ(x) = number of base-b digits of
x (`Nat.digits`, no leading zeros, ℓ(0) = 0); I_b = {n < b^{⌊(b−2)/5⌋+1} : ℓ(n²) + ℓ(n³) = b};
A_b = {n ∈ I_b : n² + n³ ≡ b(b−1)/2 (mod b−1)} (natural division; for even b this is (b−1) ∣ n²+n³,
`Conj10.digitSumOK_iff`); word(n) = digits(n²) ++ digits(n³); lowHalfCount(b, n) = number of entries of word(n)
that are < b/2 (natural division). `Conj10`: `digit b i N = ⌊N/bⁱ⌋ mod b`; `Cong b N₁ t` ⇔ (b−1) ∣
(N₁+t)² + (N₁+t)³; `lowc b w N` = #{i < w : digit_i(N) < b/2} (zero-padded to w digits); `Scnt` = lowc over w₂
digits of n² plus w₃ of n³; `Setup b w₂ w₃ N₁ M`: w₂ + w₃ = b, b ≤ 3w₂, b ≤ 3w₃, M ≥ 1, N₁ ≤ M+1,
(N₁+t)² < b^{w₂} and (N₁+t)³ < b^{w₃} for t < M, b^{w₂} ≤ b²M², b^{w₃} ≤ b²M³. Local (`Ladder`):
`blk b m d = ⌊d/(b/m)⌋` (block of a digit: with m ∣ b, block c = [c·b/m, (c+1)·b/m)); `blkc b m c w N` =
#{i < w : blk(digit_i N) = c}; `Ncnt` = blkc over w₂ digits of n² + over w₃ digits of n³; `Bal` ⇔ ∀ c < m,
Ncnt = b/m; `Mcen b m = b!/(((b/m)!)^m · m^b)` (real); `GJ b m = m(⌊log₂ b⌋+5)` (`Nat.log 2`, = ⌊log₂ b⌋ for
b ≥ 1); `DJ b m r = (84(m+4)(r+1)+2)(⌊log₂ b⌋+1)`. Checked in Lean: `DJ b m 446 = (37548(m+4)+2)(⌊log₂ b⌋+1)`.
Every local definition says what its name says. No `Niceness` definition is restated locally.

### Claim 1

**`conj10_even`.** There are a real c > 0 and a natural B such that for every natural b with 2 ∣ b, b mod 5 ≠ 1,
b ≥ B: c·|A_b|/√b ≤ #{n ∈ A_b : lowHalfCount(b, n) = b/2}. (Proof: c = 1/8, B = 2^80000.) Since n ∈ A_b has exactly
b output digits, "= b/2" says half of them lie below b/2. Through `Niceness.A`, `Niceness.lowHalfCount` of the
pinned commit, not copies. **GAP 1** above. **Implies the public conjecture:** `Audit.lean` derives
`Niceness.conj10` from `conj10_even` in four lines (b = 2ᵏ, 4 ∤ k is even and ≢ 1 mod 5 by
`Conj10.two_pow_mod_five`); kernel-checked. Non-vacuity: for every b concerned `I_structure` gives a Setup with
|A_b| = #{t < M : Cong} ≥ M/(2b) > 0 (`card_cong_lower`), so the conclusion forces |A_b|/(8√b) > 0 balanced roots.
REMARK: for b ≡ 1 mod 5 nothing is said about A_b.

**`main10_even`.** For all naturals b, w₂, w₃, N₁, M with b ≥ 2^80000, 2 ∣ b and `Setup b w₂ w₃ N₁ M`:
#{t < M : Cong}/(8√b) ≤ #{t < M : Cong ∧ Scnt = b/2}. Here "digits" are the zero-padded w₂ resp. w₃ lowest digits
(no b mod 5 hypothesis; the Setup carries the structure).

### Claim 2

**`mainJ_r`.** For naturals b, m, r, w₂, w₃, N₁, M with m ≥ 2, m ∣ b, 1 ≤ r ≤ 446,
(m(⌊log₂ b⌋+5))^{446(r+1)} ≤ b^r and `Setup b w₂ w₃ N₁ M`: with C = #{t < M : (b−1) ∣ n²+n³} (n = N₁+t),
X = #{t < M : (b−1) ∣ n²+n³ and, for every c < m, exactly b/m of the w₂ lowest digits of n² and the w₃ lowest
digits of n³ (zero-padded) lie in block c}, P = b!/((b/m)!^m m^b), D = (84(m+4)(r+1)+2)(⌊log₂ b⌋+1):
|X − C·P| ≤ 2·(m(4D)²/b)·C·P. **`mainJ`** is r = 446 under (m(⌊log₂ b⌋+5))^447 ≤ b. **`mainJ_lower`** (same
hypotheses as `mainJ`): C·(m!/m^m/2)/√(b^{m−1}) ≤ X. These match the claim's constants exactly, with **GAP 2**
(what C and X count) and **GAP 4**.

**`theoremJ_A`.** For naturals b, m with m ≥ 2, m ∣ b, 2 ∣ b, b mod 5 ≠ 1, (m(⌊log₂ b⌋+5))^447 ≤ b:
(m!/(2m^m))·|A_b|/√(b^{m−1}) ≤ #{n ∈ A_b : for every c < m, exactly b/m entries d of digits(n²) ++ digits(n³)
satisfy ⌊d/(b/m)⌋ = c} (conjectures' `A`, `word`; no padding, but n ∈ A_b has exactly b output digits). **GAP 3.**

**Non-vacuity (checked in Lean by `decide +kernel`, and in Python `audit/thresholds.py`):** (m, b) = (2, 2^6101),
(3, 3·2^6400), (4, 2^6701) satisfy m ∣ b, 2 ∣ b, b mod 5 ≠ 1 and GJ^447 ≤ b; `theoremJ_A` instantiated at
(3, 3·2^6400) type-checks. The smallest admissible ⌊log₂ b⌋ is 6064 (m = 2), 6356 (m = 3), 6562 (m = 4),
6851 (m = 6), 7214 (m = 10); there the relative error 2m(4D)²/b is ≈ 2^−5998, 2^−6289, 2^−6494, 2^−6782, 2^−7142
(D = 1.37·10⁹ … 3.79·10⁹). At such b, `I_structure` (b ≥ 64, b mod 5 ≠ 1) supplies a Setup, |A_b| > 0, so the
lower bound asserts ≥ (1/4)|A_b|/√b (m = 2), (1/9)|A_b|/b (m = 3), (3/64)|A_b|/b^{3/2} (m = 4) block-balanced roots,
a positive number. REMARK: the hypotheses force 4m(4D)² ≤ b (`sideJ`), so the relative error is always ≤ 1/2;
the two-sided estimate is never trivial. Toy semantics in Lean: base 8, m = 2, n = 21: word = [1,7,6,5,5,0,2,2],
4 digits in each block (`simp`).

## 4. What I did not check

- The mathematics of the 3031 lines beyond what the kernel checks (relied on the build and `#print axioms`); the
  departures of the blueprint (§4) and its constants beyond the identity for D.
- A fresh clone of the conjectures' repository: I used the shared pinned clone (`git` HEAD and clean status only;
  the conj10 audit `LEAN610/conj10/AUDIT.md` compared that clone with a fresh one byte for byte).
- Upstream changes to the conjectures since the pin (not fetched; no network contact).
- That Lean's kernel and Mathlib are sound (standard trust base).

Cleanup: my checkout (`.lake/build` 85 MB) is left in place; eventeo free space 30 GB.
