# XII-15 reading B: Theorem S (uniform classification of long ends), independent referee report (2026-12-16)

Statement-first notes: `readB/FIRST.md` (written before reading §2–§13). Own code: `readB/` (`ends.py`, `ends.c`,
`classify.py`, `ledgerB.py`, `grid2.c`, `run_ledger1.py`, `run_ledger2.py`, `table.py`, `lemtests.py`, `lemU.py`,
`edigits.py`, `e_complete.py`, `suff.py`); outputs `readB/*.out` and the transcripts quoted below. No code of the
prover was run or reused; I looked at the prover's `tests/ledger_lib.py` once, after my own ledger was finished, only
to see which d_max it uses for g = 11–13 (the same as mine).

## Verdicts

- **(a) non-unit digits, m ≥ 10¹⁶: PROVED AS STATED.** I found no gap. Every lemma was read line by line, its hidden
  hypotheses checked for arbitrary m, the small instances tested exactly, and every ledger line used by (a) re-derived
  with my own code (all pass-2 cases individually, not by ranges). Two slips in the text (below) change no number
  that matters.
- **(b) unit digits, m ≥ 2·10¹⁷: PROVED AS STATED.** The chain pass 1 → pass 2 → Proposition 3 (cube pairs) →
  Propositions 4, 5 → the arithmetic of 5′ → Proposition 6 (sweep + table) is complete. I recomputed the whole table
  (all 17,656 classes, not only a tenth: least measure 41/810, 0 failures), verified Lemma U on real bases, checked
  the arithmetic of 5′ exhaustively for m ≤ 6,000, and found the predicted square–cube collision for every digit of
  𝔈(m) at 17 bases between 10⁹ and 10¹³.
- **(c) Theorem S′, bar 3m/40, non-unit digits, m ≥ 10²⁰: PROVED, WITH ONE CHANGE TO THE WRITE-UP** (no change to the
  statement). §13.2 derives it by substitution and does not restate the propositions. I checked that 1/10 enters
  only where §13.2 says (Lemma B(c)(d): E = ⌈αm⌉, arc length (E − 5)/M ≥ g(α − 5/m); Proposition 1: T = ⌊(E − 5)/2⌋;
  Proposition 2: α₁ = α − 2ρ − 9/m; the conclusion 2Q + u ≤ ⌊1/α⌋), and I re-ran its whole ledger with my own code
  (pass 1 g = 2–13, pass 2 all 2Q + u ≥ 14 cases for g = 2–13, Q ≤ 80, u ≤ 400 individually, Proposition 7 on the
  68 classes). Everything holds. **The change:** Lemma G states d_max(g) only for g ≤ 10; (c) also needs
  **d_max(11) = 11, d_max(12) = 24, d_max(13) = 13** (same proof). Two admissibility conditions are tight at g = 13
  and should be written: ι·g = 13(3/40 − 5/m) < 1 for the trapezoid U (0.975), and a₀g = 0.338 < 1 for the lift.
  With these written, (c) is proved to the same standard as (a).

## The counterexample hunt (statement level; the thresholds are far above computable m)

1. **The data file is not "every end ≥ m/10 for bases ≤ 10⁶".** `XII11/data/elines_1001_1e6.txt` comes from
   `XII6/bridge.c`, whose `do_base` returns at once for b ≡ 1 (mod 5): **every base with 5 | m is missing.** So the
   data say nothing about g ∈ {5, 10} or about unit digits of 5 | m. I filled this myself (below). Within the file
   (first column = b; confirmed by recomputing ends exactly), my classification of all 80,025 lines: g ∈ {3, 4, 9}
   only; no unit digit; every line satisfies (S); all but four lie in the 15 classes; the four are (3; 1; 18) at
   m = 1,293 and (4; 1; 24) at m = 1,756, 1,864, 1,964 (as the prover says). Classes that occur: (3; 1; 9) 2,672,
   (4; 1; 8) 74,115, (4; 1; 16) 2,116, (4; 2; 16) 1, (9; 1; 27) 44, (9; 2; 27) 1,073. Never: the other nine.
