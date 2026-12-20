# F12S: blueprint for the first discharges (`c12_70`; the structure of remaining fields; a note on `c12_65a`)

Written 2026-12-20, 02:59–03:08 UTC (times from `date -u`), by one designer, alone. It changes no file of the
audited package `F12S/conj12s/`.

**The skeletons compile.** Two test files back this document, each compiled with exit 0 on eventeo in
`~/research/f12s-design/` under `~/research/pr-lean.lock`:
- `F12S/sketch/C70.lean` (206 lines). Every lemma of §1 is stated in it, and 21 of them carry `sorry`. Proved:
  - `Z_eq_lab`, `window_placed`, `window_of_translate`;
  - `bezout2`, `bezout6`, `lead0_le_two`;
  - **`c12_70_holds` itself, from the sorried lemmas.**
- `F12S/sketch/Remaining.lean` (107 lines, §2).

**Imports.** Both import the package's built `F12S.Defs` and `F12S.Main` (from `~/research/f12s/build`) and the
six contributed modules. The contributed modules were compiled there unmodified, each with exit 0 and no warning,
under the pin Lean v4.36.0 / Mathlib `fc4f59e5`. The pin is the same as the contributor's `reproduce.sh` and the
same as our packages.

## 0. Findings first

**No misfit.**
- **Engines against §4.** Every hypothesis of `placed`, `translate8` and `shortTranslate8` is supplied by
  `three-residuals/NOTES.md` §4. I checked each side condition at the smallest admissible m (the table in §1(c)).
- **Strength of the conclusions.**
  - `placed`'s conclusion is literally the window statement.
  - The two translate engines give `12·(l + 2R − a) < m`, which is stronger than the window, since 500/12 < 49.
    This is proved in `window_of_translate`.
  - The two spellings of the label, `Lumen.Wall.digit` and `Lumen.HeavyNine.Z`, are equal: `Z_eq_lab`, by `ring`
    on `raw`.
- **Labels against the concrete ends.**
  - At the low end, `LowOK`'s cube residue z has digit j equal to Z(−j−1).
  - At the high end, `fracDig` of x³/m³ at position j ≥ 1 is Z(j−1).
  - `HighOK` lists cube positions z₃+1 … u−4, so labels at z₃ … u−5 with z₃ = `lead0` ≤ 2. That is at least
    u − 6 consecutive positions, exactly XII16 §1 (E).
  - The bar leaves room: ⌈49m/500⌉ + 7 ≤ ⌈m/10⌉ from m ≥ 3,500, and m > 16·10⁶ here.
  - Nothing in the bridge uses the square digits.
- **The exception rows.** They match the field `c12_70` exactly. In §4 the cases left out are:
  - U prime at G = 3 (that is `IsGP 3`) and at G = 9 (`IsGP 9`);
  - U prime at j = 0 (`IsGP 4`) and at j = 1 (`IsGP 8`);
  - U = 1 at j ≥ 2 (`IsPow2`).

  The other degenerate cases (U = 1 at G = 3, 9 or at j = 0, 1) give m ≤ 9, below the range. `Exc70` asks for
  nothing more and nothing less.

**One caution, not a misfit.** XII5 Lemma 1(c)'s low half is the b-adic argument of [N]: the digit recursion of a
purely periodic −R/Q. It is the only real proof work of the bridge. `badic_digit` below states it in integers,
with no b-adic numbers, so it is a self-contained lemma.

## 1. `c12_70`: the discharge

### (a) How the contributed Lean enters

**Copy, do not re-state.** Copy the six files unmodified into `F12S/conj12s/Lumen/`, with their sha256 in
`Lumen/SHA256SUMS`. The sources are `~/projects/niceness-conjectures/contrib/lumen/`, at repository HEAD
`1157ebdb`. The hashes are also in `F12S/sketch/contrib.sha256`:

