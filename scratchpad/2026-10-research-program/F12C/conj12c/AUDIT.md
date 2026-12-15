# AUDIT of `conj12c` (library `F12C`): independent rebuild and statement audit

Auditor: one Opus agent, alone, 2026-12-15 (04:21–04:38 UTC). Brief: `LEANC/BRIEF-AUDIT.md` with the director's
substitutions for `conj12c`; model: `F12B/conj12b/AUDIT.md`. I did not write this proof and changed nothing in it.
Evidence: `audit/` (hash lists, `deps.txt`, keyword scans, `Audit.lean`, `scale_check.py/.out`, `logs/`).

## Verdict

**Passed.** The mirror is byte for byte the integration head `58e83dc`. It rebuilds on a separate checkout, module
by module, with every exit status 0 and no `sorry`. The theorems `conj12_ge`, `conj12_large'`, `conj12_above'`
and the seven named theorems depend only on `[propext, Classical.choice, Quot.sound]`.

- **What `conj12_ge` says.** For every e ≥ 5,592,406, it is the text of `F12B.conj12_large` with `10 ^ e` in
  place of `10 ^ 10 ^ 9`, token for token.
- **Relation to last night's theorem.** It implies `F12B.conj12_large`. I compiled the derivation, at e = 10⁹,
  against `F12B.conj12_large`'s own type.
- **Relation to the pinned conjecture.** It is `Niceness.conj12` with one added hypothesis, 10^e + 1 ≤ b.
- **The threshold is real.** `Large` is a plain inequality on Λ = ⌊log₂(b−1)⌋+1. `large_of_pow` derives it for a
  variable e, and nothing evaluates a big power.
- **What the package does not prove.** It does not prove `Niceness.conj12`. It reduces it to
  2 ≤ b ≤ 10^5,592,406; I compiled that reduction (`audit_conj12_reduction`).

## Part 1: rebuild

**Sources.** Three hash lists agree:
- `audit/mirror.sha256`: 14 files of the mirror, without `NOTES.md`, `build.sh`, `AUDIT.md`, `audit/`.
- `audit/integration-head.sha256`: `git show 58e83dc:<file>` in `~/research/leanc/conj12c`, read only. HEAD is
  `58e83dc6…`. The tree at that commit also holds `build.sh`, which I excluded as instructed.
- `audit/eventeo-checkout.sha256`: my checkout `eventeo:~/research/leanc/audit-conj12c/`, made by rsync from the
  mirror.

**Dependencies** (`audit/deps.txt`). No `lake update` and no `cache get` were run, and nothing was downloaded.
- **Package links.** `.lake/packages` is a real directory of ten absolute links. Each link is the `readlink -f`
  of the matching entry of `conj12c/.lake/packages`.
- **Revisions.** Every git dependency is at its manifest revision with a clean tree: mathlib `fc4f59e5…`,
  batteries, aesop, Qq, plausible, LeanSearchClient, importGraph, proofwidgets and Cli.
- **The conjectures repository.** It is at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, clean. All ten files of
  `conjectures/lean/` are sha256-identical to `2026-11-external/dan-1130/conjectures/lean/`
  (`audit/nc-{reference,eventeo}.sha256`; `Statements.lean 4cea6a1a…`, `Basic.lean eca15a04…`).
- **Path dependencies.** `../weyl-top`, `../conj12p` and `../conj12b` resolve to `~/research/leanc/{weyl-top,
  conj12p,conj12b}`. Their `.lean` sources are byte-identical to the audited mirrors `LEANC/weyl-top/`,
  `F12/conj12p/` and `F12B/conj12b/` (7, 12 and 21 files). Each mirror additionally holds its auditor's
  `audit/Audit.lean`, which is not part of the package (`audit/{weyltop,conj12p,conj12b}-{mirror,eventeo}.sha256`).
