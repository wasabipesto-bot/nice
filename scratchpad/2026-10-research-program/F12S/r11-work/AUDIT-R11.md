# Audit of round 11, phase 1: a reading audit of the design

Independent auditor. Reading from 05:59 UTC to about 06:25 UTC on 2026-12-24. Nothing compiled. Evidence in
`F12S/audit16-work/`. `F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12
from named hypotheses; it is not a Lean proof of conjecture 12, and nothing below says otherwise.

## State and next step

(Written 2026-12-24 06:17 UTC.) **Phase 1 finished. Verdict: build after these repairs (D1 to D3).** No frozen statement is false,
stronger than its text, or weaker than its consumer. D1 is an import cycle in the leg table (`odd_ends8`); D2
and D3 are wording of the builders' brief. Next step (the director's): apply the three repairs, then issue the
brief. Phase 2 (after the build) as for round 10. Nothing of mine runs on ivory or on eventeo.

# Phase 1: the design

## TOP: three defects, none in the mathematics

**D1 (medium; import cycle; hits builder A at L20 and L25).** `odd_ends8` is owned by L26 (`R11F2Final`, design
Part 2.2 "(F2's file)", Part 4 row L26, brief "Notes for L26"). Two legs upstream of L26 need it:
- L20 (E6 `top_ends8`) and L25 (F1 `pair_shape`) list it as an import (Part 4, rows L20, L25; Part 3.2, rows
  E6, F1);
- L26 imports F1, which imports E6.

So `R11E6Top` → `R11F2Final` → `R11F1Shape` → `R11E6Top` is a cycle. E6 is frozen without an `OddEnds8`
hypothesis, so it cannot be DONE "against an explicit hypothesis" (rule 6). If builder A defines `odd_ends8` in
`R11E6Top`, L26's own copy clashes with it (rule 2: no two legs define one name). Milestone M2 lists
`odd_ends8`, but no leg of L13 to L24 owns it.

**Repair:**
- New leg **L15b** (builder C, after L13, L14, L15): file `R11OddEnds`, imports `R11O1Class`, `R11O2CaseI` and
  `R11O3CaseII`. It holds `odd_ends8` with the frozen text and the proof of `R11Eight.lean` lines 39 to 46,
  verbatim.
- L20 and L25 import `R11OddEnds`.
- L26 proves F2 and F3 only. The brief's note for L26 then reads: "`c12_34_R11` is proved in `R11Eight.lean`;
  copy that proof. `odd_ends8` is in `R11OddEnds` (leg L15b)."
- Part 4's critical path should say so: E6, F1, then F2 wait for O1 to O3. Builder C's chain L4 → L13 → L15 is
  about 200 min; builder E's L14 is about 150 min.

**D2 (medium; brief).** `BRIEF-LEG11.md` never defines DONE as "the frozen statement verbatim". Rule 6 says only
"`build/<Name>.olean` exists AND its builder's notes say DONE". Rule 5 lets a builder prove a primed statement
"under the same name with the suffix `'`" without saying that this leg is then not DONE.
`BRIEF-DESIGN11.md` item 6 asks for exactly that definition. The round-10 brief had the same gap.

**Repair:** replace rule 6's second bullet with: "A leg is DONE when its theorem has the frozen name and the frozen
statement token for token, checked by an `example` in its `R11Check<Leg>` file that restates the frozen type and
closes it with the leg's theorem. The file compiles with exit 0; `#print axioms` shows a subset of `propext`,
`Classical.choice` and `Quot.sound`; there is no `sorry` and no forbidden word of rule 7;
`build/<Name>.olean` exists and the notes say DONE. A leg that proves only a primed statement is NOT DONE: it
hands back."

**D3 (low; brief rule 12 / design Part 4, the kill criterion).** As written, the numeric test of the weakest point
comes late:
- "C4's row (2, 2) does not close in exact arithmetic" is reached only at the end of L23, after C1, C2 and C3;
- the time limit is 4 hours per lemma, against estimates of 90 min (C1) and 120 min (C4).