| file (source dir) | lines | sha256 |
|---|---|---|
| `Nine.lean` (heavy-nine) | 265 | `9e0bc564bbbdd7330f53b14a65b3d0fbcc8d988afdf7d7949a4cbfff51a17d80` |
| `Wall.lean` (two-pair) | 253 | `65f47402ef2dd6236cbccb881e0385ec6ac871011341e5a16c3b5a7190a476d3` |
| `Scaled.lean` (six-classes) | 129 | `d987019d0221f72bfe4bf75c076cb4d8a0993c3c51b718514d711ddeaa9747ad` |
| `Translate.lean` (nine-translates) | 357 | `670c89028149bb4e4a1b92beaf44fd9219a989f3fc730abf158fb059b792e45b` |
| `Integral.lean` (three-residuals) | 168 | `ac4187c26c1f352c90bab3aa4ac14dc5d02a0ff95fcee4216131cddd504c94f4` |
| `Small.lean` (three-residuals) | 154 | `679716bb62bc568a60284062db085309d6462eb47d4ee821c6445b9f7defaa7a` |

**Module names.** The files import each other by bare names: `import Wall`, `import Scaled`, `import Nine`,
`import Translate`. They are compiled as top-level modules:
- `lean -o build/Wall.olean Lumen/Wall.lean` and so on, in the order Nine, Wall, Scaled, Translate, Integral,
  Small;
- this is how `reproduce.sh` does it, and how the sketch did it;
- `build.sh` gets these six names prepended to its module list, by a new script `build-c70.sh`, so the audited
  `build.sh` stays unchanged.

The namespaces are `Lumen.HeavyNine`, `Lumen.Wall`, `Lumen.SixClasses`, `Lumen.Translates` and
`Lumen.ThreeResiduals`. No name clashes with `F12S`.

**Re-stating was rejected.** It would cost about 1,300 lines and a new audit of the engines. Copying keeps the
audited statements and lets the hash prove identity.

**What the engines give.** These are the types exactly as printed by `#check` on eventeo:
- **`placed`.** For all integers m X q D g H B t z w c a, it takes
  `m = g*D*H → 0 < D → 0 < g → 0 < m → 0 < q → q*X = m*B + g*t → g ∣ 2*B → 2*t*z = 1 + H*w → 5 ≤ c → c % 2 = 1 →
  2*(c+2)^2 ≤ H → 4*|t|*(m+1) ≤ c*m → 500*(H + 6*c*q*D) < 49*m`. It gives
  `∃ i j, a ≤ i ∧ i < j ∧ 500*(j−a) < 49*m ∧ Wall.digit m X i = Wall.digit m X j`.
  The engine's `g` is §4's G and its `t` is §4's h.
- **`translate8`.** For all m X A e H R z w a, it takes
  `X = 4*m*A + 24*e → (e = 1 ∨ e = −1) → m = 8*R*H → 61 ≤ H → 6*z = 1 + H*w → 144 ≤ R → ¬ R ∣ 3*H`. It gives
  `∃ l, a ≤ l ∧ l < l + 2*R ∧ 12*(l + 2*R − a) < m ∧ HeavyNine.Z m X l = HeavyNine.Z m X (l + 2*R)`.
- **`shortTranslate8`.** It has the same shape, with `7 ≤ H`, `H ≤ 60` and `16000000 < m` in place of `61 ≤ H`
  and `¬ R ∣ 3H`.
- Here `Wall.digit m X k = ((m+1)·X·(m²k(k−1)+2mk+2) / (2m³)) % (m+1)` (ℤ division and remainder), which is
  Z(k) of XII16 §1. `HeavyNine.Z` is the same.

### (b) Stage 2: the bridge from the concrete ends to the labels

All of these are in `C70.lean`, in this order. That order compiles with `sorry`.

`lab m X k := Lumen.Wall.digit m X k` (an abbreviation) and `Window m X := ∀ a, ∃ i j, a ≤ i ∧ i < j ∧
500*(j−a) < 49*m ∧ lab m X i = lab m X j`.

