# F12S `conj12s`: audit of `c12_43L0_holds` (C43) and `Remaining6`

Written 2026-12-20, 04:43–05:06 UTC (times from `date -u`), by an independent auditor working alone. I wrote none of
the audited files. In `F12S/conj12s/` I edited nothing except this report. My evidence is in `F12S/conj12s-audit6/`,
and the rebuild is in `eventeo:~/research/f12s-audit6/`. I did not redo earlier audits (`AUDIT*.md`) or the
statements audit (`F12S/AUDIT-STATEMENTS-C55.md`), and I did not audit the level `conj12_of_remaining5` (another
auditor is on it).

## 0. Verdict

**CLEAN.** `conj12_of_remaining6 : Remaining6 → Niceness.conj12` with the standard axioms, and `c12_43L0_holds` is
exactly its discharged field, proved by a sound re-derivation of XII16 §6. The remarks in §7 are about dead lemmas,
probes and notes; none is a defect.

- `F12S.conj12_of_remaining6 : F12S.Remaining6 → Niceness.conj12` depends on exactly `propext`, `Classical.choice`,
  `Quot.sound` (my own `Audit6.lean`, 29 axiom prints, all the same three).
- `F12S.C43.c12_43L0_holds` has a type that is Expr-equal to the field `In55.c12_43L0` and to the field
  `Remaining5.c12_43L0`; it is token-identical to the audited sketch statement (`F12S/sketch/C43.lean`).
- `Remaining6` has 27 fields: `Remaining5`'s 28 minus `c12_43L0`, same order, each Expr-equal to `Remaining5`'s.
- The proof is a sound re-derivation of XII16 §6 (Steps 0–5 with Proposition L′'s table) with the engines' constants;
  no step is skipped, none is replaced by a hypothesis, and nothing outside the field's own hypotheses is assumed
  (§4). The statement changes are none: the two `_gen` lemmas were proved *beside* the frozen ones and are exactly
  Lemma 8(c)/B′(iv) as XII16 states them (§3).

The 27 fields:
- c12_1, c12_9, c12_44, c12_15E, c12_16, c12_32, c12_34, c12_13, c12_37;
- c12_64, c12_65a, c12_65b, c12_67, c12_68, c12_69;
- c12_41, c12_58, c12_35, c12_40, c12_38, c12_46, c12_62, c12_63i;
- c12_39, c12_45, c12_55f, c12_55s.

Printed types (`audit6.out`; line breaks joined differently):

```
F12S.C43.c12_43L0_holds : ∀ (m x Q : ℕ) (A τ : ℤ), 10200000000 ≤ m → F12S.Adm m → 1 ≤ x → x < m →
  F12S.Rel m x (F12S.gN m x) Q A τ → (↑Q).gcd A = 1 → (F12S.gN m x, Q, τ.natAbs) ∈ F12S.ElevenT →
  F12S.Long (m + 1) x → F12S.C55.TabL (F12S.gN m x) Q τ.natAbs m
F12S.Remaining6.toRemaining5 : F12S.Remaining6 → F12S.Remaining5
F12S.Remaining6.in55 : F12S.Remaining6 → F12S.C55.In55
F12S.conj12_of_remaining6 : F12S.Remaining6 → Niceness.conj12
  := fun R => F12S.conj12_of_remaining5 (F12S.Remaining6.toRemaining5 R)
F12S.C43.excl_IV_odd_gen : ∀ (m x Q g D N₁ u : ℕ) (A e : ℤ), 16000000 < m → 1 ≤ x → x < m → e = 1 ∨ e = -1 →
  1 ≤ Q → m = g * D * (4 * N₁) → 0 < D → 0 < g → u % 4 = 2 → ↑Q * ↑x ^ 3 = ↑g * ↑m * A + e * ↑g * ↑u →
  A % 2 = 1 → N₁.Coprime (u / 2) → 2 * (4 * u + 3) ^ 2 ≤ 4 * N₁ →
  500 * (N₁ + 6 * (4 * u + 1) * Q * D + 1) < 49 * m → ¬F12S.Long (m + 1) x
```
(`excl_IV_even_gen` is the same with `A % 2 = 0`, `Q * D % 2 = 1`, `2 * (2 * u + 3) ^ 2 ≤ 4 * N₁` and the window
`500 * (2 * N₁ + 3 * (2 * u + 1) * Q * D + 1) < 49 * m`; the frozen X4/X5 differ only in `N₁.Coprime (2 * u)`.)

## 1. Rebuild, axioms and scan (task 1)

**Directory.** I made `eventeo:~/research/f12s-audit6/` new, as `f12s-audit4` was made: the same `.lake/packages`
links (`cp -a`), `leanpath.txt`, `lean-toolchain` v4.36.0; Dan's files copied from `f12s-audit4/dan` (`Statements`
`4cea6a1a…`, `Basic` `eca15a04…`, as recorded in `AUDIT.md`) and compiled by me; an empty `build/`. No
`lake update`, no cache get, no Mathlib build; I did not touch `keep-up.*`.

