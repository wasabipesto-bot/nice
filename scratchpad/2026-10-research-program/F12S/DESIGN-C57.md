# F12S: blueprint for `c12_57` (C12.57, the six classes with g = 3, 4, 7, 8), and what to do next

Written 2026-12-20, 03:43–03:51 UTC (times from `date -u`), by one designer, alone. It changes no file of
`F12S/conj12s/`.

**The skeleton compiles.** `F12S/sketch/C57.lean` (219 lines, sha256 `2755efe5…`) was compiled with exit 0 on
eventeo in `~/research/f12s-design/`, under `~/research/pr-lean.lock`. The `LEAN_PATH` held the package build
`~/research/f12s-na/build` and the unmodified `Short.lean` compiled into `build57/`.
- **Proved in it:**
  - the new engine `zero_half`;
  - `center_half` and `short_Z_eq_lab`;
  - `window_of_small_four` and `split2`;
  - **`c12_57_holds` with exactly the field's type, assembled from the open lemmas.** The `example` with the
    field's type also checks.
- **Open (`sorry`):** 18 lemmas.

## 0. Findings first: no misfit

- **The engines against the recorded statement.**
  - C12.57's bound is the window 49m/500 at both ends. The package's proved bridge `not_long_of_window` takes
    exactly this window to "not long", so no class is bounded at another bar.
  - No case of the written placement cites a computation. The only small-H case, 4·2^j·H with 7 ≤ H ≤ 255, is
    `small_four`, which is Lean. Its arithmetic precondition, 240·255² < 16·10⁶, is inside the proof.
  - Every window fits under ⌈m/10⌉ by the bridge.
- **The exceptions against `Exc57`, case by case** (§2). Every case the written placement leaves out is one of
  `Exc57`'s shapes for that class, and nothing else:
  - (3,1,9): U prime with R = 1 is 3P; U = 1 is 3·2^i.
  - (4,1,8) and (4,2,16): U prime with R = 1 is 4P, with R = 2 it is 8P; at R ≥ 4, H = 1 is 2^i and H = 3 is
    3·2^i; H = 5 is impossible.
  - (4,1,16): only R = 1 occurs (m/4 is odd), so only 4P.
  - (7,1,49): U = 1 is 7·2^i.
  - (8,1,64): no exception.
- **The tightest numeric line of the design** (exact rationals): g = 3 with D = R = 4 and H ≥ 2,001 must satisfy
  500/D + 3000c/H < 49g with c = 13. It does: 144.49 < 147, a 1.7 % margin. Next is g = 4 with R = 1, p = 3,
  c = 17, H ≥ 2,001: 192.2 < 196, a 2 % margin. The text's own figures, .289 < .294 and .384 < .392, agree.
- **What the text leaves to writing,** and the design therefore formalises:
  - the zero-residue case at a **half-integral** centre (the new lemma);
  - the choice of centre (`center_half`, the "both types" choice);
  - the splits of m.

  The integral-centre zero case is already in Lean as `Integral.zero`, which needs `2 ∣ s`.

## 1. The design

### (a) Contributed Lean

- **One new file to copy.** Only `six-classes/Short.lean` is new to the package: 213 lines, sha256
  `fc60fbe6457d427ea85c653df19a8e9ccb9820c2adcbc565b4fe40b4f991a449`, at repository HEAD `1157ebdb`. Copy it
  unmodified into `F12S/conj12s/Lumen/` and add it to `SHA256SUMS`.
- **Compiling it.** It imports only Mathlib, so compile it as the top-level module `Short`. Its namespace is
  `Lumen.SixClasses`, and its `raw`, `Z`, `hit`, `start`, `gap`, `step_phase`, `floor_eq` clash with nothing
  (the HeavyNine copies live in `Lumen.HeavyNine`).
- **Already in the package:**
  - `Scaled.lean` (`d987019d…`; `scaled`, `scale_choice`);
  - `Integral.lean` (`nonzero`, `zero`, `adjacent`, `center`, `placed`);
  - `Wall.lean` (`pair_raw`, `parity`, `left`, `right`, `drift`, `scale`).
- **Pull request 82** (`seven-dyadic/Spacing.lean`, `119ed193…`) **is not needed.** The shape 7·2^i is an
  exception of C12.57, closed by the field `c12_58`, not by an engine.