| # | lemma | statement (short; exact text in `C70.lean`) | content | est. lines | testable now by `Probe` twins? |
|---|---|---|---|---|---|
| B0 | `Z_eq_lab` | `HeavyNine.Z = lab` | **proved** | 5 | — |
| B1 | `lab_eq_rho` | `lab m X k = (m+1)·ρ(k)/m³`, ρ(k) = `X·(m²·(k(k−1)/2) + mk + 1) % m³`, 0 < m | raw = 2(m+1)·N; ⌊bN/m³⌋ mod b = ⌊b·(N mod m³)/m³⌋ | 40–70 | yes: `#guard` on all k ∈ [−50, 50] at the six small bases |
| B2 | `rho_pow` | `m³ ∣ ρ(n) − (m+1)^n·X` for n : ℕ | binomial mod m³, by induction on n | 30–60 | yes (`decide`-free `#guard`) |
| B3 | `rho_neg` | `m³ ∣ ρ(−n)·(m+1)^n − X` | (1+m)^n·(1 − nm + C(n+1,2)m²) ≡ 1 (mod m³), induction | 40–70 | yes |
| B4 | `rho_pos` | 1 ≤ x < m → 0 < ρ(k) at X = x³ | ρ ≡ X·unit, m³ ∤ x³ < m³ | 20–40 | yes |
| B5 | `fracDig_eq_lab` | `fracDig (m+1) (x³) ((m+1−1)³) j = lab m (x³) (j−1)`, j ≥ 1 | B1 + B2: b^j·X/m³ mod b = ⌊b·((b^(j−1)X) mod m³)/m³⌋ | 40–60 | **yes**: `highList`'s cube part against `lab` |
| B6 | `badic_digit` | b ≥ 2, gcd(b, Q) = 1, 0 < R < Q, z < b^v, b^v ∣ zQ + R, j < v, 0 < ρ < Q, Q ∣ ρ·b^(j+1) − R → `dig b z j = b·ρ/Q` | the [N] recursion: R_j = (R + Q·(z mod b^j))/b^j lies in (0, Q), and digit j = ⌊b·R_(j+1)/Q⌋ | 80–150 | yes, generic: random (b, Q, R, v) |
| B7 | `dig_low_eq_lab` | z < b^v, b^v ∣ z·m³ + x³, j < v → `dig (m+1) z j = lab m (x³) (−j−1)` | B6 with Q = m³, R = x³, ρ = ρ(−j−1), then B3, B4, B1 | 30–50 | **yes**: `dig b (zLow b x V) j` against `lab` |
| B8 | `lowOK_inj` | `LowOK (m+1) x v` → lab injective on [−v, −1] | the cube half of the `Nodup` list, B7 | 30–50 | via B7 |
| B9 | `highOK_inj` | `HighOK (m+1) x u` → lab injective on [z₃, u−5], z₃ = `lead0 …` | the cube half, B5, index shift | 30–50 | via B5 |
| B10 | `lead0_le_two` | z₃ ≤ 2 | **proved** | 3 | — |
| B11 | `not_long_of_window` | 16·10⁶ < m, 1 ≤ x < m, `Window m (x³)` → `¬ Long (m+1) x` | low: a = −v, 500v ≥ 50m forces j ≤ −1; high: a = z₃ ≤ 2, j ≤ 2 + 49m/500 ≤ u − 5; `omega` on ⌈·⌉ | 40–70 | test the (E) inequalities `jEnd ≤ run`, `kEnd ≤ run + 6` on the 838 digits of `endsSmall` (no threshold there) |

**Data tests before any proof.** Role Y's `Probe.lean` provides:
- `jEnd` and `kEnd` with `jGe_iff`, `kGe_iff`, `long_iff`;
- `zLow` (the residue z, proved by `zLow_spec`) and `highList`.