2. **Bases with 5 | m (own exact ends from the definitions, C, validated against a Python transcription on 80,888
   digits and against the data file):** all digits of every m ≡ 0 (mod 5), 1,000 ≤ m ≤ 9,995 (1,800 bases): 5 long
   ends, all g = 5, all in class **(5; 1; 25)** (m = 1,130, 1,255, 1,790, 2,045, 2,560) — so (5; 1; 25) is not empty;
   no unit digit, no g = 10. All digits of m = 720,720, 390,625, 255,255, 999,910, 540,000: no long end.
3. **g = 10 (the one value of g that the square period alone does not exclude: M + 1 = m/10 + 1 ≥ ⌈m/10⌉):** every
   digit with g = 10 of every m ≡ 10 (mod 20), 25 ∤ m, 1,010 ≤ m ≤ 70,000: no long end (largest ends are a few
   dozen at m ≈ 10³). In the proof g = 10 is excluded only by the pass-2 lines (u ≥ 10 forces 2Q + u ≥ 12); my grid
   confirms every g = 10 case at 10¹⁶ (worst rhs/π₋ = 0.014).
4. **Sharpness (necessary, far from sufficient):** at 15 adversarial bases ≈ 10⁵ (G·P for G ∈ {2, …, 9, 12, 16, 27},
   2¹⁸, 3¹¹, 2⁶·3⁷, 432,432) the 15 classes contain only O(divisor-count) digits per base (346 in all) and 5 of them
   have a long end ((3; 1; 9) 1/2, (4; 1; 8) 2/74, (9; 1; 27) 2/90). (2; 1; 8), (2; 4; 4), (5; 1; 25), (6; 1; 36),
   (7; 1; 49), (8; 1; 64), (9; 1; 54), (9; 2; 54) members exist and had no long end there.
5. **Unit digits:** the digits of 𝔈(m) — exact ends from the definitions at 80 bases from 10⁶ to 7.4·10⁸ (730
   digits): largest end 2.64·√m, none long. Predicted collision (cube position k in the window, square address in 𝒜,
   both digits recomputed from the definitions by modular powers) for every 𝔈-digit and both ends at 6 bases in
   [10⁹, 10¹⁰], 3 in [10¹², 10¹³], 3 bases ≡ 0 (mod 108) in [10¹¹, 10¹²] (all 18 digits present) and 5 with 3 ‖ m:
   always found, largest |k|/√(2m) = 0.79 (bound in Proposition 6: 1 + O(m^(−1/2))).

**Outcome: no counterexample, no warning trend.** The statement survives every test I could run.

## Hidden hypotheses examined (and found satisfied or stated)

- **Lemma A** (digits enter only here): the two boundary zones are both inside ‖z′‖ < 1/b, as claimed; holds for every
  m, g (R exists since gcd(s/g, M) = 1). Exact test: 20,192 lifts with (i), (ii) on 165 moduli (random < 4,000 and
  720, 840, 1260, 2520, 2¹⁰, 3⁶, 5⁴, 7³, 2310, 1080, 1458, 3888, 100, 250, 980), both ends, both j and j + M: 0 failures.
- **Lemma B:** K ≥ E ≥ 8 is needed so that the convention K ≥ 7 is not what makes K ≥ E (stated). z₂ ≤ 1, z₃ ≤ 2 hold.
- **Lemma C / [X5.7]:** the Gauss expansion with the half shift η is correct for every r (I read the proof: |rc_t|²
  by squaring with the r-periodic function e(ψ(k) − ηk/r); no Gauss sum is evaluated; r ≡ 2 mod 4 and 4 | r are
  harmless). The bound is uniform in the linear coefficient, which is all that the lift needs.
- **Lemma D:** (i) the Q² (not Q⁴) is right: m | r r′ Q² X det, then divide by d. (iii) the case "no small vector"
  is handled (v₀ = (1, 1), any line with l₀n₀ ≠ 0 works since all vectors are then bounded by Corollary D); the axis
  exclusion needs m ≥ Q²·max(d, g⁴/d), stated and ≤ 3.6·10⁷ (1.4·10⁷·4 at the bar 3/40). Brute force on 1,440
  (m, x, Q) triples, |l|, |n| ≤ 30: small vectors always collinear, never on an axis when the hypothesis holds.
- **Lemma E (projection):** the weight is ∫₀¹ of U(V − l₀u)(1 − P(y + n₀u)) ≥ 0, a genuine positive average of full
  mass because l₀, n₀ are non-zero integers; the refined bound for |l₀| = 1 (period count) is correct.
