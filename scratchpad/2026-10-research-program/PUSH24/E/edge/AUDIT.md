# Audit (edge): independent rebuild and statement audit

Auditor: an Opus agent that did not write the package, working alone. Report written 2026-12-12 04:58 UTC
(build 04:54:05 to 04:55:55 UTC). Checkout: `eventeo:~/research/leanc/audit-edge/` (from the ivory mirror
`PUSH24/E/edge/` by rsync, without `NOTES.md`, `logs/`, `audit/`). The integration repository
`~/research/leanc/edge/` was only read (hashes, `git status`). Evidence: `PUSH24/E/edge/audit/`.

## Verdict

**Every claimed theorem is proved, with the standard three axioms only; the law of large numbers and θ are stated
through the conjectures' own imported `Niceness.I` and `Niceness.distinctLetters`. No ERROR.** The definitions in
`Edge/Defs.lean` say what they should; no hypothesis is unsatisfiable (E1 is instantiated in Lean by me at every
b ≥ 2^100, see §5) and no exceptional set can be everything (`card_excE_le`). Three GAPs of wording:

- **GAP 1** (`LLN.lean:346`, `almost_all_lower`): it has the extra hypothesis **8000(ℓ+1)² ≤ ε·b** (besides
  ε > 0, b ≥ 2^100, b mod 5 ≠ 1). The claim "all but 12/(ε²b) of I_b have D(n) ≥ (1 − 1/e − ε)b" must carry it.
- **GAP 2** (`Theta.lean:322`, `theta_holds`; `Theta.lean:342`, `conj6_theta`): both are "∃ B, ∀ b ≥ B …"; the value
  B = 2^100 is the proof's witness, not part of their statement. The explicit form "for every b ≥ 2^100 with
  b mod 5 ≠ 1" is `theta_I` (`Theta.lean:331`). `conj6_theta` assumes `Niceness.Admissible b` (b mod 5 ≠ 1 **and**
  b mod 4 ≠ 3), i.e. it is exactly his conjecture 6's inner statement with θ = 6405/10000; it is weaker in its
  hypothesis than `theta_I`, which needs only b mod 5 ≠ 1.
