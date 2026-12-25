# Audit of round 10, phase 1: a reading audit of the design and its 19 frozen statements

Independent auditor. Reading from 01:05 UTC (first `date -u`) to 01:12:44 UTC (`date -u`) on 2026-12-24. Nothing
compiled. One check of a few seconds on ivory (`F12S/audit15-work/a1.py`, at nice 19 with the 1.5 GB cap, load 0.20):
it finds the least prime ≥ 4·10⁶ and recomputes FB's case I and case II costs with and without the parity factor.
Nothing of mine is left running.

## TOP: no statement is false or stronger than its text. Three statements are WEAKER than their consumers need, and two of the three hit the critical path

None of these makes a frozen statement false. Each one means that a consumer leg cannot close from the frozen type
and has to prove a further lemma that no leg owns.

**D1 (high; legs L5 X5 → L13 O2, L14 O3, so it hits the critical path).** X5 `sq_mass` leaves out FB §3's parity
saving (FB (2): Σₖ W((l+u)/b + k)·γ(l+u+kb) = (1 + 1/√2)/2 < .854, with γ = 1 on odd h and 1/√2 on even h, and b odd).
X5 gives only Σ_h F(h/b)·Maj(h) ≤ L·m/T. Without the factor .854 the cost at P ∤ h is:
- L = 1.17: .2085, where O2 needs less than .1917 (.245 − .708·.07525). The total .2618 exceeds .245, so case I does
  not close.
- L = 1.282: .2285, where O3 needs less than .1978 (.3115 − .501·.227). The total .3422 exceeds .3115, so case II
  does not close.

Fix: a primed or extra lemma `sq_mass_par` with the weight γ(h) (`if Even h then 1/√2 else 1`), the hypothesis
`Even m`, and the bound ((1 + 1/√2)/2)·L·m/T. The proof is X5's, with Σ_{k even} W(t + k) = Σ_{k odd} W(t + k) = 1/2
(from W(a) + W(2 − a) = 1/2). Builder E should own it.

**D2 (medium; L3 X2 → L13 O2).** X2 `median_mass` hides the median structure:
- what it hides: |V(h)| = |P(h)|·|Q(h)|, with I and J the n₂ largest or smallest of aᵢ = [ℓ + (a₀+i)s]ₘ and of
  bⱼ = [js]ₘ;
- who needs it: O2's subcase |s|ₘ < 100 (F §3.2, FB §4: at most six runs, a geometric sum, |V(jP)| < .001);
- why nothing else works: with sin² weights V(0) is small when s is small, so the median route is the only one.

Fix: add the structure as a conjunct of X2 (X2′), or let O2 re-derive Lemma 4.

**D3 (medium; L5 X4 → L14 O3, on the critical path).** X4 `sq_weight` is only an upper bound on |V(h)|. O3 (FB §5)
needs the lower bound V(0) > .623 (c(0) = 2/π minus the terms with i ≠ 0), and an upper bound cannot give it. The
margin is .3115 against .3097. Fix: state the expansion itself:
V(h) = e(−hA₀/b)·Σᵢ c(i − h/b)·Σ_κ w_T(κ)·e((i − h)(ℓ + (a₀+κ)s)/m),
with summability; X4 then follows from it. |V(m)| < .227 can come from X4 at h = m directly.

## Per statement

