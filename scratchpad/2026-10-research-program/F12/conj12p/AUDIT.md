# Audit of `conj12p` (library `F12`), final theorem `F12.conj12_prime`

Auditor: independent Opus agent, 2026-12-14 09:24–09:40 UTC. Brief: `LEANC/BRIEF-AUDIT.md` with the substitutions
in the director's message. I did not write this proof and changed nothing in it. Evidence: `audit/` (my
`Audit.lean`, `content.py`, `mirror-sha256.txt`, and `audit/logs/`: one build log per module, `status.txt`,
`check.log`, `audit.log`, `content.out`, `run.sh`).

## Verdict

**Passes.** The mirror rebuilds from scratch on a separate checkout with exit 0 in every module, no `sorry`, and
`F12.conj12_prime` depends only on `propext`, `Classical.choice`, `Quot.sound`. Its statement mentions only
Lean core, Mathlib (`Nat.Prime`, `Nat.digits`) and his `Niceness.Nice`. It is exactly `Niceness.conj12`
restricted to bases b ≥ 2²⁴ with b − 1 prime. My `Audit.lean` derives that restriction in the literal shape of his
statement on the same three axioms. Relative to the written Theorem P it is **weaker**, as designed (larger
threshold; the statement about the ends is not stated).

## Part 1: rebuild

1. **Sources.** The 15 files of the mirror (`F12/*.lean` ×10, `F12.lean`, `Check.lean`, `lakefile.toml`,
   `lake-manifest.json`, `lean-toolchain`) have the same sha256 as `git show ab57825:<file>` in the integration
   checkout (`ab57825bee15…`, the commit named in the brief), and the integration tree has no tracked changes.
   Hashes: `audit/mirror-sha256.txt`. I rsynced the mirror to `eventeo:~/research/leanc/audit-conj12p/`.
2. **Dependencies.** `.lake/packages` is a real directory holding 10 absolute symlinks, one per entry of
   `conj5f/.lake/packages/` (`readlink -f` of each). Nothing was downloaded, and neither `cache get` nor `update`
   was run. Every package's git HEAD equals its `rev` in `lake-manifest.json` (mathlib `fc4f59e5…`, the others
   as listed) with no tracked changes. **The pinned conjectures repository**
   (`conj10/.lake/packages/niceness-conjectures`) is at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` and
   `git status --porcelain` is empty. The only ignored path is `conjectures/lean/.lake/`, which holds build
   products. `Statements.lean` sha256 `4cea6a1a…08646` and `Basic.lean` `eca15a04…a32` are byte-identical
   to the reference copies in `2026-11-external/dan-1130/…`. `WeylTop` (`../weyl-top`, commit `4b8af12`) was
   up to date (`lake build --no-build WeylTop` exit 0). After the build no file under `weyl-top/` or the
   conjectures package was newer than my checkout, so nothing was written into them.
3. **Build** (one Lean process at a time, `nice -n 10 timeout 1500`):

   | target | exit | wall s |
   |---|---|---|
   | F12.Defs | 0 | 21 |
   | F12.Digits | 0 | 22 |
   | F12.Forms | 0 | 32 |
   | F12.Bridge | 0 | 49 |
   | F12.Trig | 0 | 32 |
   | F12.Split | 0 | 27 |
   | F12.Expsum | 0 | 26 |
   | F12.Cert | 0 | 55 |
   | F12.Endgame | 0 | 59 |
   | F12.Main | 0 | 28 |
   | `lake build F12` | 0 | "Build completed successfully (18292 jobs)" |
   | `lake env lean Check.lean` | 0 | |
   | `lake env lean Audit.lean` | 0 | |

   Every module was actually compiled (`Built F12.<M>` in each log). No log mentions `sorry` (0 hits in 12
   logs). The only warnings are the ones below:
   - three unused-variable warnings, at `F12/Digits.lean:146, 169, 176` (`hb`);
   - the "consider adding `module`" warnings on `Mathlib` imports in Defs, his Basic/Machine, and WeylTop.

   Both kinds are harmless.
4. **Forbidden tokens** (my grep over the 12 `.lean` files of the package): no `sorry`, `admit`, `axiom`,
   `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`, `instance`, `attribute`, `@[…]`,
   `notation`, `macro`, `syntax`, `elab`, `local`, `scoped`, `export`, `set_option`, `maxHeartbeats` or
   `maxRecDepth`. Hits and their classification:
   - `F12/Bridge.lean:314` `by decide`: a kernel `Decidable` check of a closed fact (the oddness side goal of
     `Odd.nat_add_dvd_pow_add_pow`). Harmless.
   - `lakefile.toml`: `leanOptions = {autoImplicit = false}`. This makes checking stricter. Harmless.
   - `noncomputable def` ×3 in `Defs.lean` (`phase`, `ct`, `Psi`): these are real-valued definitions used inside
     the proof only. Harmless.

   **Namespace check (by Lean, not grep).** My `Audit.lean` lists every constant declared by an `F12.*` module:
   there are 835, and 0 of them are outside `F12.` (including auxiliary names). So nothing is defined in
   `Niceness`, `Nat` or `List`, and no instance or attribute is attached to anything else. The name-resolution
   check below confirms that `Nat.digits`, `List.replicate` and `Nat.Prime` in the statement are the standard
   ones.
5. **`Audit.lean` output** (`audit/logs/audit.log`). `#check` reproduces the statement in the brief verbatim.
   `#print axioms F12.conj12_prime` and `#print axioms audit_conj12_large_prime` print
   `[propext, Classical.choice, Quot.sound]`. The `#eval` over the constants of the statement's type gives
   these modules:

   | constant | module |
   |---|---|
   | `Nat.Prime` | `Mathlib.Data.Nat.Prime.Defs` |
   | `Nat.digits` | `Mathlib.Data.Nat.Digits.Defs` |
   | `List.replicate`, `List.instAppend` | `Init.Data.List.Basic` |
   | `Niceness.Nice` | `NicenessConjectures.Basic` |
   | everything else (`Nat`, `LE`/`LT`, `HSub`/`instSubNat`, `HAppend`, `Ne`, `Not`, `Eq`, `OfNat`) | `Init.Prelude` / `Init.Core` |

   **No definition of the package (`BB`, `TT`, `sqHi`, `sqLo`, `cubeDig`, `Psi`, …) enters the final
   statement.** The literal `16777216` is used, not `BB`.

