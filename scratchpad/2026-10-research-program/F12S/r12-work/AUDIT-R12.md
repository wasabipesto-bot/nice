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

# Phase 2

## State and next step (phase 2)

(2026-12-24 11:11 UTC) **Phase 2 finished. Verdict: VERIFIED WITH RESERVATIONS (R1 to R4).** Rebuild from empty: 90 of 90 exit 0;
my Expr comparison, axioms and a second kernel all pass. Next step (the director's): the integration decision,
with K1 recorded as a primed statement. Nothing of mine runs on eventeo or ivory; my hold file is removed.

**Verdict: VERIFIED WITH RESERVATIONS.** What is verified: the stand-alone theorem
`F12S.R12.c12_39_R12 : Field39` (no nice two-run number in base 9·2^i + 1 for i ≥ 58). It is a Lean proof of that
one hypothesis from its written proof (nine-dyadic). It is **not integrated** into `F12S/conj12s/`, and it is
**not a Lean proof of conjecture 12**. Its checks:
- its type is the constant `Field39`, whose body is Expr-equal (alpha and strict) to the type of the package's
  field `Remaining11.c12_39`;
- its axioms are exactly `[propext, Classical.choice, Quot.sound]`, from my own rebuild from empty;
- a second kernel (nanoda) accepted its closure.

Reservations:
- **R1. One frozen statement is false and is not proved.**
  - K1 `count2` is false at P = 1. Its negation is proved (`k1_count2_false`), and so is the primed
    `count2'`, which adds `0 ≤ Bq`.
  - `count_end` uses `count2'`. Every other frozen statement is proved exactly as frozen.
  - The defect is the freeze's, and my phase-1 audit missed it (§1).
- **R2. Raised limits.** 12 `set_option` lines, not the seven the builders' notes name (§4). All are resource
  limits; none weakens checking.
- **R3. Routes.** Several legs take routes other than the text's (§5). Each is inside a proof whose statement is
  frozen and kernel-checked twice, so none changes what is proved. They belong in the integration notes.
- **R4. Sampled reading.** As in rounds 10 and 11, the proof bodies were sampled, not read line by line. The
  earlier rounds' compiled modules come from their audited from-empty trees, not rebuilt here.

Evidence in `F12S/audit17-work/p2/`:
- sources and order: `ivory-src.sha256`, `extra-src.sha256`, `order.py`, `order.txt`, `order-all.txt`;
- drivers and build logs: `batch.sh`, `batch2.sh`, `run.log`, `driver.log`, `modtable.md`;
- statement comparison: `txtcmp.py`/`.out`, `gen_aud12.py`, `AuditR12.lean`/`.log`, `AuditR12b`, `AuditR12c`;
- greps: `set_option.txt`, `forbidden.txt`, `meta.txt`;
- second kernel: `cmp.sh`, `export.log`, `nanoda.log`, `r12.nanoda.json`.

## (a) The rebuild from empty

- **Tree.** eventeo `~/research/f12s-r12-audit/`, created 10:40 UTC with empty `src/`, `build/` and `logs/`.
  - Toolchain `leanprover/lean4:v4.36.0`.
  - Hold file `~/research/keep-up.f12s-r12-audit` from 10:40 to 11:11 UTC.
  - Nothing written in `f12s-r6` or in any other tree.
- **Sources.**
  - The 89 `R12*.lean` of ivory `F12S/r12-work/src/`, 11,532 lines, were hashed on ivory and copied:
    `sha256sum -c` gives 89 OK.
  - The shared `~/research/f12s-r6/src/` has exactly 89 `R12*` files, all with the same hashes.
  - `R12Defs`, `R12Half` and `R12Local` are byte-identical to the sketch.
  - The package's `LayerSin.lean` (sha256 `6dc6ae9b…`) is equal on ivory `conj12s/R9/`, in the shared build and
    in the round-9 audit tree. I compiled it from source, because no audited tree on my path contains it.
  - The driver checked each file's hash again immediately before compiling it.
- **Earlier rounds, taken not rebuilt.** `LEAN_PATH` is, in this order:
  - the round-8 auditor's `leanpath.txt` (Mathlib, the conjectures' author's package);
  - `f12s-r8-audit/build` (`DONE`: status 0);
  - `f12s-r10-audit/build`: its 53 R10 sources equal the shared build's;
  - `f12s-r11-audit/build`: `R11Defs`, `R11Y1Cert`, `R11M1Seg7`, `R11M1Quad` and `R11M2Cross` have exactly the
    sha256 the round-12 builders compiled against (`4063bf93…`, `517bd55d…`, `25223af5…`, `b8122097…`,
    `1560df0b…`);
  - then my `build/`.
- **No foreign round-12 file.** No `R12*` file and no `LayerSin` exists in any `LEAN_PATH` directory except my
  `build/` (`find` over all of them). So every `import R12…` and `import LayerSin` resolved to my own olean.
- **Compiles.** 90 modules in topological order (my `order.py`; the graph is acyclic), one lock acquisition per
  module (`flock ~/research/pr-lean.lock`, `timeout 900`, nice 10, as `compile.sh` does), 10:40:53 to 10:54:22
  UTC.
  - **90 of 90 exit 0.** Total wall 804.2 s; 2.7–39.1 s per module; peak 1,861–6,887 MB.
  - Available memory before each compile was ≥ 14,875 MB.
  - No log contains "error" or "declaration uses `sorry`".
  - The warnings are linter and deprecation warnings only (unused bindings, `if_pos`/`if_neg` deprecated,
    unused tactics).
- **My audit modules.** `AuditR12`, `AuditR12b` and `AuditR12c` were hashed separately (`audit-src.sha256`) and
  compiled after the chain, 11:06–11:08 UTC, each exit 0 (4.4–5.8 s).
  - `AuditR12` carries 36 deliberate `sorry`: the restated sketch statements, in `F12S.R12.Aud`, used only for
    comparison.
  - It is not imported by any round-12 module.

The per-module table (from `run.log`):

| # | module | exit | start (UTC) | wall s | peak MB |
|---|---|---|---|---|---|
| 1 | `LayerSin` | 0 | 10:40:53 | 16.8 | 6605 |
| 2 | `R12Defs` | 0 | 10:41:10 | 18.6 | 6588 |
| 3 | `R12G3Quad` | 0 | 10:41:28 | 6.7 | 6577 |
| 4 | `R12C0Cube` | 0 | 10:41:35 | 6.0 | 6606 |
| 5 | `R12C1Cert` | 0 | 10:41:41 | 6.0 | 6580 |
| 6 | `R12R1Int` | 0 | 10:41:47 | 13.0 | 6667 |
| 7 | `R12C4Even` | 0 | 10:42:00 | 23.3 | 6722 |
| 8 | `R12C4bGrid` | 0 | 10:42:24 | 8.2 | 6588 |
| 9 | `R12C5Odd` | 0 | 10:42:32 | 15.0 | 6666 |
| 10 | `R12N1aCore` | 0 | 10:42:47 | 11.0 | 6622 |
| 11 | `R12N1aTabA` | 0 | 10:42:58 | 5.9 | 6559 |
| 12 | `R12N1aTabB` | 0 | 10:43:04 | 6.6 | 6583 |
| 13 | `R12N1aSin` | 0 | 10:43:11 | 4.6 | 6551 |
| 14 | `R12C6Five` | 0 | 10:43:15 | 39.1 | 6753 |
| 15 | `R12Half` | 0 | 10:43:54 | 2.7 | 1861 |
| 16 | `R12R2Half` | 0 | 10:43:57 | 8.4 | 6614 |
| 17 | `R12N1bCore` | 0 | 10:44:05 | 5.4 | 6656 |
| 18 | `R12N1bTab1` | 0 | 10:44:11 | 9.4 | 6758 |
| 19 | `R12N1bTab9` | 0 | 10:44:20 | 9.2 | 6757 |
| 20 | `R12N1bTab8a` | 0 | 10:44:30 | 17.9 | 6767 |
| 21 | `R12N1bTab8b` | 0 | 10:44:48 | 12.6 | 6675 |
| 22 | `R12N1bTab` | 0 | 10:45:00 | 5.2 | 6578 |
| 23 | `R12C7Pairs` | 0 | 10:45:06 | 7.6 | 6627 |
| 24 | `R12G1Seg` | 0 | 10:45:13 | 4.6 | 6550 |
| 25 | `R12CheckL1` | 0 | 10:45:18 | 4.3 | 6529 |
| 26 | `R12CheckL10` | 0 | 10:45:22 | 4.4 | 6546 |
| 27 | `R12CheckL11` | 0 | 10:45:27 | 4.3 | 6543 |
| 28 | `R12CheckL12` | 0 | 10:45:31 | 4.3 | 6533 |
| 29 | `R12CheckL13` | 0 | 10:45:36 | 4.3 | 6531 |
| 30 | `R12CheckL14` | 0 | 10:45:40 | 4.3 | 6553 |
| 31 | `R12CheckL15` | 0 | 10:45:44 | 4.3 | 6556 |
| 32 | `R12K1Count` | 0 | 10:45:49 | 6.5 | 6577 |
| 33 | `R12CheckL16` | 0 | 10:45:55 | 4.4 | 6532 |
| 34 | `R12K2Quad` | 0 | 10:46:00 | 23.5 | 6640 |
| 35 | `R12CheckL17` | 0 | 10:46:23 | 4.3 | 6541 |
| 36 | `R12K3Mass` | 0 | 10:46:28 | 9.6 | 6633 |
| 37 | `R12CheckL18` | 0 | 10:46:37 | 4.4 | 6533 |
| 38 | `R12K4Sep` | 0 | 10:46:42 | 7.5 | 6596 |
| 39 | `R12CheckL19` | 0 | 10:46:49 | 4.3 | 6530 |
| 40 | `R12CheckL2` | 0 | 10:46:54 | 4.4 | 6540 |
| 41 | `R12K5aScal` | 0 | 10:46:58 | 36.4 | 6756 |
| 42 | `R12K5aLem` | 0 | 10:47:35 | 14.2 | 6706 |
| 43 | `R12K5aSetup` | 0 | 10:47:49 | 32.9 | 6673 |
| 44 | `R12CheckL20` | 0 | 10:48:22 | 4.5 | 6536 |
| 45 | `R12K5End` | 0 | 10:48:26 | 10.8 | 6619 |
| 46 | `R12CheckL21` | 0 | 10:48:37 | 4.4 | 6548 |
| 47 | `R12V1Shape` | 0 | 10:48:42 | 27.1 | 6622 |
| 48 | `R12CheckL22` | 0 | 10:49:09 | 4.3 | 6530 |
| 49 | `R12V3Lem` | 0 | 10:49:13 | 17.9 | 6836 |
| 50 | `R12V2Per` | 0 | 10:49:31 | 8.9 | 6786 |
| 51 | `R12V2T58p` | 0 | 10:49:40 | 8.7 | 6744 |
| 52 | `R12V2T58n` | 0 | 10:49:49 | 8.7 | 6741 |
| 53 | `R12V2T59p` | 0 | 10:49:57 | 8.6 | 6746 |
| 54 | `R12V2T59n` | 0 | 10:50:06 | 8.6 | 6739 |
| 55 | `R12V2T60p` | 0 | 10:50:15 | 8.8 | 6744 |
| 56 | `R12V2T60n` | 0 | 10:50:24 | 8.7 | 6740 |
| 57 | `R12V2T61p` | 0 | 10:50:32 | 8.7 | 6747 |
| 58 | `R12V2T61n` | 0 | 10:50:41 | 8.5 | 6740 |
| 59 | `R12V2T62p` | 0 | 10:50:50 | 8.6 | 6744 |
| 60 | `R12V2T62n` | 0 | 10:50:58 | 8.7 | 6738 |
| 61 | `R12V2T63p` | 0 | 10:51:07 | 8.7 | 6745 |
| 62 | `R12V2T63n` | 0 | 10:51:16 | 8.7 | 6740 |
| 63 | `R12V2Arc` | 0 | 10:51:25 | 4.7 | 6554 |
| 64 | `R12CheckL23` | 0 | 10:51:29 | 4.3 | 6536 |
| 65 | `R12V3Hit` | 0 | 10:51:34 | 36.1 | 6887 |
| 66 | `R12CheckL24` | 0 | 10:52:10 | 4.3 | 6532 |
| 67 | `R12F1Rows` | 0 | 10:52:14 | 5.7 | 6591 |
| 68 | `R12CheckL25` | 0 | 10:52:20 | 4.4 | 6530 |
| 69 | `R12F2NoEnd` | 0 | 10:52:24 | 4.5 | 6581 |
| 70 | `R12CheckL26` | 0 | 10:52:29 | 4.4 | 6572 |
| 71 | `R12Local` | 0 | 10:52:33 | 4.7 | 1867 |
| 72 | `R12F3End` | 0 | 10:52:38 | 10.0 | 6805 |
| 73 | `R12CheckL27` | 0 | 10:52:48 | 4.3 | 6562 |
| 74 | `R12S1Seg` | 0 | 10:52:53 | 7.9 | 6642 |
| 75 | `R12S2Seg` | 0 | 10:53:01 | 7.1 | 6610 |
| 76 | `R12F4Int` | 0 | 10:53:08 | 6.9 | 6646 |
| 77 | `R12CheckL28` | 0 | 10:53:15 | 4.3 | 6563 |
| 78 | `R12F5Two` | 0 | 10:53:19 | 6.5 | 6633 |
| 79 | `R12CheckL29` | 0 | 10:53:26 | 4.4 | 6576 |
| 80 | `R12CheckL3` | 0 | 10:53:30 | 4.4 | 6541 |
| 81 | `R12F6Sum` | 0 | 10:53:34 | 7.2 | 6636 |
| 82 | `R12CheckL30` | 0 | 10:53:42 | 4.4 | 6530 |
| 83 | `R12CheckL4` | 0 | 10:53:46 | 4.4 | 6537 |
| 84 | `R12CheckL5` | 0 | 10:53:51 | 4.4 | 6540 |
| 85 | `R12CheckL6` | 0 | 10:53:55 | 4.4 | 6530 |
| 86 | `R12CheckL7` | 0 | 10:53:59 | 4.4 | 6530 |
| 87 | `R12CheckL8` | 0 | 10:54:04 | 4.4 | 6536 |
| 88 | `R12CheckL9` | 0 | 10:54:08 | 4.3 | 6537 |
| 89 | `R12F7Field` | 0 | 10:54:13 | 4.6 | 6605 |
| 90 | `R12CheckM3` | 0 | 10:54:17 | 4.5 | 6648 |

## (b) Axioms and forbidden constructs

- **Axioms.** `#print axioms` in my `AuditR12`, from my build, for 38 theorems: each is exactly
  `[propext, Classical.choice, Quot.sound]`. The 38 are:
  - `c12_39_R12`;
  - the 31 frozen leg theorems that are proved as frozen;
  - `cube_end`, `tab_split` and `no_end_12`;
  - `count2'`, `k1_count2_false` and `k5a_scalars`.
- **Grep of the 89 sources** for `sorry`, `admit`, `axiom`, `native_decide`, `ofReduceBool`, `trustCompiler`,
  `unsafe`, `implemented_by`, `extern`, `csimp`, `opaque`, `decreasing_by` and `partial` (whole words, `#print
  axioms` lines excluded): **one hit, the word "sorry" in a docstring of `R12Defs` (l. 7).**
- **Other metaprogramming.** It is harmless:
  - three `Decidable` instances: `Adm` and `ArcOK` in `R12Defs` (frozen), `v2_decShape` in `R12V2Per`, each by
    `unfold; infer_instance` or decidable structure;
  - one `run_cmd` (the Expr probe of `R12CheckM3`).
  - There is no `macro`, `syntax`, `elab` or `attribute`.
- **`decide +kernel`.** About 590 uses, in the tables (`R12N1a*`, `R12N1b*`, `R12V2*`) and `R12Local`. This is
  kernel evaluation, not `native_decide`; nanoda re-checked all of them (§d).

## (c) The statements and the field

- **Textual comparison** (my `txtcmp.py`; statement = text from `theorem NAME` to the `:=` that opens the proof,
  `let`s skipped, comments removed, whitespace normalised). Of the 36 theorems of `R12Layer`, `R12Ends` and
  `R12Final`:
  - 35 are IDENTICAL, each defined in exactly one round-12 module, and no name is defined twice;
  - `count2` is defined nowhere;
  - the only primed name is `count2'`.
- **Expr comparison** (my `AuditR12.lean`, generated by `gen_aud12.py`; it imports `F12S.Remaining11`,
  `R12F7Field`, `R12K1Count` and `R12K5aScal`). The 36 are restated verbatim with the sketch's `open` line in
  `F12S.R12.Aud`, and each compiled `F12S.R12.<name>` is compared with its restatement:
  - **for all 35: alpha-equal true, strictly equal (`Expr.equal`, binder names and info) true, universe
    parameters equal true;**
  - `k1_count2_false`'s type is alpha- and strictly equal to `¬` (the frozen `count2`), so the negation proved is
    the negation of the frozen statement itself;
  - `count2'` (`AuditR12b`): its first 18 binders are equal to the frozen ones, then one extra binder
    `hBq : 0 ≤ Bq`. The rest, with that binder removed, is strictly equal to the frozen remainder, and does not
    mention `hBq`. So `count2'` is exactly the frozen statement with one added hypothesis.
- **The field.**
  - The body of `Remaining11.c12_39`'s type is closed and alpha- and strictly equal to the value of `Field39`.
  - `c12_39_R12`'s type is the constant `Field39`.
  - `example (R : Remaining11) : Field39 := R.c12_39` and `example : ∀ i, 58 ≤ i → NoTwoRun (9 * 2 ^ i + 1) :=
    c12_39_R12` elaborate.
  - `Remaining11` is the structure the design fixes and the one the builders' probe uses. The package after INT11
    (`Remaining16.lean` l. 70) has the same field text, `c12_39 : ∀ i, 58 ≤ i → NoTwoRun (9 * 2 ^ i + 1)`.
  - I did not import `Remaining16`: its olean exists only in the integration audit's tree, and I keep trees
    unmixed.
  - The builders' `R12CheckM3` probe log line agrees; my check is independent of it.

## (d) A second kernel

My driver `cmp.sh` uses the program's tools (`TOOLS/CMP`; lean4export `cd26dd8c`, nanoda_lib `7aa17cf6`, as
recorded in eventeo `~/research/cmp/TOOLS.txt`), with the same settings as round 11.
- **Export** of the closure of `c12_39_R12` from my `R12F7Field`, under the lock, at nice 10:
  - 11:08:30–11:09:07 UTC, exit 0, 37.0 s, peak 6,765 MiB;
  - 426 MB, 8,037,900 lines (sha256 `17322068…`).
