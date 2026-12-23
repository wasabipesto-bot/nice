# F12S, round 6: blueprint for the first written hypothesis discharged by analysis plus certified numerics (`c12_69`)

Written 2026-12-23, from 15:25 UTC (first `date -u`) to 15:53 UTC (`date -u` in the call that finished this file),
by one designer, alone. It changes no file of `F12S/conj12s/`. The package `F12S/conj12s/` is a Lean check of the
assembly of conjecture 12 from 20 hypotheses (`F12S.conj12_of_remaining11 : Remaining11 → Niceness.conj12`), not a
Lean proof of conjecture 12; this design would remove one of the 20.

## The answer in short

1. **Target: `c12_69`** (C12.69, `contrib/lumen/progression-grid/PROOF.md`, "PG"). Criterion: fewest legs until one
   field leaves the hypothesis list with nothing added. Counted from the texts: **40 analytic statements, 199 ledger
   rows + 22 fixed-line retests + an integer certificate of 6,416 cases (11,273 to 15,070 leaves), about 23.5 legs in
   all.** The runner-up `c12_55s` counts about 23 legs too (7 rows, but new pair and middle-segment infrastructure);
   `c12_69` wins on risk and reuse: every ingredient is single-digit (the package's windows, Lemma A/B/C already in
   Lean), its layer is the one `c12_67`, `c12_68`, `c12_63i` also need, and its rows were already recomputed in exact
   directed arithmetic by our own referee (`contrib-checks/pr102/A/ledger.py`), a ready base for our generator.
2. **The layer compiles as statements.** Three sketch files (`F12S/sketch/round6/R6Defs.lean`, `R6Layer.lean`,
   `R6Ledger.lean`, 660 lines) typecheck against a copy of the INT10 build, with 42 intended `sorry` (40 theorems,
   2 checker definitions). `Field69` is checked definitionally equal to the field (`example (R : Remaining11) :
   Field69 := R.c12_69`). The final statement `c12_69_of_ledger : Ledger69 rows lines leaves → Field69` typechecks.
3. **Mathlib has the Fourier-series machinery but not the trapezoid's coefficients**; the package has Lemmas A, B,
   Corollary A, Lemma C and the denominator arithmetic (reused as they are). Not needed at all: Fejér-kernel theory
   beyond Lemma C, the tent, Poisson or large-sieve inequalities.
4. **Numerics:** upper bounds of `|sin πq|`, π from Mathlib's 20 digits, square, fourth and sixth roots and `log₂` by
   certificates; least margin 2.67·10⁻³ absolute (1.5 % of `w·p`), so 10⁻¹² per term is ample. With the pilot's
   measured 0.39 ms per two-sine coefficient term (`e0-work/NOTES-E0.md`), a row costs an estimated 20–30 s of
   kernel time; all 199 rows about 1.5 h on one core.
5. **First worthwhile point (M2, after about 13 legs):** `c12_69_of_ledger` proved without `sorry`, so the field can be
   replaced by its purely numeric ledger. That is progress, not a renaming (§4.3).
6. **No wrong or missing step found** in PG §§1–5 and the parts of NB, SL, XII15 it uses; no floating-point decision
   in the record; no hypothesis used silently. Five cheap **narrowings by assembly** exist (§1.5); none removes a field
   honestly (`c12_62` is derivable but record-circular).

## Part 1. The target

### 1.1 Criterion and counts

Criterion (fixed before counting): the fewest legs until ONE field is removed from `Remaining11` with no new
hypothesis. Counts below are from the texts (word counts by `wc -w`), the statements I wrote (Part 2) for `c12_69`, and
the same yardstick (one leg per about 800 words of text not yet in Lean, round 5 §2.1) for the others.

| field | own text | cited texts not in Lean | rows to evaluate | kernel | legs (mine) | main obstacle |
|---|---:|---|---|---|---:|---|
| **`c12_69`** | 2,062 | NB §§1–5 (≈1,500), SL §§1, 2, 5 (≈1,300), XII15 §5 trapezoids, §8 Lemmas G, H, Prop. 2 (≈900), rank lemma | 199 + 22 + 6,416 cases | ≈1.5 h + minutes | **≈23.5** | joint prime-power bill (combinatorics in the kernel); §5 certificate |
| `c12_55s` | ≈600 (§5.3) | heavy-seven §§1–5 (≈2,200), divisor-ranks §§1–2 (≈1,450), XII15 Props 1–2, Lemmas E, F, H, XII8 Lemma 3 | 7 | 7 × 74 s at 12.6 GB (layer I) | ≈23 | windows of the OTHER run's cube, middle segments, pairs: new infrastructure |
| `c12_64` | 2,532 | two-lifts §§1–3 (≈1,800) | 865 + a dynamic program | DP as written ≈4·10⁹ steps per pass (512 rows × ≈130 heights × ≤257² pairs) | ≥ 20 | DP infeasible in the kernel without a new certificate design |
| `c12_67` | 1,842 | NB (all), SL §§1–2 | 2,666 + 7 | 11–30 h (layer I, scaled) | ≥ 25 | alias separation, block maxima of 8,192 products |
| `c12_68` | 1,799 | NB, SL; after `c12_67`'s layer | 43,456 | 180–480 core-hours | ≥ 25 | Anvil-sized |
| `c12_63i` | 3,199 | XII15 §§5–8, Ranks | 19,720 + 2,826 | 50–75 h | ≥ 28 | the whole spaced-lift paper |

