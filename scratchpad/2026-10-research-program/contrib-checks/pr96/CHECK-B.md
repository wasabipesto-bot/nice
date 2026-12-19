# PR 96 (`contrib/lumen/nonunit-box/`, issue 95): referee B

Read at working copy `973a8c0` (contribution files dated 2026-12-18 23:47 UTC). Work 2026-12-18 23:52 – 2026-12-19
(times from `date -u`). Working files: `contrib-checks/pr96/B/` (`FIRST.md` written before reading the proof).
Own programs: `B/ends.c` (exact J, K from the definitions; branch classification; counts), `B/joint_b.py`
(float re-derivation of §§1–4 and an adversarial test of (3)). Computation on the M4 in
`~/claude/contrib-check-pr96-b/`, one process at a time, `nice -n 19`; on ivory only sub-second classification of
the data lines. No contributed program was run or copied.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW** for the logic of §§1–4 (every step re-derived; the two points the
contributor asked about hold), **conditional on the directed arithmetic of §5 and of `cap.py`**, which I did not
certify (that is referee A's part). My own float recomputation reproduces every column of the §5 table to within
the directed rounding (each of my values lies at or below the table's upward value, μ at or above the table's
downward value) and reproduces the caps of `cap.py` (largest r per row 222, 256 [table 260], 336 [340], 210, 198,
142, 276; largest l = 7, largest |n| = 8), so I see no numerical problem; but at the margin .002 of the row (9, 27)
a float recomputation settles nothing.

**No counterexample and no contrary evidence.** All 46,319 distinct non-unit digits with a long end in the data
below 10⁶, and all 932,898 E lines of the exact run to 16,000,000 (by the run's own class table), are in branch
(i). Above 16,000,000, every digit of branch (ii) that is not in branch (i), at five real moduli of different
shapes, has both ends below 0.001·m (exact ends, own code): no long end in the open branch.

## Recordable statement

For m = b − 1 ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), and a digit x with g = gcd(m, x²) > 1 (so (g, d) is one
of the seven rows (3,3), (4,4), (4,8), (7,7), (8,8), (9,9), (9,27)) and J(x) or K(x) ≥ ⌈m/10⌉: either (i)
Q·x³ = g·m·A + τ with gcd(Q, A) = 1, 1 ≤ Q ≤ 64, 1 ≤ |τ|/g ≤ 300 (then g | τ, τ ≠ 0), or (ii) there are coprime
l, n with 1 ≤ l ≤ 7, 1 ≤ |n| ≤ 8 and r = Z/gcd(Z, l + nR) ≤ 340, Z = m/d, with the per-row pairs and caps of
`cap.py` — **subject to referee A's certification of the seven margins of §5 and of the caps**. A partial result:
branch (ii) is not excluded. The eleven classes of C12.63 lie in branch (i) (Q ≤ 3, |τ|/g ≤ 8).

## The derivation, step by step (what I re-derived)

1. **Failing (i) gives ‖jβ‖ > 300/m for 1 ≤ j ≤ 64** (β = X/(gm)). If ‖jβ‖ ≤ 300/m, write jX = gmA′ + τ′,
   |τ′| ≤ 300g; divide by c = gcd(j, A′): (j/c)X = gm(A′/c) + τ′/c, and c | τ′ since c divides the other two
   terms; g | X (x² | X) gives g | τ; τ = 0 would give (m/d) | Q ≤ 64, impossible since m/d ≥ m/27. Exact.
2. **The rows (g, d)** from XII15 Lemma B (g ≤ 10) and the hypotheses, by valuations: g = 3 needs v₃(m) = 1, so
   d = 3; g = 4: (v₂x = 1, v₂m ≥ 2 → d ∈ {4, 8}) or (v₂m = 2 → d = 4); g = 8 forces v₂m = 3, v₂x ≥ 2, d = 8;
   g = 9: (v₃m = 2 → d = 9) or (v₃x = 1, v₃m ≥ 3 → d = 27); g = 2, 6 impossible since 2 | m ⇒ 4 | m; 5, 10 by 5 ∤ m.
   Exactly the seven rows. g | d, Z = m/d divides m/g, so R is a unit mod Z. The denominator of (i + jR)X/m is
   Z/gcd(Z, i + jR) because gcd(m/d, X/d) = 1 (valuation argument).
3. **Per-mode bound.** XII15 Lemma C: √r/T ≤ √Z/T ≤ √Z₀/T₀ = S for r ≥ T (√m/(m/20 − 3) decreasing); for r < T,
   r^{3/2}/(4T²) ≤ 1/(4√T) ≤ b₀. So each mode costs ≤ S + [α − s]₊, s = S − b₀. The loss line: Poisson gives
   Σ_j a² sinc⁴(aj/g)/g = ∫P² = 2a/3 = y₀ (support of P∗P is |t| < 2a < g), so the non-constant origin weight is
   y₀ − a²/g; Fejér factor ≤ (1/(2T‖jβ‖))² ≤ (M/(600T₀))²; tail 2Σ_{j>64} (g/(πaj))⁴·wa²/g ≤ 2wg³/(3π⁴a²·64³).
   Matches the text.
4. **§2 (price of a direction).** α(P) = Z^{(γ−1)/2}, γ = log G_P/log Z ∈ [0, 1], ≤ Z₀^{(γ−1)/2} = 2^{t_P/2}/√Z₀
   since Z ≥ Z₀ (Z = m/d ≥ M/d). Multiples: gcd(Z/G, v/G) = 1 for v = L + nR (valuations), so
   gcd(Z, kv) = G·gcd(k, r) and α(kP) = √gcd(k, r)·α(P) ≤ √k·α(P). f_P is convex in t (positive part of an
   exponential); the chord bound B_P + C_P t holds on [0, U_P] and beyond (f constant after clipping). For a
   non-exceptional P, α(P) ≤ c_P = A(L² + N²)^{1/4}, so the clipped charge is the full charge.
   **The normalisation as Z varies (contributor's question 1) is sound:** the only uses are α(P) ≤ 2^{t_P/2}/√Z₀
   (needs Z ≥ Z₀) and λ = log Z₀/log Z ≤ 1 in §3; S, s, c_P and A are fixed per row through Z₀.
5. **§3 (combining).** log₂ G_P = Σ_{q = p^a | G_P} log₂ p; S_q := Σ_{P: q | L + nR} C_P ≤ H_q (R mod q is one unit
   class; a pair with p | n cannot hit, nor one with p | L); S_q ≤ θ + [H_q − θ]₊; Σ_{q | Z} log₂ p = log₂ Z, so the θ
   part is λθ log₂ Z = θ log₂ Z₀ exactly, and the excess part is ≤ Σ_q [H_q − θ]₊ log₂ p (λ ≤ 1). For q > 2IJ = 8192
   two distinct pairs in one class would give q | Ln′ − L′n with 0 < |Ln′ − L′n| ≤ 2·64·64 (this includes (L, n),
   (L, −n), det −2Ln), so H_q ≤ max C_P ≤ θ. The interchange is `Charge.charge` (statement audited: hit = indicator
   of q | G_P, mass = log₂ p, extra = [H_q − θ]₊ or 0, hypothesis hq is the pointwise S_q ≤ θ + extra proved in
   writing; slope signs are not needed). Prime powers of 5 are skipped legitimately (5 ∤ m).
6. **§4.** Exceptional vectors on one line: Z | r r′ det, and r < √Z₀/|v| for exceptional v, so
   r r′ |det| < Z₀ ≤ Z with det ≠ 0. Tail: the rank lemma of `divisor-ranks` §1 (4G₁G₂G₃ ≤ Z·B³ for letters
   j + iR⁻¹ in a block of B consecutive j) is pure divisibility, **free of any threshold** (the threshold of that
   text enters only via 1/Z ≤ a, which PR 96 replaces by Z ≥ Z₀): G₃ ≤ (ZB³/4)^{1/3} gives α₃ ≤ (B³/(4Z₀²))^{1/6}.
   The letters must be written as j + iR⁻¹ (differences are integers), as the text says; with letters i + jR the
   differences carry a factor R, harmless since R is a unit mod Z, but the text's choice avoids it.
   **The clipped payment on the exceptional line (contributor's question 2) is sound:** for an exceptional P,
   α(P) > c_P forces t_P > U_P, so the box charged exactly √k·c_P at kP; the extra is ≤ [α(kP) − √k c_P]₊ by
   `Charge.excess`; outside the box (4) pays the full √(gcd(k, r)/r) again (an over-payment, also covering kP of
   rank ≥ 3 in its block that the tail already paid by V). Any uncovered cost must come from an exceptional vector,
   whose primitive vector is exceptional (√k c_P = A|kP|^{1/2}). The exclusion of L or N > 64 in `cap.py`:
   Σ 2wY k^{1/2}/(kL)² = 2ζ(3/2)wY/L² ≤ 6wY/L²; Σ 2Y k^{−7/2}/(π²hN²) ≤ 2Y(7/5)/(π²hN²) (ζ(7/2) = 1.127). Correct.

**Gaps filled (none changes the statement).**
- G1 (presentation): §1 asserts "|τ|/g integral since g | X"; the reduction to gcd(Q, A) = 1 keeps |τ|/g ≤ 300
  because c | τ′ (item 1 above). Not written in the text.
- G2: §2 uses α(kP) = √gcd(k, r(P))·α(P) without proof; it needs gcd(Z/G, (L + nR)/G) = 1 (item 4).
- G3: the bound for (4) requires that for an exceptional P the box charge is at the clip (t_P > U_P); implied
  by the definitions, not said (item 6).

## Attack on the combined bound (3) (item (1))

`joint_b.py adv` (output `B/adv_out.txt`): for each row, nine real moduli Z ≥ Z₀ built to make many directions
share large gcds (2^k, 3^k, 7^k, 11^k, 2¹²·3^k, 2⁴·9·7·11·13·17·19, 2·3·7·…·23, 2⁶·3³·7·11·13·k, a prime), with R
chosen greedily per prime power to maximise Σ C_P·#{a : p^a | L + nR} (CRT), plus 30 random unit R each. True
clipped box cost Σ_P f_P(min(t_P, U_P)) against my joint: **largest ratio 0.436** (row (9, 27), smooth Z, random
R); the linearised proxy Σ(B_P + C_P t_P) reaches 0.984 of joint at the adversarial R for Z = 2⁶·3³·7·11·13·k
(the bound is nearly attained by its own linearisation, never exceeded). No violation in 63 (Z, row) cases.

## Controls from the definitions (item (6))

My J, K (`ends.c`, b-adic and long division in 128-bit integers from the [C12] definitions) agree with the data:
all E lines identical at 37 bases (12 + 25 random, b ≤ 25,000; 71 lines) and 48 of 48 single ends at
b > 900,000 including 8 lines of `class_9_1_27.txt` up to b = 4,782,970.

**Below 16,000,000.**
- `elines_1001_1e6.txt` (b ≤ 10⁶, 5 ∤ m): 80,025 lines, 46,319 distinct (m, x). **No unit. All 46,319 are in
  branch (i)** (Q ≤ 2, |τ|/g ≤ 6): (4,4) Q=1 t=2: 27,315; (4,8) Q=1 t=2: 13,104; (3,3) Q=1 t=3: 2,672; (4,4) Q=1
  t=4: 2,116; (9,9) Q=2 t=3: 1,073; (9,27) Q=1 t=3: 24; (9,9) Q=1 t=3: 10; t = 6 or Q = 2, t = 4: 5 digits (the
  small-m exceptions of XII15 t4b). 33,766 of them also satisfy the envelope of (ii) (e.g. x = m − 2, (l, n) =
  (1, −1), r = 1). `B/classify_elines.txt`.
- Exact run 10⁶ < b ≤ 16,000,000: the per-line E data are only in the archive on eventeo (not used by B). By the
  run's class table (`PUSH24/XII6/anvil/result/ends_by_class.txt`), all 932,898 E lines are in the classes
  (4;1;8), (3;1;9), (4;1;16), (9;2;27), (9;1;27): all branch (i), none outside both. The 16 distinct digits of
  `class_9_1_27.txt` I classified myself: branch (i) (Q = 1, t = 3), also in (ii). Caveat: that run lists ends
  ≥ ⌈L/2⌉, which can exceed ⌈m/10⌉ by one.

**Above 16,000,000: branch (ii) but not (i), exact ends** (`B/count_out.txt`, `B/rowends_out.txt`).
`ends count m`: every digit 1 ≤ x < m is classified (g, d, branch (i) by testing Q = 1 … 64 against
|QX mod± gm| ≤ 300g, branch (ii) by exact r = Z/gcd(Z, l·x²/g + n) for every coprime l ≤ 7, 1 ≤ |n| ≤ 8 —
"envelope" r ≤ 340 — and with my own per-row caps from (4), padded by 3 % + 2 — "row"); both ends J, K are
computed exactly for the digits of (ii)-envelope and not (i).

Every row of the six moduli below was run over ALL digits; ends were computed for EVERY digit of
(ii)-envelope ∧ ¬(i) (96 + 84 + 272,198 + 984,952 + 1,064 + 102,192 digits). **No long end among them;
the longest end found is 0.00067·m** (m = 22,309,287). Positive control: x = m − 2 at m = 4·4,000,037 = 16,000,148
(class (4;1;8), branch (i)) gives J = 2,000,016, K = 2,000,025 ≥ E = 1,600,015, flagged long by the same code.

| m (shape) | row | digits | (i) | (ii) env ∧ ¬(i) | (ii) row ∧ ¬(i) | longest end in (ii) ∧ ¬(i) |
|---|---|---:|---:|---:|---:|---:|
| 16,200,003 = 3·P | (3,3) | 5,400,000 | 7,728 | 96 | 40 | 0.00049 m |
| 21,000,119 = 7·P | (7,7) | 3,000,016 | 3,302 | 84 | 12 | 0.00045 m |
| 22,309,287 = 3·7·11·13·17·19·23 | (3,3) | 4,561,920 | 6,156 | 149,892 | 2,330 | 0.00067 m |
| | (7,7) | 1,520,640 | 1,332 | 122,306 | 0 | 0.00067 m |
| 69,837,768 = 2³·3³·7·11·13·17·19 | (4,8) | 7,464,960 | 25,758 | 248,182 | 72,716 | 0.00036 m |
| | (7,7) | 2,488,320 | 810 | 146,236 | 0 | 0.00035 m |
| | (8,8) | 7,464,960 | 21,708 | 241,328 | 12,500 | 0.00037 m |
| | (9,27) | 4,976,640 | 17,820 | 349,206 | 170,910 | 0.00039 m |
| 108,000,612 = 36·P | (4,4) | 36,000,192 | 7,848 | 708 | 156 | 0.00023 m |
| | (9,9) | 18,000,096 | 3,926 | 356 | 80 | 0.00023 m |
| 172,186,884 = 4·3¹⁶ | (4,4) | 57,395,628 | 7,866 | 20,916 | 1,128 | 0.00022 m |
| | (9,27) | 19,131,876 | 2,610 | 81,276 | 9,312 | 0.00023 m |

("row" uses my float caps, padded; they are not `cap.py`'s certified caps, so the row column is indicative.)
Note in passing: x = m − 2 at 36·P has J = 1,500,010 only (≈ m/72): the long ends of m − 2 are a 4P/8P
phenomenon, as the exact run's shape table says.

## Planning question: how large is what remains

Measured above (table): **branch (ii) ∧ ¬(i)** is tiny when Z = m/d is a prime or has few divisors ≤ 340
(40–160 digits per row with the row caps, ≤ 1,000 with the envelope) and large when Z is smooth (up to 170,910
per row with row caps, 349,206 with the envelope, at m = 69,837,768): the count is driven by the divisors r ≤ 340
of Z. **Branch (i)** (which contains the eleven classes, but is much larger: every Q ≤ 64, |τ|/g ≤ 300) holds
1,000–26,000 digits per row. Cost of exact ends to the first collision: 1.0 ms per digit at m ≈ 7·10⁷,
1.7 ms at 1.7·10⁸ (M4, both ends; grows like √m). So a prime-like base costs ~1 s for its branch-(ii) digits
and ~10–40 s for branch (i), a smooth base up to ~15 min; over the roughly 10⁹ bases of the gap that is of order
10⁹ s ≈ 3·10⁵ core-hours for branch (ii) alone (more with (i)), and the candidates must be generated by solving
l·x²/g ≡ −n (mod Z/r) (scanning all x is O(m) per base, ~10¹⁷ in all). **Not within reach as a direct
computation over every base** (well above the ~30k Anvil core-hours); it would need either a theoretical
exclusion of (ii) for smooth Z or a per-shape structural argument, with computation only for the residue.

## Not checked

- The directed arithmetic of §5 and `cap.py` (A's part); the tail column of §5 (I used the table's tail value
  in my μ; I did not re-derive the block-maximum computation).
- SL §§1–2 expansion (weights x_j, y_i, the bound y_i ≤ Y/i², the test (6)) taken as recorded in C12.63, not
  re-derived; the parameters changed (w, h) = g·(.076, .023999): w + h = .099999g < g(.1 − 5/M) holds.
- `Charge.lean` not compiled (B does not compile); read in full: three lemmas (`det`, `charge`, `excess`), trivial
  algebra, statements match their uses. Scan hits: only the three `#print axioms` lines. Possible compile issue
  for A: it imports `Mathlib.Basic.Real.Basic` (the usual module is `Mathlib.Data.Real.Basic`).

## Rule breaches

- Three short background wait loops on ivory (ssh polls of the M4, `sleep` between polls, no compute) had their
  few-byte status output written by the harness under `/tmp/claude-1000/.../tasks/` (the harness's own
  background-task files). Nothing else of mine was written under `/tmp` or `/dev/shm`. Afterwards I waited with
  loops run on the M4 side instead.
- One detached run on the M4 (PID 91645) was stopped by its recorded PID (a slow loop for prime Z) and relaunched
  after a fix. One small C file compiled once on ivory (`cc -O2`) for a sub-second classification of the data
  lines; binary deleted.
- Nothing of mine is left running on ivory or the M4 (checked 2026-12-19 00:27 UTC).