So B1–B5, B7 and B11's (E) inequality can each be `#guard`ed on the six small bases (b = 31, 50, 97, 128, 201,
343) before they are proved. A leg should add these guards to a new `F12S/C70/ProbeC70.lean` first: a false
statement shows up in seconds. B6 is generic and is tested on random small (b, Q, R, v).

### (c) The exhaustion of shapes (NOTES §4)

**Standing hypotheses.** 16·10⁶ < m, `Adm m`, 1 ≤ x < m, g = `gN m x`, e = ±1, X = x³.

**`resid_rows`** unpacks the field: from `Rel m x g Q A τ` and `(g, Q, |τ|) ∈ ResidT` it gives one of
- X = 3mA + 18e (g = 3);
- X = 4mA + 24e (g = 4);
- 4X = 9mA + 27e (g = 9).

**Splitting rule.** Composite U is split as D = `U.minFac`, H = U / D, giving D ≥ 7, D ≤ H and H ⊥ 30 (lemma
`split_lpf`, using `Nat.minFac_sq_le_self`).

**Coprimality for the engines.** `IsCoprime (2h) H` (and `IsCoprime 6 H`) follow from `Nat.Coprime U 30` and
H ∣ U. `bezout2` and `bezout6` (proved) turn this into the engines' z, w.

| lemma | case | arithmetic to prove | engine and parameters | numeric side conditions (worst case) | est. lines |
|---|---|---|---|---|---|
| `row3` | (3; 1; 18), ¬`IsGP 3 m` | m odd (4 ∣ m would force x odd, X odd, RHS even); 3 ∣ x; 9 ∤ m (9 ∣ g = 3); U = m/3 ⊥ 30, U ≥ 5,333,334, composite | `window_placed`, G = 3, D, H, B = 3A, t = 6e, c = 25 | H² ≥ U gives H ≥ 2,310 ≥ 1,458 = 2·27²; 24(m+1) ≤ 25m; 500(H + 150D) < 147DH, true at D = 7, H = 2,310 and increasing | 90–140 |
| `row9` | (9; 4; 27), ¬`IsGP 9 m` | m odd (4 ∣ m: LHS even, RHS odd); x = 3y; m = 3m′ gives 4y³ = m′A + e; 27 ∣ m contradicts `Lumen.HeavyNine.ninths`; U = m/9 ⊥ 30, U ≥ 1,777,778 | `window_placed`, G = 9, q = 4, B = 9A, t = 3e, c = 13 | H ≥ 1,334 ≥ 450; 12(m+1) ≤ 13m; 500(H + 312D) < 441DH at D = 7, H = 1,334 | 100–150 |
| `row4_shape` | (4; 1; 24) | 4 ∣ m (g = 4); 3 ∤ m (else 3 ∣ X, so 3 ∣ x and 3 ∣ g); m/4 = 2^j·U, U odd (`Nat.exists_eq_two_pow_mul_odd`), U ⊥ 30 | — | — | 40–70 |
| `row4_j0` | j = 0, U composite (U prime is `IsGP 4`; U = 1 gives m = 4) | U > 4·10⁶, H ≥ 2,001 | `window_placed`, G = 4, B = 4A, t = 6e, c = 25 | 1,458 ≤ H; 500(H + 150D) < 196DH at 7, 2,001 | 40–60 |
| `row4_j1` | j = 1, U composite (U prime is `IsGP 8`) | U > 2·10⁶, H ≥ 1,415 | `window_placed`, G = 8, B = 4A, t = 3e, c = 13 | 450 ≤ H; 500(H + 78D) < 392DH at 7, 1,415 | 40–60 |
| `row4_big` | j ≥ 2, U ≥ 450 (U = 1 is `IsPow2`; otherwise U ≥ 7 because U ⊥ 30) | D = 2^(j−1) ≥ 2, H = U, m = 8DH | `window_placed`, G = 8, t = 3e, c = 13 | 500(H + 78D) < 392DH at D = 2, H = 450 (137,400D > 225,000) | 40–60 |
| `row4_mid` | j ≥ 2, 61 ≤ U ≤ 449 | R = 2^(j−1); R ≥ 144 from 8·R·449 ≥ m > 16·10⁶; R even and 3U odd, so ¬R ∣ 3U | `translate8` + `window_of_translate` | — | 40–60 |
| `row4_small` | j ≥ 2, 7 ≤ U ≤ 60 | R ≥ 144 as above | `shortTranslate8` + `window_of_translate` | — | 30–50 |
| `row4` | the dispatch over j and U, with the exception ¬(`IsGP 4` ∨ `IsGP 8` ∨ `IsPow2`) | — | — | — | 40–60 |
| `resid_rows` | unpacking `ResidT`, \|τ\| ↦ e | list membership, `Int.natAbs` cases | — | — | 30–50 |