For `c12_69` the counts are mine and exact: **40 analytic statements** (Part 2: groups T 7, A 10, B 3, C 2, D 4,
E 4, F 2, G 3, H 1, I 2, J 2), of which none is already proved; they rest on 9 package theorems and 12 Mathlib
declarations (§2.3). **Ledger:** 199 rows (the choices of PG §3; referee A's completeness check: the 267 table quadruples
minus 19 in the eleven classes, 5 in the three residual triples and 44 excluded by divisibility), the
22 fixed-line retests of PG §4 (caps 3, 9, 9, 4, 2, 1 with r = 1, 2 kept on three lines), and the §5 certificate
(6,416 cases; 15,070 leaves in the contributor's split, 11,273 in referee A's). **Functions the rows evaluate:**
trapezoid coefficients |sin(πwj)·sin(πhj)|/(π²hj²) (up to j = 4,096, plus tails), √, x^{1/4}, x^{1/6}, log₂ of
rationals, π.

For the fields other than `c12_69` and `c12_55s` the counts rest on statements and section headings (read in part);
they are lower bounds, and the obstacle column is what decides against them.

### 1.2 Why `c12_69` and not `c12_55s`

The two are within a leg of each other. `c12_69` is chosen because (a) its analysis is single-digit and reuses the
package's windows (`Lumen.Address.long`, `Window.forbidden`) and Lemma C (`Lumen.Fejer.lemmaC`) unchanged, while
`c12_55s` needs Lemma A for a cube of the other run, XII8's middle segments and a statement about pairs, none of which
exists in Lean; (b) its layer (zero test on a progression, Lemma-C costs, exceptional line, joint bill) is the layer of
`c12_67`, `c12_68`, `c12_63i` (round 5 §2.4 ranks 5 to 8), so it is not spent on one field; (c) its rows have been
recomputed in exact directed arithmetic by our referee A (`contrib-checks/pr102/A/ledger.py`, scale 2¹²⁸, Machin π
to 10⁻⁵⁰), which our generator can start from; `c12_55s`'s soundness for its error bound (1) is still unwritten
(layer I §3.3) and its rows peak at 12.6 GB.

### 1.3 What was read

- **In full:** `progression-grid/PROOF.md` and `NOTES.md` (head); `nonunit-box/PROOF.md`; `spaced-lifts/PROOF.md`
  §§1, 2, 5, 6, 7, 8; XII15 §§2–5 and §8 (Lemmas A, B, Corollary A, C, D, the trapezoids, Lemma E, Lemmas G, H,
  Proposition 2); `divisor-ranks/PROOF.md` §5.3; `unit-list/PROOF.md`; the contributed Lean `progression-grid/Grid.lean`,
  `divisor-ranks/Ranks.lean` (first 50 lines), the package's `Lumen/Address`, `Arc`, `LemmaC` and the statements of
  `Windows`, `Labels`, `Tent`, `Quadratic`, `Denominator`; `contrib-checks/pr102/CHECK-A.md`; `CHECK-B.md` items (1),
  (4), (5); `conj12s/README.md`, `AUDIT-INT10.md` §§0–8, `DESIGN-ROUND5.md`, `DESIGN-LAYER-I.md` §§0, 2–4,
  `e0-work/NOTES-E0.md` (as of 15:39 UTC).
- **In part:** `spaced-lifts` §§3–4 (not read); XII15 §§6–7 (Lemma F and Proposition 1 statements); `phase-box`,
  `box-descent`, `heavy-seven` (statements and headings); `divisor-ranks` §§1–2 (through the Lean of §1);
  `two-lifts` (cited sections not read). I did not run any contributed script.

### 1.4 The field

```
c12_69 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → m < 10 ^ 9 → Adm m → 1 ≤ x → x < m →
    1 < gN m x → Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
    Int.gcd (Q : ℤ) A = 1 → u ≠ 0 → InTable (gN m x) (dN m x) Q u.natAbs →
    (gN m x, Q, u.natAbs) ∈ ElevenU ++ ResidU
```

