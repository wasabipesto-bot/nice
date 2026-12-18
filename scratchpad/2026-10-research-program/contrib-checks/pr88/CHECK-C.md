# Referee C (third reading): the chain at 10⁹ (pull requests 84, 88, 90 with the reduction C12.59)

Written 2026-12-18. I started at about 19:10 UTC (`FIRST.md` is stamped 19:16) and finished at 19:42 UTC (`date -u`).

Working files are in `contrib-checks/pr88/C/`:
- `FIRST.md`, written before I read the proofs.
- Scripts: `iv.py`, `twolifts.py`, `spaced.py`, `mygrid.py`, `controls.py`, `controls2.py`, `sqcube.c`.
- Outputs: `*.out`.

How I ran them:
- Everything ran on the M4 in `~/claude/contrib-check-pr88-c/`, at most one process at a time, under `nice -n 19`.
- The scripts use the Python standard library, plus one small C file compiled there with `cc -O2`.
- On ivory I only did syntax checks, text edits and one sub-second check of the π bracket.
- Nothing was written under `/tmp`. Contributed programs were read but not run or copied. Nothing was compiled in Lean.
- I read the A and B reports of 84–90 only after sections 1–3 were settled.

## Verdict

**THE CHAIN AT 10⁹ HOLDS AS RECORDED.**

Both decisive ledgers check out:
- I recomputed both in my own directed-rounding arithmetic (Decimal, outward rounding, π from 50 digits checked against Machin, sine by Taylor series with remainder).
- Every comparison holds.
- My two-lifts cap rounds and my spaced-lifts grid give the same direction lists and the same outcome counts as the texts.

Every leaf of the case tree closes at m ≥ 10⁹ with its hypotheses met. The exact digit controls at three real moduli found no counterexample. I found no gap.

**Statement that may be recorded.** *For every base b with m = b − 1 ≥ 10⁹ there is no nice two-run number.*

Inputs, each with the range in which it is used:
- **Reduction to a long digit.** [C12] (XII2 §0) and XII5 §0, for any m.
- **5 | m or m ≡ 2 (mod 4).** XII14 Proposition V, for any m.
- **m ≥ 9·10¹².** C12.55.
- **10⁹ ≤ m < 9·10¹² with 5 ∤ m and m ≢ 2 (mod 4).** C12.59, which needs m > 16,000,000. Its inputs are those listed in `pr76/CHECK-C.md`: C12.56, C12.57 and the whole-base rows. Its hypothesis is supplied by two results:
  - **two-lifts (PR 88), units.** It holds for every m ≥ 10⁹ with no congruence condition. It uses:
    - XII15 Lemma T for x = ±1;
    - **unit-arcs (PR 84)** for x = ±1 + j·m/H with 2 ≤ H ≤ 24, H | m and gcd(j, H) = 1. Its size condition 2048(H² + 2)² is at most 684,204,032 < 10⁹;
    - its own §4 for x ≡ ±2 (mod m/H) with H ≤ 8.
  - **spaced-lifts (PR 90) (i), non-units.** It holds for m ≥ 10⁹ with 5 ∤ m and m ≢ 2 (mod 4).
- **Cited statements, none with a size condition beyond m > 440 and E ≥ 8:**
  - XII15 Lemmas A, B, C (with [X5.7]), D, E, F(ii), G, H and T, and Corollary A;
  - the constructions of XII15 Propositions 1 and 2;
  - the rank lemma of `divisor-ranks` §1, recorded with C12.54.

I did not re-derive PR 84's proof. I take it from its two reports (both PROVED AS STATED); what I checked here is its form and range at each place it is used.

## 1. The two ledgers in my own exact and interval arithmetic

All figures are in millionths unless they are ratios. An interval [lo, hi] for a ratio means:
- lo uses truncated sums, rounded down, with no tails or corrections;
- hi uses every rigorous tail and correction, rounded up.

The exact value of the ledger expression lies between the two.

### two-lifts (`twolifts.out`)

**§2, the cap rounds** (w = .07, h = .029999):
- Origin w(2a² − Y₀): 11,666.7.
- C: [881.6, 885.1]. The text gives 886.
- Bound (5): ≤ 8,518. The text gives 6,777. The difference is that I counted the central block 1 ≤ |j| ≤ 16 as two blocks of 16, which is also valid. The text uses it as one block of diameter 32 (spread ≤ 32, so 32³/4 is right); that is legitimate, and mine is merely cruder.
- Rounds with my cruder (5): 29 directions (D² = 756), then 12 (72), then 11 (36), then 10 (36), then stable. The final μ is ≥ 10,037.4; the text gives 10,037.
- **The final caps are identical to the text:** (1, N) for N = 1…9 capped at 24, 16, 12, 8, 6, 4, 3, 2, 1, plus (2, 1) at r = 1.