- **nanoda**, 2 threads, nice 19, permitted axioms exactly the three (any other a hard error), Nat/String
  extensions on:
  - 11:09:13–11:10:17 UTC, exit 0, 64.4 s, peak 830 MiB;
  - **"Checked 54387 declarations with no errors"**;
  - it prints `theorem F12S.R12.c12_39_R12 : F12S.R12.Field39`, `Field39 := forall (i : Nat), LE.le (OfNat.ofNat 58)
    i → F12S.NoTwoRun (HAdd.hAdd (HMul.hMul (OfNat.ofNat 9) (HPow.hPow (OfNat.ofNat 2) i)) (OfNat.ofNat 1))`, and
    exactly the axioms `propext`, `Classical.choice`, `Quot.sound`.
- The export file was deleted afterwards; its hash is above.

## Point 1: the false frozen statement K1 `count2`

- **It is false as the sketch has it.**
  - At P = 1 every a₀ is divisible by P, so `h8` is empty and `Bq` is unconstrained.
  - With P = H₀ = S = R = 1, s = 1, `Zf = 0`, u₀ = z₀ = h₀ = 0 and Bq = −1, every hypothesis holds and the
    conclusion reads |cnt − Mm| ≤ −1, which is false.
  - For P ≥ 2, `h8` at a₀ = 1 forces Bq ≥ 0, and the statement holds by the Fourier argument.
  - I re-derived this myself. Lean's `k1_count2_false` proves exactly ¬(frozen `count2`) (Expr-equal, §c).
