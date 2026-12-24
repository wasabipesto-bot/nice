# Audit of round 12, phase 1: a reading audit of the design

Independent auditor. Reading from 06:20 UTC to 06:36 UTC on 2026-12-24, plus the write-up. Nothing compiled.
Evidence in `F12S/audit17-work/`. `F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of
conjecture 12 from named hypotheses; it is not a Lean proof of conjecture 12, and nothing below says otherwise.

## State and next step

(Written 2026-12-24 06:36 UTC.) **Phase 1 finished. Verdict: build after these repairs (D1 to D3; D4 is a
sentence in the brief).** No frozen statement was found false, stronger than its text, or weaker than its
consumer. D1 is an import cycle in the leg table (F2 `no_end_12`, V4 `cube_end` and `tab_split` sit only in the
last leg `R12CheckM3`, but F5 imports F2); D2 and D3 are the brief's DONE and kill criterion, the same defects as
round 11's D2 and D3; D4 is the precision N1a really needs. Next step (the director's): apply the repairs, then
issue the brief. Nothing of mine runs on ivory or on eventeo.

# Phase 1: the design

## TOP: four defects, none in the mathematics

**D1 (medium-high; import cycle; hits builder E at F5 and the final assembly).**
- F2 `no_end_12`, V4 `cube_end` and `tab_split` are owned by no leg except `R12CheckM3` (design Part 6.2 last
  row: "the four proofs of the sketch verbatim (`tab_split`, V4, F2, F7)").
- `R12F5Two` (leg of E) imports "F1, F2" (Part 6.2; hand-over chain 6.3 item 6: "F1 + F2 → F5").
- `R12CheckM3` imports everything, F5 included. So `R12F5Two` → (F2) → `R12CheckM3` → `R12F5Two` is a cycle.
- F5 cannot be made DONE against an explicit F2 hypothesis either: F7's proof, copied verbatim into
  `R12CheckM3`, calls `two_run_data` with no F2 argument.
- Milestone M2 says "V4 `cube_end` … DONE without hypotheses", but V4 has no leg before M3.
- The sketch does not show this: in `R12Final`, `no_end_12` is proved but unused, because F5 is a `sorry`
  statement. F5 is the one consumer leg on the critical path that `R12Skel` does not assemble.

**Repair:** a new leg **`R12F2NoEnd`** (builder G, the lightest load), before F5:
- content, verbatim from the sketch: `cube_end` (`R12Ends.lean` lines 127–137), `tab_split` and `no_end_12`
  (`R12Final.lean` lines 38–57);
- imports `R12F1Rows`, `R12C7Pairs`, `R12K5End`, `R12V1Shape`, `R12V2Arc`, `R12V3Hit`;
- `R12F5Two` imports `R12F2NoEnd`; `R12CheckM3` keeps F7, the probe and `#print axioms`;
- M2 reads "C7, K5 and V4 (in `R12F2NoEnd`) DONE"; the hand-over chain item 6 names the new leg.

I wrote F5's derivation out from F1, F2 and the package (below, "Route"): it is a proof, so the repaired order
closes.

**D2 (medium; brief).** DONE is not "the frozen statement verbatim".
- Rule 6: "A leg is DONE when `build/<Name>.olean` exists AND its builder's notes say DONE."
- "What DONE means": "the frozen text verbatim (**or a primed statement, reported first**)". So a primed statement
  counts as DONE.
- The check file of rule 7 prints axioms only; nothing restates the frozen type.
- Consequence: the four verbatim proofs (V4, F2, F7, and `pairs`/`count_end` through the skeleton) fail to compile
  against a primed statement, and the failure is found only at M3.