**§3, all 354 phase cases** (Σφ(r) per direction), with w = .08499 and h = .015009:

| (L, N) | cases | worst (r, u₀) | ratio |
|---|---:|---|---|
| (1, 1) | 180 | (1, 0) | **[0.980007, 0.984061]** |
| (1, 9) | 1 | (1, 0) | [0.943048, 0.945771] |
| (1, 2) | 80 | (1, 0) | [0.901730, 0.904548] |
| (1, 3) | 46 | (1, 0) | [0.823921, 0.826456] |
| (1, 4) | 22 | (5, 2) | [0.766904, 0.771020] |
| (1, 5) | 12 | (1, 0) | [0.67291, 0.67538] |
| (1, 6) | 6 | (1, 0) | [0.59130, 0.59382] |
| (1, 7) | 4 | (1, 0) | [0.48965, 0.49223] |
| (1, 8) | 2 | (1, 0) | [0.39103, 0.39368] |
| (2, 1) | 1 | (1, 0) | [0.06410, 0.06618] |

The worst ratio is at least 1.59 % from failing (author: .989243 as an upper bound).

**§4, the eight ±2 progression bounds:**
- The plateau conditions p − c₀ > (1 − αt)₊/(2Q) + t/(2M) + ν + 2/M hold in exact rationals. The slack is 9.96·10⁻⁶ to 9.99·10⁻⁶: thin by design, but an exact strict inequality.
- The projection costs against w − p/4:

| Q | cost | margin | ratio |
|---|---|---:|---:|
| 1 | [.022686, .022961] | .029496 | ≤ .7784 |
| 2 to 8 | [.016411, .027368] | .042996 | ≤ .6365 |

**Formulas checked as I wrote them:**
- The shift identity (3) and Y_l ≤ Y/l², by integrating by parts myself.
- (8), including the half-shift for even d and δ ≥ |t|/(σm).
- (9) ⇒ t² ≥ Δ for both signs of n, needing Δ > 0.
- The zero case and `recover`.
- The H₁ replacement (1 + .53kL)/M.
- The k > 32 and |j| > R₀ tails.
- The tails for L > 32 and N > 32 in §2.
- The §4 off-line bound. m | s₂Q²(4i + 4jR) multiplied by H/Q gives m | s₂QH(4i + 4jR). With m | H(4R − 1) this gives m | s₂QH(4i + j), and QH | H² because Q | H.

### spaced-lifts (`spaced.out`, `mygrid.out`)

**§2, the five tent rows.** Main 20,000; loss / common / (5) / final μ / D², with the text's values in parentheses:

| g | loss | common | (5) | final μ | D² |
|---|---|---|---|---|---|
| 3 | 980.8 (981) | 630.5 (631) | 8,575 (8,577) | 17,216.2 (17,216) | 44 |
| 4 | 1,491.0 (1,492) | 587.3 (588) | 11,515 | 15,793.3 | 70 |
| 7 | 1,861.4 | 475.1 | 10,800 | 16,103.8 | 72 |
| 8 | 2,265.6 | 464.8 | 10,107 | 15,789.4 | 66 |
| 9 | 2,732.2 | 540.4 | 12,482 | 14,270.5 | 64 |

The caps are identical to the text; for example g = 3 gives (1,1,44), (1,2,15), (1,3,4), (1,6,1) and (2,1,2).

**§3, projection.** λ ≥ .033392 for g = 3, 4 and ≥ .027194 for g = 7, 8, 9. Worst ratio of cost to margin (always L = N = 1):

| g | ratio | margin | cost | translate maximised at |
|---|---:|---:|---:|---|
| 3 | **≤ 0.90295** | 3,305.7 | 2,984.9 | r = 42 |
| 4 | ≤ 0.82675 | | | r = 70 |
| 7 | ≤ 0.73338 | | | |
| 8 | ≤ 0.56852 | | | |
| 9 | ≤ 0.71950 | | | |

For g = 3, 4 the translate bound uses the common offset (10), which I derived myself:
- G_i = s·gcd(r, A + Ci) with gcd(A, h₀/s) = 1 and gcd(r, A, C) = 1;
- this gives d_i | i − b₀ with b₀ = −zA.