- **The written text is not false.** ND §4.3 states the bound with the explicit error "at most H₀√P SR", a
  nonnegative quantity, over P = 2^k. The freeze generalised it to an abstract `Bq` and lost the nonnegativity.
  The defect is the design's, not the text's.
- **My own slip in phase 1.**
  - I judged K1 TRUE ("routes" item 3 and the statements table), and the design's R-3 cites my derivation.
  - That derivation bounds the a₀ ≠ 0 terms by (Bq/P)·Σ over ALL a₀. Multiplying an upper bound by `Bq` assumes
    `Bq ≥ 0`, which I did not check.
  - The degenerate case P = 1, where there is no a₀ ≠ 0, was exactly the one I missed.
- **`count2'` says what the text's step needs.** It is the frozen statement plus `0 ≤ Bq`. `count_end` (in
  `R12K5End`, the only user) calls it with P = 2^kcnt ≥ 2^55 and Bq = H₀·√P, discharging `0 ≤ Bq` by positivity.
  That is the text's error term.
- **Nothing else uses the false statement or a consequence of it.** `count2` does not exist in any module; the
  only references to K1 are `count2'` (in `R12K5End`, `R12CheckL21`, `R12CheckL16`) and `k1_count2_false` (in
  `R12CheckL16`). Every other frozen statement is proved exactly as frozen (§c).