## Part 2: statement audit

### (ii) What the statement says, read literally

- `Nat.digits b n` (Mathlib) for b ≥ 2 is the base-b digit list **least significant first, with no leading
  zeros**, and `[]` for n = 0. Base 0 and base 1 do not arise, because b ≥ 2²⁴.
- `List.replicate v c ++ List.replicate u a` is v copies of c (the **low** run, units digit first) followed by u
  copies of a (the **high** run). Because a ≠ 0, the top digit is nonzero, so the hypothesis says exactly:
  n has u + v digits, its top u digits are a and its bottom v digits are c. The low run may be zeros (c = 0 is
  allowed), and c < b, a < b make the hypothesis consistent with digits.
- `Niceness.Nice b n` = `Pandigital b (digits(n²) ++ digits(n³))` = that list is a permutation of `[0, b)`.
  Every digit of n² and n³ is counted, with no leading zeros, so each of 0, …, b − 1 occurs exactly once in
  total. This is the intended notion.
- `b - 1` is natural subtraction. Since b ≥ 2²⁴ it is the true m.

In ordinary mathematics: *if b ≥ 2²⁴, m = b − 1 is prime, and n has the base-b form [a]^u[c]^v (u, v ≥ 1, a ≠ c,
a ≠ 0), then n² and n³ do not together use every base-b digit exactly once.*

**Content and satisfiability** (`audit/content.py`, exact integers, output `audit/logs/content.out`):

- `Nice` is satisfiable as a definition, even by a two-run number: `Nice 10 69` is true, and
  `digits 10 69 = [9] ++ [6]` (c = 9, a = 6). This is his exceptional case, and there b − 1 = 9 is not prime.
- For every base 3 ≤ b ≤ 62 with b − 1 prime, an exhaustive search over two-run n of every admissible length found
  no nice two-run number. This is consistent with the theorem and is not a test of it.
- The least b ≥ 2²⁴ with b − 1 prime is **b = 16,777,260** (b ≡ 0 mod 5, b ≡ 0 mod 4), so neither cheap
  necessary condition for `Nice` (the length condition b ≢ 1 (mod 5) and the digit-sum condition b ≢ 3 (mod 4))
  excludes this base outright. At this base the following n satisfies every hypothesis and passes both cheap
  necessary conditions for `Nice`:
  - u = v = 1,677,726, a = 16,777,249, c = 0;
  - len(n²) + len(n³) = 6,710,904 + 10,066,356 = b;
  - n ≡ −1 (mod m), so n² + n³ ≡ b(b−1)/2 (mod m).

  So the hypotheses are satisfiable together, and the conclusion ¬Nice is not forced by length or digit-sum
  reasons alone. (For bases b ≡ 1 (mod 5) the conclusion is trivially true for every n; b − 1 prime forces b
  even, so the mod-4 obstruction never applies.)