**Repair** (round 11's D2 text, accepted there): "A leg is DONE when its theorem has the frozen name and the
frozen statement token for token, checked by an `example` in its `R12Check<Leg>` file that restates the frozen
type and closes it with the leg's theorem. The file compiles with exit 0; `#print axioms` shows a subset of
`propext`, `Classical.choice` and `Quot.sound`; there is no `sorry` and no forbidden word of rule 7;
`build/<Name>.olean` exists and the notes say DONE. A leg that proves only a primed statement is NOT DONE: it
hands back." Delete "(or a primed statement, reported first)" from "What DONE means".

**D3 (medium-low; kill criterion and order of work).** The weakest point is reached late.
- V3 `arc_hit` (the design's named weakest point) and V2 `arc_all` are both builder G's. The brief asks for V3's
  outline "before any Lean", but sets no time box and no order between the outline and V2's 1,296-case tables.
- If the outline finds a mismatch, `ArcOK` changes and V2's tables are redone (design 6.6 item 1), after up to
  90 min of table work.
- The kill criterion fires only after "3 hours of its builder's work" on K5a or V3.
- K5a's decisive scalar facts are closed rational inequalities that take minutes. They are reached only inside a
  1,100-line leg:
  - |δ(0)| < .69, margin .006 at d = 9, q = 5, t = 3;
  - the drift ≤ .0071, an equality up to the floor at d = 1;
  - the arc (7) longer than 4lR.

**Repair** (add to rule 11 and to G's and C's assignment):
- "Builder G's first action: V3's outline against `ArcOK`, field by field, reported within 45 minutes. No V2
  table module is written before the director confirms `ArcOK`."
- "Builder C's first action in K5a: the per-pair lemma `k5a_scalars` (the three inequalities above, over
  `NonCube d`, exact rationals), compiled within 45 minutes."
- If either is not done in time, stop and hand back.

**D4 (low; brief rule 9 and design 6.6 item 5).** N1a needs much more than 10⁻⁶.
- The design and brief say: "N1a needs every value of `w72` to 10⁻⁶".
- `w72` is the true value rounded UP to the 10⁻⁶ grid, so the proof must separate each entry from a grid point
  that may lie just above it. My exact check (`a_tab.out`): every entry is an upper bound, and the least slack
  is **2.94·10⁻⁹ at j = 66**.
- Further small slacks:
  - 5.58·10⁻⁹ at j = 27 and j = 45;
  - 16 entries below 10⁻⁷.
- All are used: d = 8 reads every j.
- The package's `LayerSin` (π to 10⁻²⁰, degree-17 Taylor) is precise enough. A builder told "10⁻⁶" may still
  start with a cruder enclosure and fail on these entries.

**Repair:** replace the sentence with: "N1a must separate `w72 j` from 2f(j/72) + 2/m₀ to 3·10⁻⁹ (j = 66: 2.9·10⁻⁹;
j = 27, 45: 5.6·10⁻⁹; 16 entries below 10⁻⁷, list in `F12S/audit17-work/a_tab.out`); use `LayerSin`'s precision
(π to 10⁻²⁰)."

## Route: the places where the design departs from the text, each checked

The design has no section headed "departures". These are the places I found where the frozen route is not the
text's word for word. Each was written out; **each is a proof**.