The two checks that decide the route are closed scalar inequalities, and each can be proved in minutes, first:
- C4 row (2, 2), main term over error ≥ 1.022 over all `Ec` in `[E8 P, Etop P)` and all `P ≥ 2·10⁶`;
- C1m's majorant mean `3/2 + C(16, 8)/4⁸ = 1.696381 < 1.698`.

**Repair** (add to rule 12):
- "L23's first action: prove the row-(2, 2) closure as a stand-alone lemma `l23_row22` in exact rationals.
  L8's first action: prove the majorant mean. If either is not compiled within 45 minutes, stop and hand back."
- Replace "after 4 hours of work" by "after twice its estimate (C1: 3 h, C4: 4 h)".

## Task 1: the four places where the round leaves the text's route

Each was written out step by step from the frozen hypotheses. **Each is a proof**, and no step fails.

**D-1 (both `Q = 2` by parity).**
1. In `EndRel`, `gcd(h, 2) = 1` makes `h` odd.
2. So `A³ = 4Ph + e` and `C³ = 4Ph′ + σe`, with `e = t_A/2 ∈ {±1, ±3}`. Here `γ = σα` follows from
   `σ³ = γ/α` and `σ = ±1`.
3. `A` and `C` are odd (shown inside A1 before this step). Odd cubes equal their bases mod 4, so `C ≡ σA (mod 4)`.
   With `C ≡ σA (mod P)` this gives `C ≡ σA (mod 4P)`.
4. `σ = 1`: `A = C`, which contradicts `A ≠ C`.
5. `σ = −1`: `C = 4P − A`.
   - `(4P − A)³ ≡ 12PA² − A³ ≡ 4P − A³ (mod 8P)`, because `A²` is odd.
   - `A³ ≡ 4P + e`, because `h` is odd.
   - So `C³ ≡ −e`. But `C³ ≡ 4P − e (mod 8P)`, because `h′` is odd. Contradiction.

What it needs is all in A1's frozen hypotheses: `EndRel` with the gcd, `0 < A, C < 4P`, `A ≠ C`, `P` prime.

**D-3 (row (3, 1) dropped).** The same argument, with `3A³ = 4Ph + ε` and `gcd(h, 6) = 1`: `Q/2 = 3` is odd. This
is the text's own shortcut. So A1's conclusion (`Q ∈ {2, 4}`, one `Q = 4`) is sound.

The rest of A1's route is the text's:
- the cleared differences `313,506` and `1,898,190 < P`;
- `|3α| ≤ 21`;
- the valuation range ≤ 2 over the slope set `{1/3, 1, 4/3, 5/3, 2, 7/3, 3, 4, 5, 7}`;
- `z = 0` (`P ∣ Z`) is covered: it forces `γ/α = 8/27`, impossible, and `P` dividing both `Z` gives `4αγ = 9αγ`;
- the even slopes `{2, 4, 4/3}` and the odd slopes are disjoint, so `|α| = |γ|` makes both digits even or both
  odd, and `hpar` removes "both even".

**The F2 skeleton.** `pair_final_skel` uses no row (3, 1) and no Corollary 8 (b). Its nine `sorry`s are all true
with what is in scope. I checked each:
- `gcd(h, 4) = 1 ⇒ h` odd;
- `v₀ = t/2`, with `v₀/2 = t/4` under Lean's `Int` division for `t = ±4, ±12`;
- `y = 2P ± 1`: the odd `y < 4P` with `y ≡ ±1 (mod P)` are `1`, `2P ± 1` and `4P − 1`, and only `2P ± 1` has
  `y³ ≡ 2P + ε (mod 4P)`;
- the four `P ∣ ys⁶ − (t/4)²`;
- the two `P ∣ ys² − y²`.

**D-2 (Corollary 8 (a) re-derived).**
- Odd digits: `OddEnds8` gives ends `< E8 ≤ Etop`.
- An even `x` with an end `≥ E8`:
  1. E4 gives `Q·y³ = 8Ph + t`, so `Q·x³ = (8P)(8h) + 8t`.
  2. E5 applies with `d = 8`, `q = Q ≤ 6`, `τ = 8t ≠ 0`, `qd ≥ 16` and `6|τ|qd² ≤ 6·112·6·64 = 258,048 ≤ 8P`.
  3. So both ends are `< P + 4qd + 6 ≤ P + 198 ≤ Etop` (`JGe_mono`, `KGe_mono`).