- **Nothing in them was rebuilt.**
  - Before the build, `lake build --no-build F12B WeylTop F12 Mathlib NicenessConjectures.Statements` reported
    "All targets up-to-date (18336 jobs)" with exit 0 (`logs/nobuild-deps.log`).
  - In every build log the only `Built` lines are the nine `F12C*` targets. `F12B.Long` appears only as
    "Replayed".
  - `lake-manifest.json` and `lakefile.toml` have the same hashes after the builds as before.

**Builds** (Lean v4.36.0; `nice -n 10 timeout 580 lake build <m>`, one Lean process at a time, each in the
foreground of its own call; helper `logs/build-helper.sh`, `logs/summary.txt`):

| target | exit | wall s (Lean's own) | | target | exit | wall s (Lean's own) |
|---|---|---|---|---|---|---|
| `F12C.Defs` | 0 | 33 (6.1) | | `F12C.Short` | 0 | 64 (36) |
| `F12C.Scale` | 0 | 32 (6.9) | | `F12C.Long` | 0 | 55 (31) |
| `F12C.Freq` | 0 | 202 (176) | | `F12C.Main` | 0 | 32 (6.4) |
| `F12C.Binary` | 0 | 64 (36) | | `F12C` | 0 | 35 (6.3) |
| `F12C.Decomp` | 0 | 40 (15) | | `lake env lean Check.lean` | 0 | 8 |
| | | | | `lake env lean Audit.lean` | 0 | 17 |

No log mentions `sorry` (`grep -il sorry` over every log: none). The warnings are of these kinds only:
- module-system import notices;
- deprecated `if_pos`/`if_neg`;
- unused variables and unused tactics;
- "exponent N exceeds the threshold 256, exponentiation operation was not evaluated". In the F12C modules
  N = 670000 (`Scale` 36, 57), 3639 (`Long` 495) and 259 (`Short` 175). In replayed F12B modules N = 8000000,
  2000000 and 4630. This warning is the elaborator declining to evaluate a power, which is harmless and intended.

`Main` and `Scale`, which contain `10 ^ 8000000`, took 6–7 s of Lean time each, with no warning on that numeral.
So nothing evaluated the big power. `Audit.lean` failed once on my own lemma name (`Nat.pow_le_iff_le_log` does
not exist; I fixed it with `Nat.le_log_iff_pow_le`). The package was not involved.

**Axioms** (`logs/check.log`, `logs/audit.log`). Each of the following depends on exactly
`[propext, Classical.choice, Quot.sound]`:
- `conj12_ge`, `conj12_large'`, `conj12_above'`;
- `core_c`, `short_case_c`, `long_case_c`;
- `freq_lf`, `force_lf`, `binary_obstruction_p`, `scalar_obstruction`;
- `large_of_pow`, `large_of_numeral`;
- all eleven of my audit lemmas.

**Step 3: keyword scan** over the eight modules, `F12C.lean` and `Check.lean` (`audit/keyword-counts.txt`,
`audit/keyword-hits.txt`).
- **Absent:** `sorry`, `admit`, `native_decide`, `decide`, `unsafe`, `implemented_by`, `extern`, `opaque`,
  `partial`, `private`, `notation`/`macro`/`syntax`/`elab`, `attribute`, `@[`, `instance`, `local`, `scoped`,
  `export`, `_root_`, `Classical`, `ofReduceBool`, `noncomputable`, `#eval`.
- **`axiom`:** eight hits, all `#print axioms` lines in `Check.lean`. These commands only print.
- **`set_option`:** two hits, `Freq.lean:15` and `Freq.lean:327`, both `set_option maxHeartbeats 1600000 in`
  (before `freq_bin` and `freq_lf`). They are harmless: an elaboration time limit does not weaken the kernel check.
- **`lakefile.toml`** sets `autoImplicit = false` for both libraries, which is stricter than the default.
- **Namespaces.** A kernel-side scan in `Audit.lean` finds 303 constants declared by `F12C.*` modules and none
  outside the namespace `F12C`. So nothing in `Niceness`, `Nat`, `F12B` and so on is shadowed or redefined.
