# PR 142 (`unit-pairs`, issue 141): referee B

Contribution read in `~/projects/niceness-conjectures/contrib/lumen/unit-pairs/` (working copy at `d6fdf73`),
read-only: `NOTES.md`, `Shifts.lean`, `FourPairs.lean`, `Placement.lean`, `Rectangle.lean` in full;
`controls.py` and `reproduce.sh` not run. The package definitions read in `F12S/conj12s/` (`F12S/Defs.lean`,
`F12S/Remaining10.lean`, `Lumen/Wall.lean`, `Lumen/Pairs.lean`, `F12S/C70/Bridge.lean` for `lab`), and the
record `contrib/lumen/unit-residuals/NOTES.md` with `DAN12/README.md` (C12.65). Working files:
`contrib-checks/pr142/B/` (`FIRST.md` written before the proof was read; `ends.c`, `gen.py`, `run.sh`,
`summ.awk`, `pairs.py`, `stress.py`, and outputs `summaries.txt`, `pairs_all.txt`, `stress_*.out`,
`control_*`, `t16.out`). All computation on the M4 in `~/claude/contrib-check-pr142-b/`, one process at a
time, `nice -n 19`, between 05:20 and 05:33 UTC (`date -u` read in the same calls). No Lean compiled (A's task).

## Verdict

**PROVED AS STATED** (as mathematics; the Lean compile is referee A's). Every step of `wide` / `no_long` is
correct with the constants given; I found no gap and no slip. 2.69 million ends on real moduli (cube-root units)
and 230,400 ends with random X never failed the four-pair lemma; no tested end comes near the bar.

## The statement that may be recorded

Let m ≥ 16,000,000, 1 ≤ x < m, gcd(x, m) = 1, and let H be an odd divisor of m. If x³ ≡ ±1 (mod m) and
65 ≤ H ≤ 231, or x³ ≡ ±8 (mod m) and 65 ≤ H ≤ 159, then in base m + 1 both ends of x are below ⌈m/10⌉
(`no_long`). In particular (`wide`) this holds with H = m/gcd(m, x − Z) when m | x³ − Z³, |Z| = 1 or 2 in
those ranges (`factor`: H divides x² + xZ + Z² and is odd, with no coprimality of D and H assumed). Hence
`Remaining10.c12_65b` follows from `Ordinary`, which is the field with the two cube-congruence disjuncts
deleted and nothing else changed. No upper bound on m, no admissibility.

## The proof, step by step (all recomputed)

1. **`factor`.** D = gcd(m, x−Z) = pm + q(x−Z); m·A = (x−Z)c with c = x² + xZ + Z² gives D·c = m(pc + qA),
   so H | c. If 2 | H then 2 | m, x odd, and c = x² + xZ + Z² is odd for x odd (Z even: odd + even + even;
   Z odd: odd + odd + odd): contradiction. Correct.
2. **Labels.** With T = 2m³ and R(k) = (m+1)X(m²k(k−1) + 2mk + 2), label(k) = ⌊R(k)/T⌋ mod (m+1). Checked
   exactly against my own long division and b-adic expansion on 40 cases per run: label(k) is fractional digit
   k + 1 of X/m³ for k ≥ 1, and label(−k) is b-adic digit k − 1 of −X/m³. With this, the use of
   `Dyadic.Blocked.short` (repeat at 2 ≤ p < q, 10(q+5) ≤ m high; −m ≤ 10r, r < s ≤ −1 low) is consistent
   (high: digits p+1 ≥ 3 > z₃, and q + 5 ≤ ⌈m/10⌉; low: digit index −r − 1 < ⌈m/10⌉). `Blocked.short` itself is
   cited from #134 (checked there); my end-to-end runs below test the conclusion independently.
3. **Centre k.** H odd and X a unit give 2X invertible mod H, so k ∈ [2, H+1] with
   X(l(2k+2D) − 1) + 2A ≡ 0 (mod H) exists, and the congruence is invariant under k ↦ k + nH. Correct.
4. **Δ.** By hand: R(l(t+2D)) − R(lt) = (m+1)[m²D·X(4t + 4D − 2l) + 4mlDX]; with m = DH and X = mA + v this is
   Δ + 2(m+1)m²D·l·[X(l(2t+2D) − 1) + 2A], which is ≡ Δ = 4(m+1)mlDv (mod (m+1)T) exactly under the congruence of
   step 3. Verified numerically at every tested end (identity asserted, never failed).
5. **Failure interval.** |Δ|/T = 2(m+1)u/(mH) ≤ 16(m+1)/(65m) = 0.246154…(1 + 1/m) < 154/625 = 0.2464 for
   m ≥ 1,000 (exact: 625·4·(m+1)·8·(m/65) ≤ 154·2m³ ⇔ 307.69…(m+1) ≤ 308m). If labels at lt, l(t+2D) differ,
   R(lt) mod T lies in [T − Δ, T) (Δ > 0) or [0, −Δ) (Δ < 0): same interval for all n. Correct (`failRange`).
6. **Placement.** W = uH², J = ⌊(m+W)/(2W)⌋, so m − W < 2WJ ≤ m + W. W ≤ max(231², 8·159²) = 202,248;
   1000WJ ≥ 493m ⇔ 7m ≥ 500W, true for m ≥ 14,446,286; same for ≤ 507m. W ≥ 65H (u = 1 needs H ≥ 65) gives
   JH ≤ 0.507m/65 ≤ 0.0078m, so 100JH ≤ m. Last position k + (J+1)H + 2D ≤ 2·231 + 1 + 0.0078m +
   2m/65, so 10(q + 5) ≤ m for m ≥ 16·10⁶. Correct.
7. **Mixed second difference.** R is quadratic in k with leading coefficient (m+1)Xm²; the second difference
   over lk, l(k+H), l(k+JH), l(k+(J+1)H) is 2JH²(m+1)Xm² = 2m²vJH² + T(X+A)JH² (checked by hand and asserted at
   every tested end). Mod T it is ±(uJH²/m)·T = ±(WJ/m)T, at distance ≥ 0.493T from every multiple of T.
   Four failures give |r₃ − r₂ − r₁ + r₀| < 2|Δ| ≤ 0.4928T < 0.493T: contradiction (`rectangle`, `halfTurn`:
   2464 < 2465 in units of T/5000). Correct.
8. **Binding case.** u = 8, H = 65: 2|Δ|/T = 32(m+1)/(65m) = 0.492308; the uniform margin is 0.4928 vs 0.493,
   with the worst placement at u = 8, H = 159 (WJ/m ≥ 0.5 − 101,124/m = 0.49368 at m = 16·10⁶). Both sides hold
   with small but exact margins.
9. **`c12_65b`.** `Ordinary` has the same quantifiers and conclusion as `Remaining10.c12_65b`, with disjuncts 2
   and 4 removed; the field implies `Ordinary` by `Or.inl` / `Or.inr ∘ Or.inr ∘ Or.inl`. The proof splits at
   H ≤ 64 (to `Ordinary`) and H ≥ 65 (disjuncts 2, 4 go to `wide`). Correct.

## Coverage of C12.65 (b) as recorded

The record (`unit-residuals/NOTES.md`, DAN12 C12.65 (b)) states: |Z| = 1, h ≤ 100, or h ≤ 231 if x³ ≡ Z³;
|Z| = 2, h ≤ 64, or h ≤ 159 if x³ ≡ Z³ (m ≥ 16·10⁶, unit x). This is exactly the field. The "enlarged caps"
are 101…231 at |Z| = 1 and 65…159 at |Z| = 2 with the congruence. `Ordinary` ∪ `wide` covers every disjunct:
congruence cases with h ≤ 64 go to `Ordinary`, 65 ≤ h go to `wide`. The overlap 65…100 at |Z| = 1 with the
congruence is in both, harmlessly. Nothing of the record is lost and nothing is added.

## Exact tests (own code; `ends.c` from the F12S definitions, `pairs.py`, `stress.py`)

- **Control of `ends.c`:** 320 lines of `PUSH24/XII11/data/elines_1001_1e6.txt` (every 250th): all 320 J/K
  values reproduced exactly.
- **Cases:** x = Zζ mod m over ALL cube roots of unity ζ mod m (CRT), Z = ±1, ±2, x a unit, H = HZ, kept for
  H ≤ 300; exact J and K to the first repeat, compared with ⌈m/10⌉.
  - every m in 16,000,000 … 16,159,999 (sweep, 1,216,068 cases);
  - targeted: every feasible H in 3…239, four shapes of m = H·D (D prime, 2ᵏ, 5ᵏ, odd composite; 9 | m when
    3 | H) near 1.6·10⁷, 10⁸ and 10⁹ (9,566 cases);
  - special moduli 3¹⁶, 67⁴, 13⁷, 73⁴, 79⁴, 5¹¹, 243·73·907 (H_Z = 219 with 9 | D), 2187·91·83, 49²·67·101
    (310 cases).
- **In range of `wide`** (H = H_Z ∈ [65, 231], |Z| = 1, or [65, 159], |Z| = 2): **183,352 cases, 0 long; largest
  end 13,483 at m = 16,006,233, x = 10,033,757, Z = −1, H = 67, bar 1,600,624 (ratio 0.0084).** H at both ends
  of each range is present as far as it can occur: H_Z = 65, 231, 159 are impossible (a prime ≡ 2 mod 3 cannot
  divide H_Z, and 9 ∤ H_Z), so the extreme values are 67 and 229 (|Z| = 1), 67 and 157 (|Z| = 2), all tested
  (e.g. 592 / 176 / 296 / 128 cases in the sweep). Prime-power m gives H_Z ∈ {1, 3, m} only, never in range.
- **`no_long` in its general form** (H_Z outside the range, but m has an odd divisor H in range): 526,196 cases
  (H_Z = 1, 3, 7, 13, … and prime-power m with H = 67, 73, 79, 81, 125, 169), 0 long, largest ratio 0.0100.
- **Four-pair mechanism on these cases** (every odd divisor in range, both ends): 2,687,864 ends, every
  identity asserted, **0 ends with no equal pair** (equal pairs 1/2/3/4: 44,328 / 312,241 / 331,678 /
  1,999,617); H = 65 as an odd divisor occurs in 37,640 sweep rows.
- **Random X (the lemma `hit` does not need X = x³):** 300 trials per (H, u) for every odd H in 65…231 at
  m ≈ 1.6·10⁷ (100,800 ends), 4,000 trials per (H, u) for H = 65…75 (96,000 ends), 100 per (H, u) at 10⁹
  (33,600 ends): **0 failures.**
- **No failure anywhere.**

## Is H ≥ 65 needed?

- **For the truth of the conclusion: not in anything I tested.** Below 65 (H_Z = 1, 3, 7, 13, …, 61):
  987,030 cases, 0 long, largest end 18,871 at m = 16,116,821, x = 13,814,420, Z = 2, H = 7 (ratio 0.0117).
  These are `Ordinary`'s cases, which stay a hypothesis.
- **For the proof: yes at u = 8, not at u = 1.** At u = 8 the four failures span 2|Δ|/T = 32/H, which is
  ≥ 1/2 for H ≤ 64, so the argument cannot close; with random X the lemma does fail below 65 (u = 8: failures
  at most odd H in 21…57 with 300 trials each, e.g. 29/600 at H = 31, 1/600 at H = 57; 1/8,000 at H = 55; none
  seen at 59, 61, 63 in 4,000 trials each, where failures are possible but rare). At u = 1 the interval is
  4/H and the lemma held for every H ≥ 7 sampled; there the binding constraint is placement (positions within
  m/10 needs roughly H ≥ 21–25; Lean's `100JH ≤ m` route uses W ≥ 65H). So for |Z| = 1 the lower limit is a
  choice of uniform constants, for |Z| = 2 it is the method's threshold.

## Not checked

The Lean compile, `#print axioms` and the exact type match against `Remaining10` (referee A); `Blocked.short`
and the bridge `lab = Wall.digit` beyond the numerical label checks (cited from #134 / the package); the
"Size of the part removed" table (certificate row counts, for scale only); `controls.py` (read, not run). Moduli
above about 2·10⁹ (128-bit limit of `ends.c`).

## Rule breaches

One test list included m = 5,949,489 < 16·10⁶ by an arithmetic slip of mine; its rows are excluded from every
count above (`pp16` files). No other breach. Nothing of mine is running on the M4 (my detached sweep, PID
64618, finished at about 05:32 UTC); nothing ran on ivory beyond file reads/writes; nothing under `/tmp`.