**The engines' types**, as `#check` printed them on eventeo:
- **`SixClasses.scaled`** (m X D g H B t s v f c). It takes
  `m = g*D*H → 0 < D → 0 < g → 0 < m → X = m*B + g*t → g*t*(s−1) + 2*B = g*H*v → parity s 1 D v → 1 ≤ f →
  f%2 = s%2 → 5 ≤ c → c%2 = 1 → 2*(c+2)^2 ≤ H → 2*f*|t|*(m+1) ≤ c*m → ¬ H ∣ f^2*t*D`. It gives an odd r ≤ c with
  `digit` equal at `left/right s 1 D (f*r)` or at `left/right s 1 D (3*(f*r))`.
  - This is the wall for H ∤ a₀ at **either** parity: f = 2 with s even, or f = 1 with s odd, D odd and v even.
- **`SixClasses.small_four`** (m X A e H D z w a). It takes `X = 2*m*A + 8*e → e = ±1 → m = 4*D*H → 7 ≤ H →
  4*z = 1 + H*w → H ≤ 255 → 16000000 < m`. It gives `∃ l, a ≤ l ∧ l < l + 2*D ∧ 500*(l + 2*D − a) < 49*m ∧
  SixClasses.Z m X l = SixClasses.Z m X (l + 2*D)`.
- **`ThreeResiduals.nonzero` and `zero`** are the integral-centre (2 ∣ s) versions with q. `zero` needs
  `H ∣ 4*t*q*D` and `2*|2*drift m D (g*t)| < scale m`.
- **`ThreeResiduals.placed`** is the full integral-centre window from a Bézout pair `2*t*z = 1 + H*w`, with width
  `500*(H + 6*c*q*D) < 49*m` (printed in full in DESIGN-DISCHARGE §1(a)). In this design q = 1 and
  c = 4|t| + 1.

### (b) The new lemma `zero_half` (proved in the sketch, 25 lines)

```lean
theorem zero_half (m X D g H B t s v : ℤ) (hM : 0 < m) (hm : m = g * D * H) (hx : X = m * B + g * t)
    (hw : g * t * (s - 1) + 2 * B = g * H * v) (hs : s % 2 = 1) (hD : D % 2 = 1) (hv : 2 ∣ v)
    (hn : H ∣ t * D) (hsmall : 2 * |drift m D (g * t)| < scale m) :
    digit m X (left s 1 D 1) = digit m X (right s 1 D 1) ∨
    digit m X (right s 1 D 1) = digit m X (right s 1 D 3)
```

**What it formalises.** `six-classes/NOTES.md`, "Proved in writing for H | a₀", at f = 1. The argument, written
out:
1. Write tD = Hu.
2. The centre s + 2D satisfies the wall equation with v + 2u: g·t·(s + 2D − 1) + 2B = gH(v + 2u). It is still
   half-integral, since s + 2D is odd, D is odd and v + 2u is even.
3. `pair_raw` at j = 1, at both centres, gives raw((s+D)/2) = raw((s−D)/2) + drift + scale·(m+1)·(…), and the
   same for (s+3D)/2 against (s+D)/2. Note that left(s+2D) = right(s) and right(s+2D) = right(s, 3).
4. Two successive changes by the same signed drift, with 2|drift| < scale, cannot both change the floor modulo
   m + 1 (`adjacent`).

**The proof is a copy of `Integral.zero`** with `parity`'s second branch. It needed no change of statement, and it
compiled first time.

**The other new engines (open):**
- **`center_half`** (proved). It is `Integral.center` with t in place of 2t: with t·z = 1 + H·w, every H
  consecutive k contain one with t·k + C ≡ 0 (mod H). This gives the odd centre s = 2k + 1 and an even
  v = 2(tk + B/g)/H.
- **`placed_half`** (open).
  - The window from a half-integral centre, assuming D odd, g ∣ B and gcd(t, H) = 1, with c ≥ 5 odd,
    2(c+2)² ≤ H and 2|t|(m+1) ≤ cm.
  - The width condition is `500*(H + 3*c*D + 1) < 49*m`.
  - Proof:
    1. choose k by `center_half` in [a + ⌈3cD/2⌉, … + H);
    2. if H ∤ tD use `scaled` with f = 1;
    3. otherwise use `zero_half`, where `hsmall` follows from `ht` and c < H;
    4. every position lies in [a, a + H + 3cD + 1).
  - About 70–110 lines, modelled on `placed`.