**The exception is stated as the field states it.**
- `row3` takes `¬ IsGP 3 m`.
- `row9` takes `¬ IsGP 9 m`.
- `row4` takes `¬ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m)`.

`c12_70_holds` gets these from `¬ Exc70 g m` by `Or.inl`/`Or.inr` on the row's `g = …` (proved in the sketch).
"Prime U" is used as `P.Prime ∧ m = G·P` with P = U. "U = 1 at j ≥ 2" is `m = 2^(j+2)`.

### (d) The final theorem

Its statement is the field's, token for token; it is proved in the sketch from the lemmas above:

```lean
theorem c12_70_holds : ∀ m x (Q : ℕ) (A τ : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    Rel m x (gN m x) Q A τ → (gN m x, Q, τ.natAbs) ∈ ResidT → ¬ Exc70 (gN m x) m →
    ¬ Long (m + 1) x
```

`intro …; apply not_long_of_window; obtain ⟨e, he, h3 | h4 | h9⟩ := resid_rows …; exact row3 / row4 / row9 …`.

The sketch also carries `example : <field type> := c12_70_holds`. The package gets the same check for free,
through `Remaining.toInputs` (§2).

**Size.**
- 21 intermediate lemmas carry `sorry`, plus 7 that are proved.
- About 450–750 lines for the bridge and 450–760 for §4, about 900–1,500 in all, without the copied 1,326 lines
  of the engines.

### (e) Legs

**File layout.** New files only, in `F12S/conj12s/`:
- `Lumen/*.lean` (the copies);
- `F12S/C70/Skeleton.lean`, which is `C70.lean` split at the section marks into `Bridge.lean`, `Shapes.lean` and
  `Final.lean`;
- `F12S/C70/ProbeC70.lean`;
- `build-c70.sh`.

**Leg 0: skeleton** (about 20 minutes).
- Copy the engines and check the hashes.
- Split `C70.lean` into `Bridge.lean` (§1, with Window and `lab`), `Shapes.lean` (§§2–3, imports Bridge only for
  `Window`, `lab` and `Z_eq_lab`) and `Final.lean`.
- Compile with `sorry`, and add the `ProbeC70.lean` guards.

From this compiled skeleton, legs 1 and 2 run **in parallel**: their files are disjoint, and `Final.lean` only
assembles.

**Leg 1: bridge** (`Bridge.lean`: B1–B9, B11).
- Order: B1, B2, B3, B4, B5 (the high end done), then B6, B7 (the low end), then B8, B9, B11.
- **Kill criterion.** Keep what is proved. If B6 (the b-adic recursion) does not close in the leg, the high end
  (B5, B9) and B11's high half still stand. Record B6 in `NOTES-C70.md` as the one open lemma with its statement.
  `c12_70_holds` then waits on exactly B6.