(`F12S/conj12s/F12S/Remaining11.lean` l. 68–71.) The written statement (PG head; referee A §"Statement") is exactly
this. `m < 10⁹` is used only in §5 (the certificate's λ-range); §§1–4 hold for every m ≥ 16·10⁶.

### 1.5 Derivations by assembly alone (the cheap kind of INT9, INT10)

- **`c12_62` from `c12_64`, `c12_65o` (through `c12_65b_of_ordinary`) and the proved `c12_65a`:** derivable in Lean
  (round 5's `f62_of_units`), but **record-circular**: the recorded proof of C12.65 (b) for m ≥ 10⁹ is "use C12.62"
  (`unit-residuals/PROOF.md` §2 l. 141–142, AUDIT-INT10 §5 b). Not an honest removal; not recommended.
- **Narrowings that are honest (each removes a range, no field):**
  - `c12_64` to m < 10⁹: for m ≥ 10⁹ its hypothesis `Long` of a unit contradicts `c12_62`.
  - `c12_65o` to m < 10⁹: for m ≥ 10⁹ its conclusion `¬ Long` is `c12_62`. This also makes the record honest (its
    proof above 10⁹ IS C12.62).
  - `c12_67` to m < 10⁹: for m ≥ 10⁹ `c12_63i` gives (Q, A, τ) in ElevenT, and every class has 1 ≤ Q ≤ 3,
    g ∣ τ, g ≤ |τ| ≤ 64 ≤ 300g.
  - `c12_68` to m < 10⁹: for m ≥ 10⁹ the relation with Q ≤ 64, |u| ≤ 300 is unique (two of them give
    g·m ∣ Qτ′ − Q′gu, |·| ≤ 12,196 < gm, then Q = Q′, A = A′ by coprimality), so it is the class of `c12_63i`, and
    each of the eleven classes is in `InTable` for every admissible d (checked by hand against `rowTbl`, using the
    lemma `gd_rows` of Part 2).
  - `c12_55s` to i ≥ 44: for 41 ≤ i ≤ 43 the base has no nice two-run number at all by the derived `c12_58`
    (22 ≤ i ≤ 43), so the field's conclusion holds vacuously (round 5 §2.2 (d)).
  What they buy: the written proofs of C12.64, C12.65 (b), C12.67, C12.68 above 10⁹ and of C12.55 §5.3 at
  i = 41–43 stop being inputs; trust otherwise unchanged. About one leg together, plus an audit. Not needed for the
  target; do them only if a builder is idle.
- **No field can be removed by assembly alone.** `c12_41` (3·2^i) and `c12_35` (3^e) were not examined in depth;
  round 5 §2.2 (e) found that the analogous rows 3^e and 9·2^i have genuine long class digits, so engines alone do not
  close them.

## Part 2. The analytic layer, as Lean statements

### 2.0 Files and compile results

All under `F12S/sketch/round6/`, compiled on eventeo in `~/research/f12s-design6/` (a copy of
`~/research/f12s-audit10/build/`, 140 module files, with `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`,
`leanpath.txt` of `f12s-design5`), one file at a time under `flock ~/research/pr-lean.lock`, `nice -n 10`,
`timeout 900`, wall and peak RSS from inside the lock (`compile.sh`). **Every theorem with `sorry` is intended: these
are statements for builders.** Each file's header says so.

| file | lines | sha256 (first 16) | last compile (UTC, from inside the lock) | exit | `sorry` decls |
|---|---:|---|---|---|---:|
| `R6Probe.lean` (Mathlib `#check`s) | 47 | `ccb94ce38a9e0d92` | 15:47:50–15:47:55 | 0 | 0 |
| `R6Defs.lean` | 144 | `5c50d0352c8ada7b` | 15:46:51–15:46:56 | 0 | 16 |
| `R6Layer.lean` (imports `R6Defs`) | 253 | `0717f829837dbb35` | 15:47:23–15:47:29 | 0 | 18 |
| `R6Ledger.lean` (imports `R6Layer`) | 263 | `6a48d03623638e03` | 15:47:29–15:47:35 | 0 | 8 |
| `R6Reuse.lean` (package `#check`s) | 26 | `f26657a2390852d3` | 15:47:55–15:47:59 | 0 | 0 |

Peak RSS 6.5–6.6 GB each (the `import F12S.Remaining11`), wall 4.4–5.5 s. Outputs in eventeo `logs/`. The first
probe run (15:33) exited 1 on three names I had put in as negatives (`Real.add_pow_le_pow_mul_pow_of_sq_le_sq`,
`integral_mul_deriv_eq_deriv_mul`, `Real.inner_le_nnorm_mul_nnorm`: absent), removed; `R6Reuse` first exited 1 on
`Lumen.FiniteSquare.lemmaC` (absent: the package's Lemma C is `Lumen.Fejer.lemmaC`), removed.

### 2.1 The chain, from the field to numbers

Notation: g = gcd(m, x²), d = gcd(m, x³), relation (1) `Q·x³ = g(mA + u)`, t = |u|, e = gcd(m, Q²x³), Z = m/e,
e₋ = lcm(d, gcd(Q,t)), e₊ = gcd(d·gcd(Q,t)², gQt), Z₀ = ⌊M/e₊⌋, R with R·x² ≡ g (mod m), r(i,j) = Z/gcd(Z, i + jR),
x_j = |Û(j)| (address trapezoid, mean w, smoothing h), y_i = |P̂(i)| (cell trapezoid, mean p, smoothing c).

1. A long digit gives a window (`Lumen.Address.long`) and, for an input of the table, Lemma H a progression
   k = k* + Qv, |v| < T = ⌊fm⌋, with an affine lift l(v) of size ≤ g[(1−αt)₊/(2Q) + t/(2m) + tf] (B1, B2).
2. On it U(address)·P(cell centred at 1/2) vanishes (B3: Corollary A + Lemma B(d) + inequality (3)).
3. Expand U·P in its absolutely convergent Fourier series (T1), average with Fejér weights; mode (0,0) gives w·p, mode
   (i,j) has quadratic coefficient Q²(i+jR)x³/m with reduced denominator r(i,j) (A3) and Fejér average ≤ ρ_T(r)
   (`Lumen.Fejer.lemmaC`): **w·p ≤ Σ_{(i,j)≠0} x_j y_i ρ_T(r(i,j))** (C1).
4. ρ_T(r) ≤ S + [1/√r − s]₊ (D1, D2); the excess splits into axes (D4), the box 1 ≤ |i|, |j| ≤ 32 clipped at
   Z₀^{−1/4}(i²+j²)^{1/4} (E1–E4: chord and joint prime-power bill), outside the box (F1–F2: block leaders and the
   rank-three lemma), and the part above the clip, which lies on one exceptional line (A5, G1).
5. Numbers: if base + axis + joint + tail + μ ≤ w·p with μ > 0 (Row N5), the line exists; directions with L or N > 32
   are too cheap (G2, N6); in the box (4) caps r (G3, N6); then H₀ = Z/r ∣ L³t² + g n³Q² (A7) eliminates every
   direction (N7) except exact equality L³t² = gN³Q², n = −N, which survives in six inputs.
6. §4: with the line (1, −N) fixed at each r ≤ cap, a second test (H1, Line4) leaves only r ≤ 2 at g = 4, Q ∈ {3, 4};
   (4,4,4,8) is impossible by parity (A8).
7. §5: then h = m/gcd(m, x − z) ∈ {3, 9, 4} with z = ±2 (I1), and a checked leaf gives an explicit collision at
   k = εj (I2), contradicting the window. The leaves cover all 6,416 cases and λ ∈ [1/10⁹, 1/M] (Cover).
8. J: every table input outside the eleven and the residuals is either excluded by divisibility (A1) or has a row
   (`Complete`, decide), hence `Field69`.

### 2.2 The statements (all in the sketch files; names as there, namespace `F12S.R6`)

**Group T — trapezoids (XII15 §5; not in Mathlib).** `trap w h y` (periodic, mean w, smoothing h, centred at 0) and
`coef w h n` (w at 0; sin(πwn)sin(πhn)/(π²hn²) otherwise).

| name | statement (short) | text | est. lines |
|---|---|---|---:|
| T1 `trap_hasSum` | `HasSum (fun n => coef w h n * ee (n*y)) (trap w h y)` for 0 < h ≤ w, w + h < 1 | XII15 §5 | 150–250 |
| T2 `coef_abs_le` | \|coef n\| ≤ 1/(π²hn²) | XII15 §5 | 15 |
| T3 `coef_summable` | absolute summability over ℤ | | 15 |
| T4 `trap_range`, `trap_support` | 0 ≤ trap ≤ 1; trap > 0 ⇒ ‖y‖ < (w+h)/2 | | 30 |
| T5 `line_integral_lower` | ∫₀¹ trap w h (V−v)·trap p c (y + nv − ½) dv ≥ w − (1−p)⌈\|n\|(w+h)⌉/\|n\| | PG §4, XII15 Lemma E | 80 |
| T6 `coef_tails` | Σ_{\|n\|>N} \|coef\| ≤ 2/(π²hN), Σ √\|n\|\|coef\| ≤ 4/(π²h√N) | XII15 §5 | 60 |

**Group A — arithmetic of (1) (PG §§1–5, XII15 Lemma G, SL §1).**

| name | statement (short) | text |
|---|---|---|
| A1 `step_dvd` | the table row's step divides x³/g, so gcd(g, Q·step) ∣ u | PG §1 |
| A2 `e_bounds` | gcd(Q,t) = gcd(Q,m); e₋ ∣ e ∣ e₊; g ∣ e | PG §2 |
| A3 `den_eq` | `Lumen.Projection.den m x R Q (i,j) = rN Z R i j` (any R) | PG §2 |
| A4 `R_unit`, `axis_den` | R is a unit mod Z; Z ≤ \|j\|·r(0,j), Z ≤ \|j\|·r(j,0) | PG §2, NB §1 |
| A5 `det_dvd'` | Z ∣ r(i,j)·r(i′,j′)·(ij′ − i′j) | NB §4, XII15 Lemma D(i) |
| A6 `den_multiple` | r(kL, kn) = r/gcd(k, r) | PG §2 |
| A7 `elim5` | (Z / r(L,n)) ∣ L³u² + g n³Q² | PG (5) |
| A8 `no_4_4_4_8` | g = d = 4, Q = 4, t = 8 impossible | PG §4 |
| A9 `gd_rows` | (g, d) is one of the seven table rows | SL §1, XII15 Lemmas B, G |

About 300 lines together; `Grid.lean` (contributed, not in the package) has the algebra of A2's e ∣ gQt and of I1.

**Group B — the progression and vanishing.** B1 `lemmaH` (XII15 Lemma H for any constant c₀, with the drift
identity for every v); B2 `placement` (trimmed progression inside [lo, hi]); B3 `vanish` (if the address trapezoid,
centred at the arc's midpoint (A + (E−5)/2)/M′, is positive, `Window.forbidden` puts the shifted cube phase plus l/2
within |l|/2 + 1/(m+1) of an integer, so the cell trapezoid centred at 1/2 vanishes when |l| + 2/(m+1) ≤ 1 − p − c).
About 200 lines.

**Group C — the master inequality.** `Par` (w, h, p, c, f rational), `SideOK g Q t P` (the rational side conditions
of PG §1 and inequality (3), at M = 16·10⁶), `wt P (i,j) = y_i·x_j`.
C1 `master`: for a long non-unit digit with (1), u ≠ 0, Q ≥ 1 and `SideOK`, there is R with R·x² ≡ g and
`w·p ≤ Σ' (i,j) ≠ 0, wt·ρ_⌊fm⌋(r(i,j))`. C2 `wt_summable`. C1 is the heart: product of two Fourier series
(`HasSum.mul`, `summable_mul_of_summable_norm`), the finite Fejér sum swapped with the double series, the phase of a
mode along k = k* + Qv written as `Lumen.Fejer.phase θ β γ v` plus an integer with θ = Q²(i+jR)x³/m, and
`Lumen.Projection.reduced_phase` with A3 for the coprime representative. 300–450 lines, 2 legs.

**Group D — baseline and excess.** D1 `rho_split` (ρ_T(r) ≤ S + [1/√r − (S − b₀)]₊ for r ≤ Zmax, S ≥ √Zmax/T,
b₀ ≥ 1/(4√T)); D2 `S_mono` (the constants at M dominate those at m ≥ M); D3 `split` (the master sum ≤
S·(Σ_{≠0} wt) + `axisEx` + `boxEx` + `outEx` + `lineEx`, using [α − s]₊ ≤ [min(α, clip) − s]₊ + [α − clip]₊);
D4 `axis_le` (axes at √(\|index\|/Z₀)).

**Group E — the joint bill (NB §§2–3).** `fP` (f_P(t) = Σ_{k≤K} 2x_{kN}y_{kL}[√(k/Z₀)2^{t/2} − s]₊);
E1 `chord` (convex chord between 0 and U); E2 `clipped_dir` (the clipped multiples of a primitive (L, n) cost at most
f_P(min(t_P, U_P)), t_P = log₂G_P·log₂Z₀/log₂Z, U_P = ½log₂(Z₀(L²+n²))); `boxDirs I`; E3 `joint` (Σ_P C_P t_P ≤
θ·log₂Z₀ + Σ_{q ≤ 2048 prime power, 5 ∤ q} [H_q − θ]₊ log₂ p, given class sums ≤ H_q for every unit residue and
C_P ≤ θ); E4 `box_le` (the box total from E1–E3 with per-direction B_P, C_P, and lower bounds Ulo_P ≤ U_P). E3 is the
only combinatorially delicate statement (log₂ G = Σ_{q = p^a ∣ G} log₂ p via `Nat.factorization`; above 2048 one
direction per class by A5).

**Group F — outside the box.** F1 `rank_three` (4·g₁g₂g₃ ≤ Z·B³ for three indices in a block of diameter ≤ B;
the contributed `Lumen.Ranks.rankThree` is NOT in the package: re-prove, 25 lines); `blockMaxSum`; F2 `out_le`
(the clipped cost outside the box ≤ 2A₁(U′K + H′V) + V₃u′V plus the transposed term, A₁ = Z₀^{−1/4},
V₃ = (I³/(4Z₀²))^{1/6}).

**Group G — the line.** G1 `line_le` (either nothing is above the clip, or a primitive exceptional (L, n),
r²(L² + n²) < Z₀, carries all of it, ≤ (2/√r)Σ_k √k x_{kn}y_{kL}); G2 `far_line` (L or \|n\| > I: ≤
10/(3π³min(h,c)(I+1)²)); G3 `line_tail` (the series through 64 plus 4/(5π⁴hc(LN)²64²·8)).

**Group H — the line fixed (PG §4).** `Line4`; H1 `fixed_line`: with r(1, −N) = r, max(w·p − 2Σ_k x_{kN}y_k
√(gcd(k,r)/r), w − (1−p)⌈N(w+h)⌉/N) ≤ S·(Σ_{≠0} wt) + Σ wt·([√(e₊r\|j\|/M) − s/2]₊ + [√(e₊rN\|i\|/M) − s/2]₊).
Uses T5 for the second lower bound and A5 for the off-line denominators.

**Group I — the diagonals (PG §5).** I1 `diag_h` (g = 4, Q ∈ {3, 4}, u = ±2Q, r(1, −1) ≤ 2 ⇒ h ∈ {3, 9} resp. 4);
`Leaf`, `Leaf.check` (the three certificate inequalities in cleared integer form; its body is the builder's, so it is
a `sorry` definition in the sketch); I2 `leaf_sound` (a checked leaf excludes the end ε of every digit of its case with
1/m in its interval: the "Limiting data" identities, the error bounds |δ − z³Kλ| ≤ (12j+12)/M, |σ| ≤ (8j+18)/M,
then `Lumen.Address.lemmaA` and `Window.disjoint`); `Cover` (also a `sorry` definition: every case, both ends, the
whole interval [⌊MS/10⁹⌋, S]).

**Group J — assembly.** J1 `row_sound` (a row's numbers ⇒ the exceptional line of any long digit with that input
is a listed survivor with r ≤ cap); `Complete` (decide); `Ledger69 rows lines leaves`; J3 `c12_69_of_ledger :
Ledger69 rows lines leaves → Field69`.

### 2.3 Mathlib (pinned v4.36.0 on eventeo, each by a compiled `#check` in `R6Probe.lean`)

**Present and needed:** `fourierCoeff`, `fourier`, `fourierCoeffOn`, `fourierCoeffOn_of_hasDerivAt` (integration by
parts for the coefficients), `has_pointwise_sum_fourier_series_of_summable`, `hasSum_fourier_series_of_summable`,
`AddCircle.intervalIntegral_preimage` (T1); `HasSum.mul`, `summable_mul_of_summable_norm`,
`tsum_mul_tsum_of_summable_norm`, `Summable.of_norm_bounded`, `summable_abs_int_rpow`, `summable_one_div_int_pow`,
`sum_Ioo_inv_sq_le`, `Summable.tsum_le_tsum` (C1, T6); `Real.pi_gt_d20`, `Real.pi_lt_d20`, `Real.hasSum_sin`,
`Antitone.tendsto_le_alternating_series` (the sine enclosure, as layer I); `Real.logb`, `Real.logb_le_logb`,
`Real.logb_prod`, `Real.logb_self_eq_one`, `Real.rpow_le_rpow_left_iff`, `Real.rpow_natCast` (E2, E3, log
certificates); `ConvexOn.secant_mono`, `ConvexOn.le_right_of_left_le` (E1, if the chord is done through convexity);
`Nat.factorization_prod_pow_eq_self`, `Nat.Coprime.gcd_mul`, `Int.gcd_mul_left` (A, E3); `Finset.sum_comm`,
`Finset.sum_le_sum`, `Finset.exists_max_image`; `intervalIntegral.integral_comp_mul_deriv` (T5). `Real.sinc` exists
(not needed).

**Absent, needed, in their weakest sufficient form:** (i) the Fourier coefficients of the trapezoid, T1 (equivalently:
of the indicator of an arc and of the convolution of two indicators; only the pointwise sum at every y is used);
(ii) the projection integral T5 (an elementary integral bound, no Fourier needed); (iii) the joint prime-power
aggregation E3 (finite combinatorics); (iv) the rank-three lemma F1 (algebra). **Not needed:** the Fejér kernel as
such (Lemma C in the package is used as a black box), the tent function, Poisson summation, large-sieve inequalities,
exponential sums over progressions beyond the phase identity inside C1 (the progression only rescales the quadratic
coefficient by Q²).

### 2.4 Package and contributed Lean reused (`R6Reuse.lean`, compiled `#check`s)

From the package, unchanged: `Lumen.Address.long` (windows of a long end, g ≤ 10), `Window.forbidden`,
`Window.length` (arc length ≥ g(1/10 − 5/m)), `corollaryA`, `lemmaA`, `inverse`, `phase`, `shifted`;
`Lumen.Fejer.lemmaC`, `rho`, `rho_le`, `tent`, `phase`; `Lumen.Projection.reduce`, `reduced_phase`, `den`,
`det_dvd`, `haxis`, `vaxis`; `WeylTop.ee`. Round 5 §1.6's engine statements are not needed (they are for the finite
method and the class walls). Our own sketches, not in the package: `F12S/sketch/layerI/LayerSin.lean` (`sinU`,
`abs_sin_le_sinU`), `Base.lean` (checked square roots), and the pilot's `e0-work/src/EvalDefs.lean`.
Contributed but NOT in the package (re-prove in our files, each under 60 lines): `progression-grid/Grid.lean`
(`step`, `recover`, `expansion`, `adjust`: the algebra of A2 and I1–I2), `nonunit-box/Charge.lean` (`det`, `charge`,
`excess`), `divisor-ranks/Ranks.lean` (`triple`, `rankThree`), `spaced-lifts/Translate.lean` (`parity`).

## Part 3. The numeric interface

### 3.1 Form

Every row hands the evaluator closed inequalities between real expressions in `π`, `coef` (hence `sin`), `Real.sqrt`,
`x^(1/4)`, `x^(1/6)`, `Real.logb 2` at rational arguments, and rationals. In `R6Ledger.lean`:

| piece | content | kind | checked by |
|---|---|---|---|
| `Row.side` (N1) | `SideOK`, μ > 0, b₀ < S, 2I² < Z₀ | rational | `decide` on a `Nat`-scaled form |
| `Row.consts` (N2) | √(M/e₋)/(fM − 1) ≤ S, 1/(4√(fM − 1)) ≤ b₀ | real | root certificates |
| `Row.chords` (N3) | per box direction: f_P(0) ≤ B_P, f_P(U_P) ≤ B_P + C_P·Ulo_P, Ulo_P ≤ U_P, 0 ≤ C_P ≤ θ | real | proved checker |
| `Row.classes` (N4) | per prime power q ≤ 2048 and unit residue v: Σ_{P: q ∣ L + nv} C_P ≤ H_q | rational | checker with bucketing (one pass per q) and a soundness lemma |
| `Row.budget` (N5) | `Row.costs` + tail + μ ≤ w·p (sums to 4096 plus T6 tails; joint = ΣB + θlog₂Z₀ + Σ[H_q − θ]₊log₂p) | real | proved checker |
| `Row.lines` (N6) | μ > 10/(3π³min(h,c)·33²); per box direction 2·(series to 64 + tail) < μ√(cap + 1) (square both sides) | real | proved checker |
| `Row.elim` (N7) | each box direction a survivor or e₊·cap·\|L³t² + g n³Q²\| < M with the polynomial ≠ 0 | integer | `decide` |
| `Line4.OK` | the H1 inequality reversed, finite form (sums to 64 and 4,096 plus the PG §§4, 6 tails) | real | proved checker |
| `Leaf.check`, `Cover` | PG §5 in integers (cleared by 2MSh³, < 10²⁷) | integer | `decide` |
| `Complete` | every table input outside the 14 and the divisibility exclusion has a row | finite | `decide` |

The middle conjunct of `Row.budget` (outEx ≤ the row's tail bound) is discharged by F2 + T6 + a block-maximum lemma
(maxima through 4,096 from the table, the envelope 1/(π²ht²) beyond, as PG §6) and one numeric inequality.

### 3.2 Enclosures this target needs (and only these)

| function | direction | how | where used |
|---|---|---|---|
| π | both | `Real.pi_gt_d20`, `Real.pi_lt_d20` (no Machin needed) | everything |
| \|sin πq\|, q rational | **upper only** | Taylor partial sums evaluated exactly (pilot: degree 19/21, width ≤ 5·10⁻¹⁶) | every coefficient |
| \|coef w h n\| | upper | sinU·sinU/(π_lo²·h·n²) | all sums |
| √a | upper; lower avoided by squaring | checked integer root | S, axes, chords, caps |
| a^{1/4}, a^{1/6} | upper and lower, as certificates y⁴ ≥ a, y⁶ ≥ a (or ≤) | rational certificate from the generator | A₁ = Z₀^{−1/4}, V₃, c_P |
| log₂ a | upper (log₂Z₀, log₂p) and lower (U_P) | certificate a/256 with 2^a ≥ x^{256} (`Nat` powers, ≈10³ digits) | E3, chords |

No lower bound of a sine is needed: w·p is an exact rational, every cost is bounded above, and the §4 lower bound
w·p − 2Σ… uses upper bounds of the subtracted terms. **Precision from the smallest margin:** the least margin of the
whole ledger is 2.6696·10⁻³ absolute (referee A, the §4 retest (4,4,3,6) at r = 3; the contributor printed 2,660 ppm),
about 1.5 % of w·p ≈ 0.17. Sums have at most ≈ 10⁶ rounded terms per row, so a rounding grid of 10⁻¹² per term (total
≤ 10⁻⁶) and log₂ at resolution 1/256 (error ≤ θ/256 in the joint bill, as the contributor) leave a factor > 100 of
room. The window inequality (3) has the smallest margin, 2.74·10⁻⁵, but is exact rational arithmetic.

### 3.3 The rows: our generator, its input, how Lean checks a row

- **Generator (ours):** `F12S/r6-gen/gen69.py`, derived from referee A's `contrib-checks/pr102/A/ledger.py` (our
  program's code: exact integers at scale 2¹²⁸, directed rounding). It writes `F12S/conj12s/Generated/Rows69_k.lean`
  (rows as `Row` literals with the per-direction B_P, C_P, Ulo_P, cap, θ, H_q, the tail bound and μ), `Lines69.lean`
  (22 `Line4` retests with the §4 parameters) and `Leaves69_h.lean` (from a re-implementation of referee A's
  `cert.c` interval bisection). Never the contributor's `grid.py` or `shifts.cpp`.
- **Input:** the 199 parameter rows of `progression-grid/choices.txt` (contributor's DATA, read only; every number
  derived from it is re-checked by Lean, so it carries no logical weight), the table `rowTbl`, the §4 parameters of PG
  §4's table, M, S = 2²⁴.
- **How Lean checks a row:** a `Nat`-only checker `check69 : Row → Bool` in a Mathlib-free module (explicit `Nat.add`,
  `Nat.mul`, … as the pilot found fastest), proved sound once (`row_ok_of_check : check69 r = true → r.OK surv`), and
  per row `theorem rowk : check69 rowk = true := by decide +kernel` in its own declaration (layer I finding 3). Shared
  coefficient tables: only 9 distinct (g, w) and 15 distinct (p, c) occur among the 199 rows, so 24 tables of 4,096
  coefficients are proved once and consumed.
- **Kernel work per row (from the pilot's measured 0.39 ms per two-sine coefficient term, 38–55 µs per loop step):**
  tables amortised (24 × ≈2 s); axis sums 8,192 terms × ≈0.1 ms ≈ 1 s; chords ≈1,250 directions × ≤32 terms × 2
  ≈ 80,000 steps ≈ 4 s; class sums N4 by bucketing ≈ 330 prime powers × 1,250 directions ≈ 4·10⁵ steps ≈ 15–20 s;
  caps and the rest ≈ 2 s. **≈ 20–30 s per row, ≈ 1.5 h for 199 rows on one core**, memory a few hundred MB per row in
  the checker module; with Mathlib imported only by the soundness file, 20 rows per file keep each compile under
  10 min. Retests: 22 × ≈5 s. Certificate: 15,070 leaves × ≈1 ms ≈ 15 s plus coverage. Not measured: N4 (the pilot
  has not timed a bucketed class sum).
- A naive evaluation of N4 (all v < q for every q) would be ≈3.6·10⁸ steps per row: the checker must bucket.

## Part 4. The leg plan for two builders

### 4.1 Legs (dependency order; A and B are the two builders; each leg one agent, one to three Lean files)

| # | role | files (under `F12S/R6/` unless said) | proves (Part 2/3 names) | imports | parallel with | legs |
|---:|---|---|---|---|---|---:|
| 1 | A | `Trap.lean` | T1–T6 | Mathlib, `WeylTop.Basic` | 2 | 2 |
| 2 | B | `Arith.lean` | A1–A9 | `F12S.Defs`, `Lumen/Denominator` | 1 | 1 |
| 3 | A | `Zero.lean` | B1–B3 (+ the lift bound from (3)) | 1, 2, `Lumen/Arc` | 4 | 1 |
| 4 | B | `Enc.lean` (Mathlib-free checker) + `EncSound.lean` | π, sinU, coefU, root and log certificates, sound | pilot's `EvalDefs`, layer I `LayerSin` | 3 | 1.5 |
| 5 | A | `Master.lean` | C1, C2 | 1–3, `Lumen/LemmaC` | 6 | 2 |
| 6 | B | `Costs.lean` | D1, D2, D4, F1, G2, G3 | 1, 2 | 5 | 1 |
| 7 | B | `Joint.lean` | E1–E4 | 2, 6 | 8 | 1.5 |
| 8 | A | `Split.lean` | D3, F2, G1 | 1, 2, 6 | 7 | 1.5 |
| 9 | A | `Row.lean` | J1 `row_sound` | 5–8 | 10 | 1 |
| 10 | B | `r6-gen/gen69.py`, `Check69.lean` | generator; `check69`, `row_ok_of_check` | 4, 6–8 | 9 | 2 |
| 11 | A | `Line.lean` | H1 | 5, 8, T5 | 12 | 1 |
| 12 | B | `Generated/Tables69.lean`, `Rows69_1..10.lean` | 24 tables; 199 rows by `decide +kernel` (first 10 rows as calibration, then the batch, ≈1.5 h kernel) | 10 | 11, 13 | 1 |
| 13 | A | `Diag.lean` | I1, I2, `Leaf.check` | 2, 3, `Lumen/Address` | 12, 14 | 1.5 |
| 14 | B | `Generated/Lines69.lean`, `Leaves69_*.lean`, `Cover` | 22 retests; leaves and coverage by `decide` | 10, 13 (format) | 13 | 1.5 |
| 15 | A | `Final.lean` | `Complete` (decide), J3 `c12_69_of_ledger` | 9, 11, 13 | 14 | 1 |
| 16 | B | `F12S/Remaining12.lean`, `build-all.sh`, README generator | `Remaining12` = `Remaining11` minus `c12_69`, `conj12_of_remaining12`, `remaining11_of_remaining12` | 12, 14, 15 | — | 1 |
| 17 | auditor | rebuild from empty, as `AUDIT-INT10.md` | — | all | — | 1.5 |

**Total ≈ 23.5 legs** (A 11, B 11, audit 1.5). Critical path: builder A, legs 1, 3, 5, 8, 9, 11, 13, 15 (11 legs).

### 4.2 Milestones

- **M1 (after legs 1–9, ≈ 9.5 legs):** `master` and `row_sound` without `sorry`: the 199-row argument of PG §§1–3 is
  Lean, with each row's numbers as the hypothesis `r.OK surv`. Already reusable for `c12_67`, `c12_68`, `c12_63i`.
- **M2 (after legs 11, 13, 15, ≈ 13 legs; the first point worth keeping):** `c12_69_of_ledger : Ledger69 rows lines
  leaves → Field69` without `sorry`, over our generated data. Integrated (a variant of leg 16), the field `c12_69` is
  replaced by the one hypothesis `Ledger69 rows lines leaves`.
- **M3 (after legs 10, 12, 14, 16):** `Ledger69 …` proved by the kernel; `Remaining12` has 19 fields.

### 4.3 Is M2 progress or a renaming?

Progress. The field `c12_69` is a statement about all m < 10⁹ and all digits whose only support is a written
argument read by two AI referees; at M2 the whole argument (vanishing test, Fourier expansion, Lemma C, the joint and
tail bookkeeping, the elimination, the fixed-line test, the diagonal identities and the collision) is checked by Lean,
and what is left is a finite list of closed numeric facts about explicit rationals, π, sines, roots and logarithms,
each true or false independently of any proof, and already evaluated by two independent exact programs (the
contributor's at 10⁻¹², referee A's at 2⁻¹²⁸ with directed rounding). A mistake of reasoning could hide in a written
proof; a false numeric fact is refuted by evaluation. The hypothesis would then have the trust profile of the exact
computations among the fields (`c12_9`, `c12_44`), not of a written proof. It is not a removal: the README must say
"`c12_69` is replaced by its numeric ledger", never "proved".

### 4.4 What cannot be finished in thirty hours

At 10 to 40 minutes per leg, the 11 legs of the critical path take 2 to 7.5 hours if no leg fails; analytic legs on
real series (1, 5, 8) and the diagonal (13) are the likeliest to need a second pass, so assume twice that. The kernel
batch (≈1.5 h) overlaps builder A's legs 11 to 15. **M2 is likely within thirty hours. M3 is possible but not
likely:** the §5 certificate (legs 13–14) and the joint checker's class sums (leg 10, not timed) are the two places
where an unmeasured cost can exceed its slot, and the closing audit (1.5 legs) needs the last hours. If time runs
short, stop at M2 and integrate it; do not start `Remaining12` without the audit.

## Part 5. Risks and defects

**Defects in the written proof: none found.** I re-derived by hand: B = gcd(Q,t) = gcd(Q,m), e = d·gcd(m/d, Q²),
lcm(d,B) ∣ e ∣ gcd(dB², gQt), R a unit mod Z, the denominator identity, (5) H₀ ∣ L³t² + gn³Q², the vanishing via
Corollary A and (3), the bound of Lemma H with τ = gu, the window trim (α), §4's off-line bound and both line lower
bounds, the (4,4,4,8) parity argument, §5's reduction (Q = 3: e ∣ 9d ⇒ h ∣ 144, h odd ⇒ h ∈ {3,9}; Q = 4: h = 4),
x = z + aN with gcd(a, h) = 1, x² = 4 + cN, X = z³ + E′N, A = QE′/(4h), BY + c ≡ 0 (mod h), the identity
A₀ − 4J = v/h² + σ, and the three certificate inequalities (their margins 1/M, (8j+18)/M, 48/M cover the stated error
terms; the address interval (38/M, .4 − 38/M) lies inside both arcs [4/m, 4(E−4)/m] and [12/m, 4(E−2)/m]).

**Floating point:** none in the record. The contributor states "no floating-point decisions" (rational arithmetic,
10¹² scale, Machin π, integer roots, 128-bit integers with stated bounds and UBSan in `shifts.cpp`); referee A
recomputed everything at 2⁻¹²⁸ with directed rounding and his own 128-bit certificate; referee B's data runs are
samples and carry no weight.

**Hypotheses used silently:** none. 5 ∤ m (no 5-powers in the joint bill) and m ≢ 2 (mod 4) (the possible g) are
`Adm m`; gcd(Q, A) = 1 and u ≠ 0 are in the field; Q ≥ 1 is not stated in the field but follows from `InTable`;
m < 10⁹ is used only in §5.

**Steps I could not turn into a full statement:** `Leaf.check` and `Cover` are given in prose (PG §5) and as `sorry`
definitions, because their exact integer form is the generator's format; leg 13 writes them together with
`leaf_sound`. Everything else is a typed statement.

**Deviations a builder must know:**
1. Z₀ = ⌊M/e₊⌋ instead of M/e₊ (needed as a natural number; loses less than 1/Z₀ relatively). If any row fails by
   it, carry Z₀ as a rational.
2. The caps of (4) are recomputed by our generator. With exact sines our μ should be at least the contributor's
   (referee A's lower bounds exceed his in all seven groups), so the caps should not grow; if one does and an
   elimination of N7 fails, report the row with numbers, do not change the parameters silently.
3. `out_le` (F2) is stated with U′, H′ over both signs as in PG; the factor bookkeeping (two leaders per block, both
   signs, corners counted twice) must be re-checked by the leg that proves it.

**Risks:** (1) T1 has no Mathlib precedent for a piecewise-linear function; budget 2 legs. (2) C1 and D3 manipulate
`tsum` over ℤ × ℤ with summability side conditions everywhere; a builder should prove summability once (C2) and work
with `HasSum`. (3) N4 must bucket (§3.3); unmeasured. (4) Memory: soundness files import Mathlib (6.5 GB); the
checker module must stay Mathlib-free so that rows can run several at a time. (5) The record's rows were checked at
M = 16·10⁶ and are monotone in m (referee B); `S_mono` (D2) is where Lean needs that monotonicity.

## Rule log

- Lean compiled only on eventeo in `~/research/f12s-design6/`, one file at a time through `compile.sh` (`flock
  ~/research/pr-lean.lock nice -n 10`, `timeout 900`), 12 compiles (four of them exit 1 and fixed: listed in §2.0 and in `design6-work/NOTES.md`) between 15:33:21 and 15:47:59 UTC (times from inside
  the lock). No `lake` command; nothing of Mathlib built. Nothing computed on ivory beyond reading and two text
  edits with `python3` (string replacement in my own sketch files) and one small `python3` count over `choices.txt`.
- Nothing written under `/tmp` or `/dev/shm` on ivory; `keep-up.*` not touched; no `pkill`, no `pgrep -f`; no
  contributed script run; nothing pushed; nothing written outside `F12S/` (`design6-work/`, `sketch/round6/`, this
  file). `F12S/conj12s/` unchanged.