- **(e) The numerals.**
  - `8000000` occurs in code only at:
    - `Scale.lean:51–52`: `large_of_numeral`, whose proof is `large_of_pow 8000000 (by norm_num) hb`. Here
      `norm_num` proves `5592406 ≤ 8000000`.
    - `Main.lean:33`, `36` and `39`: the statements of `conj12_large'` and `conj12_above'`, and the term
      `conj12_ge 8000000 (by norm_num)`.
    - `Check.lean:4`.
  - `5592406` occurs in code only at `Scale.lean:41` and `Main.lean:24`, the hypotheses of `large_of_pow` and
    `conj12_ge`.
  - Both numerals also occur in comments in `Defs`, `Scale` and `Main`. This matches what was expected.
  - **`norm_num` and big powers.** No `norm_num` call has a big power as its goal. The six-digit numerals under
    `norm_num` are only exponent comparisons (`3709 ≤ 670000`; `Long.lean:508, 513` with 338413 and 440287).
  - **`large_of_pow`.** Its `norm_num; omega` evaluates only `2 ^ 24 = 16777216` in `2^24 ≤ 3e`.

## Part 2: statement audit

### The statements, as Lean prints them (`logs/audit.log`)

```
F12C.conj12_ge : ∀ (e : ℕ), 5592406 ≤ e → ∀ (b n u v a c : ℕ), 10 ^ e + 1 ≤ b → 1 ≤ u → 1 ≤ v →
  a ≠ c → a ≠ 0 → a < b → c < b → b.digits n = List.replicate v c ++ List.replicate u a → ¬Niceness.Nice b n
F12C.conj12_large' : ∀ (b n u v a c : ℕ), 10 ^ 8000000 + 1 ≤ b → (same) → ¬Niceness.Nice b n
F12C.conj12_above' : ∀ b n u v a c, 2 ≤ b → 10 ^ 8000000 + 1 ≤ b → (same) → Niceness.Nice b n → b = 10 ∧ n = 69
F12B.conj12_large : ∀ (b n u v a c : ℕ), 10 ^ 10 ^ 9 + 1 ≤ b → (same) → ¬Niceness.Nice b n
F12C.core_c : Large b → 1 ≤ u → 1 ≤ v → a < b → c < b → F12B.TwoRun b n u v a c → F12B.NiceDig b n → False
F12C.short_case_c / long_case_c : (hypotheses of core_c) → min u v * (16 * LL (b-1) ^ 36) ≤ b - 1 → False
                                  / b - 1 < min u v * (16 * LL (b-1) ^ 36) → False
F12C.binary_obstruction_p : BinP m W G K Θ Sf R Q X U α β k₁ N → False
F12C.large_of_pow : ∀ e, 5592406 ≤ e → ∀ {b}, 10 ^ e + 1 ≤ b → Large b
F12C.Large b := 2 ^ 24 ≤ LL (b - 1) ∧ LL (b - 1) ^ 670000 ≤ b - 1,   F12B.LL m := Nat.log 2 m + 1
```
The full printouts of `freq_lf`, `force_lf` and `scalar_obstruction`, and of the definitions `TwoRun`, `NiceDig`,
`fsum`, `sres`, `Nice`, `Pandigital` and `word`, are in the log.

### (a) Against `Niceness.conj12` and `F12B.conj12_large`

The pinned definitions are unchanged from the F12B audit:
- `Nice b n` = (`digits b (n²) ++ digits b (n³)`) is a permutation of `range b`.
- The word `digits b n = replicate v c ++ replicate u a` is little-endian. So n is u copies of a on top of v
  copies of c.
- `a ≠ 0` is redundant given u ≥ 1 and b ≥ 2 (no leading zeros).

| clause | `Niceness.conj12` | `conj12_ge e` (e ≥ 5,592,406) | `F12B.conj12_large` |
|---|---|---|---|
| bases | 2 ≤ b | 10^e + 1 ≤ b (⇒ 2 ≤ b) | 10^(10⁹) + 1 ≤ b |
| run lengths | 1 ≤ u, 1 ≤ v | same | same |
| digits | a ≠ c, a ≠ 0, a < b, c < b | same | same |
| word | `digits b n = replicate v c ++ replicate u a` | same text | same text |
| conclusion | Nice → b = 10 ∧ n = 69 | ¬ Nice | ¬ Nice |

