# Audit of round 13 (`c12_40`, bases 9·2^i + 1, 21 ≤ i ≤ 57)

Independent auditor. `F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from
named hypotheses; it is not a Lean proof of conjecture 12, and nothing below says otherwise. Evidence:
`F12S/audit19-work/p1/`.

## State and next step

(2026-12-24 14:40 UTC) **Phase 1 finished. Verdict: the design may be built as frozen.**
- No frozen statement was found false. By my own derivation, every one of the 34 is true as frozen and is what
  NB (with XII5) proves.
- Part 3.3's four route deviations were each re-checked and each is a proof.
- The notes below are for the brief and for phase 2; none is a precondition of the build.
- Nothing of mine runs on ivory or eventeo. I compiled nothing and set no hold file.

# Phase 1

**Verdict: the design may be built as frozen.**
- I wrote out each statement against NB §§1–4 and XII5.
- I looked first at the statements the designer did not test, then at the mass layer and the two new
  reflections.
- I ran my own programs at the smallest and at degenerate parameters. No instance falsifies any statement.
- `F12S/conj12s/` stays a Lean check of the assembly of conjecture 12 from named hypotheses, not a Lean proof of
  conjecture 12.

Evidence in `F12S/audit19-work/p1/`:
- `a13_chain.py`/`.out`: exact rationals, i = 21 … 200 wherever the statement has no upper bound on i;
- `a13_small.py`/`.out`: brute force at small m;
- `a13_chkct.py`/`.out`: the checker's `chkCT` mirrored against brute force at i = 17;
- `a13_refl.py`/`.out`: R2 and R3 on exact instances at i = 21, 22.

## The lesson of K1 applied: every real-valued or degenerate parameter

Each "free" quantity was checked for K1's failure mode, a bound made vacuous or negative by a degenerate case:
- **`sub_mass` (M4) `C`.** For I nonempty, `hC` forces C ≥ 1 (every i is its own partner). For I empty both sides
  are 0.
- **`nest_sum` (A3) `M k`, `Mtot`.** `hM` and `htot` with a ≥ 0 force both to be ≥ 0, since an empty filter sum is
  0. `u (L+1) ≥ 0` and the decrease on [k₀, L] are hypotheses.
  - Pointwise, U(h) ≤ Σ_k (u_k − u_{k+1})·[h ∈ S_k] + u_{L+1} holds for ANY, also non-nested, S: take the largest
    k with h ∉ S_k. So the statement is a proof.
  - Without `k₀ ≤ L` it is false, as the designer says.
- **`sub_count` (M3).** At T = 0 the bound c_g(1 − g/k) ≥ 0, since g | k and k ≥ 1. At s = 0, g = k = m and the
  bound is T. Indices i ≥ T are allowed and covered.
- **`theta13` (A6a).** R = 0 makes `hb` contradict γ ≤ U, so the case is vacuous. θ ∈ (0, 1/2] gives
  sin(πθ) > 0, and T > 0 by `hT` and `hM`.
- **`cost13` (A2).** m and T are positive by hypothesis. Every term decreases in T and in m, so the worst case is
  m = 9·2^21, T = .04439m. It was also checked at T39 for every i ≤ 200.
- **`two_centres` (R3).** Its strict conclusion m|t′| < 72(m+1)|t| could fail only at ε = 18(m+1)|t|/m² = 1/2
  exactly, which needs (m+1) | m²: impossible.
- **`sub_kernel` (M2).**
  - At B = 1 the kernel is 1/2 + cos(2πΔ)/2: at most 1, and 0 at Δ ≡ 1/2, so the second clause holds with
    equality.
  - For B ≥ 1 at most one v has |Bv − Δ| < 1/2, so round 10's `x1_kernel_eq` (at θ = Δ/B), with M1 and
    `x1_I_nonpos`, gives both clauses.
- **`labSn_sound`.** It is false at a = 0, as the designer found; `1 ≤ a` is in the statement.
- **`labCn_sound`.** It is true at n = 0. For n ≥ 1 the truncated subtraction m²·n(n+1)/2 − mn never truncates;
  at n = 0 both sides are the digit at position 0.
- **`ends_sound`.** The package's `KGe b x E` is TRUE whenever E ≤ 7, by convention (`F12S/Defs.lean` l. 61), so
  `8 ≤ E` is necessary, and it is present.

## The 34 statements, verified by me

| statement | verdict | how |
|---|---|---|
| M1 `x1_I_le_one` | TRUE | x1_I(z) = ∫₀² f(v)·2cos(2πvz) dv ≤ ∫₀² 2f = 1 |
| M2 `sub_kernel` | TRUE | above. `a13_small`: 2,075 points incl. B = 1, B = 1 + 10⁻⁹, Δ = Bv ± 1/2 |
| M3 `sub_count` | TRUE | (i − i′)s ≡ c (mod k) is solvable only for g \| c, and gcd(s, k) = g; one class mod k/g holds at most 1 + (T−1)g/k indices below T. Brute force: 41,580 cases, m ≤ 10, s ∈ [−m, 2m], T = 0 … 6, i ≤ T + 1 |
| M4 `sub_mass` | TRUE | expand \|Σ\|² and apply M2 at B = (m+1)/n. Bv within 1/2 of Δ = α′ − α forces Δ ≡ 0, ±1 (mod k). 204 cases incl. I empty, all residues equal, n = 1 and n = m |
| M5a `med_sub` | TRUE | \|P\|\|Q\| ≤ (\|P\|² + \|Q\|²)/2; M4 with C from M3; ⌊(T+1)/2⌋ ≥ T/2. 1,290 cases incl. T = 1, s = 0 |
| M5 `seg_cert13` | provable as frozen (the designer did not test it) | round 10's `median_struct` gives, for ONE pair (S, v), the mass ≤ 2b/T and \|V\| = \|P\|·\|Q\| with exactly M5a's progressions, signs, and I, J ⊆ range T of card n₂. So one w serves all four conclusions: the first three as in round 12's `seg_cert` (with `cert_cross`), the fourth by M5a with `gN m x = gcd(m, x²) = gcd(x² mod m, m)` |
| A1 `ubound_r` | TRUE for every i ≥ 21 | `Tst` has no upper bound on i, so I checked i = 21 … 200 exactly. r ≤ m/d, since gcd(m, X) = d in every row. The first bound decreases for r < 1.1547T, so its maximum is at r = 2^k; for r ≥ T the bound is √(m/d)/T. Least relative margin of the squared first bound: 3.49·10⁻⁵ (d = 1, k = 13, i = 21), i.e. 1.74·10⁻⁵ on \|U\|, the designer's. Second bound ≥ 12 % |
| A1b `red_exists` | TRUE | r = m/gcd(m, hX); h = 0 or X = 0 gives r = 1, a = 0 |
| A1c `sub_r` | TRUE | the 2-part alone suffices: off the subgroup v₂(r) ≥ k + 1. The row condition on 3 ∤ Z, which is not a hypothesis, is not needed |
| A2 `cost13` | TRUE | exact: .488275, .486394, .458925 (margins .011725, .013606, .041075) |
| A3 `nest_sum` | TRUE | the proof above; 3,000 random instances, non-nested S, U far below its caps |
| A4 `claim13` | follows | from M5 (4th conclusion at n = m/(K·2^k); K·2^k \| m and g \| K·2^k checked), A1 at k + 1 ≤ klst + 1, A1c, A2, A3 with u = `uk` (decreasing and positive: checked); assembled in `R13Skel` |
| A5 `freq13` | TRUE | the reduced denominator of h·d/m equals that of h·X/m in every row (Z prime to m/d); then A1 at k = kfst |
| A6a `theta13` | TRUE | θ² ≤ R^{3/2}/(4γT²) < 10⁻⁶ at R = 1024, γ = .0221, T = .04439·9·2^21; sin(πθ) ≥ 3.14θ for θ ≤ .001 since π − 3.14 > π³θ²/6 |
| A6 `inv_odd` | TRUE | r \| 9 (r = 1 for d = 9); j = 9N/r (d = 1, 8) or j = N (d = 9), and `Ngrid d j = N`; m·θ ≤ 177.32 (bound 178), 48.26 (49) |
| A7 `inv_even` | TRUE | r \| 9·2^i (d = 1, 8), r \| 2^i (d = 9), so r ≤ 384, 1024 (computed); N < 2dr; θ > 0 automatically, since 2NZ ≡ 2 (mod 4); 2mθ ≤ 5920.42 (6000), 17472.06 (17500) |
| R1 `refl_int13` | TRUE, as round 12's | vacuous below i = 7 (d = 9), 8 (d = 1), 11 (d = 8) by its own `hsize`; the r1 lemmas need m = 4dD·2^k, i ≥ 5 |
| R2 `three_centres` | TRUE | details below the table |
| R3 `two_centres` | TRUE | details below the table |
| N1 `end_rows13`, `end_tested13` | TRUE | g = gcd(9·2^i, x²) ∈ {1, 4, 9, 16, 36, …} and g ≤ 11 from 12(E − 4) > m for every i ≥ 21; `gx` checked per row; the distinctness fields are round 12's `seg_high`/`seg_low`, proved for every m with E ≥ 8 |
| N2 `nec_even` | TRUE | R2's size and room for d = 1, 8, and R3's room for d = 9, for every i ≤ 200; \|t′\| ≤ 1,259,929 < 1,261,000; R1's size holds for i ≥ 27 and fails at i = 26 (exact) |
| S1 four labels | TRUE | exact against the package's `digit`, `phase`, `square`; 4,697 cases, m = 1 … 25, 288, 1152, 9·2^21, k up to 2m + 5 |
| S2 `ends_sound` | TRUE | `findHi`: k ∈ [2, E − 5] and a ∈ [1, E − 4], `Window.high`'s ranges; `findLo`: −n ∈ [−E, −1] and a ∈ [3, E − 2], `Window.low`'s; `excOK` re-checks p < q in the cube ranges; `R13K.E = E39` checked for every i |
| S3a `cube_root_unique` | TRUE | y³ − r³ = (y − r)·(odd); brute force a = 0 … 13 |
| S3 `chkCT_sound` | TRUE | details below the table |
| S4 three loops | TRUE | they unfold to the recursions' meaning, with the same truncated subtraction |
| S5 `fin_of_runs` | TRUE | details below the table |
| S6 `fin13` | as needed | exactly what `ends40` applies; the generated glue (`runs/R13Glue_57.lean`, read) chains `chkJ_sound` over the blocks `r3_57_*` |

**R2 `three_centres`.**
- At a centre, F(z+9q) − F(z−9q) ≡ 18dt/m (mod m).
- The centres have step P = m/(36d), and the room is exactly `hroom`.
- βXP² ≡ Z·2^(i−4)/9 (d = 1) and Z·2^(i−7)/9 (d = 8): exact denominator nine, against 2ε < 1/9, which is
  `hsize`.
- An arbitrary c₀ is fine: it cancels in the second difference.
- Test: 120 exact instances at i = 21, 22, with random window starts and random c₀. There is a collision at every
  first centre and none at z + 1.

**R3 `two_centres`.**
- I re-derived 4β(F(k+J) − F(k)) = bZ(2k + J − 1) + 2Z + 2Z/m, with J = 2^(i−1) even. Then H″ = H′ − 2Z is odd and
  t′ = 4mδ.
- Test: 120 instances with q = 6 and 3 ∤ H, where the conclusion's t′ cannot exist (2Z ≡ ±m/3 + small). There is
  a collision every time; the control at z + 1 has none.

**S3 `chkCT_sound`.**
- The three early `true` branches have no solution: c·y³ ≡ T forces f | T, T/f odd and gcd(9, c) | T.
- Every solution is r + jP with j ≤ ⌊9f/h⌋, which is the fuel.
- Test at the statement's own exponent i = 17: 60 cases, h = 1, 2, 3, c ∈ {1, 5, 6, 8, 12, 48, 51, 143,
  2^15 − 1, 2^15}, one random and the topmost solution. Every brute-force digit is visited (`a13_chkct.out`).

**S5 `fin_of_runs`.** For each row the divisibility in `Nec` becomes the run's congruence:
- d = 1: j ≤ 17, c = `Ngrid 1 j`, t ∈ [−178, 178] = τ − 178;
- d = 8: j ≤ 143;
- d = 9: c = 3j, t ∈ [−49, 49];
- (6): t ≡ 2 (mod 4) and 3 | t give t ≡ 6 (mod 12), and |t| < 1,261,000 gives exactly u ∈ [0, 210165];
- no truncated subtraction for m ≥ 9·2^21.

## Sufficiency and the target

- **`R13Final` stands on the 34 alone.** It has no `sorry` (grep; the one hit is its docstring). It uses only:
  - from the 34: `freq13`, `inv_odd`, `inv_even`, `nec_even`, `end_rows13`, `end_tested13`, `fin13`,
    `ends_sound`;
  - from earlier work: the package's `c12_0_holds`, `Lumen.Address.high`/`low`, round 8's endpoint lemmas, and
    round 12's `f1_E` and `f5_period`.
- **The final omega steps.** F2 checked exactly for i = 21 … 57: least slack 1,675.
- **`Field40`.** Its text is the field's token for token in `Remaining11` (l. 77) and in `Remaining16` (l. 68).
- **The designer's probe** (eventeo `logs/R13Probe.log`) has the line "Field40: body is Expr-equal to the type of
  the field Remaining11.c12_40", and the sketch's final theorem has axioms `[propext, sorryAx, Classical.choice,
  Quot.sound]`.
- **Hashes.** The seven sketch files have the same hashes on ivory, in eventeo's `src/` and in design Part 3.1.
- **Not compiled by me.** I did not compile my own Expr check: the lock is busy until about 15:30 UTC, and no
  Mathlib-importing compile of mine is allowed after that. It is the first item of phase 2.

## The checker and the data

- **The checker computes what layer five says.** `labC`, `labCn`, `labS` and `labSn` are the package's labels
  (exact). `endsOK`'s accepted witnesses are exactly the windows' ranges. `chkCT`, `chkT`, `chkJ` and `chkU` mean
  what S3, S4 and S5 say.
- **Nothing untrusted is relied on.** `invM`, `lcg`, `nstep`, `liftInv` and `rootAux` only propose. Every proposal
  is recomputed and range-checked; the root, for example, is checked by c′·r³ ≡ T/f (mod P) and r odd.
- **The generator is outside the proof.** `gen13.py` only predicts that the runs return `true`, and supplies the
  exception table.
- **The exception table** (185 entries, five per exponent) is part of the frozen definition `exc`. It enters only
  through `endsOK`:
  - its soundness is `ends_sound`, because `excOK` re-checks p < q, the ranges and the label equality of every
    entry;
  - its completeness is not a statement: it is what the kernel runs decide.
- **The copy the runs are written from.** `runs/R13Chk.lean` has the frozen hash `4ec31ab39eb61db7`.
- **`fin13` is exactly what `R13Final` needs:** every exponent 21 … 57, every digit of a row in `Nec`.

## Part 3.3's four route deviations, and the margins

1. **The −1/2 terms are dropped.** The costs become .488275 / .486394 / .458925, recomputed exactly. A proof,
   since the masses only grow.
2. **The package's windows replace NB's N_p formulas.** The ranges match `Window.high`/`low` (S2 above). A proof:
   nothing about the address inversion is trusted.
3. **`Centres.lean` is not used.** R2 and R3 were derived above on round 12's real-phase setting. A proof.
4. **t′ = 12u − 1260990.** It covers exactly the t ≡ 6 (mod 12) with |t| < 1,261,000 that `Nec` admits (S5 above).
   A proof.

**Margins** (mine, exact, beside the designer's):

| margin | mine | designer |
|---|---|---|
| A1, relative | 1.74·10⁻⁵ on \|U\| (3.49·10⁻⁵ on the squares), at (d, k, i) = (1, 13, 21) | 1.74·10⁻⁵ |
| costs | .011725, .013606, .041075 | the same |
| inversion | 177.32/178, 48.26/49, 5920.42/6000, 17472.06/17500 (.16 %) | the same |
| F2 | 1,675 | 1,675 |
| T/m ≥ .04439 | holds for every i up to 200 | — |

## The leg plan (point 5)

- **DONE is verbatim.** Part 7 item 3 and 6.4 define DONE as the frozen type verbatim, shown by an `example` in
  `R13Check`, and say that a primed statement is NOT DONE and does not close the round.
- **A leftover sketch import is caught.** M3 requires no `sorryAx` in the axioms of `c12_40_R13`, which also
  catches a leg left importing `R13Layer`.
- **No path for a weakened statement.** I found no path by which a primed or weakened statement could be counted
  as done.
- **For the brief, not a defect:** the check file's `example`s should be generated from the sketch's text, and
  the auditor compares them at Expr level, as in round 12.

## Notes (none blocks the build)

- **N1.** The designer's S3 test ran at i = 4 … 9, outside the statement's `17 ≤ i`. My test at i = 17 closes that
  gap.
- **N2.** `R13Defs.olean` in `build/` was compiled against the `compile.sh` build of `R13Chk`, while the runs use
  the runner's build. The declarations are identical, so this is harmless. Phase 2 must rebuild with ONE
  `R13Chk.olean` throughout.
- **N3, for phase 2.** The run modules are about 6 core-hours of big-`Nat` recursion. As the design says (6.6
  item 5), measure one run module in the second kernel before planning.
- **N4.** A1's margin of 1.74·10⁻⁵ needs exact rationals and squared bounds; the design says so (6.6 item 3).

## Not covered

- The kernel runs themselves and their completeness: the runs decide it, and the designer reports every compiled
  run `true`.
- `x1_kernel_eq`'s summability (round 10, audited).
- The proofs of round 12's `seg_cert`, `seg_high`, `seg_low` and `refl_int` (round 12, audited).
- The choice of field in Part 1.
- The kernel-time estimates of Part 5.
- My own Expr check of `Field40` (phase 2).
- The texts of the other fields.

## Rule log

- **Runs on ivory.** Four test scripts, each one process at nice 19 with ionice, the 1.5 GB cap and a timeout, load
  read first (0.03 to 0.25). Three took 1 to 4 s.
- **One slip.** `a13_refl.py` took 11 s, more than "a few seconds" (under the cap).
- **The M4.** One ssh to `mayalaran` failed at once (wrong user name); nothing ran there.
- **eventeo.** Two read-only ssh calls: the sketch's compile logs and the source hashes. No compile, no hold file.
  The design folder's logs, the batches and the lock were not touched.
- **Nothing else.** Nothing under `/tmp`. Nothing pushed, posted or sent.

# Phase 2

## State and next step (phase 2)

(2026-12-24 18:02 UTC) **Phase 2 running; no verdict yet.**
- **Tree.** eventeo `~/research/f12s-r13-audit/`, hold file `~/research/keep-up.f12s-r13-audit`.
- **One checker `.olean`.** It was compiled once in `runs/` (sha256 `7321533894d6…`) and serves the kernel runs and
  every Mathlib-side module: `runs/` is on `LEAN_PATH`, and no other `R13Chk.olean` is on the path.
- **Running:**
  - the 169 kernel-run modules in three batches (launcher PID 137036; marker: file `RUNS_DONE` and a line `ALLDONE`
    in `runs.marker.log`; expected about 20:00–20:30 UTC);
  - Mathlib-side phase A (52 modules, PID 137531; marker: line `END … status` in `A.driver.log`).
- **Done:**
  - the generated files reproduced byte for byte (`audit19-work/p2/gen/`, `gen.sha256`, `runs-sources.sha256`);
  - the coverage counted (`cover.out`);
  - the required modules read;
  - the second kernel measured on one run theorem (`r6_21_0`: 315 declarations, no errors, 6.0 s, 336 MiB).
- **Next, when the runs are done:** phase B (37 glue modules, `R13Fin`, `R13F1Field`, two check files, my
  `AuditR13`), then the second kernel on the closure, then the verdict.