- An even `x` with both ends below `E8`: trivial.

There is no circularity: neither E1 to E4 nor O1 to O3 uses a top bound. E5's hypotheses are Lemma W's exactly
(XII14 §2; `d = 1` forces `P ≥ 24` by the size condition, as Step 5 of the text uses).

E5's conclusion and `e2_cube_inj`:
- for K it is Corollary W exactly (`K ≤ P + 4qd + 5`);
- for J it is 6 positions weaker than the text's `P + 4qd − 1`;
- `e2_cube_inj` gives `E − 6` consecutive distinct labels for either end, and at `E = P + 4qd + 6` that is exactly
  the `P + 4qd` that Lemma W needs: zero slack, but exact;
- E6's consumer needs `P + 4qd + 6 ≤ P + 1030` and has 832 of room.

**D-4 (middle at half-width `T8 P`).**
- `X = X₇ = 8Z₇` (and `X₁ = 8Z₁`) for `a = 2A`, `c = 2C`.
- M1b's `8c₁`: the coefficient is `2X − W`, and every coefficient of `(az^{u+v} + (c−a)z^v − c)³` is `≡ 0 (mod 8)`
  for even `a`, `c`, for every `m`.
- At `h = jP`, `r = 1` and `|U| = D_T(−jZ/(8P) + jc₁) = D_T(jZ/(8P))`.
- At `P ∤ h`, `r = P/gcd(P, hZ) = P ≥ T`, so `|U| ≤ √P/T`.
- The window fits: `2T8 − 1 ≤ E8 − 6 ≤ min(u, v) − 6`, against the `min(u, v) − 4` positions of M2's segment.
- The error is `√P/T8 · 2b/T₂ + 8/b³ = .094376 < .095`, with `T₂ = 799,999` at `P = 2·10⁶`.
- E2 at error `.095` then gives `Q ≤ 7` (`Q = 9`: `.472`; `Q = 8`: `.466`).
- `MidRel` gives A1 what it uses: a denominator ≤ 7 and a numerator ≤ 17, or `z = 0`.