- **Verdict sentence.** The frozen K1 is false only at P = 1, a missing side condition of an inner statement. The
  round proves the text's statement in a form that carries the condition, and the final theorem is unaffected.
  For the record, K1 stays NOT DONE as frozen.

## Point 2: `k5a_scalars`

- **It has no frozen counterpart. Compared with A.2 (a)–(e) and ND §4.1 line by line, it is the same quantities
  with the same ranges, and nothing is weakened.**
  - Ranges: 58 ≤ i, d ∈ {1, 8, 9}, (q, t) ∈ `NonCube d`.
  - Definitions: m = 9·2^i, g = 1, 4, 9, l = `lstr d`, λ = `lamc d`, P = 2^`kcnt d i`, N₀ = m/g (exact),
    H₀ = `H0c P`, S = `Scn P`, R = `Rcn P`, E = `E39 m`.
  - (a) max(0, (g·gcd(q, d/g)/q − .08·d·t/q)/2) + d·t/m < .69;
  - (b) d·t·λ·H₀/m ≤ .0071;
  - (c) .29·N₀ − 8 > 4lR;
  - (d) E − 7 − 2qλH₀ ≥ .08m;
  - (e) l(2S + 2) ≤ E − 3;
  - all in ℚ, strict or non-strict as in A.2.
  - These are ND's |δ(0)| bound, the variation ≤ .0071, the arc (7) longer than 4lR, the interval of length .08m
    for k₀ ("E − 7 − 2qλH₀ ≥ .08m"), and the fit of p = p₀ + lh in the window ("l(2S + 2) ≤ E − 3").