- **`placed_both`** (open).
  - D = 1 and H odd, so both centre types are allowed and any s in H consecutive integers works.
    - For even s, use `nonzero`/`zero` with q = 1 and c₂ = 4|t| + 1.
    - For odd s, use `scaled` (f = 1)/`zero_half` with c₁ = 2|t| + 1. Then v is even automatically, because H
      is odd.
  - The width condition is `1000*(6c₂ + 1) + 500*H < 98*m`, i.e. H/2 + λ with λ = 6c₂.
  - About 100–150 lines.

**`#guard` tests before any proof.** `ProbeC70`'s twins (`zLow`, `highList`, `lab`) and an executable `lab` make
the window conclusions testable. A leg should first add `F12S/C57/ProbeC57.lean`:
- for 4–6 real class digits at small composite m of each case below (m ≡ 0 or 1 mod 4, 5 ∤ m, m in the low
  thousands, scaled-down H conditions disregarded), evaluate `lab` on [a, a + 49m/500) for a few a and
  `#guard` that two labels coincide;
- `#guard` `zero_half`'s equation instances (`pair_raw` identities) at small m, s, D.

These test the window claims at small m only. The size conditions cannot be tested at real m by the kernel;
the engines are proofs, so that is not needed.

### (c) The cases

**Standing hypotheses.** 16·10⁶ < m, `Adm m`, 1 ≤ x < m, X = x³, e = ±1.

**The relations.** `six_rows` unpacks the field into X = m·B + g·t with (B, |t|) = (3A, 3), (4A, 2), (2A, 2),
(4A, 4), (7A, 7), (8A, 8) in the row order of `Six`. For Q = 2, 2X = 4mA ± 16 is divided by 2.

**Splits.** m/g = R·U with R = 2^j and U odd (`split2`, proved); p = `U.minFac`.

**Valuations.**
- `val3`, `val7`, `val8`: v_p(m) = v_p(g), because v_p(x²) is even.
- `four16_odd`: in (4,1,16), m/4 is odd.

All numeric conditions are at the smallest admissible values and were checked in exact rationals; the tight ones
are in §0.

| lemma | case | centre / engine | D, H, c | conditions at the smallest m (exact) | `Exc57` at this case | est. lines |
|---|---|---|---|---|---|---|
| `g8` | (8;1;64), every m (v₂(m) = 3) | both types, `placed_both` | D = 1, H = m/8 odd > 2·10⁶, c₂ = 33 | 2·35² = 2,450 ≤ H; 32(m+1) ≤ 33m; 199,000 < 284·H | none | 30–50 |
| `g7_odd` | (7;1;49), m odd | `placed_both` | D = 1, H = m/7 > 2,285,714, c₂ = 29 | 1,922 ≤ H; 175,000 < 186·H | — | 30–50 |
| `small_p` (g = 7, m even; g = 3) | U ≠ 1, p ≤ 2,000 | half-integral, `placed_half` | D = p (odd; p ≥ 3 for g = 7, ≥ 7 for g = 3), H = m/(gp) > 1,142 (g = 7), > 2,666 (g = 3); c = 15 or 7 | 2(c+2)² = 578 or 162 ≤ H; gcd(t, H) = 1 since v_g(m) = 1; width 500/(gp) + 500(3cp+1)/(gpH) < 49 | U = 1: 7·2^i, 3·2^i | 60–100 |
| `large_p_even` (g = 3, 7) | R ≥ 4 (R = 2 contradicts `Adm`), p > 2,000 | integral, `window_placed` | D = R, H = U > 2,000, c = 13 or 29 | 450 or 1,922 ≤ H; **g = 3: 125 + 39,000/2,001 = 144.49 < 147** | — | 40–60 |
| `g3_large_p_odd` | g = 3, m odd, U = m/3 composite, p > 2,000 | integral | D = p, H = U/p ≥ p, c = 13 | 0.25 + 19.5 < 147 | U prime: 3P | 40–60 |
| `g4_R12` | g = 4, R ∈ {1, 2}, U composite | integral | D = Rp, H = U/p odd; H ≥ 2,001 (R = 1), ≥ 1,415 (R = 2); c = 9 or 17 | 722 ≤ H; **R = 1, p = 3, c = 17: 192.2 < 196**; R = 2: 119.4 < 196 | U prime: 4P (R = 1), 8P (R = 2) | 50–80 |
| `g4_R4_small` | g = 4, R ≥ 4, 7 ≤ U ≤ 255 | `small_four` (A′ = B/2) | D = R, H = U | (inside the engine) | U = 1: 2^i; U = 3: 3·2^i | 20–40 |
| `g4_R4_big` | g = 4, R ≥ 4, U ≥ 256 | integral | D = R, H = U, c = 9 | 242 ≤ 256; D = 4 gives H > 10⁶; D ≥ 8: 168 < 196 | — | 30–50 |
| `row3`, `row4`, `row7` | dispatch per class, with `Exc57`'s row as hypothesis | — | — | U = 1, U prime, (4,1,16): R = 1 only | exactly `Exc57` | 120–180 |
| `six_rows`, `val3/7/8`, `four16_odd` | unpacking and valuations | — | — | — | — | 100–150 |