**Token comparison.** I compared the printed statements after normalising whitespace (`logs/audit.log`):
- `conj12_large'` equals `F12B.conj12_large` with `10 ^ 8000000` for `10 ^ 10 ^ 9`, and nothing else differs.
- `conj12_ge` equals it with the binder `∀ e, 5592406 ≤ e →` in front and `10 ^ e` for the power.
- Lean confirms `example : type_of% @F12C.conj12_large' := F12C.conj12_ge 8000000 (by norm_num)`.

**`conj12_ge` implies `F12B.conj12_large`.**
- `audit_ge_implies_F12B` is F12B's text copied verbatim, proved as `F12C.conj12_ge (10 ^ 9) (by norm_num)`.
- `example : type_of% @F12B.conj12_large := audit_ge_implies_F12B` type-checks.
- So last night's theorem is now a corollary.

**The same exclusions as his.** a = c, a = 0, u = 0 and v = 0 are excluded, and c = 0 is allowed. The orientation
is the same, and the conclusion is the literal `¬ Niceness.Nice b n`.

**Relation to conj12.**
- `audit_conj12_tail e he` is his text with the single hypothesis `10 ^ e + 1 ≤ b` added after `2 ≤ b`, proved
  from `conj12_ge`. Over that range the conclusions "¬ Nice" and "Nice → b = 10 ∧ n = 69" are equivalent, because
  b > 10 (`audit_ten_below_gen`).
- `audit_conj12_implies` proves conj12 ⇒ that tail. So the package is **weaker than conj12** and adds nothing
  outside conj12's statement.
- The exceptional root 69 is in base 10, below the threshold.
- **Reduction (compiled):** `audit_conj12_reduction : (conj12 restricted to 2 ≤ b ≤ 10 ^ 5592406) →
  Niceness.conj12`. It is generic in the cut-off P and instantiated, so the numeral is never evaluated.

**Against the contributor's written route** (b − 1 ≥ 10^8,000,000, `contrib-checks/pr12/`). Its threshold is the
same inequality as `conj12_large'`. As the brief says, the package does not formalise that proof, and there is no
written theorem at 10^5,592,406. **The Lean statement `conj12_ge` is the only statement at that threshold, and it
says exactly the clauses above.** Whatever the README says must match the table above, with "10^e + 1 ≤ b,
e ≥ 5,592,406".

### (b) The threshold

**What the definitions say.**
- `Large b` ⇔ Λ(b−1) ≥ 2²⁴ ∧ Λ(b−1)^670,000 ≤ b − 1, where Λ(m) = ⌊log₂ m⌋ + 1 and Λ(0) = 1 (`Nat.log 2 0 = 0`).
  Natural subtraction is harmless here because `Large` forces b − 1 ≥ 1.
- The second clause is implied by the first. I proved `audit_large_iff : Large b ↔ 2^24 ≤ LL (b-1)` from the
  package's `dyadic_pow24` and `F12B.LL_spec`.
- The first clause is exactly b − 1 ≥ 2^(2²⁴−1): `audit_LL_iff` proves `2^24 ≤ LL m ↔ 2^(2^24-1) ≤ m` for m ≠ 0.
- **So `Large b` ⇔ b ≥ 2^16,777,215 + 1.**

**`large_of_pow` uses a variable exponent.** It is stated for a variable `e` and goes through these steps:
- `pow_pred` gives `10^e ≤ b − 1` (it generalizes `10 ^ e` and then applies `omega`);
- `F12B.LL_large_gen e` gives Λ ≥ 3e (8^e ≤ 10^e);
- `norm_num; omega` turns `5592406 ≤ e` into `2^24 ≤ 3e`;
- `dyadic_pow24` and `LL_spec` finish the proof.

No numeral is evaluated. `large_of_numeral` and `conj12_large'` only apply it at 8,000,000.