| id | text | verdict | note |
|---|---|---|---|
| X0 | XII5 L1 | FAITHFUL | re-derived A₀, ℓ for both signs; s = 0 is safe (q₂ ≥ 1) |
| X1 | XII5 L3, L6, F(1) | FAITHFUL | 1/b factor, h = 0 term, dropped h ∈ {±2m, ±(2m+1)} ≤ (3π²/4)/b³ < 8/b³; needs no x < m, ε |
| X2 | XII5 L4, L5 | FAITHFUL, WEAKER (D2) | |
| X3 | XII5 L7, L8 | FAITHFUL | ℓ, p, e₀, r, η, θ = ‖pX/(e₀m) + η‖ checked; r = 1 gives D_T(hX/m²) |
| X4 | F(7), FB(1) | FAITHFUL, WEAKER (D3) | true for every h ∈ ℤ; the tsum on the right needs a summability proof (|c| ~ u⁻³ or u⁻²) |
| X5 | F §3.1, FB §3 | FAITHFUL to F, WEAKER than FB (D1) | `T ≤ m` is needed and present |
| X6 | XII7 Lemma R | FAITHFUL | Icc boxes cover the supports; `t(t−1)/2` is exact |
| Z1 | XII2 Lemma 5 | FAITHFUL (weaker hypotheses, weaker conclusion, true) | read the proof in full: digit sum mod m, so n²(n+1) ≡ 2^(e−1) mod 2^e. `c ≠ 0` is not needed by the text |
| E1 | F §2 to (3), FB §1 | FAITHFUL | at most 11.39 < 12; r = 1 at jP; dividing out gcd(j, a) |
| E2 | F §2.1 | FAITHFUL | length slack +15 at Eeven; uses cube–cube distinctness (see N2) |
| E3 | F §2.2 | FAITHFUL | q = 2, t = 2ε ⇒ a odd, h even |
| E4 | F §§2.3–2.4 | FAITHFUL | special class h = P + ε checked; (6) and the bound 8HSR give (H/P)(S/P)M√P > 1 + 8/√P |
| O1 | FB §2 | FAITHFUL | τ odd, A = 2A′ − 1 odd, q ∈ {1,3,5,7}; chain 2·26.7²/4000 = .35645 < .357 (margin .15 % in the chain) |
| O2 | FB §§3–4 | FAITHFUL; not closable from X2 or X5 (D1, D2) | 49·35³ + 125·121² = 3,931,000 < P |
| O3 | FB §5, F §3.3 | FAITHFUL; not closable from X4 or X5 (D1, D3) | 180³ + 35³·225 < m; x = 1 and m − 1 included |
| F1, F2 | chains | follow from E1–E4 and O1–O3 alone | |
| F3 | F intro | provable | see N1 |
| F4 | — | follows from F1–F3 | |

**Question 1.** `Field32` is the package field's text token for token: `∀ P, P.Prime → 4000000 ≤ P → NoTwoRun (4 * P + 1)`.
`R10Probe` checks only definitional equality (an `example` that elaborates). Phase 2 should check Expr equality on the
integrated structure, as `CheckC0.lean` does. The least prime is 4,000,037, so m ≥ 16,000,148 > 16·10⁶.

## Notes (low)

**N1.** F3 cannot rest on `F12S.endpoints` alone.
- Where it fails: for c = 0 or a = m with the other digit even, the bound J(0) < ⌈m/10⌉ = .4P leaves u > .4P, which
  is not below Eeven ≈ .5P.
- Why Z1 does not help: Z1 assumes c ≠ 0.
- What works: `not_JGe_zero`, `not_KGe_top`, `not_JGe_top` (in `R8S/R8SFinal.lean`), or Z1 for a = m. The text does
  the same, using J(0) = 0 and K(m) = 2.
- The length count is exact by P mod 10: slack 11 or 12.

**N2.** `Lumen.Address.Window` has no cube–cube distinctness. Two legs need it:
- E2 (§2.1, two cube digits that agree);
- O3 (x = m − 1 at the high end, D(3) = D(4)).

Both have `hend`, so they get it from the `HighOK`/`LowOK` Nodup through `fracDig_eq_lab`, `dig_low_eq_lab` and
`cube_eq`. Not from `Window`.

**N3.** P ∣ x makes every E and O hypothesis set contradictory through `Window.period`:
- x = 2P gives M = 1;
- x = P or 3P gives M = 4.

This is consistent with the text.

**N4.** The scaled-sum bounds L = 1.17 and 1.282 (FB §§3.1–3.2) and |U(−h)| = |U(h)| belong to no statement. They fall
to O2 and O3, and to E1, E3, O1.

## Question 3: the designer's tests

- `probe10.py` tests what it says: X0 exactly, X6 by brute force, and F3's length count.
- `fb_numbers.py` evaluates FB's scalars, but it ASSUMES the factor .854 in (3), and no Lean statement supplies that
  factor. This is D1.
- Untested and decisive:
  - whether X2, X4 and X5 give O2 and O3 what they consume;
  - no numeric test of X1, X2, X4 or X5 at all.

## Not read

- XII5 §§5–9;
- XII7 apart from §6;
- XII14 apart from Corollary 4;
- the package beyond `Defs`, `Address`, `Labels`, `Windows`, `C0` (statement) and `R8SFinal` (lemma names).