**Sources.** rsync of the ivory source of record into `src/`: all 78 `.lean`/`.sh`/`SHA256SUMS`/lake files hash
identically on both sides (`ivory-source.sha256` = `eventeo-checkout.sha256`). Re-hashed at 05:04 UTC
(`ivory-source-end.sha256`): **no file changed during the audit.**

**Build** (`audit6-build.sh`, log `build.log`). One file at a time,
`flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o …`, 04:44:27–05:01:48 UTC. Order: Dan ×3, then
exactly the module list of `build-all.sh` (read by the script from the file), which contains `build-c43.sh`'s list
(Engines, ExclH, ExclI, StepsS1, ClassesA, ClassesB, Final, ProbeC43, Hit, C55n, Remaining5, Remaining6, CheckC43)
in the same relative order. **All 70 files exit 0** (Dan 3 + package 67: Lumen ×10, the base, C70, Next, C57, C55,
C43 ×8, Remaining…Remaining6, AxiomsY and the 12 check files). **No "declaration uses 'sorry'"** in any log.
`CheckAll`: 18 of 18 axiom lines are exactly `[propext, Classical.choice, Quot.sound]`; `CheckC43`'s `example`
(the field's exact type filled by the theorem) elaborates.

C43 file hashes at build (first 16 hex): Engines `b03a9618405ad84b`, ExclH `414dff6fa692a10e`, ExclI
`bab28297c8514856`, StepsS1 `cb41dc8f7bcdec6f`, ClassesA `9057d456b2be12a1`, ClassesB `f0293df89726df45`, Final
`4adef26be94e2b7e`, ProbeC43 `5d9af4d41e09e903`, Remaining6 `630f9060ead532b4` (the first six match `NOTES-C43.md`).

**Warnings in the new files**: `hq` unused in `scaled_q` (an unused hypothesis makes the lemma stronger; kept for
the frozen statement, as the notes say); deprecation warnings (`if_pos`, `push_neg`) in `StepsS1`. Harmless.

**autoImplicit off** (`check.log`): the eight C43 files, `Remaining6` and `CheckC43` re-elaborated with
`-DautoImplicit=false`: all exit 0, no error.

**Axioms** (my own `Audit6.lean`, output `audit6.out`). Exactly `[propext, Classical.choice, Quot.sound]` for each of:
- `c12_43L0_holds`, `conj12_of_remaining6`, `Remaining6.toRemaining5`, `Remaining6.in55`;
- the engines `scaled_q`, `zero_half_q`, `wallI`, `wallH`, `window_H`, `center_quarter`;
- the exclusions `excl_I`, `excl_H`, `excl_both`, `excl_IV_odd`, `excl_IV_even`, `excl_IV_odd_gen`,
  `excl_IV_even_gen`;
- `steps12`, `s1_core`, and the ten class lemmas `c391`, `c418`, `c4116`, `c4216`, `c7`, `c8`, `c9odd`, `c9154`,
  `c9227`, `c9254`.

**Scan** (`compare6.out` (C)) of the eight C43 files, `Remaining6`, `CheckC43`, `CheckL0C`, `CheckAll` for `sorry`,
`admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`, `unsafe`, `extern`, `elab`, `macro`, `syntax`,
`run_cmd`, `initialize`, and also `instance`, `notation`, `attribute`, `local`, `partial`, `private`, `set_option`,
`autoImplicit`, `csimp`, `noncomputable`, `decide`. Hits:
- **None of the brief's thirteen words occurs**, in code or comments.
- **`partial`** once, in a doc comment of `Remaining6.lean` ("partial re-runs", copied from Remaining5). Harmless.
- **`decide`** (kernel `decide`, not `native_decide`): 21 uses, all on small closed facts — `0 < 2`, `1 ≤ 3`,
  `1 % 2 = 1`, `Odd 3`, `(1 * 1) % 2 = 1`, membership of a literal triple in the 11-element `ElevenT`, and in
  `ProbeC43` inside `#guard`s. Harmless.

## 2. `Remaining6` (task 2)

**By script** (`compare6.py`, `compare6.out`; comments stripped, token for token):
- `Remaining6` has 27 fields, `Remaining5` 28; the names of `Remaining6` are `Remaining5`'s minus `c12_43L0`, in the
  same order; no field's tokens differ.
- `toRemaining5` makes 28 assignments in structure order: 27 are `R.<f>`, and `c12_43L0 := F12S.C43.c12_43L0_holds`.
- `in55` (the sub-structure that held the field) makes 6 assignments: `c12_39`, `c12_45`, `c12_55f`, `c12_55s` are
  `R.<f>`; `c12_43L0 := F12S.C43.c12_43L0_holds` and `c12_55n := F12S.C55.N.c12_55n_holds` (as in
  `Remaining5.in55`). `in55` is not used by `toRemaining5` (Remaining5 holds `c12_43L0` as a top-level field);
  it is a faithful extra.

**In Lean** (`Audit6.lean`'s `#eval`, `==` on elaborated `Expr`s; the run ends `ALL-EXPR-EQUAL: true`):
- field list `Remaining5` minus `c12_43L0`, every field type Expr-equal to `Remaining5`'s;
- `c12_43L0_holds`'s type Expr-equal to `In55.c12_43L0` and to `Remaining5.c12_43L0`;
- `toRemaining5` and `in55` are `Remaining5.mk` / `In55.mk` applied to exactly `Remaining6.<same name> R` or the
  named theorem, argument by argument;
- `conj12_of_remaining6` is `conj12_of_remaining5 (toRemaining5 R)`.

**Against the audited sketch statement.** `compare6.py` (B): all 21 frozen declarations of `F12S/sketch/C43.lean`
(the 18 lemmas, `ClassHyp`, `piPart`, `c12_43L0_holds`) are present and token-identical in `F12S/C43/*.lean`. The
statements audit judged the field WEAKER than XII16, harmlessly; I agree and add nothing.

## 3. The statement changes (task 3)

**There were none.** `NOTES-C43.md` has "STATEMENT CHANGE: (none yet)", and the script finds the 21 frozen
statements token-identical to the sketch, class lemmas included. What happened instead (L0-D's finding, answered by
L0-B and L0-E): the frozen X4 `excl_IV_odd` and X5 `excl_IV_even` take `hcop : Nat.Coprime N₁ (2 * u)`, which forces
N₁ = N₀/4 odd, i.e. v₂(N₀) = 2 exactly; the classes need v₂(N₀) ≥ 3 ((4; 1; 8) heavy with D = 1: N₀ = m/4 = 2^(a−2)·H,
a ≥ 7; (9; ·; 54) with 4 | m: N₀ = W = 2^e·H). The provers proved `excl_IV_odd_gen` and `excl_IV_even_gen`, identical
except `hcop : Nat.Coprime N₁ (u / 2)`, and the class lemmas call those (through `X4gen`/`X5gen` in `ClassesB`, whose
types `x4gen_holds`/`x5gen_holds` close by `exact` against the `_gen` lemmas).

**The general forms are exactly what XII16 states.** Write N₀ = 4·N₁ (Lean) and N₀ = 2^n·N₁′ with N₁′ odd, n ≥ 2
(XII16). Since u ≡ 2 (mod 4), u/2 is odd, so
- gcd(N₁, u/2) = 1 ⟺ gcd(N₁′, u/2) = 1 ⟺ gcd(N₁′, u) = 1: Lemma 8(c)'s hypothesis;
- gcd(N₀, u) = 2·gcd(2N₁, u/2) = 2·gcd(N₁, u/2): so gcd(N₁, u/2) = 1 ⟺ gcd(N₀, u) = 2, B′(iv)'s hypothesis, and
  4 | N₀ is built into N₀ = 4N₁.
- Conclusions: A odd, type I centres one class mod N₀/4 = N₁ (`center_quarter`: every N₁ consecutive integers hold a
  k with 2t(2k − 1) + 2A = 4N₁·v, t = ±u/2 — exactly N₀ | ϵu(2k − 1) + 2A), window N₁ + 6cQD + 1 = N₀/4 + λ_I + 1;
  A even, Q·D odd, type H walls one class of s mod N₀ (`center_half` mod 2N₁ on k, s = 2k + 1: with u = 2u′,
  A = 2A′ the wall condition is 2N₁ | ϵu′k + A′, u′ a unit mod 2N₁), window 2N₁ + 3cQD + 1 = N₀/2 + λ_H + 1.
  These are B′(iv)'s two bounds with the engine constants.

`center_quarter` I checked by hand: z is odd (from tz = 1 + 2Nw), k₀ = (1 − Az)/2 is an integer as A, z are odd, and
2t(2k₀ − 1) + 2A = −2A(tz − 1) = −4ANw; shifting k₀ by multiples of N keeps the form. It is Lemma 8(c), A odd, with
N₁ of any parity.

**The frozen lemmas follow from the general ones** (in Lean: each frozen lemma's proof is the `_gen` lemma applied
with `Nat.Coprime.coprime_dvd_right ⟨4, _⟩`, since u/2 ∣ 2u). The frozen X4/X5 are now used by nothing in the proof
(dead but true). Nothing else among the 21 frozen statements changed, and the class lemmas' statements are
unchanged (§2).

## 4. The proof as mathematics, against XII16 (task 4)

The kernel has checked that `c12_43L0_holds` proves the field from the field's hypotheses alone (§1–2), so the
question here is not whether the theorem is true but whether the route is the one the blueprint claims, and whether
anything in it narrows, replaces or silently skips a step of XII16 §6. I read every proof against XII16 §§3–6.

### (a) `scaled_q`, `zero_half_q` against Proposition 6, type H

Setting: m = g·D·H (H = N₀, the wall modulus after g is divided out), q·X = m·B + g·t (t = ϵu, so XII16's
τ = g·t and ζ = B), wall equation g·t·(s − 1) + 2B = g·H·v with s odd, q·D odd and v even (2N | E(s)).
- **ω′ = τ·qD mod N.** With N = g·H and τ = g·t: τqD ≡ g·(tqD mod H) (mod gH), so ω′ = 0 ⟺ H | tqD, which is
  `scaled_q`'s `hn : ¬ H ∣ t*q*D` (ω′ ≠ 0) and `zero_half_q`'s `hn : H ∣ t*q*D` (ω′ = 0). The proof of `scaled_q`
  calls `scale_choice H (t*q*D) c`, i.e. the residue t·q·D — the blueprint's "ω′ = τqD", with g divided out.
- **The criterion is scale-free in g.** XII16's criterion r′|ω′| ≥ a′ = 2|τ|b/m and the size condition
  r′²|ω′| ≤ N/2 read, after dividing by g, r′|ω″| ≥ 2u·b/m and r′²|ω″| ≤ H/2 (ω″ = tqD mod H). So the multiplier
  bound c = 2u + 1 (instead of 2|τ| + 1) and the size condition 2(c + 2)² ≤ H (instead of N ≥ 2(4|τ| + 2)²) are a
  genuine sharpening, not an assumption; `ht : 2|t|(m + 1) ≤ c·m` is j·ε < 1 for the shifts used.
- **Positions.** `scaled_q` concludes, for an odd r ≤ c, digit(left s q D r) = digit(right s q D r) or the same at
  3r, with left/right = (s ∓ j·q·D)/2: Proposition 6's pairs (s ∓ r′qD)/2, (s ∓ 3r′qD)/2. `zero_half_q` concludes
  digit((s − qD)/2) = digit((s + qD)/2) or digit((s + qD)/2) = digit((s + 3qD)/2): Proposition 6's ω′ = 0 case
  ("two consecutive of Z((s − qD)/2), Z((s + qD)/2), Z((s + 3qD)/2)"); its proof is XII16's — s + 2qD is again a
  wall (v + 2u′, still even), `pair_raw` at both centres, `adjacent` under 2|drift| < scale.
- `digit` is `Lumen.Wall.digit` = `lab` (an `abbrev`), the label of the package's `Window`.

### (b) The exclusions against Theorem B′ and Lemma 8; the centre lemma

All five conclude `¬ Long (m + 1) x`, through `not_long_of_window` from `Window m x³` (two equal labels in every
[a, a + 49m/500)). That is the full "no long end" of the field (`Long` = J ≥ ⌈m/10⌉ or K ≥ ⌈m/10⌉), not something
weaker; the +6 of (E) for K is inside `not_long_of_window`.

All five parametrise m = g·D·N₀, i.e. they cover the divisors D with g | m/D (then gcd(N, g) = g and N₀ = N/g as in
Lemma 8). XII16 states B′ for every D | m; but every application in §6 has D | m/g (Step 1: D = (S/g)·h; Step 4:
D = 1; Step 5: D = p₁ or D = 3^{f−2}, with g | m/D in each case), so nothing used is lost.

| lemma | XII16 | Lean hypotheses (beyond m > 1.6·10⁷, the relation, ϵ = ±1) | window (Γ/2 + λ) |
|---|---|---|---|
| `excl_I` | B′(i), Lemma 8(a) type I | gcd(N₀, 2u) = 1; N₀ ≥ 2(4u + 3)²; centres one class mod N₀ (`ThreeResiduals.center`) | N₀ + 6cQD, c = 4u + 1 |
| `excl_both` | B′(ii), Lemma 8(a) | gcd(N₀, 2u) = 1, Q·D odd; both types one class of s mod N₀ (`center_half` on s; even s → `wallI`, odd s → `wallH`, v even since N₀ odd) | N₀/2 + 6cQD + 1, c = 4u + 1 for both types |
| `excl_H` | B′(iii), Lemma 8(b) | gcd(N₀, u) = 1, Q·D odd, u ≥ 2; s = 2k + 1, k one class mod N₀ (`center_half`) | N₀ + 3cQD + 1, c = 2u + 1 |
| `excl_IV_odd_gen` | B′(iv) A odd, Lemma 8(c) | u ≡ 2 (4), N₀ = 4N₁, gcd(N₁, u/2) = 1, A odd (`center_quarter`) | N₁ + 6cQD + 1, c = 4u + 1 |
| `excl_IV_even_gen` | B′(iv) A even, Lemma 8(c) | the same with A even, Q·D odd; k one class mod 2N₁ | 2N₁ + 3cQD + 1, c = 2u + 1 |

These are exactly the hypotheses XII16 supplies in each case (Lemma 8's solvability conditions, the parity of Q·D for
type H), with the engines' size conditions in place of N ≥ N_min. `excl_H` and `excl_IV_even_gen` need u ≥ 2 (c ≥ 5
for the engine); every class has u ≥ 2. `excl_both` uses c = 4u + 1 also for the type H walls (allowed: c ≥ 2u + 1
suffices for `scaled_q`, and its positions u ≤ 3c are inside the window).

### (c) `steps12` against Steps 1, 2(a), 2(b); `piPart`

**`piPart`** = 2^{v₂(m)} · (3^{v₃(m)} if g ∈ {3, 9}) · (7^{v₇(m)} if g = 7). Π = primes of 2τ: (3; 1; 9) τ = 9 →
{2, 3}; g = 4 (τ = 8, 16) → {2}; (7; 1; 49) → {2, 7}; (8; 1; 64) → {2}; g = 9 (τ = 27, 54) → {2, 3}. Correct for each
of the eleven classes (the definition keys on g only, which is right because Π is determined by g on `ElevenT`). The
helpers prove S | m, S·(m/S) = m and that no prime of Π divides H = m/S.

**`s1_core`** (S·H = m, g | S, gcd(H, 2gu) = 1; X1 `excl_I` as `hex`) splits on S:
- **S ≥ 110** (Proposition L′'s heavy family): if H > hb, `excl_I` with D = S/g, N₀ = H (XII16 Step 1 with h = 1,
  σ = S). Needs H ≥ 2(4u + 3)² (from `hbnd.1`) and 500(H + 6(4u + 1)Q·S/g) < 49·S·H, which follows from
  `hbnd.2` (135(4u + 1)Q ≤ 2g·hb < 2g·H) and S ≥ 110: 3000/135 = 22.2̄ per unit against 49 − 500/110 = 44.45. So
  H ≤ hb: Step 2(a) with L′'s bound.
- **11 ≤ S ≤ 109**: H ≥ 1.02·10¹⁰/109 = 93,577,982, and `excl_I` with D = S/g, N₀ = H excludes outright. XII16
  reaches the same place by Step 2(a) (H ≤ H\*) and L′'s observation that S > 110 in the heavy family.
- **S ≤ 10**: if H is prime, the first disjunct (Step 2(b)'s conclusion). If not, p₁ = minFac H, N₀ = H/p₁ ≥ p₁, so
  N₀ ≥ 4000 (else H < 1.6·10⁷), σ = S·p₁ ≥ 12 (p₁ ≥ 3 and S ≥ 4, or S = 3 = g with p₁ ≥ 5 because 3 ∤ H), and
  `excl_I` with D = (S/g)·p₁ excludes. This is XII16 Step 1 with h = p₁; XII16's Step 2(b) instead bounds
  H/p₁ ≤ H\* and contradicts m ≤ 10·H\*². Both are exclusions of the same case by B′(i); the Lean one is direct.
  Remark: s1_arith's line 500(N₀ + 6·9σ) < 49σN₀ at σ = 12, N₀ = 4000 is 2,324,000 < 2,352,000 (1.2 % margin),
  proved by `nlinarith` from exact integers.

**Per class, the hypotheses of `s1_core`**: g | S from v_p(g) ≤ v_p(m); gcd(H, 2gu) = 1 from Π ∋ every prime of 2gu
(2·3·3, 2⁴, 2⁵, 2⁵, 2·7², 2⁷, 2·3³, 2²·3³); (4u + 1)Q ≤ 9g in every class (largest 34 ≤ 36 at (4; 2; 16)).

**The bounds `hb` passed** (`thresholds_probe.out`; my recomputation of `hbnd`: 2(4u + 3)² ≤ hb + 1 and
135(4u + 1)Q ≤ 2g·hb):

| class | engine threshold T_e | hb passed | table bound (TabL) | XII16 H\*\* |
|---|---|---|---|---|
| (3; 1; 9) | 449 | 449 | (reduced to H = 1) | 962 |
| (4; 1; 8) | 241 | 241 | (reduced to H = 1) | 577 |
| (4; 1; 16) | 721 | 721 | (S = 4 only) | — |
| (4; 2; 16) | 721 | 2,177 | H ≤ 2,177 | 2,177 |
| (7; 1; 49) | 1,921 | 1,921 | (reduced to H = 1) | 11,201 |
| (8; 1; 64) | 2,449 | not called | none | 16,640 |
| (9; 1; 27), (9; 3; 27) | 449 | 2,688 (f = 2 heavy only) | W ≤ 2,688 | 2,688 |
| (9; 1; 54) | 1,457 | 10,560 (odd m, f ≥ 3) | W ≤ 10,560 | 10,560 |
| (9; 2; 27) | 449 | 2,688 | H ≤ 2,688 | 2,688 |
| (9; 2; 54) | 1,457 | 10,560 | W ≤ 10,560 | 10,560 |

`hbnd` holds for every hb passed (the side condition is checked by `norm_num` in Lean; I recomputed it). Where the
table has a numeric bound, the class lemma passes exactly that bound, so `steps12` returns the table's inequality
directly. The blueprint's "449/241/721/721/1,921/2,449/449/1,457 (+1)" list and "smallest ratio 962/450 = 2.1" are
right (my ratios: 2.14, 2.38, 3.02, 3.02, 5.83, 6.79, 5.97, 7.24); XII16's H\*\* for (8; 1; 64) is 16,640, not the
blueprint's 16,641 (irrelevant: no table bound there).

### (d) The ten class lemmas against Steps 0, 3, 4, 5

Every class lemma's conclusion is the class's row of `TabL`, token for token (sketch comparison), and `Final` puts
each in its own disjunct with the triple (g, Q, T) proved by `simp`. Case by case (S = Π-part, H = m/S, a = v₂(m)):

- **(3; 1; 9) `c391`** — v₃(m) = 1 (Step 0: g = 3 prime, 9 ∤ m), a ≠ 1 (`Adm`). S ≤ 10 ⇒ S = 3 ⇒ **3P**. Heavy
  (S ≥ 110, H ≤ 449): H = 1 ⇒ **3·2^a**; H > 1 ⇒ `excl_H` with D = p₁ ≥ 5 (3 ∤ H), N₀ = 2^a·H/p₁ ≥ 7·10⁶ prime to
  u = 3, Q·D = p₁ odd (Step 5, B′(iii)). Row: 3P ∨ 3·2^e. ✓
- **(4; 1; 8) `c418`** — a ≥ 2. S ≤ 10 ⇒ a ∈ {2, 3} ⇒ **4P, 8P**. Heavy (a ≥ 7, H ≤ 241): H = 1 ⇒ **2^a**; H > 1, A
  odd ⇒ `excl_IV_odd_gen`, D = 1, N₁ = m/16 (XII16: D = 1, N₀ = m/4, B′(iv)); A even ⇒ `excl_IV_even_gen`, D = p₁,
  N₁ = m/(16p₁) ≥ 2·10⁶ (XII16: D = p₁, N₀ = m/(4p₁)). gcd(N₁, u/2 = 1) = 1 is trivial. Row: 4P ∨ 8P ∨ 2^e (the
  table's "(and then A is even)" is not in `TabL`; the statements audit noted this WEAKER clause). ✓
- **(4; 1; 16) `c4116`** — `four16_odd` (audited in C57) gives 8 ∤ m, so v₂(m) = 2 (Step 0), S = 4: S ≥ 110 is
  impossible, S ≤ 10 gives H prime ⇒ **4P**. ✓
- **(4; 2; 16) `c4216`** — S ≤ 10 ⇒ **4P, 8P**; S ≥ 110 ⇒ a ≥ 7 ≥ 4, H odd, **H ≤ 2,177** (Step 2(a) with L′; XII16:
  "Step 2(a) only", no type H walls as Q is even). ✓
- **(7; 1; 49) `c7`** — v₇(m) = 1. S ≤ 10 ⇒ a = 0, m = 7H odd ⇒ `excl_both`, D = 1, N₀ = H prime to 14 (Step 4: "odd
  m never", so 7P excluded). Heavy (H ≤ 1,921): H = 1 ⇒ **7·2^a**; H > 1 ⇒ `excl_H`, D = p₁ ≥ 3, N₀ ≥ 7·10⁵ prime to
  7 (Step 5, B′(iii)). Row: 7·2^e. ✓
- **(8; 1; 64) `c8`** — gcd(m, x²) = 8 forces v₂(m) = 3 (if 16 | m then 2 | x, then 4 | x, then 16 | gcd: the proof
  does exactly this), so N₀ = m/8 is odd, prime to 16; `excl_both` with D = 1, Q = 1, u = 8 (Step 4, B′(ii)). It
  returns **`False`**, which `Final` turns into the goal by `.elim`: the row is empty, as in the table. It uses
  neither `Adm` nor `steps12`. ✓
- **(9; 1; 27), (9; 3; 27) `c9odd`** (Q ∈ {1, 3}) — m = 2^e·3^f·H, f ≥ 2 (Step 0), e ≠ 1. f = 2, e = 0: `excl_both`,
  D = 1, N₀ = H prime to 6 (Step 4). f = 2, e ≥ 2: H = 1 ⇒ **9·2^e**; H > 1 ⇒ `steps12` (S ≥ 36, so S ≥ 110 and
  H ≤ 2,688) then `excl_H` with D = p₁ (≥ 5; the proof uses only ≥ 3), N₀ = 2^e·H/p₁ ≥ 4·10⁵ prime to 3, Q·D odd (Step 5). f ≥ 3: W = 2^e·H ≤
  2,688 ⇒ **3^f·W, f ≥ 3**; else `excl_H` with D = 3^{f−2}, N₀ = W ≥ 2,689 (Step 5, B′(iii)). Row: 9·2^e ∨ 3^f·W
  (f ≥ 3, W ≤ 2,688). ✓ **Sharing one lemma is legitimate**: the proof uses of Q only 1 ≤ Q ≤ 3 and Q odd (Q·D odd
  for type H, and the window inequalities `win_H_p`/`win_H_3` with Q ≤ 3), and u = 3 in both; XII16 Step 5 also
  treats the two together. `Final` calls it with `Or.inl rfl` at (9,1,27) and `Or.inr rfl` at (9,3,27), each into the
  shared `TabL` disjunct with the matching side of `(g,Q,T) = (9,1,27) ∨ (g,Q,T) = (9,3,27)`.
- **(9; 1; 54) `c9154`** — e = 0, f = 2: `excl_both`, D = 1, N₀ = H prime to 12 (Step 4). e = 0, f ≥ 3: `steps12`
  with hb = 10,560 ⇒ **W = H odd, f ≥ 3, W ≤ 10,560** (L′: "now also holds for odd m"). e ≥ 2: W ≤ 10,560 ⇒
  **4 | W**; else D = 3^{f−2}, N₁ = W/4, gcd(N₁, 3) = 1: A odd ⇒ `excl_IV_odd_gen`, A even ⇒ `excl_IV_even_gen`
  (Q·D odd) (Step 5, B′(iv)). ✓
- **(9; 2; 27) `c9227`** — `steps12` with hb = 2,688: S ≤ 10 ⇒ (e, f) = (0, 2) ⇒ **9P**; S ≥ 110 ⇒ f ≥ 2,
  (e, f) ≠ (0, 2), gcd(H, 6) = 1, **H ≤ 2,688** (XII16: "Step 2(a) only"). ✓
- **(9; 2; 54) `c9254`** — A odd from gcd(2, A) = 1 (as XII16). e = 0: `steps12` ⇒ **9P** or W = H ≤ 10,560 odd with
  f ≥ 3 (3^f ≥ 110). e ≥ 2: W ≤ 10,560 ⇒ **4 | W**, else `excl_IV_odd_gen` with D = 3^{f−2} (Step 5). ✓

**Step 3's S·P list** comes out of the per-class S ≤ 10 analysis exactly as XII16 lists it (3; 4, 8; 4 for (4; 1; 16);
7 → excluded; 8 → excluded; 9), with `Adm` removing S ∈ {2, 6} and 5.

### (e) The deviation of route

The blueprint's claim (every engine threshold at least 2.1 times below the table bound of its class) is correct as
arithmetic (table in (c)), but the proof does not actually depend on a margin: what it needs, and what Lean checks,
is (1) `hbnd` for the bound passed to `steps12`, which holds, and (2) each exclusion's size and window inequalities
at the case's least values, which hold with large margins except the two tight lines named in (c) (s1_arith 1.2 %,
the heavy line at the `hbnd` extreme 0.4 %), both proved from exact integers.

**Same table, same range.** The field is m ≥ 1.02·10¹⁰ with `Adm`, the eleven classes, the conclusion `TabL`; the
theorem's type is Expr-equal to it. Where XII16 uses r₀ = 4|τ| + 1 and N_min, Lean uses c = 4u + 1 (type I) or
2u + 1 (type H) and N₀ ≥ 2(c + 2)², which is the same Proposition 6 with g divided out ((a) above); where XII16
uses the bar m/10 with "+6", Lean uses the stronger window 49m/500 and the audited `not_long_of_window`. Every case
of §6 Steps 0–5 is present, in XII16's order, with XII16's divisor D; Step 2(b) and the middle band 11 ≤ S ≤ 109 are
closed by B′(i) directly instead of by XII16's size contradiction (a different, valid route to the same case
split). **Nothing is assumed that XII16 does not prove**: the only inputs are the field's hypotheses, the audited
package lemmas (`four16_odd`, `center_half`, `half_bound`, `small_drift`, `not_long_of_window`) and the
contributed engines; no hypothesis was added, no step replaced by a stronger hypothesis. I found no silently
skipped step.

## 5. The probes (task 5)

`ProbeC43` compiles with exit 0 in my rebuild, so every `#guard` passes (`ProbeC43.log`; its one `#eval` prints `(7, 7, …)`: seven long-end class
digits at admissible m ∈ [2001, 2041), all seven in the twin of `TabL`, e.g. (2007, 195) in (9; 2; 27) at
2007 = 9·223 and (2008, 2006) in (4; 1; 8) and (4; 2; 16) at 2008 = 8·251). The probes are `#guard`s
and one `#eval`, evaluated by the elaborator; they add nothing to the trusted base and nothing rests on them.

What each group establishes:
1. **`piPart` against a division twin** (180 m × 5 g, products of 2, 3, 7 powers with 1, 11, 13) and five
   hand-picked values. It shows that `piPart` computes what its doc says on those inputs; the proof does not need
   it (the `piPart_*` lemmas are proved).
2. **A Boolean twin `tabLb` of `TabL`** at hand-picked m, and `ElevenT`'s order. This tests the twin, not `TabL`
   itself (a `Prop`); I compared the twin with `TabL` by reading: they agree on the rows (the twin's `pow3Wb` fixes
   f = v₃(m), which `Pow3W`'s 3 ∤ W forces anyway). The order guard is redundant: the dispatch is proved against
   the definition.
3. **The `#eval` of long-end class digits at admissible m ∈ [2001, 2041)** is information only (the theorem is not
   claimed below 1.02·10¹⁰): the notes report 7 digits, all in the twin. It establishes nothing about the theorem.
4. **The engine guards** (`pair_raw` with q ∈ {1, 3}, the position identities of `zero_half_q`, and the conclusions
   of `zero_half_q` at g = q = 3, D = H = 101 and of `scaled_q` at g = q = 3, D = 5, H = 101, c = 5). My Python
   twin (`thresholds_probe.py` (4)) reproduces them: 60/60 and 24/24 instances with an equal pair. Unlike C57's
   window guards these are discriminating: with a random X at the same m and positions, 1/60, 0/60, 0/60 and
   0/24 three times have an equal pair (1 of 252). So they are real checks of the algebra of the q-engines at small sizes,
   now superseded by the proofs. Two limits: in the `pairQ` guard the instances with q ∤ mB + gt pass vacuously
   (`!= 0 ||`), which happens for g = 7, q = 3 in part of the grid; and the size hypotheses of the engines are
   disregarded at these sizes, as the file says.

## 6. What I did not check

- The truth of any field still in `Remaining6`, and the level `conj12_of_remaining5` (another auditor).
- The mathematics inside the contributed Lean (`Wall`, `Scaled`, `Integral`) and the earlier-audited
  `C57/Engines` (`center_half`, `half_bound`, `small_drift`) and `C70/Bridge` (`not_long_of_window`): the compile
  carries them; I read their statements only.
- XII16's Steps 6 (Theorem L⁺) and §§7–8, which the field does not contain.
- The definitions `Long`, `Rel`, `gN`, `TabL`, `Adm` against XII16 beyond what the statements audit did.

## 7. Remarks (no defect)

1. **The frozen X4 `excl_IV_odd` and X5 `excl_IV_even` are dead**: true (corollaries of the `_gen` forms) but used
   by nothing; the classes call the `_gen` forms, which are XII16's Lemma 8(c)/B′(iv) exactly (§3). The blueprint's
   frozen form was too narrow (v₂(N₀) = 2 only); this was handled within the brief's rules, without a statement
   change.
2. **`c8` does not use `Adm`**: it proves `False` from gcd(m, x²) = 8 alone (v₂(m) = 3 follows).
   Stronger than needed; consistent with XII16 Step 4.
3. **Two numeric lines are tight** (both proved from exact integers by `nlinarith`): `s1_arith` at σ = 12,
   N₀ = 4000 (1.2 %), and the heavy line of `s1_core` at the `hbnd` extreme (0.4 %). Neither is a rounding: the
   corners are exact.
4. **Blueprint arithmetic**: XII16's H\*\* for (8; 1; 64) is 16,640, the blueprint writes 16,641; unused.
5. **The probes** (§5): groups 1–3 test twins and data, not the theorem; group 4 is discriminating (1 of 252 random-X control instances against 84/84) but superseded by the proofs; `pairQ` is vacuous on the instances with q ∤ mB + gt.
6. **Field doc wording**: `Remaining5`/`Remaining6`'s doc of the dropped field said "checked three times"; `In55`'s
   says "checked twice, with a third reading". Comment only (the statements audit's finding 2), and the field is now
   proved.

Nothing of mine is running on eventeo or on ivory (checked with `ps` at 05:04 UTC). The rebuild stays in
`eventeo:~/research/f12s-audit6/`.