**How the exception is passed.** Each `rowN` takes `¬ (shape list of that row)`, exactly as `Exc57` spells it:
- `row3`: `¬ (IsGP 3 m ∨ IsGPow2 3 m)`;
- `row4` for |t| = 2: `¬ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m ∨ IsGPow2 3 m)`;
- `row4` for |t| = 4: `¬ IsGP 4 m`;
- `row7`: `¬ IsGPow2 7 m`.

`c12_57_holds` extracts these from `¬ Exc57` by the row's `(g, Q, T) = …`; this is proved in the sketch.

### (d) The final theorem

`c12_57_holds` has the field's type verbatim (`Next/Fields.lean`, `c12_57`):

```lean
theorem c12_57_holds : ∀ m x (Q : ℕ) (A T : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    (gN m x, Q, T.natAbs) ∈ Six → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * m * A + T →
    ¬ Exc57 (gN m x) Q T.natAbs m → Window m ((x : ℤ) ^ 3)
```

It is proved in the sketch from `six_rows`, `row3`, `row4`, `row7`, `g8` and `four16_odd`. `Remaining3` drops the
field and sets `c12_57 := c12_57_holds`, as before.

**Totals.** 18 open lemmas, about 750–1,150 lines, plus 213 copied lines (`Short.lean`).

### (e) Legs (new files `F12S/C57/*.lean`, `Lumen/Short.lean`; nothing audited edited)

**Leg 0: skeleton** (about 15 minutes).
- Copy `Short.lean` and record its hash.
- Split `C57.lean` into:
  - `Engines.lean` (§1: `short_Z_eq_lab`, `zero_half`, `center_half`, `placed_half`, `placed_both`,
    `window_of_small_four`);
  - `Cases.lean` (§§2–3);
  - `Final.lean` (§§4–5).
- Add `ProbeC57.lean` with its guards. Compile with `sorry`.

**From the skeleton, three legs in parallel**, with disjoint files:
- **Leg 1: engines** (`Engines.lean`): `placed_half`, `placed_both`.
  - Kill criterion: if `placed_both` resists, replace it in `g8` and `g7_odd` by two calls. `placed` handles even s
    with Γ = 2H, which is too wide for g = 7, 8, so the two-type choice is essential there. The fallback is a
    `placed_both` taking the centre's parity as a hypothesis and choosing the centre by `center` and
    `center_half` in turn. Report the open lemma with its statement; everything else stands.
- **Leg 2: g = 3 and g = 7** (`Cases37.lean`): `val3`, `val7`, `small_p`, `large_p_even`, `g3_large_p_odd`,
  `g7_odd`, `row3`, `row7`.
- **Leg 3: g = 4 and g = 8** (`Cases48.lean`): `val8`, `four16_odd`, `g4_R12`, `g4_R4_small`, `g4_R4_big`, `g8`,
  `row4`, `six_rows`.
- Kill criterion for legs 2 and 3: each case is its own lemma. A failed numeric line is reported with its exact
  values; the margins in the table are at least 1.7 %.

**Leg 4: final** (short): `Final.lean`, `Remaining3.lean`, axiom prints.

**Rule for the open statements.** A prover may *strengthen a width hypothesis* of `placed_half` or `placed_both`
(for example add +2 instead of +1) only if every case lemma still meets it; the margins allow it. Field statements
never change.