## Phase 2 must check

1. Expr equality of `c12_32_R10` with the integrated field, and the axioms (exactly `propext`, `Classical.choice`,
   `Quot.sound`) of every R10 result.
2. Every primed statement, against D1–D3.
3. That the two parity-dependent constants (.179 and .196) were proved with the factor .854, and that the bound .357
   was proved through the chain 2·26.7²/4000 in exact rationals.
4. That no leg proved E2–E4, O2 or O3 from an inconsistency that does not come from its text.
5. F3's handling of c = 0 and a = m.

# Phase 2: my own rebuild from empty and the reading of what was built (03:06–03:40 UTC, 2026-12-24)

**Verdict: yes, with notes. `F12S.R10.c12_32_R10 : Field32` is proved in Lean as a stand-alone theorem, from a
rebuild from empty.**
- Its type is the constant `Field32`, with no binder and no hypothesis.
- `Field32`'s body is Expr-equal to the type of the package field `Remaining11.c12_32`. My own check file shows this,
  not the builder's.
- Its axioms are exactly `[propext, Classical.choice, Quot.sound]`.

The evidence folder is `F12S/audit15-work/p2/`: `ivory-src.sha256` (the copy list, full sha256), `batch.sh`,
`run.log`, `gen_aud.py`, `AuditR10.lean`, `AuditR10.log` and `R10CheckM3.log`.

## 1. The rebuild
- **The tree.** I built in a new tree, eventeo `~/research/f12s-r10-audit/`, with empty `src/`, `build/` and
  `logs/` at 03:07 UTC.
  - Toolchain: `leanprover/lean4:v4.36.0`, with the same Mathlib `leanpath.txt` as rounds 6–9.
  - Nothing was written to `~/research/f12s-r6/` or `~/research/f12s-int11/`.
- **The sources.** I copied all 53 `R10*.lean` from ivory `F12S/r10-work/src/`.
  - On ivory: sha256 = the manifest for all 53.
  - On eventeo after the copy: `sha256sum -c` reports 53 OK.
  - `batch.sh` checked each file's hash again just before compiling it.
- **The R10 modules: all rebuilt here.** The 36 modules of manifest section A were compiled in manifest order, then
  `R10CheckM3`, then my `AuditR10`.
  - Five lock acquisitions, at most eight modules each, no module started after 150 s of holding. Batches:
    03:13:47–03:15:28, 03:17:42–03:20:46, 03:23:34–03:26:23, 03:29:11–03:31:13, 03:34:02–03:34:56, then AuditR10
    03:37:48–03:37:54.
  - 38 compiles, every one exit 0, 4.5–55.6 s each, peak 6.5–6.9 GB.
  - No log contains "error". The only log with "declaration uses `sorry`" is `AuditR10`: its 22 restated sketch
    statements are deliberately `sorry` stubs in the namespace `F12S.R10.Aud`, used only for comparison.
  - The 03:08 first attempt failed before compiling anything (no `lean-toolchain` in the new tree; no olean
    written). It was rerun from scratch.
- **The non-R10 imports (section A′): taken, not rebuilt.**
  - I took the `.olean` files of `F12S.PropV`, `LemmaC`, `R6Base`, `R8SFinal`, `Tent`, `Windows` and everything they
    pull in (the package to `F12S.Remaining11`, Lumen, F12) read-only from the round-8 auditor's from-empty tree,
    eventeo `~/research/f12s-r8-audit/build`.
    - That tree's `DONE` file reads `status 0`, with 197 modules built from an empty `build/` (`AUDIT-R8.md`,
      Phase 2).
    - Mathlib and `NicenessConjectures` come from leanpath.
  - Source comparison against its `sources.sha256` (197 lines; copy `audit15-work/p2/r8audit-sources.sha256`):
    - the package on ivory `F12S/conj12s/`: 196 equal, 0 different, 1 not in the package (its `AuditM3`);
    - eventeo `~/research/f12s-r6/src`: 75 equal, 0 different (the package files live elsewhere there).

    So the R10 modules compiled against the same audited sources the builders compiled against.