- **GAP 3** (claim 1's "allowed middle range", `EquiK.lean:164`, and the same in `E3`): the positions are
  (e, t) with e ∈ {2, 3}, **s + 2λ ≤ t, t + κ + 2 ≤ e(s + T), t + 1 ≤ b**; "digit t of nᵉ" is ⌊nᵉ/bᵗ⌋ mod b,
  i.e. **zero-padded** (a position above the length of nᵉ reads 0). The claim should say so; with n₀ < b^s the
  upper end can exceed the length of nᵉ for small x.

REMARKs: E1 does not assume λ ≤ s (stronger than the blueprint's block form, which `E1_block` gives); the
hypothesis b mod 5 ≠ 1 of the LLN costs nothing (I_b is empty for b ≡ 1 mod 5); E3 has content only when
σ > #J (§4.4); one auto-generated equation lemma `Niceness.len.eq_1` lives in `Edge.Roots` (§2); stale docstring
in `EquiK.lean:5` ("`E1_block` with `sorry`"; it is proved).

## 1. Rebuild

- Mirror vs integration head: integration repository at `2edca0a63c923f95b95a4bc7fcfedc3cb223e1cb`,
  `git status --short` empty, no untracked files; all 17 tracked files (`.gitignore`, `Check.lean`, `Edge.lean`,
  the eleven `Edge/*.lean`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`) have **identical sha256** in
  my copy of the mirror (`audit/deps.txt`). The mirror's extra `NOTES.md`, `logs/` are untracked hand-over notes.
- Dependencies as `lakefile.toml` names them: Mathlib `v4.36.0`; `niceness-conjectures` git
  `https://github.com/danstoyell/nice_numbers_research` rev `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`,
  `subDir = "conjectures/lean"` (manifest: `type git`, same rev and inputRev); path `../weyl-top` (HEAD `4b8af12`),
  `../digitsum-crude` (`f92b3c0`), `../conj6` (`be3ca57`), each `git status` clean. `.lake/packages` set up as
  `edge` does: nine absolute links to `digitsum-crude/.lake/packages/<x>` (Mathlib HEAD `fc4f59e5…`, clean) and
  `niceness-conjectures → conj6/.lake/packages/niceness-conjectures`: HEAD
  **`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`**, `git status` clean, remote his URL. No `lake update`, no cache
  download. After the build, `find -L … -newer <start stamp>` finds **0** files under `conj6`, `weyl-top`,
  `digitsum-crude`, the conjectures' clone and Mathlib: the pinned dependency's files are untouched.
- `nice -n 10 lake build`: **exit 0**, "Build completed successfully (18330 jobs)" (`audit/build.log`). Built: the
  eleven `Edge` modules and the root `Edge`; everything else replayed (no Mathlib or dependency file compiled).
  Warnings: 38 in `Edge` files, all deprecations (`if_pos`, `if_neg`, `if_true`, `if_false`, `dif_pos`,
  `ite_cond_eq_*`), "automatically included section variable(s) unused", "imports `Mathlib` … module system";
  replayed ones of `Conj6` (exponent threshold 309/800). **`grep -ci sorry build.log` = 0.** Last lines:

```
⚠ [18324/18330] Built Edge.LLN (12s)
warning: Edge/LLN.lean:219:12: `if_neg` has been deprecated: Use `ite_eq_right` instead
✔ [18326/18330] Built Edge.Theta (15s)
✔ [18328/18330] Built Edge (4.5s)
Build completed successfully (18330 jobs).
EXIT=0
```

- `lake env lean Check.lean`: exit 0, 29 lines, all `[propext, Classical.choice, Quot.sound]`
  (`audit/check-out.txt`).
- My file `audit/Audit.lean` (`lake env lean Audit.lean`: exit 0, `audit/audit-out.txt`), verbatim:

```
'Edge.E1' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.E1_block' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.card_excE_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.fibre_lln' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.LLN' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.almost_all_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.theta_holds' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.theta_I' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.conj6_theta' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.E3' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.LLN_cov' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.distinct_vs_missing' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.card_block_fibres' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.joint_countK' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.count_avoid' depends on axioms: [propext, Classical.choice, Quot.sound]
'Edge.fibre_var' depends on axioms: [propext, Classical.choice, Quot.sound]
'audit_E1_instance' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## 2. Forbidden constructs and shadowing (my greps over `Edge.lean`, `Check.lean`, `Edge/*.lean`)

- `sorry`: one hit, a docstring (`EquiK.lean:5`, stale: "`E1_block` with `sorry`"). `axiom`: only the 29
  `#print axioms` lines of `Check.lean`. `admit`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`,
  `instance`, `notation`, `macro`, `syntax`, `elab`, `@[…]`, `attribute`, `local`, `scoped`, `export`, `private`,
  `mutual`, `ofReduceBool`: **no hit**. `partial`: 4 hits, all the English word ("partial blocks") or the name
  `card_partial_le`. **`decide`: not used anywhere.**
- `set_option`: `linter.unusedVariables false` (11×, once per module), `maxRecDepth 20000 in` (7×: `LLN.lean:16,
  45, 86, 124, 287`, `Theta.lean:34`, `PhaseK.lean:43`). Both harmless (linter; elaborator recursion limit for one
  declaration, the kernel re-checks every term).
- `open Classical in`: `Defs.lean:34, 45`, `ResonanceK.lean:31, 43, 119, 153`, `Roots.lean:98`, `LLN.lean:125`
  (decidability instances for filters; harmless).
- Namespaces: every module `namespace Edge`; `open Finset WeylTop` (`Bonf`: `Finset`). No `namespace Niceness`, no
  `open Niceness`; every `Niceness` occurrence is a use of `I`, `distinctLetters`, `len`, `word`, `Admissible`
  written in full. In Lean (`Audit.lean` §3): 192 constants `Niceness.*`, of which **one** is declared outside his
  modules: **`Niceness.len.eq_1 <- Edge.Roots`**, type `∀ b x, Niceness.len b x = (b.digits x).length`. It is
  Lean's auto-generated equation lemma for his definition, created on first use by `unfold Niceness.len`
  (`Roots.lean:16`); it states his definition and changes nothing (REMARK). 333 constants declared in `Edge.*`
  modules, all others in namespace `Edge`; 0 constants with `Niceness` as a non-root component.
  Provenance: `Niceness.I`, `distinctLetters`, `Admissible`, `len`, `word` ← `NicenessConjectures.Basic`;
  `Conj6.LL` ← `Conj6.Params`, `Conj6.numE` ← `Conj6.Phase`, `Conj6.Freq`, `Conj6.Wt` ← `Conj6.Fourier`,
  `Conj6.T6` ← `Conj6.Bridge`, `DigitSum.digit` ← `DigitSumCore.Basic` (all audited packages).

## 3. The definitions (`Edge/Defs.lean`), read literally

ℓ = `Nat.log 2 b` = ⌊log₂ b⌋. "Digit t of x" below always means ⌊x/bᵗ⌋ mod b (`dg`, and the inline form in the
theorems), zero-padded above the length of x.

- `kapE j ρ` = κ = 26(3j + ρ) + 1. `lamE b j ρ σ` = λ = (161j + 53ρ + σ + 3)(ℓ + 1). As claimed.
- `posE b` = {2, 3} × {0, …, b−1}; `famE b j` = subsets of `posE b` of size ≤ j.
- `ResK b lam K pos fq a`: ∃ c ∈ {1, 2}, ∃ Q ∈ [1, K], b^lam ∣ Q·(c·numE₂ + a·3·numE₃) (`Conj6.numE`, audited).
  `resWK` = Σ over non-zero frequency vectors fq ∈ `Conj6.Freq` resonating with a of `Conj6.Wt` (≥ 0).
- **`excE b j ρ σ`** = {a < b^λ : (∃ prime p ∣ b, p^λ ∣ a) or Σ_{J ∈ famE b j} resWK(b, λ, b^κ, J, a) > b^−(j+ρ)}.
  A subset of [0, b^λ), independent of s and T; its size is bounded by `card_excE_le` (§4.1), so it is never all
  of [0, b^λ) when σ ≥ 1.
- `midE λ κ s m` = {2} × [s + 2λ, 2m − κ − 2] ∪ {3} × [s + 2λ, 3m − κ − 2] (ℕ subtraction: empty interval if m is
  small; harmless, gives J = ∅).
- `missing b G n` = #{v < b : no position p ∈ G has digit v} (G a set of (e, t)).
- `GoodFibre b j ρ σ s T n₀ G` = every p ∈ G satisfies E1's position conditions (e ∈ {2,3}, s + 2λ ≤ t,
  t + κ + 2 ≤ e(s+T), t + 1 ≤ b), s + λ + κ ≤ T, and n₀ mod b^λ ∉ excE. G may be larger than j.
- `KL b` = 2(ℓ+1) + 6; `lamL`, `kapL`, `midL`, `lamT`, `kapT`, `ssT`, `TTT`, `midT`, `P2T`, `P3T`: internal
  parameters; they occur in no main statement.
- `Theta num den` = ∃ B, ∀ b ≥ B with b mod 5 ≠ 1, ∃ n, ℓ₂, ℓ₃ with ℓ₂ + ℓ₃ = b, b^(ℓ₂−1) ≤ n² < b^ℓ₂ and
  b^(ℓ₃−1) ≤ n³ < b^ℓ₃ (written b^ℓ ≤ b·nᵉ, which also forces ℓ ≥ 1, so n² has exactly ℓ₂ digits and n³ exactly
  ℓ₃, no padding), and sets P₂ ⊆ [0, ℓ₂), P₃ ⊆ [0, ℓ₃) with num·b ≤ den·#({digit i of n² : i ∈ P₂} ∪ {digit i
  of n³ : i ∈ P₃}). `T6_iff : Conj6.T6 ↔ Theta 633 1000` by `Iff.rfl` (it is `conj6`'s audited `T6`).
- His definitions (audited in `LEAN610/conj6/AUDIT.md` §4, `#print` here identical): I_b = {n < b^(⌊(b−2)/5⌋+1) :
  len(n²) + len(n³) = b}, len = number of base-b digits without leading zeros; D(n) = `distinctLetters b n` = the
  number of distinct values among the digits of n² and of n³ (no padding).

No definition is subtly off: excE is a genuine (not total) exceptional set, the counts are over the claimed sets,
the inequalities run in the non-trivial direction.

## 4. The statements, in plain mathematics

### 4.1 E1 (claim 1)

**`card_excE_le`** (`ResonanceK.lean:155`): for all b ≥ 2^100 and all j, ρ, σ ∈ ℕ: **#excE(b,j,ρ,σ) · b^σ ≤ b^λ.**

**`E1`** (`EquiK.lean:164`): for b ≥ 2^100, all j, ρ, σ, s, T, n₀ ∈ ℕ, every set J of positions with #J ≤ j,
every p = (e, t) ∈ J having e ∈ {2, 3}, s + 2λ ≤ t, t + κ + 2 ≤ e(s + T), t + 1 ≤ b; if s + λ + κ ≤ T and
n₀ mod b^λ ∉ excE(b,j,ρ,σ); then for every v : positions → ℕ with v(p) < b on J:
**|#{x < b^T : ∀ (e,t) ∈ J, digit t of (n₀ + x b^s)^e = v(e,t)} − b^T/b^#J| ≤ 2 b^T / b^(#J+ρ)**.

Matches claim 1 (sets, counts, constants λ, κ, the T-range, the error), with GAP 3 (the exact range and
padding). n₀ is any natural number (only its residue mod b^λ is constrained), and **s ≥ λ is not assumed**
(REMARK: stronger than the claim). For ρ ≥ 1 the error 2/b^ρ is small against the main term 1 (relative).

**`E1_block`** (`EquiK.lean:234`): for b ≥ 2^100, λ ≤ s, 2s + λ + κ ≤ m, 3m ≤ b, a mod b^λ ∉ excE, J ⊆ midE(λ, κ,
s, m), #J ≤ j, v < b on J, every H: |#{x < b^(m−s) : ∀ (e,t) ∈ J, digit t of (H b^m + x b^s + a)^e = v(e,t)} −
b^(m−s)/b^#J| ≤ 2 b^(m−s)/b^(#J+ρ). (a need not be < b^s.)

### 4.2 The law of large numbers (claim 2)

**`fibre_lln`** (`Occupancy.lean:548`): for b ≥ 2^100, any σ, s, T, n₀ and any set G of positions with
`GoodFibre b (KL b) 2 σ s T n₀ G` (j = 2(ℓ+1) + 6, ρ = 2) and #G ≤ b, every t > 0:
#{x < b^T : |missing(G, n₀ + x b^s) − b(1 − 1/b)^#G| > t√b} ≤ (3/2)/t² · b^T. (`fibre_var`: Σ_x (missing −
b(1−1/b)^#G)² ≤ (3/2) b · b^T under the same hypotheses.)

**`LLN`** (`LLN.lean:298`): for b ≥ 2^100 with b mod 5 ≠ 1 and every real t > 0:
**#{n ∈ I_b : |D(n) − (1 − e⁻¹) b| > t√b + 4000(ℓ+1)²} ≤ (3/t²) · #I_b**, with I_b = `Niceness.I b` and
D = `Niceness.distinctLetters b` **imported from his package** (no local copy). Matches claim 2 exactly.
(`LLN_cov`: the same with the factor 3/(2t²) + 3/b.)

**`almost_all_lower`** (`LLN.lean:346`): for b ≥ 2^100, b mod 5 ≠ 1, ε > 0 **with 8000(ℓ+1)² ≤ εb**:
#{n ∈ I_b : D(n) < (1 − e⁻¹ − ε) b} ≤ 12/(ε² b) · #I_b. GAP 1.

Role of b mod 5 ≠ 1: for b ≡ 1 (mod 5), I_b is empty (a root with L digits has len(n²) ∈ {2L−1, 2L},
len(n³) ∈ {3L−2, 3L−1, 3L}, sum ∈ [5L−3, 5L], never ≡ 1 mod 5; checked in Python for b ≤ 16 and in Lean by
`#eval`: #I_6 = #I_11 = 0, `audit/checks-out.txt`, `audit/audit-out.txt`). So the LLN would hold trivially
there; the hypothesis loses nothing (REMARK). It is the first half of his `Admissible`.

### 4.3 θ (claim 3)

- **`theta_holds : Theta 6405 10000`** (`Theta.lean:322`): ∃ B, ∀ b ≥ B with b mod 5 ≠ 1, some n with
  len(n²) + len(n³) = b and position sets as in §3 with 6405·b ≤ 10000·#(digit values at those positions).
- **`theta_I`** (`Theta.lean:331`): **for every b ≥ 2^100 with b mod 5 ≠ 1, ∃ n ∈ I_b with 6405·b ≤ 10000·D(n)**
  (ℕ inequality; ⇔ D(n) ≥ 0.6405 b), I_b and D his.
- **`conj6_theta`** (`Theta.lean:342`): ∃ B, ∀ b ≥ B with `Niceness.Admissible b`, ∃ n ∈ `Niceness.I b`,
  (6405/10000 : ℝ)·b ≤ D(n): literally the body of `Niceness.conj6` with θ := 6405/10000 (compare the `#print`
  of `Niceness.conj6` in `audit/audit-out.txt`); since 6405/10000 > 1 − e⁻¹ (= 0.63212…; margin 0.00838), it
  implies `Niceness.conj6`, though that corollary is not stated in the package (`conj6` proves it with 0.633).

GAP 2 for the explicit threshold. Not met by slack: D(n) ≤ b always and a typical root has D ≈ 0.632 b (`LLN`),
so 0.6405 b is a real constraint above the mean; the numerical closure `numericsT` (y ≥ 0.19999,
G ≥ 0.79999, η ≤ 10⁻⁶) gives 0.64053 (Python), above 0.6405 by 2.8·10⁻⁵.

### 4.4 E3 (claim 4)

**`E3`** (`E3.lean:70`): for b ≥ 2^100, j, ρ, σ, s, T, J, v with E1's position conditions, **λ ≤ s** and
s + λ + κ ≤ T; for every finite set 𝓗 ⊆ ℕ, every decidable predicate P(H, a), and
**S = {n ∈ ⋃_{H∈𝓗} [H b^(s+T), (H+1) b^(s+T)) : P(⌊n / b^(s+T)⌋, n mod b^s)}**:
|#{n ∈ S : ∀ (e,t) ∈ J, digit t of nᵉ = v(e,t)} − #S/b^#J| ≤ 2#S/b^(#J+ρ) + #{n ∈ S : n mod b^λ ∈ excE}.
The sets S allowed: unions of whole blocks of length b^(s+T), filtered by any event on (top block, low s digits).
Matches claim 4. REMARK: for S one whole block and P ≡ true the last term is exactly b^(s+T−λ)·#excE ≤
#S/b^σ, so E3 has content against the main term #S/b^#J only when σ > #J (σ is a free parameter).

## 5. Non-vacuity instances

- **E1, in Lean** (`audit_E1_instance` in `audit/Audit.lean`, axioms standard): for **every** b ≥ 2^100, with
  j = ρ = σ = 1, s = 0, T = λ + κ, J = {(2, 2λ)}: all hypotheses are discharged, a residue a < b^λ outside excE is
  produced from `card_excE_le` (#excE ≤ b^(λ−1) < b^λ), and E1 yields |#{x < b^T : digit 2λ of (a+x)² = v} −
  b^T/b| ≤ 2b^T/b², for every v < b. Numbers at b = 2^100: λ = 22018, κ = 105, T = 22123, e = 2 window
  [44036, 44139] (104 positions), e = 3 window [44036, 66262].
- **E1_block / E3** (Python, `audit/checks-out.txt`): at b = 2^100, (j,ρ,σ) = (1,1,1), s = λ = 22018,
  T = s + λ + κ = 44141, m = s + T = 66159: 2s + λ + κ = m, 3m ≤ b, e = 2 window [66054, 132211]; similarly for
  (2,2,1) and (10,1,2). `card_excE_le` then gives #excE ≤ b^(λ−σ).
- **LLN**: I_b ≠ ∅ (`card_I_ge`: #I_b ≥ b^(LL−1)). At b = 2^100, t = 2: threshold t√b + 4000·101² = 1.78·10⁻¹⁵·b
  (far below b/e), 3/t² = 0.75 < 1; t = 10: 8.9·10⁻¹⁵·b, 0.03. Larger b only improves both.
- **almost_all_lower**: needs ε ≥ 8000(ℓ+1)²/b (= 6.4·10⁻²³ at b = 2^100); at ε = 10⁻³ the fraction bound is
  9.5·10⁻²⁴.
- **θ, LLN**: 2^100 ≡ 1 (mod 5), so b = 2^100 itself is excluded from `LLN`, `theta_I`; b = 2^100 + 1 (≡ 2 mod 5,
  ≡ 1 mod 4, so also `Admissible`) satisfies every hypothesis; the conclusion asks for an actual root of I_b.
  The E1 instance holds at every b ≥ 2^100 and has no congruence condition.

## 6. What I did not check

- The proofs themselves beyond the kernel (that is what the kernel is for); I did not compare the carried-over
  statements with `PUSH24/E/scratch-e-snapshot/`, since no statement looked wrong.
- Whether excE is the set the blueprint/PROOF intend (only that it is explicit, residue-only and bounded).
- Upstream changes to his repository after the pin (audited for `conj6` in `LEAN610/conj6/AUDIT.md`; the pin
  here is the same commit, clean).
- `NOTES.md` prose beyond the statement table (it is stale in places: deviation 5 says `E1_block` is `sorry`).