**Independent recomputation** (`audit/scale_check.py` → `.out`; stdlib, ivory, 0.05 s, 80-digit Decimal logs
cross-checked against the integer bracket 2^33219 ≤ 10^10000 < 2^33220):
- **`dyadic_aux24` base case.** 25·670,000 = 16,750,000 < 2²⁴ = 16,777,216, a margin of 27,216 (0.16 %). The
  inequality is also checked for j up to 400, plus the doubling step.
- **The second clause at the smallest Λ.** log₂(Λ^670,000) = 670,000·24 = 16,080,000 ≤ Λ − 1 = 16,777,215.
- **The package's route.** The least e with 3e ≥ 2²⁴ is **5,592,406**, since 3·5,592,405 = 16,777,215 falls short.
  So the bound in `large_of_pow` is the least for that lemma as written.
- **The exact threshold of the definition.** The least e with 10^e ≥ 2^(2²⁴−1) is e ≥ (2²⁴−1)·log₁₀2 =
  5,050,444.9587…, so **e = 5,050,445**. There Λ(10^e) = 16,777,216, while at e = 5,050,444 it is 16,777,212.
  At e = 5,592,406, Λ = 18,577,571; at e = 8,000,000, Λ = 26,575,425.
- **Compiled as a by-product** (not claimed by the package; `audit_core_exact`, standard axioms): no nice
  two-run root for b ≥ 2^(2²⁴−1) + 1 (≈ 10^5,050,444.96), with a = c also allowed, derived from `core_c`.
  **The package's own lemmas therefore support exponent 5,050,445**, against the stated 5,592,406. The
  difference comes only from the crude 8^e ≤ 10^e in `LL_large_gen`.
- **For information only.** The referee's tightest ledger row (Θ, `F12C/REFEREE.md`) holds from Λ = 16,220,534,
  that is from e ≈ 4,882,867. That is a fact about the paper ledger, not the Lean scale, which is fixed at 2²⁴.
  I did not check it in Lean.

### (c) Vacuity and hidden hypotheses

- **The hypotheses of `conj12_ge` are satisfiable.** Take e = 5,592,406, b = 10^e + 1, n = 2 + b, u = v = 1,
  a = 1, c = 2. Then `audit_digits_sat` gives `digits b n = [2, 1]` for b ≥ 3, and `audit_instance` applies
  `conj12_ge` to exactly these values in Lean. The conclusion has content, since `Nice 10 69` holds (69² = 4761,
  69³ = 328509).
- **`core_c`'s hypotheses are not contradictory.**
  - `Large` and `TwoRun` hold together at that instance (`audit_large_tworun`).
  - `TwoRun` and `NiceDig` hold together at b = 10, n = 69 (`audit_tworun_69`, `audit_nicedig_69`).
  - `Large` itself is the plain inequality above.
  - So the False of `core_c` comes only from the three together, which is the theorem.
- **`short_case_c` / `long_case_c`.** Their extra hypotheses are `w·16Λ³⁶ ≤ m` and `m < w·16Λ³⁶` (w = min u v).
  These are complementary, and each is satisfiable: u = v = 1 gives the short case because 16Λ³⁶ ≤ Λ³⁷ ≤ m, and
  u = v = b gives the long case.
- **The case split in `core_c` is exhaustive.** It is `rcases Nat.lt_or_ge (b - 1) (min u v * (16 * LL (b - 1) ^ 36))`,
  and its branches are literally the `hw` hypotheses of `long_case_c` and `short_case_c`, as the build checks.
- **`BinP`** (`Defs.lean:23`) is the only structure. It is a `Prop` with 17 fields, and `binary_obstruction_p`
  says that no instance exists: that is the lemma, not a defect. I checked on paper that every field except
  `hdec` holds together. Take:
  - Q = ∅ and R = ∅, so hQ, hN, hG, hrel and hRc hold;
  - Sf an interval of ⌈(m+1)/2⌉ residues, so hSf and hmean hold;
  - W = LL m, which bounds the ℓ¹ norm of the transform of an interval, O((m+1) log m), so hW holds;
  - G = K = 1 and Θ = 2⁷²·W¹⁰, so hW2, hG1, hK1 and hΘ hold;
  - m ≥ 2^2000, so hfine and hadd hold: they need about m ≥ 2⁷¹¹·W⁹⁰ and m ≥ 2⁵⁷⁸·W⁷⁷.

  With Q = R = ∅, `hdec` at h = 0 says |Sf| = 0, which contradicts hmean. That is exactly the content of the
  obstruction: a large set cannot be the sum of few structured pieces plus a small remainder. No field is
  contradictory by itself. `BinP` is used only inside `Short`/`Long`, as the configuration built from a nice word.
  The non-vacuity of the main theorems does not depend on it.