- **What `c12_32_R10` uses from rounds 6 and 8: lemmas only, never a final theorem.**
  - `R10Defs` imports `R6Base`. No R10 file uses `F12S.R6.*`; `cdiv` is the package's `F12S.cdiv`.
  - `R10F3Final` uses exactly four round-8 lemmas: `F12S.R8.S.KGe_mono`, `not_KGe_top`, `not_JGe_zero`,
    `not_JGe_top`. It does not use `c12_55s_M3`.
  - `LemmaC` (`Lumen.Fejer.lemmaC`, in X3), `Tent` (`tent_identity`, in X3 and X4) and `F12S.PropV`
    (`PropV.nice_sum`, in Z1) are package (Lumen) modules.
  - Also used: `Next.c12_0_holds` ([C12]) and `Lumen.Address` (`Window.high`/`low`, `square_eq`).
- **Forbidden constructs.** I grepped all R10 sources, check files excluded, for `sorry`, `admit`, `axiom`,
  `native_decide`, `ofReduceBool`, `trustCompiler`, `unsafe`, `implemented_by`, `extern`, `csimp`, `opaque`.
  - The only hits are two comments.
  - There is no `instance`, `macro`, `elab`, `syntax`, `notation`, `attribute`, `run_cmd`, `#eval` or `initialize`
    outside the check files.
- **`set_option`.** My grep finds exactly the manifest's seven lines (section D):
  - `maxRecDepth 100000` at file scope in R10E1Class (line 30) and R10E3Even (line 28);
  - `maxHeartbeats … in`, scoped to one declaration, at R10E4Last lines 69 and 255, R10O1Class 392,
    R10O2CaseI 158 and R10O3Fin 77.

  These are resource limits only and weaken no checking.

## 2. The statements as compiled
- **My check `AuditR10.lean`** (sha256 `390185e0…`) imports `F12S.Remaining11` and `R10F3Final`.
  - Generated by `gen_aud.py`: it restates the 22 sketch statements verbatim from `R10Layer.lean`, `R10Four.lean`
    and `R10Amend1.lean`, and compares the Expr type of each with the compiled one.
  - Result: **SAME for all 22**: X0–X6, X2b, X4b, X5b, Z1, E1–E4, O1–O3, F1, F2, F3, F4.
- **No primed statement exists**, and none was needed.
- **`R10Defs`** is byte-identical to the sketch (sha256 `5cf5432d3aef0b09…`).
- **All 22 have axioms `[propext, Classical.choice, Quot.sound]`.**
- **The field.** My own `run_cmd` reports:
  - "c12_32_R10 type is the constant Field32: true";
  - "field body closed: true; Expr-equal to Field32's value: true".

  `example (R : Remaining11) : Field32 := R.c12_32` and the bare term
  `∀ P, P.Prime → 4000000 ≤ P → NoTwoRun (4 * P + 1) := c12_32_R10` both elaborate.
- **X5 `sq_mass` has no consumer.** It is proved, and it sits in `R10X4Sq`, which is needed for `x5_gen`.

## 3. The points of phase 1 and the director's
Every constant below is inside a theorem whose final type is `Field32` with clean axioms. So "proved exactly" holds by
construction: there is no hypothesis left to carry an assumed constant, and there is no `native_decide`. What I
checked is which route each leg took.

**The parity factor .854 (D1) is used.**
- O2 (`R10O2CaseI` l. 252) and O3 (`R10O3Fin` l. 212) both call `sq_mass_par` (X5b). X5b is `x5_gen` with
  Σ_k F(t+k)γ(y+k) = (1 + 1/√2)/2 exactly (`x5b_F_par`).
- O2 uses L = 1.14 (the text has 1.17; a tighter proved bound). Totals .2127 (q = 1) and .2407 (q ≥ 3) against
  `V(0)/2 ≥ .2481`. `V(0)` is proved directly (`o2_V0`), not through X4b.
- O3 uses L = 1.29 (the text has 1.282; a looser bound that is sufficient). Final `V(0)/2 ≥ .3122` against
  .85356·1.29·.17825 + (½ + 1/b)·.2245 ≈ .3086. That is thin, at 1.2 %.

**The odd median cost .357 follows the text's chain.**
- O1 (`o1_scalar`): `b ≤ 26.7T`, then 2b√m/T² ≤ 1425.78/4000 = .356445, plus 8/b³ ≤ 10⁻⁶, < .357.
- O3's median step proves ≤ .3565 on its own.