1. **`NonCube 9` = q = 5 only** (decision 3; the text's §4 also removes q = 7 at d = 9).
   - ND §6 itself re-admits q = 7: S = ±{3, 9}/{1, 3, 7}.
   - F3 uses only K5 at q = 5. I recomputed `ends` = S and `interiors` = S ∪ ±{3, 9}/5 mod 512 exactly
     (`a_res.out`), and `Local.lean`'s two finite facts: ten roots, only the diagonal pairs, `last` holds.
2. **(5) with the rational table `w72`, `Cq`** (decision 4) in place of real 2f, 1/√r.
   - Upper bounds: `w72` checked exactly; C(3) = .578 ≥ 1/√3; C(9) = 1/3.
   - So `S5q` is at least the text's right side. N1b's list is the text's list (below).
3. **`count2` for any modulus, with (8) as a hypothesis** (decision 6).
   - Derivation: the a₀ = 0 term is H₀²·Mm/P.
   - The other terms: (Bq/P)·Σ_{t₁}(R²/P)·D_R(t₁/P)·Σ_{a₀} S²·D_S((t₁ − a₀)s/P) = Bq·S·R.
   - This uses Σ_x D_S(x/P) = P/S, which needs S ≤ P and s a unit. Both are hypotheses. True.
4. **`quad2` with `1600·H₀ ≤ 2^k`** in place of H₀ = ⌊.0001P⌋.
   - 1.25²·1024 = 1600 exactly. Both branches of ND §4.2 close at ≤.
   - `2 ≤ e` is necessary: at G = 2, adding G/2 can kill oddness. The designer's T6 control confirms it. True.
5. **`refl_half` for the end phase only** (decision 5). The text's d = 8 occurs only at ends.
   - `Half.lean`'s hypotheses are met with ζ = 8H, τ = 8t, D = 9, L = h:
     - qD odd;
     - size 2Dτ(qDm − m − 1) ≤ m² (1.3·10⁸·m against m²);
     - f < g since qD ≥ 9.
   - `label (m+1) (2m³) (raw m X k)` = ⌊(m+1)·F(k)/m⌋ mod (m+1) = `digit m (Fq … k / m)`.
   - Positions: z − 3s − 1 … z + 3s + 2 fit in E − 6 because m/72 + 3·143·9 ≤ E − 6. True.
6. **`Seg` carries `win`** (decision 2). Supplied by `Window.high/low` (ends) and by `KGe_mono` + `high` for
   a = 3A (S1, S2). C1 needs it for `median_mass`.
7. **C1 folded to h ≥ 1.** |U(−h)| = |U(h)| (real weights), Fmin even, so Σ_{0<|h|<2m} f|U||V| =
   Σ_{h=1}^{2m−1} 2f|U|·w with w = (|V(h)| + |V(−h)|)/2 ∈ [0, 1]. The mass side drops the h = 0 term of a
   nonnegative series.
8. **F5 (not in `R12Skel`).** The derivation:
   - `c12_0_holds` gives u + v = L, `KGe a u`, `JGe c v`.
   - If u ≥ E:
     - a ≠ m, since `not_KGe_top` needs u ≥ 8;
     - F1 puts a in a row, and F2 removes rows 1 and 2;
     - so a = 3y, y odd, `gN` = 9, and `Window.period` gives u ≤ m/9 + 4.
   - If u < E, then u ≤ E − 1 < m/9 + 4 anyway.
   - The same for c, with `not_JGe_zero` and `not_JGe_top`.
   - Then u = L − v ≥ m/5 − m/9 − 4 ≥ E (margin m/11250 − 5), so case 1 applies to both digits.
   - A proof. Its only computation is `M m (3y) = m/9` for odd y.

## The statements, verified independently

| id | verdict | how |
|---|---|---|
| G0, G1, G2 | FAITHFUL | `Window.high/low` and `Seg` have the same `disjoint` form (`CrossWin` = `Window.disjoint`); `len` holds with equality at a high end |
| G3 | TRUE | expansion with \|c_j\| = 1/√r (r even: anti-periodic with period r, shift 1/2, Gauss sum of modulus √r); (i) from Σ_j D_T(x + j/r) = r·Σ_{r\|κ} w(κ); (ii) the same with T ≤ r; (iii) from Σ_j csc²(π(y + j)/r) = r²·csc²(πy) exactly |
| C0 | FOLLOWS from G3 | β = Ak₀/r + hc₁/m + ηA/(rm), rβ ≡ ηA/m (mod 1) by `hlin`; θ symmetric in η since ηr ∈ {0, 1/2}; the integer shift absorbed by reindexing j mod r (D_T has period 1) |
| S1, S2 | FAITHFUL | Σ_{f>v} cubeCoef = 3ac² − 2c³ = X₁ and Σ_{f>cut7} = 3a²c − 2a³ = X₇ (exponents 2L and L + 2v are ≤ cut7); `Fmid` = X·C(k, 2) + (2X − W)k − Xk/m + const, so η = −1 and 27 \| c₁; positions match `cut7 = u + v + v + max u v`; segment length min(u, v) |
| R1 | FAITHFUL | F(z + s) − F(z − s) ≡ djD·[t(2z − 1) + 2qW + 2ηH] + 2ηjDτ/m (mod m); the bracket is solvable mod M (t/2, H odd, qW even), centres of step M/4; a centre with z ± 2qD inside exists exactly when M/4 + 4qD + 6 ≤ E (`hroom`); 4D·d\|t\|(1.5qD + β) ≤ 7.0…·d\|t\|qD² < 7.1·d\|t\|qD² |
| R2 | FAITHFUL | above (route 5); needs no Z odd (T4 likewise) |
| C1 | FAITHFUL | route 7; `2T + 5 ≤ E` and the centre condition follow from `len` |
| C4 | FAITHFUL | off the grid ⇔ r even, checked for d = 1, 8, 9 (e₀ = 1; gcd(ℓ, 8); the 3-part of ℓ); p odd, v₂(e₀) = v₂(d), so N odd; t = 2NZ − mH ≡ 2 (mod 4) |
| C4b, C5 | FAITHFUL | grid: r = `rgrid`, N = `Ngrid` re-derived from ℓ, e₀ for all three d; gcd(NZ, r) = 1 from the row; h·X·r = N·Z·m; m \| h·c₁·r |
| C6 | TRUE for every such relation | q ∤ N: θ ≥ 1/q − 143·700/m ≥ 1/(2q); q \| N: nearest kernel argument at distance exactly N\|t\|/(qmr); Lipschitz 1 for 2f with \|h/b − j/K\| < 2/b |
| C7 | FAITHFUL | every `Adm` bullet derived (gcd(q, t) = gcd(q, m) = gcd(q, 1152) for q ≤ 143; v₂(t) = v₂(q) < 58 gives t ≠ 0; mod 3) |
| N1a | TRUE | exact, all 143 entries (D4) |
| N1b | TRUE | my own exact enumeration (`a_tab.out`): {`Adm` ∧ .44 ≤ `S5q`} = `Tab d` for d = 1, 8, 9, q ≤ 143, t ≤ 700 (28, 19, 8 pairs) |
| K1, K2, K3 | TRUE | routes 3, 4; K3 for every u₀, z₀ (phases bounded in modulus), k ≥ 20 |
| K4 | FAITHFUL | q²ρ₀²ν³ ≡ t²v₁³; ν ≠ 0; x² = y³ with y ≠ 0 forces x = (x/y)³; no pair of `NonCube 1, 8, 9` has \|t\|/(qρ₀) a rational cube (checked by hand) |
| K5a | constants only | see "Not covered" |
| V1 | FAITHFUL | y³ ≡ ε (mod m/q) gives y ≡ ε (mod m/(3q)) (cubes mod 9 are ±1, so only mod 3); H = h′(y² + εy + 1)/3 odd gives h′ odd; 2h′ ≤ 3q from x < m; `Shape39` has 108 members |
| V2 | TRUE | my own search (`a_arc.py`, eventeo): 1,296 of 1,296 certified; with the best certificate per case (k₀ ≤ 12) the least length is .0496 (designer's first-found least .0104167); every certificate's length unchanged at i + 6 and i + 12 |
| V3 | A PROOF (by derivation, not compiled) | below |
| F1b, F3, F4 | assembled in `R12Skel` | the residue sets recomputed |
| F5 | proof (route 8) | D1 for its import |
| F6 | FAITHFUL | n ≡ digit sum (mod m); n² + n³ ≡ m(m+1)/2 ≡ m/2 (mod m), 512 \| m/2; 5L − m ∈ [1, 4] since 5 ∤ m |

**V3, the design's weakest point, written out against `arcLen`.**
- s = m·r₀ + g, because α²m is an integer and r₀ ∈ (1/(3q))ℤ.
- `off`: N_p ≡ g·p₀ + `off` (mod gl), since m·r₀ ≡ 0 (mod gl):
  - low: (p + 1)g − B − 1;
  - high: B + (p − 1)g.
- `start` is N_{p₀}/m mod 1. A step of the class (48 positions) moves the coordinate by 48g/m, so the tested
  squares hit every class point of [start, start + .0888g], up to the inset.
- `z`: F(k) = X·C(k, 2) + c_lin·k + e³κ + α³m + 3α²e + ε(k), with X ≡ e³ (mod gl).
  - C(k, 2) ≡ C(k₀, 2) (mod gl), since 2gl | R.
  - c_lin·R ≡ 0 (mod gl), since 48g | 8l·(l·c_lin).
  - So A(k) ≡ ⌊z⌋ (mod gl), and the class condition is g | δ with p₀ = (δ/g) mod 48.
- Carry bits: the square carry is [N_p/m ≥ `cut`] (`cut` = r₀ low, 1 − r₀ high, ± g/m). The cube digit is
  w + [w/m ≥ 1 − {z}] (± 10⁻⁴), so D(k) = y_p ⟺ N_p = w + c₀ − a₀.
- The walk: increments < 32R√m < .001m, total span R²J(J − 1)/2 > m, positions inside the window
  (`a_chain.out`).

`ArcOK` therefore carries exactly what the proof consumes: κ, k₀ < R, the class, and the four-sided interval
> .01. Margins > .005 − .001 − 10⁻⁴ − O(1/m) > .003, as ND says. Two things remain for the builder:
- the address offset between ND's position p and the package's address a (high A = 1, low A = 3);
- the lift of the interval into the window.

The designer's T9 checks the conclusion at i = 58 in all 216 cases.

## The constant chains: my margins beside the designer's

My script `audit17-work/a_chain.py` (output `a_chain.out`; exact rationals, 50-digit decimals for roots) is
written from the frozen statements and `R12Defs` alone. All 49 lines pass, and every one the designer has agrees
(`design12-work/chain.out`, 60 lines).

| chain | mine | designer |
|---|---|---|
| list (5), outside | .44 − `S5q` ≥ 102911/300000000 = **.000343** at (1, 5, 1) and (8, 40, 8) | .000344 / .000343 |
| list (5), inside | ≥ .0057 (d = 8, (28, 52)) | .0057 |
| `w72` slack (N1a) | **2.94·10⁻⁹** at j = 66 | not computed (D4) |
| interval certificates | 1,296/1,296; least best length .0496; first-found least .0104 is the designer's | .0104167 |
| K5a \|δ(0)\| < .69 | .684 at d = 9, (5, 3): margin .006 | .006 |
| K5a drift ≤ .0071 | d = 1: equal up to 4.3·10⁻¹⁷ (the floor); d = 8: .0068; d = 9: .0009 | equality |
| C4 (1 + r²/4T²)/√r at r = 6·10⁵ | .00129099 (margin .69 %); designer's form (1 + 1/400): .00129422 (.44 %) | .44 % |
| C4 mθ < 4.4·10⁶ | 4,289,700 (2.5 %) | 2.5 % |
| C5 sum < 1/2 | .48756 (margin .01244) | .0124 |
| C5 \|t′\| < 700 | 680.62 (2.8 %) | 2.8 % |
| C6 error < .06 | .058559 (margin .00144) | .00137 (the designer rounds 2b/T up to 45.1) |
| 1/(3.14·.04439) < 7.18 | 7.1744 (margin .0056) | .0056 |
| C(3) ≥ 1/√3 | margin .00065 | .00065 |
| 2b/T < 45.1 | 45.045 (margin .055) | .055 |
| T/m ≥ .04439 | margin 10⁻⁵ (relative .02 %, uniform: needs 10⁻⁵m ≥ 3) | the same |
| R1 at even r, d = 8 | ratio .300 | .300 |
| K3 mass | .05736 at P = 2^20, 2^55, 2^58 | .0574 |
| K5 positivity | 37.96 (P = 2^55), 107.37 (2^58) | 38.0, 107.4 |
| arc walk | 32R√m / .001m = .366; span/m = 2.0 | the same |
| F5 | L − (m/9 + 4) − E = 2.3·10¹⁴ at m₀ | the same |

**The tightest:**
- in absolute terms: the `w72` slack, 2.9·10⁻⁹ (D4);
- among scalar inequalities: the list, .000343, then |δ(0)| < .69 with .006;
- the drift at d = 1 is an equality up to a floor.

## The leg table and the brief

- **Ownership.** Each of the 32 frozen statements has exactly one owner, the same in Part 3 and Part 6.2. The
  four sketch-proved declarations are owned only by the last leg (D1).
- **Imports.** They are acyclic except F5 → F2 (D1). No leg imports a later leg otherwise; every middle leg can
  start against explicit hypotheses.
- **Milestones.** M2 lists V4, which no leg before M3 owns (D1). M1 and M3 are well formed.
- **DONE.** Not verbatim (D2).
- **Kill criterion.** It reaches the decisive checks late (D3). The table rule ("time a 12-case module first,
  120 s") is good.
- **Estimates.** The minutes column sums per builder to:
  - A 210, B 250, C 235, D 225, E 250, F **280**, G 210 min.
  - So the largest load is 4.7 h by the design's own leg estimates. Part 6.2's "2.3 hours at round 10's rate"
    uses 1,000 lines/h, while the leg rows imply about 490 lines/h.
  - Round 10's measured 13,400 lines by seven builders in 1 h 55 min is the 1,000 figure.
  - The design's "3 to 5 hours" holds only at its upper end. The critical path to M3 runs F's K chain → the new
    `R12F2NoEnd` → F5 → `R12CheckM3`.
- **Wording.** "Not a Lean proof of conjecture 12" is kept throughout the design and the brief.

## The dependence on round 11

- **Optional, and safe.** Round 12's sketch imports nothing of round 11 (grep). Round 11's four statements are
  optional shortcuts, and each fits what round 12 needs:
  - **`cert_cross`** (Y1): its `CrossWin` is literally `Seg.disjoint`, and `Ugen` has `Ucub`'s body
    token for token. It gives (Σv)/2 ≤ …; with `median_mass`'s Σv = 1 that is C1's 1/2. C1 still needs the
    folding (route 7).
  - **`gauss_gen`** (Y2): its r = m/gcd(m, hX) is C0's r. It fits **C0**'s second part (a phase X·C(k, 2) + βk +
    γ), not G3 as the design says (G3 is stated without m). G3 must be proved in full anyway for K2.
  - **`mid7_digit`** (M1): `cut7` = u + v + v + max u v, the same lower position as S2. Its hypothesis m ∤ X₇
    holds: 27A²(3C − 2A) is odd and m is even.
  - **`cross_windows`** (M2): its fourth part gives the X₇ segment's `CrossWin` for the window of length u ≥ E
    (addresses 1 … u − 4 ⊇ 1 … E − 4). Its hypotheses m ≥ 16·10⁶ and u, v ≥ 8 hold.
- **The amendment does not touch them.** Round 11's Amendment 1 changes only the leg table and the brief:
  - the new leg L15b `R11OddEnds` holds `odd_ends8`, none of the four;
  - the six sketch hashes equal `design11-work/sha-ivory.txt` (checked now);
  - round 11's DONE is now verbatim, which makes an import by round 12 safer.
- **Note.** Round 12's brief does not name the modules: they are `R11Y1Cert`, `R11Y2Gauss`, `R11M1Seg7` and
  `R11M2Cross` (round-11 Part 4, L3, L4, L5, L7). Round 11's state section asks that these names not change.

## The two copied files

- **Identical.** `R12Half.lean` and `R12Local.lean` are byte-identical (`cmp`, sha256 `2dba3538…` and
  `a57e34dc…`) to `contrib/lumen/nine-dyadic/Half.lean` and `Local.lean` in `~/projects/niceness-conjectures`
  (last commit touching the folder fe9a76b, 2026-12-15). They are the same on eventeo.
- **The attribution line is line 1 of each file** ("-- Contributor: Lumen, model GPT-6"). The package's
  `Lumen/*.lean` files carry the same line. Whether it stays is the director's decision.
- **`R12Half`** states:
  - `raw m X k = (m+1)·X·(m²k(k−1) + 2mk + 2)` and `label b M u = (u/M) mod b`;
  - `stable`: two labels agree when the remainder shift stays in [0, M);
  - `collision`: two shifted pairs cannot both fail when the gap exceeds the shifts;
  - `pair`: the phase difference identity;
  - `half`: from qX = mζ + τ, D(τc + ζ) = mL, qD = 2s + 1 and the size condition, the labels at c − s, c + s + 1
    agree, or those at c − 3s − 1, c + 3s + 2 do.
  - It contains no `sorry` and no `axiom`.
- **`R12Local`** states:
  - the lists `ends`, `interiors` and `middle a c = 3a²(3c − 2a)`;
  - `test` and `last` by `decide +kernel`;
  - `obstruction`: 512 | m, 1 ≤ 5(u + v) − m ≤ 4, n ≡ 3(au + cv), 512 | n²(n + 1), 3a³ and 3c³ in `ends`,
    `middle a c` and `middle c a` in `interiors` ⇒ False.
  - It has `set_option maxHeartbeats 10000000` and `maxRecDepth 10000`, and `#print axioms` lines (no `sorry`).

## The sketch

- **Hashes.** All eight sha256 values on ivory equal `design12-work/sha-ivory.txt` and eventeo's
  `~/research/f12s-r6/src/R12*.lean`. Eight `build/R12*.olean` files exist there.
- **The final theorem.** `c12_39_R12` uses F5, F3 (twice), F4, F6 and the proved `obstruction`. `no_end_12` uses
  F1b, C7, `tab_split` (proved, no `sorryAx`) and V4 (proved from V1 to V3); it is not used by F7 in the sketch
  (D1).
- **The probe.** The full log (eventeo `~/research/f12s-r6/logs/R12Probe.log`, 264 lines) has the line
  "Field39: body is Expr-equal to the type of the field Remaining11.c12_39". It also shows:
  - 38 lines `(true, true)`;
  - `true` for the list;
  - `(false, false, true, true)` and `S5q 1 5 1 = S5q 8 40 8 = 131897089/300000000`;
  - the counts (28, 19, 8, 26, 15, 2).
- **`sorry`.** None inside a definition: `R12Defs` has the word only in its docstring, and no other sketch file
  defines anything. The counts are 17 + 9 + 6 = 32.
- **Hypotheses.** Every hypothesis of every frozen statement is dischargeable by its consumer. Five are checked by
  `R12Skel` (compiled, `rfl` type checks); F5 I wrote out (route 8); the C chain I traced.

## Notes (low)

- **N1.** `design12-work/probe.log` on ivory is cut at 8,000 bytes (`compile.sh` prints `head -c 8000`). The
  `#eval` lines the design cites are only in eventeo's `logs/R12Probe.log`. Copy the full log to the design
  folder.
- **N2.** N1b over q ≤ 143, t ≤ 700 is about 300,000 cases. The "about 430 rational sums" needs the lemma
  "`S5q d q t` is nonincreasing in t" (each term is min(1, c/t²)). The brief should say so, with the first
  failing admissible t per (d, q).
- **N3.** The ordering in N1a's sine work: an upper bound of sin is needed for j ≤ 72 and a lower bound of |sin|
  for j > 72. `LayerSin` gives only the first; the design says so (6.6 item 5).
- **N4.** Part 3 decision 1 and brief rule 3: name the four round-11 modules (above).

## Verified by me / read / not covered

- **Verified by me** (derivations or my own programs):
  - every statement in the table above except K5a;
  - V3 step by step;
  - V2 by my own search;
  - N1a, N1b exactly;
  - every chain line;
  - the residue sets;
  - the eight hashes on both machines;
  - the two copies;
  - the probe log on eventeo.
- **Read:**
  - ND in full;
  - the design, the brief, all eight sketch files;
  - `DESIGN-ROUND11.md` (state, Amendment 1, the leg rows);
  - round 11's `R11Layer.lean` statements Y1, Y2, M1, M1b, M2 and `R11Defs` (`Ugen`, `cut7`, `X1`, `X7`);
  - the package's `Window`, `CrossWin`, `Fmin`, `DT`, `wT`, `LayerSin` heads;
  - the designer's `chain.out`.
- **Not covered:**
  - K5a beyond its constants: the rounding rule (6), the mechanism of the choice of k₀ and C, and the lift of
    the arc (7) into the address window were not written out. With V3 this is the statement to watch; the
    designer's T10 is the only test.
  - G1, G2's `cinj` (from `C70`), not re-derived.
  - XII5, XII8, XII14 and smooth-ends themselves, so S1 and S2 beyond the cube-coefficient sums.
  - The choice of field in Part 1; nine-bridge and three-dyadic were not read.
  - The designer's `refl.py`, `cnt.py`, `k5a.py`, `hit.py`, not rerun.
  - The proofs inside `Half.lean`, `Local.lean`, not compiled.

## Rule log

- **Runs on ivory.** Three short runs, each one process at nice 19 with ionice, the 1.5 GB cap and a timeout, load
  read before each (0.32, 1.95, 0.58): `a_tab.py` twice (a few seconds each), `a_chain.py` (about a second), and
  `a_res.py` (well under a second).
- **eventeo.** `uptime` read first (load 3.00). `a_arc.py` ran there as one process at nice 19 under 1.5 GB,
  detached, about two minutes, END 0, in `~/research/audit17/`.
- **One slip.** My `&` ended the `cd` before `echo $! > a_arc.pid`, so the PID file was written to eventeo's
  home directory (`~/a_arc.pid`) instead of my folder. I read it (PID 54624, finished), confirmed the process was
  gone, and deleted that file.
- **Not done.** Nothing compiled, nothing under `/tmp`. Nothing pushed, posted or sent. No other agent's file
  edited.
- **Nothing runs.** Nothing of mine runs on ivory or on eventeo.