### (f) Audit focus

1. `Short.lean`'s hash; `short_Z_eq_lab`.
2. `zero_half` against NOTES' H | a₀ paragraph: the centre shift 2D at f = 1, and the positions (s ± D)/2,
   (s + 3D)/2.
3. **The exception rows**: `row3`, `row4` and `row7`'s hypotheses against C12.57's table and `Exc57`. In
   particular, 3·2^i is listed for (4,1,8) and (4,2,16), and (4,1,16) has only 4P.
4. **The tight lines.** g = 3 at R = 4 (1.7 %) and g = 4 at R = 1, p = 3 (2 %): check that the Lean inequality is
   the one at the smallest H allowed by the case (H ≥ 2,001), not a rounded one.
5. **`c12_57_holds`'s type against the field** (automatic in `toRemaining`).

## 2. After `c12_57`: the remaining fields, in the order I would take them

About 24 fields remain once `c12_0`, `c12_56` and `c12_57` are discharged. One line each, grouped:

- **Pure mathematics, engines or elementary tools exist:**
  - `c12_55`: first a next-level design. It is an assembly of written results (C12.54, XII16 L₀/L′, the cofactor
    theorems, the re-proofs at 9·10¹²) plus whole-base rows. Its leaves will fall into the groups below; worth
    designing next, because it is the deepest single field.
  - `c12_32` (4P) and `c12_34` (8P): written, no computation, but Fourier-analytic on top of XII5 Lemmas 3–8 and
    pr34/pr36 texts with no engines. Unknown; guess 5–15 legs each.
- **Kernel-sized checked computation** (a proved checker run by `decide`, never `native_decide`):
  - `c12_69`'s exact certificate: 6,416 integer cases, integers up to about 10²⁷. Plausible. But the field also
    needs 199 analytic margins, so it closes nothing alone.
  - `c12_38`'s local table for j ≥ 19: 110 pairs and 176 residues mod 6,561; already a Lean bit set. But
    j = 14–18 is an end enumeration at m up to 1.5·10⁹, which is not kernel-sized.
- **Transcendental ledgers** (rational bounds on π, sin and sinc over many rows). These need a verified
  interval-arithmetic layer first, a project in itself; after it, the smallest are:
  - `c12_62` (354 cases);
  - `c12_64` (865 cases);
  - `c12_69`'s margins (199);
  - `c12_67` (2,666 triples);
  - `c12_63i` (19,720 combinations and a 2,826-triple grid);
  - `c12_68` (43,456 inputs);
  - `c12_65a` (one Fejér/tent margin, but with the square-label and XII15 collision machinery).
- **Beyond the kernel** (only `native_decide` or an external verified checker):
  - `c12_1`, `c12_9`, `c12_44`: 10⁵ to 1.2·10⁷ bases, all digits;
  - `c12_15E`: 1.36·10⁸ witnesses;
  - `c12_16` and `c12_13`: millions of digits in range A, the bridges, X and X₂;
  - `c12_37`: e = 24–29, about 10⁹ digits;
  - `c12_35`: e = 16–18, up to 6·10⁸ windows;
  - `c12_40`: 2.7·10⁶ digits;
  - `c12_41`: 6.5·10⁵ certified ends;
  - `c12_58`: 8.6·10⁵ certified ends;
  - `c12_46`: 2.3·10⁸ digits;
  - `c12_65b`: 6.8·10⁷ certificate rows.

  Their written parts (necessary lists, large-exponent proofs) could be formalised, but the computed ranges
  remain trusted computation.

**Order.**
1. `c12_57` (this blueprint).
2. The next-level design of `c12_55`.
3. Then, if the user wants more Lean rather than less trust in computations, `c12_32` and `c12_34` (pure but long),
   or the interval-arithmetic layer that would unlock `c12_62` and `c12_64`.
4. The beyond-the-kernel group stays as named trusted computations; that is the floor of this project without
   `native_decide`.

## Rule log

- Every compile ran on eventeo under the shared lock at `nice -n 15`, one process at a time.
- Nothing ran on ivory beyond reading and writing, apart from one exact-rational check of the six width lines in
  a single short `python3 -I` call.
- Nothing was written under `/tmp`; `keep-up.*` was not touched, and nothing of mine is left running.