**§4, the bridge.**
- Number of combinations: 7,920 + 11,800 = **19,720**. Every one satisfies d₊g²r(L³t² + N³gQ²) < M.
- Equalities: 8 and 28. Their resonant means are ≥ .038421 and ≥ .037477, against λ ≤ .033392.
- The side bound Q²/T₀² + 2/(π²A₁10⁶) < 10⁻⁵ holds.
- I re-derived (11), including the step from q² to B₁² (gcd(q², m) | gcd(q, m)²).

**§5, the grid, all 2,826 triples** (my own implementation of the text's tests). The counts match the text's table exactly:

| g | triples | outcome |
|---|---:|---|
| 3 | 416 | 415 by (11), 1 class |
| 4 | 640 | 315 by (12), 318 by (11), 1 projection, 1 parity, 3 classes, 2 open |
| 7 | 420 | 418 by (12), 1 by (11), 1 class |
| 8 | 360 | 359 by (12), 1 class |
| 9 | 990 | 981 by (12), 4 by (11), 5 classes |

- The two open g = 4 triples are exactly (4,1,6), left unrestricted, and (4,3,6), left with only (1,1) at r = 1. This is the hand-off to §6.
- For (4,2,2) I checked the parity obstruction mod 16.

**§6, the four last lines:**

| line | ratio | margin | cost | remark |
|---|---:|---:|---:|---|
| Q = 3, d = 4 | **≤ 0.91853** | 55,000 | ≤ 50,519 | |
| Q = 3, d = 8 | ≤ 0.67932 | | | |
| Q = 1, d = 4 | ≤ 0.87453 | | | μ ≥ 2,666; 34 directions survive (12), the largest d·16·r(36L³ + 4N³) is 48,222,208 < M |
| Q = 1, d = 8 | ≤ 0.75012 | | | 19 survive; the largest is 23,715,840 |

The tightest analytic line of 90 is §3 at g = 3 (9.7 % margin).

## 2. The chain at m ≥ 10⁹, leaf by leaf

**Leaves that do not depend on the threshold.** I took these from `pr72/CHECK-C.md` and `pr76/CHECK-C.md`:
- Proposition V, for any m.
- The reduction to a long digit: [C12] gives u + v = ⌈b/5⌉, so one end is ≥ ⌈m/10⌉. The digits 0 and m are excluded by XII5 §0.
- C12.55 from 9·10¹².
- The logic of C12.59, its exception shapes and the thresholds of its whole-base rows. These all lie below 1.6·10⁷, so they hold a fortiori at 10⁹.

**Leaf 1: x is a unit, m ≥ 10⁹, any m.**
- **Both lifts on the full cube window.** B(z) > 0 forces z ∈ (1/M, 1 − 1/M), which is Lemma A(ii) because 1/M ≥ 1/m > 1/b. B(z + A − j) > 0 forces 0 < z + t < 1 with t = A − j, which is Lemma A(i). U(Rj/m) > 0 puts the address strictly inside the arc of Lemma B(d), because .099999 < .1 − 5/M. Lemma B(b) then forbids the equality that Lemma A gives. So every summand vanishes, for both admissible j, at both ends.
- **The Fejér window.** 2T − 1 ≤ E − 6 fits at both ends.
- **Small coordinates.** §§2–3 leave x ≡ Z (mod m/H) with H ≤ 24 for c = 1 and H ≤ 8 for c = 2; L = 1, N = c² and n = −c².
  - For H = 1, Lemma T (m ≥ 9).
  - For 2 ≤ H ≤ 24, H = m/gcd(m, x − Z) gives x = Z + j·m/H with gcd(j, H) = 1 and 1 ≤ j < H, a unit in [1, m − 1]. This is exactly PR 84's hypothesis, and its size condition holds at every H ≤ 24.
  - For c = 2 there is Q | H ≤ 8 with QX = mA₀ + QZ³ and gcd(Q, A₀) = 1. Proposition 2's construction applies with T₂ = ⌊mρ/Q⌋ (ν = 8ρ, so ν/u = ρ/Q). The projection is on (1, −4); its margin is w − p/4 because the support of U is shorter than 1/4.
- **No congruence on m is used anywhere** (Lemmas A, B, C, D(iii) with Q = g = d = 1, T, and PR 84). So "no unit digit has a long end" holds for every m ≥ 10⁹, including 5 | m and m ≡ 2 (mod 4).

**Leaf 2: x is a non-unit, 5 ∤ m, m ≢ 2 (mod 4).**
- g ≤ 10 by Lemma B(c), and g ∈ {3, 4, 7, 8, 9} (I re-derived this). d₊ and the step of t come from Lemma G.
- With g ≥ 3 at most one spaced lift contributes. The Fourier normalisation (7) is (1/g)·Σ over g translates of the identity (3).
- The loss term needs the supposition ‖jβ‖ > t₀/m for j ≤ Q₀. Its tail is 2g³/(3π⁴a²Q₀³).
- Axes are never small, because r(i, 0) ≥ Z/|i| and r(0, j) ≥ Z/|j| with R a unit mod Z. So no size condition of the kind in Lemma D(iii) is needed.
- The logic §2 → §3 → §4 holds: a resonance in the larger box but not in the smaller one is excluded by (11) plus λ′. Then §5 runs over the smaller box, and §6 handles the two hard rows.
- In §6, e₋ = 3d for Q = 3 is right: 3 | m because B₁ = gcd(Q, m) = 3, and 3 ∤ x because g = 4.
- The eleven triples (g, Q, t) are exactly C12.54(b)'s eleven classes (g; Q; g·t), with gcd(Q, A) = 1. These are the classes that C12.59 requires.

**Leaf 3.** For 10⁹ ≤ m < 9·10¹², Leaves 1 and 2 give the hypothesis of C12.59, so the base is closed. For m ≥ 9·10¹², C12.55 closes it. Every cell of the tree lands in exactly one input at the threshold used.

## 3. Controls from the definitions

Digits come from exact long division: b-adic for the low ends, real for the high ends. I validated them against brute-force expansions on 3,274 digits. The ends J and K are computed exactly up to the first repeated forced value, capped at 4·10⁶ positions.

The three moduli are m₁ = 4·400,000,043 = 1,600,000,172, m₂ = 1008·5,000,081 = 5,040,081,648 and m₃ = 9,100,000,037 (prime).

**Units** (`controls.out`; counts are of digits, each tested at both ends):
- 8 near ±1 or ±2 modulo m/h at m₁;
- 98 at m₂, with every h | m₂ up to 24 and up to 6 reduced j each;
- 4 at m₃;
- 180 with x³ ≡ τ, |τ| ≤ 60, at m₁ and m₃;
- 180 random.

The longest unit end is 0.000055·m. Every one is < ⌈m/10⌉ and none is unresolved.

**Non-units at m₁ = 4P, the rows (4, Q, t) with Q ≤ 3 and t ≤ 16, including (4,1,6) and its neighbours** (`controls2.out`):
- 30 digits outside the classes (classified by their primitive relation). Thirteen of their ends repeat only after 4·10⁶ positions.
- For those I certified a square–cube collision with `sqcube.c`. Its digit generators were validated on 28,800 lines against my streaming code, and its collision bounds were checked to lie above the exact ends on 20 random digits.
- **Every non-class end is < ⌈m/10⌉.** The largest certified bound is 0.0649·m, the low end of the (4,1,6) digit x = 1,382,832,138. The next is 0.0622·m in (4,1,8).
- The class digit m − 2 (4P is an exception shape of C12.57) has no collision up to ⌈m/10⌉, as expected.

## Against the earlier reports

I read these after the sections above.

**PR 88.**
- A's ratios agree with mine. For example (1, 1) is [0.98353, 0.98377] in A and [0.98001, 0.98406] here; my interval is wider because my lower ends omit the corrections and my K bound is cruder.
- A's caps and phase counts are identical to mine.
- B's note that "m | s₂H²(4i + j)" needs an argument: my multiplication by H/Q gives it directly.

**PR 90.**
- A's tightest line, 0.90296, agrees with mine (0.90295). A's grid reproduction agrees with mine.
- B's longest end outside the classes, 0.0761·m in (4,1,6), is the row my control also found longest.

**PR 84.** Both reports are PROVED AS STATED. No disagreement anywhere.

**One addition here:** both ledgers have now been recomputed in exact or interval arithmetic by two independent codes. The grid of 90 had been redone only by A; now it has been redone twice.

## Not checked

- PR 84's proof itself (only its statement, size condition and use) and `Arcs.lean`.
- No Lean file was compiled.
- The m below which each ledger fails (A reports 6.25·10⁸ for 88 and 8.64·10⁸ for 90).
- The whole-base rows behind C12.59, beyond their ranges.
- The proofs of XII15 Lemmas A–H. I re-read them as far as they are used here and took them from their readings.
- The exact first collision of the thirteen slow non-class ends. I have upper bounds only, all < m/10.
- Fewer near-±1/±2 units at m₁ and m₃ than "a few hundred", since those moduli have few small divisors.

## Rule breaches of my own

- One `sleep 1` in a foreground ivory command, used for polling. I avoided it afterwards.
- `python3 -I` drops the script directory from the path, so on the M4 the scripts ran with `-s -E` instead.