- **Lemma F (the lift's linear phases "cost nothing"):** Λ(f)e(λf̃) has coefficients a₀ sinc²(a₀(j − λ)) ≥ 0 summing
  to Λ(0) = 1, so the off-line error is a convex combination of Lemma-C bounds; the block argument for Λ₋ is right
  (I re-derived (π²/6)a₀e₁² and (1/(3a₀Q₁²))(1 + (π²/4)e₁²)). Λ₋ = 0.032070 at line 1, recomputed.
- **Lemma G:** v_p(τ) ≥ v_p(g) + 1 for every p | g and 64 | τ at g = 8: exact on 83,610 cases; d ≤ d_max(g)
  likewise. See the change for (c).
- **Lemma H / Proposition 2:** the progression stays in 𝒲 (k* − Q(T₂ − 1) ≥ k_lo + Q/2); |t(v)| ≤ g·t̄ < 1; the
  C(v, 2)-coefficient is θ_Q (C(Qv, 2) = Q²C(v, 2) + C(Q, 2)v). All admissibility conditions (g t̄ < 1, support of P
  < 1, β ≤ a) hold in every case of my grids (the program asserts them).
- **Proposition 3 / Lemma R, R′:** re-derived; the on-line modes jv₀ have denominator r₀/gcd(j, r₀); the line is the
  line of small vectors, which depends on (x, m, Q) only, so it is the same object in Propositions 3, 4, 5 and 7.
- **Proposition 5′:** the three cases re-derived by hand; and as pure arithmetic, every unit x ≤ m − 1, 9 ≤ m ≤ 6,000,
  with Q·x³ = m·A + Q·Z (gcd(Q, A) = 1, Q ≤ 3) and r_Q((1, −1)) in the allowed set (22,972 hits) lies in 𝔈(m) ∪
  {1, m − 1}.
- **Proposition 6:** Lemma U (1)–(4), (6) verified on 1,914 random real (h, N ≤ 10¹², a, Z, ε, k) with exact
  rationals, every left-hand quantity (s, q₂, R, z′, the lifts, R·j′/m) from the definitions; U(5) checked by
  shifting N by h³ and k by 2h². The sweep: I re-derived the bounds on κ for each h separately (the crude bound
  1.5w² + 4w + 1 ≤ 2w² fails for w = 8, but the exact maximum of κ at h = 2 is 112 ≤ 128 = 2w²; h = 3: 531 ≤ 648;
  h = 9: 39,879 ≤ 52,488), monotonicity, total length ≥ 1. Correct.
- **Cited statements:** [C12] only as definitions of J, K (my code implements exactly those definitions);
  [X5.1](a) for k ≥ 2, (b), (c): proof uses b ≡ 1 (mod m), gcd(b, m) = 1 and periodic expansions only (read; agrees
  with the third readings pr46/48/50); [X5.7]: gcd(a, r) = 1 only. Nothing that needs a prime is used (XII5 Lemma 9
  is not used).

## Ledger (own evaluation: plain double sums with the tails of §5, N = 200,000 unless stated)

| line | case | mine | proof |
|---|---|---|---|
| 1 | pass 1, g = 1, m = 2·10¹⁷ | lhs 1.18658·10⁻³ vs rhs 1.12622·10⁻³ (B₁ = 23.813, B₀ = 3.986); margin 5.4 %; least m 1.62·10¹⁷ (1.72·10¹⁷ with 20,000 terms) | 1.187/1.126, 1.72·10¹⁷ |
| 2 | pass 1, g = 2, m = 10¹⁶ | 2.3732·10⁻³ vs 1.9303·10⁻³ (B₁ = 16.226); least m 4.38·10¹⁵ (4.56·10¹⁵ at 20,000) | 2.373/1.930, 4.57·10¹⁵ |
| 3–5 | pass 1, g = 3 … 10 | least m 4.94·10¹⁴, 1.91·10¹⁴, ≤ 3.27·10¹³ (20,000 terms) | same |
| 6–8 | pass 2, g = 2 … 10, every (Q ≤ 60, u ≤ 300, rad(g) \| u, 2Q + u ≥ 11) individually at 10¹⁶ | all excluded; worst rhs/π₋: g = 2 0.563 (Q 5, u 2), g = 3 0.664 (4, 3), g = 4 0.257, g = 9 0.161, g = 10 0.014; line 7 least m 2.26·10¹⁵ | 2.46·10¹⁵ |
| 9 | pass 2, g = 1 at 2·10¹⁷ | all excluded except (Q, u) = (4, 3), (5, 1), both inside the box; (4, 4), (5, 5) excluded; worst outside the box Q = 6, u = 1: least m 1.20·10¹⁶ | 1.36·10¹⁶ |
| 10, 11 | Prop. 3, 40 cases | μ′ ≥ 0.04472; per-case resultant bound ≤ 2.39·10⁷ | 0.0447, 2.39·10⁷ |
| 12 | Prop. 4 | t̄ 0.1060, p 0.1160, π₋ 0.04940, rhs 0.00163 | same |
| 13 | Prop. 5 | survivors r₀ = {1, 2, 3, 4}, {1, 2}, {1}; μ′ = 0.0465, 0.0711, 0.0784 | same |
| 15 | Prop. 7, 21 excluded classes at 10¹⁶ | μ′ ≥ 0.0228; per-case resultant ≤ 3.4·10⁷; kept classes = the 15 of §0; degenerate r₀ bounds 23.5, 4.5, 31.1, 13.7, 189.2 | 0.0228, 15 classes, r₀ ≤ 23, 4, 31, 13, 189 |
| 16 | bar 3/40 | pass 1 least m (g = 2, 3, 4) 8.7·10¹⁶, 1.06·10¹⁶, 4.2·10¹⁵; pass 2 every case for g = 2–13 at 10²⁰ excluded, least m 5.2·10¹⁹ (g = 2), 2.6·10¹⁸ (g = 4), 4.0·10¹⁷ (g = 3); Prop. 7: 68 classes, 43 excluded (μ′ ≥ 0.0128), kept = the 25 listed | 6.60·10¹⁹, 3.09·10¹⁸, 4.68·10¹⁷; 25 classes |

**The thresholds 10¹⁶ (a), 2·10¹⁷ (b) and 10²⁰ (c) survive my numbers** (my least-m values are at or below the
proof's; the remaining differences are tail-bound sizes). Line 1 is the only thin line (5 % margin).

## Slips (no effect on the theorem)

1. §0, §11 (t4, t5) and §13.5 describe `elines_1001_1e6.txt` as all long ends of the bases ≤ 10⁶; it omits every
   base with 5 | m. Corrected: "of the bases 1,001 ≤ b ≤ 10⁶ with 5 ∤ m". (In the omitted bases, (5; 1; 25) does occur
   at m ≤ 2,560; see hunt item 2.)
2. §9.5, proof of (S⁺): "largest value 0.922 for (9; 2; 54), then 0.848 for (8; 1; 64)" are g·(t̄₀ + ν), not g·t̄₀;
   g·t̄₀ = 0.914 and 0.832. The cut 0.98 and the ≥ 1.05 group are unaffected.
3. Ledger line 15: "largest right side 6.6·10⁹" is a uniform over-estimate; per class it is ≤ 3.4·10⁷. Harmless.
4. Lemma G: d_max given only up to g = 10 although (c) uses g ≤ 13 (the change stated under (c)).

## What I did not check

- The double-precision evaluation is not interval arithmetic (non-negative terms, rigorous tails, a 1 + 10⁻⁹ factor;
  my independent sums agree with the proof's to 4 digits; I consider this adequate but it is not a certified bound).
- The monotonicity-in-m remarks were checked by reading, not by evaluating every line on a grid of m above the
  threshold.
- §13.3–13.5 (conjectures, Law B, the conditional statement): not claimed, not checked.
- Theorem S′ for unit digits: not claimed by the proof, not checked.
- I did not read `NOTES.md`, `READING-A.md`, or the prover's test scripts (apart from one `grep` for d_max after my
  ledger was done).

## My rule breaches

- One eventeo loop (g = 10 hunt, first attempt) exceeded the tool-call limit and was moved to the background by the
  harness (its ssh output file under /tmp on ivory, empty); I stopped the task and killed the remote loop by its
  recorded PID (1536167) within about ten minutes, then re-ran a shorter range in the foreground.
- While looking up the format of the "State" list in `PLAN-2026-12-13.md` I saw the first line of reading A's entry
  (its three verdicts), after all my computations and my verdicts were done; nothing in this report depends on it.