**Two smaller points, recomputed** (`aud_chains.out`).
- **Lemma W**: above.
- **1.29 in place of 1.282** in O3. The text's intermediate `.196` FAILS with 1.29 (`.854·1.29·m^{3/2}/T² =
  .196142`). The final chain still closes:
  - with the route's own `V(0) ≥ .62434` and `|V(m)| ≤ .22449`: `.30861 < .31217` (margin `.00356`);
  - with the text's `.623` and `.227`: `.30987 < .3115` (margin `.0016`).

  So the O3 leg must not prove `.196` as a lemma; it must carry the sum. The design's Part 3.3 does this. The
  brief says "the chain still closes" but does not say that the `.196` step itself fails; one sentence in the
  L15 note would help (see Notes, N1).

## Task 2: the 26 statements against the text

| id | text | verdict | note |
|---|---|---|---|
| Y1 `cert_cross` | XII5 L3, L6 | FAITHFUL | the minorant argument uses only "label ≠ square"; `square` is always in `[0, m]` (`digit` of a `fract`), so any real `F` is fine |
| Y2 `gauss_gen` | XII8 L4, L3 (c) | FAITHFUL, true for real `β` | Parseval over one parity class of the completed sum; for `r` even the period is `2r` and the Gauss sum is `2√r` on one parity, giving `√r/T` exactly; `r = 1` is the Fejér kernel; `hX = 0` gives `r = 1`, which is also true |
| Z2 | XII2 L5 | FAITHFUL (fewer hypotheses than R10's Z1; still true) | `n > 0` is forced by `u, v ≥ 1`; `2v₂(n) = e − 1` |
| W1 | EB §1 | TRUE | smallest margin `.000155` (`j = 12`) at every `P`, from `2·10⁶` to `10¹²`; worst at small `P` (`W` decreasing, `jP/b < j/8`) |
| M1, M1b, M2 | XII8 L1, L3; EB ¶1 | FAITHFUL by the designer's exact tests (ranges match: `[cut + 4, cut + min(u, v) − 1]`) | M2 needs no end hypothesis: niceness makes every n²-digit differ from every n³-digit |
| C1m | T24 §1, EB §3 | TRUE with `κ′ = 1` (equality) and `.849` | I re-derived: `Â = F_D·(4cos² − 1/2)`; the harmonics `1 ≤ |j| ≤ 8` vanish on a parity class iff `9D ≤ P`, which is `9H ≤ 2P` |
| C1 | T24 §1, EB §3 | TRUE with `(7/8, .849)` and `√P·HSR` exactly | I re-derived the error: (1/N)·Σ_ξ|Σ_p B C e| ≤ (1/N)·NSR·κ′H√P; `ξ = P` vanishes for even widths (`4 ∣ H` gives `H/2` even); `A + B` odd gives the parity class |
| C2 | EB (9) | TRUE (hypothesis mod P, stronger than the mod-2P one the proof uses) | the two error terms re-derived exactly as frozen |
| C3 | T24 §2, EB §4 | TRUE for every odd `ys` (also `ys ≥ 4P`) and every `P > 0` | proof written out; test `aud_c3.out`: 6,311,376 exact instances of part 1 and 20,000 constructed instances of part 2, no violation; the floor step needs `|B′| < 16`, given by `|δ| ≤ 16P²` |
| E5 | XII14 L W, Cor W | FAITHFUL; J side 6 weaker | above |
| O1 | EB §1 | FAITHFUL | `τ` odd implies `τ ≠ 0`; `P ∤ x` follows from `Odd τ`, `|τ| ≤ 300` |
| O2 | EB §§1.1–1.2 | FAITHFUL | `q = 9 … 15` closed by `C(q, 1) ≤ .1335 < .142` |
| O3 | EB §§1.1, 1.3 | FAITHFUL | see 1.29 above; `o3_ends` covers `x = 1, m − 1` |
| E1 | EB §2, E8 §1 | FAITHFUL | `r = P` at `P ∤ h` because `gcd(8P, 8hY) = 8` |
| E2 | EB §2, §2.2 | FAITHFUL | every bullet re-derived; `Q ≥ 10`: `.390`; `|t| = 16` worst at `Q = 2`: `.48924` |
| E3 | EB §2.1 | FAITHFUL; needs no gcd hypothesis (the text uses none) | identity checked: `F(k₊) − F(k₋) = 32Phe(S − 1) + 4e(t(S − 1) + 2h) + te/P`; room `2(E8 − 7) − 324 > P` |
| E4 | EB §2.2 | FAITHFUL | `gcd(Q, t) = gcd(Q, 8)` from `gcd(h, Q) = 1`; the table re-derived mod 8, 16, 32 |
| E6 | Cor 8 (a) | FAITHFUL (stronger route, `P + 197`) | D1: its import |
| F1 | EB ¶1, §1, XII2 L5 | FAITHFUL | `L − (P + 1029) − E8 ≥ 171` exact |
| M3 | EB §2 | FAITHFUL under D-4 | |
| A1 | EB §2.3 | FAITHFUL under D-1, D-3 | |
| C4 | EB §§3–5 | FAITHFUL | `d = min(Ec, .8P)/P` and `Es ≥ (1.6 − d)P` are exactly `hlen`; `P ∤ y` follows from `hrel` |
| C5 | EB §5, E8 §3.4 | FAITHFUL (sweep internals not re-read) | all four end/sign combinations in the text |
| F2 | EB §§2–5 | follows (compiled skeleton) | |

No statement is false. No hypothesis is weaker than the text proves, and no conclusion is stronger.

Windows, positions and digit ranges were each checked against the text's conventions:
- squares at `A … A + E − 5`, cubes at `2 … E − 5` (high) or `−E … −1` (low);
- `Ineq7` over `j = 1 … 15`; `wtab` read at `j − 1`;
- `E8 = ⌈.5994P⌉` and `T8 = ⌊(E8 − 5)/2⌋`;
- `arcSig` is `[ys²]_N` (low) or `N − [ys²]_N` (high).

## Task 3: the consumer check, independently

My table agrees with design Part 3.2 except for E6 and F1 (D1: the supplier exists, but in the wrong module).

| consumer | needs | supplier |
|---|---|---|
| O1 | window, `P ∤ x`, certificate, median mass, Gauss bounds, `w_j` | `high`/`low`, X0, X1, X2, X3 (clauses 2–4), W1 |
| O2 | O1's inputs, `sq_weight`/`sq_expand`, `sq_mass_par`, `o2_hL` (1.14), `o2_c_cube`, `median_struct` | round 10 |
| O3 | the same, `o3_hL` (1.29), `o3_c_norm`, `o3_ends` | round 10 |
| E1 | X0–X3, `r = P` / `r = 1` | round 10 |
| E2 | W1; elementary `D_T` | W1 |
| E3 | distinct labels on `E − 6` positions | `e2_cube_inj` |
| E4 | E1, E2, E3 | yes |
| E6 | `OddEnds8`, E4, E5, monotonicity | **`odd_ends8` is downstream (D1)** |
| F1 | [C12], endpoint lemmas, E6, `OddEnds8`, Z2 | **`odd_ends8` is downstream (D1)** |
| M3 | Y1 with M2 parts 3/4, median weights of the longer end, M1b's integer `c₁`, Y2 both clauses | yes |
| A1 | nothing | — |
| C4 | C1, C2, C3 (explicit coordinates); `A = 4Y`, `A + B = 4Y + 2Y(2k₀ − 1) + h` odd | yes |
| C5 | C3's explicit `ρ`, `σ` | yes |
| F2 | E4, M3 + E2, A1, M2 parts 1/2, `Window.disjoint`, C4, C5 | compiled skeleton |

The existential statements are O1, `mid_quad` and E2/E4. Every consumer uses only the relation, or the
integrality of `c₁`, never a value. No statement is one-sided against its use, and no factor is missing: parity
in X5b, `κ` and `κ′` in C1, the `2` of `±j` in `Ineq7`.

**The constant chains** were recomputed by my own script, `audit16-work/aud_chains.py` (output `aud_chains.out`).
Integer conditions are exact over all `P` in `[2·10⁶, 2.3·10⁶)` and sparse to `10¹⁰`; analytic constants are in
double precision at `P = 2·10⁶`. All agree with design Part 3.3:

| chain | value | bound | margin |
|---|---|---|---|
| O1 | `.357 + 7.508·.019 = 124913/250000 = .499652` (actual cost `.356271`, total `.498923`) | .5 | `.000348` |
| W1 | min `w_j − 2W(jP/b)` (`j = 12`) | > 0 | `.000155` |
| O2 | the six sizes, largest `1,999,304` (row `q = 1`, `t = 71–175`, exact) | 2,000,000 | `696` |
| O2 | rows total `.23780` | .245 | |
| O2 | `8m/(3.14T)` = 68.009 | 68.1 | |
| E2 | `Q = 8`, `|t| = 8`: `.49822` (actual `D_T`: `.49565`) | .5 | `.0018` |
| E2 | `|t| ≥ 18`: `.49667` | .5 | |
| M3 | `.094376` | .095 | `.0006` |
| E1 | `.125961` | .127 | |
| O3 | V(0) by the text's estimate `.62362` (route's own `.62434`) | .623 | `.0006` |
| C4 row (2, 2) | min ratio `1.02209`, at the shortest cube run `Ec = E8`, `P = 2·10⁶` and at `2,000,029` (`1.616` at `5·10⁶`) | 1 | 2.2 % |
| C4 row (2, 2) | arc room 383 residues | ≥ 0 | |
| C4 row (2, 6) | ratio `2.299` | 1 | |
| C1m | `1.696381` | 1.698 | |
| A1 | `1,898,190` | 2,000,000 | |
| S0 | `(E − 6) − (2T − 1)` | ≥ 0 | 0 |
| S0 | `5L − (8P + 1)` | ≥ 0 | 0 |
| S0 | `5⌈L/2⌉ − 4P` | ≥ 0 | 1 |

## Task 4: the sketch

- **Hashes.** The six sha256 values equal `design11-work/sha-ivory.txt`. On eventeo, `src/R11Defs.lean` has the
  same hash and only `build/R11Defs.olean` of the R11 files remains.
- **`c12_34_R11 : Field34`** is proved in `R11Eight` from `pair_shape` and `pair_final` alone, and `odd_ends8`
  from O1 to O3 alone.
- **`pair_final_skel`.** Its type is checked equal to `pair_final`'s by `example : @pair_final_skel = @pair_final
  := rfl`. That example type-checks only if the two types are equal.
- **`Field34`.** `R11Probe` (no `sorry`) compares the body Expr of the field type of `Remaining11.c12_34` with
  `Field34`'s value. Its log line is "Field34: body is Expr-equal to the type of the field Remaining11.c12_34".
- **Hidden `sorry` and axioms.** `R11Defs` contains no `sorry` (the one hit is in its docstring) and no `axiom`,
  `opaque` or `native_decide`. `#print axioms` shows `sorryAx` only, as a sketch must.