- **Use.** `count_setup` obtains all five from `k5a_scalars` and passes them to `k5a_core`. My `AuditR12c`
  confirms in the compiled proof term of `k5a_core` that **each of `sa`, `sb`, `sc`, `sd`, `se` occurs**:
  - (a) with (d) bounds |Δ₀| = m²|δ(0)| < .69m², the choice of k₀ and C;
  - (b) bounds the drift D₁ ≤ .0071m²;
  - (c) gives the room of the arc (7);
  - (e) puts the square addresses in the window.
  - These are the uses ND §4.1 makes of the five inequalities.

## Point 3: `ArcOK` and V3 `arc_hit`

- **`ArcOK` is unchanged.** `R12Defs` is byte-identical to the sketch.
- **`arc_hit` is the frozen statement** (Expr-equal, §c), proved with standard axioms and re-checked by nanoda.
- **The route differs from ND §5; the statement does not.**
  - The labels come from `digit`/`square_eq` directly, not via `lemmaA`.
  - The walk stops at the first index j with σΨ(j) ≥ τ, bounded by `v3_jbound`, instead of running ⌊2√m/R⌋
    steps.
  - The hit is within m/500 of the midpoint instead of .001m. With intervals longer than .01 this leaves margins
    ≥ .003, as the text's.