- **No undischarged hypothesis.** `conj12_ge` has only `5592406 ≤ e` and his clauses. Its proof supplies all of
  these, with nothing assumed:
  - `two_le_of_pow` (2 ≤ b);
  - `large_of_pow` (`Large b`);
  - `twoRun_of_digits` (`TwoRun`);
  - `niceDig_of_nice` (`NiceDig`);
  - `core_c`, which needs no a ≠ c and no a ≠ 0.

  The kernel accepted the closed term, and the axiom list contains no `sorryAx`.

### (d) Nothing imported weakens it

A kernel-side scan (`logs/audit.log`, end) lists **113 constants of F12B/F12/WeylTop/Lumen used directly by F12C
declarations**, each with its users. Every one is a definition or a proved theorem of an audited package:
- `conj12b`: `F12B.*`, plus the contributor's `Lumen.Lift.{Rep, Rep.triple, Rep.unique, binFrequency, allFour}`;
- `weyl-top`: `WeylTop.ee`, `WeylTop.distInt`.

The sources are byte-identical to the audited mirrors, as shown above, and the build used those compiled
packages without rebuilding them. The two re-parametrised uses the design names:
- **`F12B.bin_weyl`** (`F12B/Freq.lean:43`). It is universally quantified in `A` with the only hypotheses
  `1 ≤ A`, `N ≤ m` and the order condition on ν. `F12C.freq_lf` applies it at `A := 4 * A`, with `(by omega)`
  for `1 ≤ 4A` (`F12C/Freq.lean:451`). `freq_bin` applies it at `A₁` (line 143). There is no condition on the bin
  index, as the referee noted.
- **`F12B.fq_align`** (`F12B/Freq.lean:377`). Its hypotheses are `1 ≤ A`, the divisibility and size bounds, and
  `5·K·G·A⁵ < m`. `freq_lf` applies it at `G := 32·G·A³`, `A := 1` (`F12C/Freq.lean:559`). There the last
  hypothesis reads 160·K·G·A³ < m, which is exactly the hypothesis `160 * K * G * A ^ 3 < m` in `freq_lf`'s
  statement.

Lean has checked that every argument has the required type, and both lemmas are proved theorems of the audited
conj12b with standard axioms. The other imports are used as last night: the definitions `TwoRun`, `NiceDig`,
`LL`, `fsum`, `qsum`, `sres`, `blk`, and so on, and the bridge lemmas. What I looked at: the two statements in the
F12B source, the two call sites in `F12C/Freq.lean`, the printed statement of `freq_lf`, and the scan.

## What I could not check

- I did not read the roughly 2,400 lines of proofs line by line. The evidence for them is the kernel, the build
  and the axiom lists; `F12C/REFEREE.md` covers them on paper.
- I checked the compatibility of `BinP`'s fields on paper only. No instance can be constructed, by the theorem.
- I did not check in Lean whether a smaller scale than 2²⁴ would carry the proof (the referee's Λ ≥ 16,220,534
  row). The package does not claim it.
- There is no package `README.md` yet. My statement of what the README must say is the table in (a).

Nothing of mine is left running on ivory or eventeo (checked with `ps` at 04:37 UTC; the other processes on both
hosts belong to other agents). I left `keep-up.w51`, the hold file and everything else under `~/research`
untouched. My checkout `eventeo:~/research/leanc/audit-conj12c/` remains: sources, `.lake/packages` links,
`Audit.lean` and `logs/`.