- I did not search for nice numbers. Whether any nice number exists in some base ≥ 2²⁴ is not known to me. The
  theorem claims nothing about non-two-run n.

### (i) Against `Niceness.conj12`

`conj12 : ∀ b n u v a c, 2 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b → digits b n = replicate v c ++
replicate u a → Nice b n → b = 10 ∧ n = 69` (verbatim, `#print` in `audit.log`).

| clause | conj12 | conj12_prime | classification |
|---|---|---|---|
| base range | 2 ≤ b | 16777216 ≤ b ∧ Nat.Prime (b−1) | **weaker** (a restriction; it implies 2 ≤ b) |
| u, v, a ≠ c, a ≠ 0, a < b, c < b, digits shape | as stated | identical, same order and same variable roles | **equivalent** (syntactically equal) |
| conclusion | Nice b n → b = 10 ∧ n = 69 | ¬ Nice b n | **equivalent** for b ≠ 10, which holds here (b ≥ 2²⁴). ¬Nice implies the implication, and the implication with b ≠ 10 forces ¬Nice. |

So `conj12_prime` is exactly conj12 restricted to {b ≥ 2²⁴, b − 1 prime}. **Corollary, compiled**
(`audit/Audit.lean`):

```lean
theorem audit_conj12_large_prime : ∀ b n u v a c : ℕ, 2 ≤ b → 16777216 ≤ b → Nat.Prime (b - 1) →
    1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69
```

It is proved by `absurd hn (F12.conj12_prime …)`. Axioms: `[propext, Classical.choice, Quot.sound]`. The same
holds for the variant `audit_conj12_restricted`, which quantifies b first.

### (iii) Against Theorem P (`PUSH24/XII7/PROOF.md`)

| written | Lean | classification |
|---|---|---|
| prime m ≥ 6,880,923 (analytic part m ≥ B_P = 14,287,922) | prime m = b − 1 ≥ 16,777,215 (b ≥ 2²⁴) | **weaker** by design (BLUEPRINT-F12 §0.1). Not covered in Lean: 6,880,923 ≤ m < 2²⁴ − 1. Of that range, 6,880,923 ≤ m < 14,287,922 is covered by `gap.py` (Computation G2). The design notes that 14,287,922 ≤ m ≤ 2²⁴ − 2 (150,299 primes) requires extending G2 or the analytic part. **Both are outside Lean, and I did not check whether that extension has been run.** |
| main sentence: every digit 1 ≤ x ≤ m − 1 has J(x) < m/10 and K(x) < m/10 | **not stated.** The nearest statements are `core_hi`/`core_lo` (`Endgame.lean:686, 700`, for 2 ≤ x ≤ b − 3): a square/cube collision inside windows of length ≈ 2·TT(b) ≈ b/10. They are phrased with the package's `sqHi`/`sqLo`/`cubeDig`, and the J/K end functions of C12 are not defined in the package. | **not comparable / missing** (the ends statement, as distinct from its conjecture-12 consequence, is not in Lean) |
| consequence: base m + 1 has no nice two-run number | `conj12_prime` | **equivalent** on the common range, provided "two-run" means his `Nat.digits` shape with u, v ≥ 1, a ≠ 0, a ≠ c. The written argument (§3.7) goes through the C12 reduction [C12] and the ends; the Lean proof does not use [C12] as an input but proves the needed digit forms itself (`Digits`, `Forms`, `Bridge`). This is stronger in the sense of the trust base. |
| a ≠ c | kept | the blueprint (§0.2 item 7) says it is never used. I did not verify this. It is harmless either way. |

## Vacuity

None found. The hypotheses are jointly satisfiable at the threshold (the example above). The conclusion is a
negation of a property that is satisfiable in general (b = 10). At the exhibited base it is not excluded by the
length or digit-sum conditions. No package definition enters the statement, so no definition can empty it.

## Not checked

- The written proofs themselves. This audit checks that Lean proves the stated theorem and what that theorem
  means, not the paper argument.
- The outside-Lean range 6,880,923 ≤ m < 2²⁴ − 1, including whether G2 has been extended to 2²⁴ − 2.
- The claim that a ≠ c is unused.
- Whether nice numbers exist at all in bases ≥ 2²⁴.

Nothing of mine is left running on eventeo or ivory. I never had more than one Lean process at a time, and I did
not touch the hold file.