- **Verdict sentence.** Since the theorem proved is the frozen `arc_hit`, the deviation changes only the route.
  The text's step "w/m within .001 of the midpoint" is replaced by an equivalent bound with a different constant
  inside a proof the kernel accepted twice.

## Point 4: every raised option (R2)

12 `set_option` lines in the 89 files. The two in `R12Local` are file-level; the other ten are scoped by `in` to
the one declaration named.

| file | line | option | value | covers |
|---|---|---|---|---|
| `R12Local` | 14 | `maxRecDepth` | 10,000 | the rest of `R12Local` (`test`, `last`, `obstruction`) |
| `R12Local` | 15 | `maxHeartbeats` | 10,000,000 | the same |
| `R12K5aScal` | 48 | `maxHeartbeats` | 1,000,000 | `k5a_d1` |
| `R12K5aScal` | 93 | `maxHeartbeats` | 1,000,000 | `k5a_d8` |
| `R12K5aScal` | 140 | `maxHeartbeats` | 1,000,000 | `k5a_d9` |
| `R12K5aSetup` | 16 | `maxHeartbeats` | 1,000,000 | `k5a_core` |
| `R12K5aSetup` | 264 | `maxHeartbeats` | 1,000,000 | `count_setup` |
| `R12K5aLem` | 455 | `maxHeartbeats` | 1,000,000 | `k5a_match` |
| `R12K5End` | 54 | `maxHeartbeats` | 1,000,000 | `count_end` |
| `R12K2Quad` | 49 | `maxHeartbeats` | 400,000 | `k2_core` |
| `R12K4Sep` | 150 | `maxHeartbeats` | 400,000 | `sep_noncube` |
| `R12V3Hit` | 13 | `maxHeartbeats` | 4,000,000 | `arc_hit` |