**Leg 2: shapes** (`Shapes.lean`).
- Order: `split_lpf`, `resid_rows`, `row4_shape`, `row3`, `row9`, `row4_*`, `row4`.
- **Kill criterion.** Every row is a separate lemma, so a failed row leaves the others proved. The open rows are
  listed with the side condition that failed. A numeric side condition that `nlinarith` cannot reach is not a
  failure of the mathematics: the worst-case values in the table above are exact integers.

**Leg 3: final and audit hand-over** (short, after 1 and 2).
- `Final.lean` (`c12_70_holds`), then `Remaining.lean` (§2).
- Print the axioms of `c12_70_holds` and `conj12_of_remaining`.
- If leg 1 or 2 left a lemma open, leg 3 waits; nothing is assembled with `sorry`.

**Audit focus.**
- The copied hashes against `contrib.sha256`.
- `lab` and `Window` against XII16 §1 and (L).
- B5 and B7 against XII5 Lemma 1(c): signs and the index shift.
- `c12_70_holds`'s type against the field (automatic in `toInputs`).
- The exception rows (`row3`, `row9`, `row4` hypotheses).

## 2. The theorem with fewer hypotheses

**A new file `F12S/Remaining.lean`** (`F12S/sketch/Remaining.lean`, compiled exit 0 with two stubs standing in
for `propV_holds` and `c12_70_holds`). It contains:
- `structure Remaining : Prop`, whose fields are the 17 fields of `Inputs` other than `propV` and `c12_70`, each
  copied verbatim with its doc comment (generated by a script from `Inputs.lean`, not retyped);
- `theorem Remaining.toInputs (R : Remaining) : Inputs`, in which each kept field is the bare projection
  `R.c12_k`, and `propV := propV_holds`, `c12_70 := c12_70_holds`;
- `theorem conj12_of_remaining (R : Remaining) : Niceness.conj12 := conj12_of_inputs R.toInputs`.

**Why this is safe.** The audited `Inputs.lean` and `Main.lean` are untouched. `toInputs` type-checks only if:
- each discharged theorem has exactly its field's type;
- each kept field is definitionally the original.

The audit checks syntactically that every kept assignment is a bare projection. Without that rule an adapter
`fun … => …` could hide a changed statement.

**Each later discharge is a three-line change to `Remaining.lean` alone:**
- delete the field;
- replace `:= R.f` with `:= f_holds`;
- add the import.

Nothing else moves. `#print axioms conj12_of_remaining` stays the standard three.

**Optional.** Snapshot each generation as a tagged commit instead of keeping several structures.

## 3. A note on `c12_65a`

**What it would need.** C12.65(a) (`unit-residuals/PROOF.md` §1) is not a label-window argument. Its proof uses:
- the **square** labels as well as the cube labels (XII5 Lemma 1(a), (b): l_k = [ks − q₂ − 1]_m, with the carry
  exception at k = 1);
- the address and arc tests of XII15 Lemmas A and B(b), (d): when a square digit equals a cube digit, as a
  condition on {Rj/m} and on z;
- a Fejér-averaged positivity estimate: a periodized tent product whose sum of absolute weights is bounded, with a
  margin of 0.0019589 at m = 16·10⁶. That needs real analysis with explicit transcendental constants.

**How much stage 2 serves it.** Stage 2 of §1 serves it only in part: it gives the cube labels, and the
`ends ↔ labels` lemmas B8 and B9 at both ends. Stage 2 would have to be extended by the square half of Lemma 1
(about 150–250 lines, testable by the same twins), and by XII15's collision criterion (unknown, perhaps 300–600
lines).

**The analytic core** is a different kind of formalisation: Fourier sums of tents, tails and interval constants. I
would guess 4–8 legs, and say "unknown". It is not a near-term discharge; `c12_70` and `propV` are.

## Rule log

- Every compile ran on eventeo under `flock ~/research/pr-lean.lock` at `nice -n 15`, one process at a time.
- Nothing ran on ivory beyond reading and writing; nothing was written under `/tmp`.
- `~/research/keep-up.*` was not touched, and nothing of mine is left running.