- **Hypotheses.** Every hypothesis of every frozen statement is dischargeable by its consumer. I traced each one; the
  only nontrivial ones are `16·10⁶ < m`, which needs `P` prime, and `9H ≤ 2P`.
- **Not compiled.** No doubt needed a compile.

## Task 5: the leg table and the brief

- **Ownership.** Each of the 26 frozen statements is owned by exactly one leg (L1 to L26), and the owners agree
  between Part 2.2 and Part 4.
- **Imports.** They are acyclic except `odd_ends8` (D1).
- **DONE.** It is not defined as verbatim (D2).
- **Kill criterion.** It is stated, but its decisive numeric part comes late (D3).
- **Wording.** "Not a Lean proof of conjecture 12" is kept throughout the design and the brief.

## Notes (low)

- **N1.** The brief's L15 note should say: "EB's intermediate `< .196` does not hold with `o3_hL`'s 1.29 (it is
  .19614); prove the whole O3 inequality `cost + .501|V(m)| + 10⁻⁶ < V(0)/2` in one chain."
- **N2.** The design's critical path omits the O chain into E6, F1 and F2 (see D1).
- **N3.** The design's S0 line "`L − (Etop − 1) − E8 = 171`" is the minimum over `P`. At `P = 2·10⁶` the value is 172.