- **`R12Local`.** Its two options are the contributed file's own, present byte for byte in the design's copy.
  File-level options do not carry over to modules that import the file; no other module inherits them.
- **What the builders' notes say.**
  - Builders 1 and 2 raised none, as they say (my grep confirms: none in their files).
  - Builder 4 names its one (`arc_hit`).
  - **Builder 3's notes name only the three in `R12K5aScal`.** Builder 3's other six are unnamed: `R12K5aSetup`
    ×2, `R12K5aLem`, `R12K5End`, `R12K2Quad`, `R12K4Sep`. The one on `count_end` (`R12K5End` l. 54) is also
    missing from the director's list.
- All 12 are finite resource limits. None disables a check, and no linter option is set.

## Point 5: the deviations the builders name, and the earlier rounds

Each is inside a proof whose statement is Expr-identical to the frozen one, with clean axioms and a second
kernel's acceptance. So **none changes what is proved**; the judgement is about the route only.
- **C4 and C5 compute r = m/gcd(hX, m) instead of ℓ/e₀.** It is the same number (h/m = p/ℓ in lowest terms, so
  hX/m = pX/ℓ has denominator ℓ/gcd(ℓ, X) = ℓ/e₀): no change.
- **C5 uses the grid's e, r, N directly.** These are the text's values at h = jm/K (verified in phase 1 for
  d = 1, 8, 9): no change.
- **L5 (`R12S2Seg`) imports round 11's `R11M2Cross`, and through it `R11M1Seg7` and `R11M1Quad`.** This is the
  design's §3.5 "DONE" column. Those modules are round 11's, audited from empty in `r11-work/AUDIT-R11.md`
  phase 2 with equal sources: no change.
- **L8 (`R12C1Cert`) imports round 11's `R11Y1Cert` (`cert_cross`).** You had not listed this import. It is the
  same §3.5 column and the same audit: no change.
- **L4 restates round 8's `pair_X_eq` and `pair_Fmid_quad` as `s1_X_eq`, `s1_quad`.** They are proved inside
  `R12S1Seg` (rebuilt here), not assumed: no change.
- **L14 (`R12C6Five`) imports `R12C5Odd`** for helpers. The graph is acyclic: no change.
- **L28 (`R12F4Int`) still uses `c7_pairs` with `five`, not `pairs`.** `pairs` is defined as exactly that
  application, so the content is the same: no change.
- **L16 and L18 import round 10's `R10X6LemR` and `R10E4Mass`; L20 imports `R10E4Dig` and `R10E4Choice`.** These
  are audited round-10 modules (`r10-work/AUDIT-R10.md` phase 2; sources equal): no change.
- **L17 (`R12K2Quad`) imports `R12G3Quad`.** That is the design's route: no change.
- **K3's weaker sine bound.**
  - The route uses ‖K‖·(2|ν|)² ≤ P², so the error is P²(R + S)/402², in place of the text's (3.14·200)² form.
  - I recomputed M ≥ .06 − .1/(402²·.0016·.06) = .05355 > .05, margin .0036 against the text's .0074.
  - A different constant, still closing: no change.
- **V2 (`R12V2Per`) imports `R12V3Lem`.** It uses only the named fields of `arcLen`; `R12V3Lem` imports only
  `R12Defs`, so there is no cycle: no change.