**Legs that deviate from the text** (each changes a constant or a route, never a statement):
- **E1** uses |U| ≤ √m/T at P ∤ h, where the text has √P/T. Its median cost is .14 instead of .065, and the
  multiples of P are counted as 14·½·(1/20). Total .491 < .5, then |t| ≤ 12 as frozen.
- **F (E4)** uses S = ⌊P/4⌋, R = ⌊P/7⌋, special S = ⌊P/20⌋, H = ⌊P/40⌋, where the text has .249P, .14P, .05P, .025P.
  The statement is unchanged (Expr SAME).
- **B (O3, x = 1 and x = m − 1)** is not the text's argument, and it is sound for the frozen statement.
  - The route goes straight from the [C12] definitions in `JGe`/`KGe`:
    - x = m − 1: the low square digits 0 and 1 of y are both 4; the high square digit 3 equals cube digit 2 (both 0).
    - x = 1: digit 0 of y and of z (both 1); the high square digit 2 equals cube digit 3 (both 1).
  - I checked x = m − 1 by hand. In the b-adic expansion, (x/m)² = (1 + 1/(1 − b))², whose digits are 4, 4, 5, ….
  - These are collisions inside the very lists `LowOK`/`HighOK` require to be Nodup, so the frozen hypothesis `hend`
    is contradicted. This uses positions (low digits 0 and 1) that the text's windows do not; they belong to the
    package's definition of the ends.
- **E2** gets cube–cube distinctness from `HighOK`/`LowOK` (`e2_cube_inj`), as N2 asked.

**No leg closes through a contradiction outside the written proof.**
- Each E/O leg's main theorem rests on the text's tools: E1, E3 and O1 on `cert1`/`median_mass`/`lemma8`; O2 on
  `median_struct`/`sq_mass_par`; O3 on `cert1`/`sq_expand`/`sq_weight`/`sq_mass_par`; E4 on Lemma R through
  `R10E4Count`.
- The only shortcuts are the end-of-range digit collisions above (O3's x = 1 and m − 1) and the definitional facts
  J(0), J(m), K(m) in F3. All of them come from the [C12] definitions, which the text also invokes.
- I read only the theorem headers and the route summaries, not every proof body. This is a sampling, not a proof
  reading.

**F3 (`R10F3Final` l. 43–110):**
- c = 0: `not_JGe_zero` gives v ≤ 1.
- a = m: `not_KGe_top` gives u ≤ 7.
- c = m: `not_JGe_top`.
- Two even digits with c ≥ 1: Z1, contradicted by v₂(4P) = 2 (`f3_fac`).
- Every other pair: the length count by `omega`.

This is exactly N1's route. `F12S.endpoints` is not used.

## 4. Not covered
- Line-by-line reading of the proof bodies. They are kernel-checked; the faithfulness to the text is sampled as in
  §3, not proved.
- A rebuild of the section-A′ modules. I took them from the round-8 auditor's from-empty tree, after the source-hash
  comparison in §1.
- An elaboration of the R10 files with `autoImplicit=false`. The 22 statements are Expr-identical to the sketch, which
  I read in phase 1 with explicit binders. An auto-bound implicit in a helper cannot enter the hypothesis-free final
  type.
- The 16 per-leg check files other than `R10CheckM3`. My `AuditR10` replaces them.
- The numeric tightness of the O3 margin beyond the builder's figures. The kernel checked the inequality itself.

## 5. For the integration (a later round, after the one now running)
1. Build `Remaining12′`/the structure without `c12_32` from the round's audited state. Set `c12_32 := F12S.R10.c12_32_R10`
   and check that assignment and the axioms again (an `AuditM3`-style file).
2. The R10 closure needs `R8SFinal` (four lemmas) and `R6Base`.
   - Integrate round 10 after the round-6 and round-8 integrations, or import those modules as they are.
   - Never take their final theorems for granted.
3. README wording after this audit: "proved in Lean from its written proof (four-bridge on cofactor-four, with XII5
   Lemmas 1–8, XII7 Lemma R, XII2 Lemma 5)". The note in §3 (B's x = 1 and m − 1, and the changed constants of E1, E4,
   O2, O3) belongs in the integration notes. The package stays a Lean check of the assembly, not a Lean proof of
   conjecture 12.

Nothing of mine is running on eventeo or ivory. My tree `~/research/f12s-r10-audit/` stays, for reuse.