## Verified by me / read / not covered

- **Verified by me** (derivations or my own programs):
  - the four deviations;
  - Y2 for real `β`;
  - C1m, C1, C2 (Fourier re-derivation);
  - C3 (proof and exact test);
  - E2's bullets, E3's identity, E4's table;
  - A1's route and the skeleton's nine arithmetic goals;
  - every chain of Part 3.3;
  - the sketch hashes and the probe log.
- **Read**:
  - EB in full;
  - XII14 Lemma W, Corollary W, Corollary 8;
  - XII2 Lemma 5;
  - the six sketch files;
  - the round-10 statements of `median_mass`, `cert1`, `sq_mass_par`, `o2_hL`, `o3_hL`, `o3_ends`,
    `o3_c_norm`, `e2_cube_inj`;
  - the package's `digit`, `square`, `phase`, `JGe`, `KGe`, `CrossWin`;
  - the designer's `t_exact.py` B and C, and the tail of `consumer_check.out`.
- **Not covered**:
  - E8 (cofactor-eight) and T24 beyond what EB quotes, so C5's sweep and O2/O3 internals beyond their chains;
  - XII5 and XII8 themselves (M1, M1b, M2 rest on my derivation of the `8c₁` and on the designer's exact tests);
  - the designer's `t_count.py`, `t_ends.py` and `t_alg.py` (not rerun);
  - round-10 proofs;
  - `BRIEF-INT11.md`.

## Rule log

- **One slip.** The first run of `aud_c3.py` on ivory was one process, at nice 19, with ionice, the 1.5 GB cap,
  the 300 s limit and load 0.22. It checked 6.3 million exact instances; I did not time it, and it surely took
  more than "a few seconds" (under the 300 s cap).
- The second run (`aud_c3b.py`) and `aud_chains.py` took about 5 s each.
- Nothing was written under `/tmp`. Nothing was compiled.
- On eventeo: one `sha256sum`/`ls` over ssh.
- Nothing of mine runs. Nothing was pushed, posted or sent.