- **Deleted timing and probe modules.** No source imports a module that is not among the 89 or in the earlier
  trees (my `order.py` lists every external import; none is an `R12` name). So nothing deleted is still imported.
- **Also, not a deviation but a route note: N1a and N1b.**
  - Each N1b table entry is a `decide +kernel` of `S5q d q t₀ < 44/100`, with t₀ taken from the designer's file;
    a wrong t₀ would fail.
  - N1a reaches the 3·10⁻⁹ precision of phase 1's D4 with `LayerSin`'s π to 10⁻²⁰ and a new lower bound of sin.

**Earlier rounds** (direct imports outside round 12, from my import list):
- round 10: `R10Defs`, `R10X2Median`, `R10X3Gauss`, `R10X6LemR`, `R10E4Mass`, `R10E4Dig`, `R10E4Choice`;
- round 8 and the package: `R8SMiddle`, `R8SFinal`, `F12S.Next.C0`, `F12S.PropV`, `F12S.C70.Bridge`, `Windows`,
  `Labels`, `F12S.Remaining11` (only in `R12CheckM3`);
- round 9's `LayerSin` (compiled here from the package source);
- round 11: `R11Y1Cert`, `R11M2Cross` (with `R11M1Seg7`, `R11M1Quad`, `R11Defs`);
- Mathlib files: `Data.Int.ModEq`, `Tactic.Linarith`/`Ring`/`LinearCombination`/`Positivity` (the contributed
  files).

**Round 11 is audited as a stand-alone theorem and NOT integrated** (`r11-work/AUDIT-R11.md` phase 2: VERIFIED
WITH RESERVATIONS). Round 12 uses four of its modules as proved lemmas; it does not use the field `c12_34`.

## (e) What the theorem rests on that is not audited here, and what is not covered

**Rests on, audited elsewhere or trusted:**
- the round-8 tree (the package below `Remaining11`, Lumen, R8S): `r8-work/AUDIT-R8.md` phase 2;
- the round-10 modules: `r10-work/AUDIT-R10.md` phase 2;
- the round-11 modules: `r11-work/AUDIT-R11.md` phase 2;
- Mathlib and the conjectures' author's package: the pinned builds on `leanpath.txt`, not audited (as in every
  round);
- Lean's kernel, cross-checked by nanoda for this closure.

**Not covered:**
- line-by-line reading of the proof bodies (sampled at the call sites named above: `k5a_core`'s use of the
  scalars, `count2'` in `count_end`, `cert_cross` in C1, the round-11 modules in S2, the walk in V3);
- rebuilding rounds 8, 10, 11, Mathlib and the author's package;
- the builders' own comparison scripts (not used; mine replace them);
- elaboration with `autoImplicit=false` (all statements are strictly Expr-equal to the sketch);
- whether the README wording after an integration would be correct (no integration was done).

**Wording.** The notes and sources never call this a Lean proof of conjecture 12; `R12F7Field` l. 12 and
`NOTES-4.md` l. 10 deny it. No model name appears in sources or notes except line 1 of the two contributed
copies, the director's decision. README wording after a future integration, as the brief fixes it: "proved in
Lean from its written proof (nine-dyadic, with XII5 Lemmas 1–8, XII8 §0 and Lemma 3, and the contributed
`Half.lean`, `Local.lean`)". The integration notes should add R1 (K1 as `count2'`) and the routes of §5.

## Rule log (phase 2)

- **Phase 1, my slip.** K1 judged TRUE (Point 1 above).
- **Phase 2, small slips.**
  - One `sleep 2` inside the ssh call that started the chain.
  - Two incidental looks at `run.log` (10:44 UTC) while doing source comparisons.
  - No other status looks.
- **ivory.** Short scripts only (`order.py`, `txtcmp.py`, `gen_aud12.py`, table summaries; each under a second, at
  nice 19 with a timeout, load read first at 0.14). Two inline edits of my own generator ran without the
  wrapper (milliseconds). Nothing under `/tmp` or `/dev/shm`.
- **eventeo.**
  - Compiles only in my tree and only under the lock, never `lake`.
  - The export, under the lock, deleted afterwards.
  - The hold file was removed at 11:11 UTC, after confirming that no process of mine ran.
  - `keep-up.f12s-r6` untouched; the off script not run.
- **Nothing runs. Not done.** Nothing of mine runs. Nothing pushed, posted or sent.
