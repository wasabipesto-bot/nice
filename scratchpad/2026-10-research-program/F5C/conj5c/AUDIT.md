# Audit (conj5c): independent rebuild and statement audit

Auditor: an Opus agent that did not write the package, working alone. Report written 2026-12-15 12:40 UTC
(module builds 12:22:53 to 12:37:57 UTC). Checkout `eventeo:~/research/leanc/audit-conj5c/`, from the ivory mirror
`F5C/conj5c/` by rsync. The prover's directory `~/research/leanc/conj5c/` was not read or touched. Evidence:
`F5C/conj5c/audit/`.

**Verdict: PASSED.** `F5C.theoremA_20` is, token for token, the target `Conj5All.theoremA_20` (every base b ≥ 20:
eventually every feasible k has a k-nice number), and `F5C.conj5_holds : Niceness.conj5` (b₀ = 20); both rebuilt
from source on the three standard axioms only. The pinned definitions are those of rev 7eb2feab. Nothing vacuous:
in base 20 every k is feasible, so the theorem gives k-nice numbers in base 20 for unboundedly many k (compiled).

## 1. Sources and dependencies

- Checkout = mirror: after the build, every `.lean`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain` in the
  checkout is sha256-identical to the mirror (`audit/post-build.txt` vs `mirror-hashes.txt`). `lean-toolchain` is
  `leanprover/lean4:v4.36.0`.
- `.lake/packages`: a real directory of absolute links to the `readlink -f` targets of
  `~/research/leanc/conj5b/.lake/packages` (as for `audit-conj5b`). No `lake exe cache get`, no `lake update`.
  Each target is at its manifest revision with a clean tree (`audit/pkg-revs.txt`): mathlib `fc4f59e5…`,
  batteries, aesop, Qq, plausible, LeanSearchClient, importGraph, proofwidgets, Cli all match; the conjectures
  repository is at **`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`**, and its 8 `conjectures/lean/` files are
  sha256-identical to the reference copy `../2026-11-external/dan-1130/conjectures/lean/` used by the conj5b audit
  (`ev-pin.txt` = `ref-pin.txt`).
- Path dependencies (from the lakefile: `conj5f`, `knice`, `weyl-top`, `digitsum-crude`, `conj10`, `ladder`; conj5b
  is **not** a dependency, only the source of the package links): each at the head recorded in the conj5b audit
  (`conj5f e9cebd48`, `knice 81d175f`, `weyl-top 4b8af12`, `digitsum-crude f92b3c0`, `conj10 ce2c67e`,
  `ladder 563008a`), each clean. Every `.lean`/lakefile/manifest/toolchain file of each is **sha256-identical to
  its ivory mirror** (`F5/conj5/`, `PUSH24/V/knice/`, `LEANC/weyl-top/`, `LEANC/digitsum-crude/`,
  `LEAN610/conj10/`, `PUSH24/L/ladder/`); the mirrors only have extra files (their auditors' `audit/*.lean`, one
  `logs/m7-trace.lean` in ladder). No difference to report (`audit/dep-hashes.txt`).
- **No dependency was rebuilt:** `lake build Conj5.Formal KNice5.Classes KNice5.Feasible KNice5.Word
  NicenessConjectures.Statements --no-build` → "All targets up-to-date (18317 jobs)", exit 0, before building;
  afterwards no file of the six path packages (build directories included) and no build file of mathlib,
  batteries or the conjectures package is newer than my checkout's lakefile.

## 2. Build (one Lean process at a time, `nice -n 19`, detached script `audit/audit-build.sh`, PID recorded)

| step | exit | time (UTC) |
|---|---|---|
| `lake build F5C.Interior` | 0 | 12:22:53–12:23:03 |
| `F5C.Design` | 0 | 12:23:03–12:23:49 |
| `F5C.Macro`, `Strings`, `HighPart` | 0, 0, 0 | 12:23:49–12:27:08 |
| `F5C.Expansion` | 0 | 12:27:08–12:30:46 |
| `F5C.SwitchAux`, `Switch`, `Compare`, `Lifts`, `Solve`, `Main` | all 0 | 12:30:46–12:35:09 |
| `F5C.IC20`, `F5C.Classes20`, `F5C.Final` | 0, 0, 0 | 12:35:09–12:37:31 |
| `lake build` (full) | 0, "Build completed successfully (18351 jobs)" | 12:37:32–12:37:57 |
| `lake env lean Audit.lean` (mine) | 0 | 12:38:42–12:38:49 |
| `lake env lean Check.lean` (theirs) | 0 | 12:38:18–12:38:25 |

No log mentions `sorry` (0 matches over all `build-*.log`). Package warnings are linter/deprecation only
(`if_pos`/`if_neg` deprecated, unused simp arguments, unused variables, `push_neg` deprecated, never-executed
tactic branches, "consider adding `module`" for Interior's Mathlib imports): cosmetic. (A first run of my own
`Audit.lean` failed at 12:38:12 on a lemma of mine with a wrong residue, `feasible23 (10j+2)`, which is
infeasible since 23·2 ≡ 1 mod 5; corrected to `10j` and re-run.)

## 3. Keyword scan (every `.lean` of the package and the lakefile; `audit/grep-hits.txt`, `grep-commands.txt`)

No `sorry`, `admit`, `axiom` (other than `#print axioms` in `Check.lean` and Interior.lean:233–234),
`native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`, `instance`, `notation`/`infix`,
`macro`/`syntax`/`elab` commands, `attribute`, `local`, `private`, `scoped`, `#eval`, `run_cmd`. Hits, all harmless:
- `set_option linter.unusedVariables false` (Classes20:13), `set_option linter.unusedSectionVars false`
  (Expansion:1616): linters only.
- `@[simp]` on 20 lemmas (7 in Macro, 13 in Expansion): Macro (485–496, 1106–1108) and Expansion (514–561, 1813, 1823, 3380–3381): all about
  the package's own definitions (`eY`, `eZ`, `tsum`, `zdeg`, `macroPart`, `labelPart`, `mpos`, `Rn`, …), none about
  a standard symbol of a main statement; byte-identical to conj5f's audited files apart from the import line.
- `noncomputable irreducible_def M0 / V0 / KK` (Main:23, 91, 95): ordinary definitions behind an opaque wrapper
  (Mathlib's `irreducible_def`, sound); `KK` appears only in `theoremC_20`'s hypothesis, not in `theoremA_20`.
- `decide (…)` as a Bool-valued function in definitions (Main:66, 192; Macro:196, 1588; Expansion:2106, 2135),
  not the tactic; `omit … in` (Expansion:3543, 4034) only drops section variables.
- `macroOf`, `MacroBounds`, `macroSet`, … : identifiers, not the `macro` command.
- lakefile: `autoImplicit = false` (stricter).
`Interior.lean` (extra check 2) has no hit other than its two `#print axioms` lines and imports only six Mathlib
modules.

## 4. Axioms and statements (`audit/Audit.lean`, my own file; output `audit/audit-out.txt`)

`#print axioms` of `F5C.theoremA_20`, `F5C.conj5_holds`, `F5C.theoremC_20`, `F5C.ic_of_20`, `F5C.class20`,
`F5C.uk_band`, `F5C.WW_eq_image`, `F5C.Astar_outer`, `F5C.Aprime_central`, `Lumen.Interior.modified`: each exactly
**`[propext, Classical.choice, Quot.sound]`**. `Check.lean` (theirs) prints the same for its seven names.

### (a) The main statements, literally

```
F5C.theoremA_20 : ∀ (b : ℕ), 20 ≤ b → ∃ K, ∀ (k : ℕ), K ≤ k → Niceness.KFeasible b k → ∃ n, Niceness.KNice b k n
F5C.conj5_holds : Niceness.conj5
@F5C.theoremC_20 : ∀ {b : ℕ}, 20 ≤ b → ∀ (k : ℕ), Conj5.KK b ≤ k → Niceness.KFeasible b k → ∃ n, Niceness.KNice b k n
```
with the pinned definitions (printed in `audit-out.txt`): `len b x = (Nat.digits b x).length`,
`word b 2 3 n = digits_b(n²) ++ digits_b(n³)`, `KNice b k n ⇔ ∀ d < b, count d (word b 2 3 n) = k`,
`KFeasible b k ⇔ ∃ n, len b (n²) + len b (n³) = kb ∧ n² + n³ ≡ k·⌊b(b−1)/2⌋ (mod b−1)`,
`conj5 ⇔ ∃ b₀, ∀ b ≥ b₀, ∃ K, ∀ k ≥ K, KFeasible b k → ∃ n, KNice b k n` (checked by `Iff.rfl` against the
fully unfolded form in `Audit.lean`).

**In ordinary mathematics:** for every integer base b ≥ 20 there is K such that for every k ≥ K, if some n has
ℓ_b(n²) + ℓ_b(n³) = kb and n² + n³ ≡ k·b(b−1)/2 (mod b − 1), then some n has the property that in the base-b
digits of n² followed by those of n³ every digit 0, …, b−1 occurs exactly k times. `Nat.digits` has no leading
zeros and gives the empty list at 0; b(b−1)/2 is exact; b ≥ 20 excludes bases 0, 1 and the underflow of b − 1.
`conj5_holds = ⟨20, theoremA_20⟩`.

### (b) Against the targets and the written theorem

- **`Conj5All.theoremA_20`** (`ASSESS/conj5all/Conj5All.lean`): I copied its statement and `HoldsFrom` verbatim
  into `Audit.lean` (textual `diff` of the lines: identical) and proved them `:= F5C.theoremA_20`; also
  `example : HoldsFrom 20 := F5C.theoremA_20`. Lean's own `theoremA_20` in `Final.lean` has the same two lines
  (`:=` instead of `:= by`). **Equivalent (identical).**
- **Written theorem** (PR 18 `PROOF.md`, referee CHECK-A "recordable statement"): "for every b ≥ 20 there is K(b)
  such that every k ≥ K(b) with `KFeasible b k` has a positive integer n with `KNice b k n`". One difference: Lean
  does not say n ≥ 1. **Equivalent**: `KNice b k 0` forces k = 0 (the word is empty), so with K replaced by
  max(K, 1) the n is positive; compiled as `AuditC.positive_form`. K(b) is not evaluated in either.
- **Audited `F5B.theoremA`** (b ≥ 216, printed in `F5B/conj5b/audit/audit-out.txt`): written out and compiled as
  `AuditC.implies_F5B_statement := fun b hb => F5C.theoremA_20 b (by omega)`; `Niceness.conj5` follows both as
  `⟨20, F5C.theoremA_20⟩` and `⟨216, implies_F5B_statement⟩` (extra check 5). The new statement is **stronger**, by
  the threshold only.
- `theoremC_20` vs V2's Theorem C: V2 needs "b ≥ 20 and IC(b)"; Lean needs b ≥ 20 only (IC is proved for every
  b ≥ 20 by `ic_of_20` with the new marginals). The threshold is `Conj5.KK b` of the forked `F5C.Main` (built from
  the new design), not V2's numerical K(b), as PR 18 §4 says. Stronger hypothesis-wise; same conclusion.

### (c) `theoremC_20`'s proof vs the audited `F5B.theoremC` (`audit/theoremC-diff.txt`)

Of 255/244 lines, the diffs are: the name and `216 ≤ b` → `20 ≤ b`; `hb20` by `hb` instead of `omega`;
`ic_of_216 hb` → `ic_of_20 hb`; and the 11 lines that took `KNice5.class_big216` and derived `10 ≤ w₂` (from
`hw2`) and `b⁴ ≤ Mc` (from `s2`) replaced by one `obtain` from `class20`, which returns `ClassData`, `10 ≤ w₂`,
`b⁴ ≤ M` directly. All other lines are character-identical (the identifiers now refer to the forked modules).

### (d) Extra checks

1. **The eight copied modules** (Macro, HighPart, Expansion, SwitchAux, Switch, Compare, Lifts, Solve) differ from
   conj5f's `Conj5/*.lean` in exactly one line each, the import (`import Conj5.X` → `import F5C.X`): 2 diff lines
   each, equal line counts (1717, 763, 4370, 10, 120, 1577, 489, 521; `audit/copy-diffs.txt`). The other forks:
   `Strings` 12 −/4 + (`sum_Astar` re-proved from `des_sum_Astar`); `Main` 265 −/5 + (the three b ≥ 4096 theorems
   deleted, import lines and a comment; nothing added); `Design` 118 −/64 + (header, `Ystar` new, `Astar` body,
   `des_D_le_half` new, `des_sum_Astar_tail`/`des_sum_Astar`/`des_Astar0_le_half` re-proved with `7 ≤ b`,
   `des_Astar_pos_idx`/`des_ic_D`/`ic_of_large` removed) (`audit/diff-*.txt`).
2. **`Interior.lean`** sha256 `52474fc719485d8072bdb34bfda55fd08b2228a71ee4870c2146a0468558f0d1`, identical to
   `~/projects/niceness-conjectures/contrib/lumen/c5-interior/Interior.lean` (last commit `edba3b36`, tree clean
   for that path; `audit/interior-hash.txt`). Nothing forbidden in it (§3).
3. **Definitions vs PR 18 §2** (t = t₁⁰ = 3/20, s = z − t, z = `zz b` = t⁰_q, p = b − 1, so p − 1 = b − 2, 1 − s =
   1 + 3/20 − z): `QQ b = 5/b − 3u₀` = Q; `Abar` = Ā; `Astar b 0 = Q/(2·(1 − 3/20)) = 10Q/17` = X;
   `Ystar b = (Q − (1 − s)X)/s` = Y; `Astar b c = (Ā_c − s(1 − Y)/(p − 1))/(1 − s)` (c ≠ 0) = (Ā − sA′)/(1 − s)
   with A′_c = (1 − Y)/(p − 1); `Aprime = (Ā − (1 − s)A_*)/s` (old formula) = A′ by `Aprime_central`;
   `Al = A′ + (1/20)(e_{l−1} − w)` with w indexed c ↦ w_{c+1}: all as in §2. `IC b` is the lower bound
   1/(2(p − 1)) for A_* and every A_l on residues c < p: the string-lemma hypothesis. Statements: `WW_eq_image`
   (b ≥ 7, k′ ∈ {1,2}): conj5f's coset set W_c equals 𝔤·{i < p·r : p ∤ i, ⌊(p+1)i/(pr)⌋ = c}, r = `csz b k′` (the
   floor law of PR 18 §1); `uk_band`: u^{(k′)}_c = #bin/((p − 1)r); `Astar_outer` (b ≥ 7) and `Aprime_central`
   (b ≥ 20): the new vectors are Lumen's `outer`/`central` with s = z − 3/20; `Lumen.Interior.modified` (p ≥ 19,
   p ≤ 3r, p ≤ 3t, 237/2000 ≤ s ≤ 1/8, (p − 1)w ≤ 67/64, i ≥ 0) gives both lower bounds and the mixture identity:
   these are exactly §1's (1), §2's interior bound and the mean identity. `class20` (b ≥ 20, w ≢ 1 mod 5, w ≥ 30):
   ∃ N₁ M w₂ w₃ with knice's `ClassData b w N₁ M w₂ w₃` (the roots with ℓ(n²) + ℓ(n³) = w are exactly
   [N₁, N₁ + M), with constant lengths w₂, w₃, M ≥ b, N₁ ≥ 1), 10 ≤ w₂ and b⁴ ≤ M; used at `Final.lean:60` with
   w ≥ 30 and w ≢ 1 (mod 5) established just above, exactly the facts the old proof derived from `BigClass`.
   (The proofs of these lemmas were not read; the kernel checked them.)
4. **Non-vacuity** (compiled in `Audit.lean`): `feasible20 : ∀ k, KFeasible 20 k` (knice's audited
   `feasible_iff_six`: 20k ≡ 0 mod 5 and 20 ≢ 3 mod 4); `feasible23 : ∀ j, KFeasible 23 (10j)` and
   `not_feasible23_odd` (the parity condition really bites at b = 23); `unbounded20 : ∀ K, ∃ k ≥ K, ∃ n,
   KNice 20 k n` (from `theoremA_20`: so the theorem has content at b = 20 for unboundedly many k);
   `not_knice_zero : 1 ≤ k → ¬ KNice 20 k 0` and `not_knice_one : ¬ KNice 20 k 1` (the conclusion is not
   satisfied by a degenerate n; a k-nice n has ℓ(n²) + ℓ(n³) = 20k). The only trivial instance, `KNice 20 0 0`,
   is at k = 0, which `positive_form` shows is irrelevant.
5. See (b): implication to the b ≥ 216 statement and to `conj5` compiled.

### (e) Independent numerical check (exact `Fraction`, `audit/ic_check.py`, output `ic_check-out.txt`)

From the Lean definitions as read (not the prover's or contributor's scripts), for every 20 ≤ b ≤ 300: the floor-law
u, Q, X, Y, A_*, A′, A_l; both sums are 1, A′ is the `central` vector, 237/2000 ≤ s ≤ 1/8, (p − 1)w_l ≤ 67/64, and
IC holds for the new design at **every** base (no failure). Smallest ratio of a state probability to the floor
1/(2(p − 1)): **1.110740 at b = 22**, which is Lumen's stated minimum (p − 1)·entry =
614336257637781913/1106174668240322373 times 2 (1.1107400…). The **old** uniform-tail design fails IC at exactly
19 bases in [20, 300]: 21, 22, 23, 25, 27, 28, 29, 31, 33, 34, 35, 37, 40, 43, 46, 52, 58, 64, 70: the "19
exceptions" of PR 18, and it holds at every b from 71 to 300 (V2 §0's remark). Also (1.6)⁶ = 16.78 < 20 (`six_sesq`).

## 5. What I did not check

The proofs of the forked lemmas were checked by the kernel only, not read; conj5f/knice/conj10/ladder/weyl-top/
digitsum-crude were not re-audited (byte identity with their mirrors and unchanged heads only). I did not read
V2's written proof beyond its statements, nor re-referee PR 18 (two referee reports exist). `Conj5.KK b` was not
evaluated (irreducible, astronomically large); non-vacuity rests on the compiled facts in (d)4. `Conj5All.lean`
itself was not compiled (it imports `F5B.Main`, not a dependency here); its statement was transcribed and the
transcription compiled. No process of mine is left on eventeo or ivory; the checkout `audit-conj5c` stays on
eventeo with its build.
