# Second reading (referee B) of `PUSH24/XII14/PROOF.md` (Theorem U): the referee's returned report, recorded by the director

Recorded 2026-12-15 04:20 UTC, on the maintainer's standing instruction of 2026-12-15 that refused referee reports be written
by the director. The referee (one Opus agent, alone; brief `PUSH24/BRIEF-READING.md`, starting from the foundations
rather than from the new proof; finished 2026-12-15 04:17 UTC) reported that the harness declined its write of
`checkB/FINDINGS-FIRST.md` and that it therefore returned its report as text. What follows is that text, unedited.
It never opened `CHECK-A.md` or `checkA/`. Its files are in `checkB/`; about 19 CPU-minutes on eventeo.

---

**Verdict: PROVED AS STATED.** I found no gap in Theorem U, Lemma W, Corollary W, Proposition E, Corollary U′ or
Proposition V. There is one slip, in the §0 summary.

**Statement that may be recorded:** Let d ≥ 11 be an integer and P a prime with P ≥ 6216·d·min(d, 168,723)^(7/4). Put
m = dP and b = m + 1. Then every digit 1 ≤ x ≤ m − 1 has J, K < m/10, so base b has no nice two-run number. This rests
on [C12] and on XII-5 Theorem C at α = 1/10. Corollary U′ follows: P ≥ 10.3·(b − 1)^(11/15) is enough.

**Foundations, written before reading the proof:**
- In XII-5, "d" means gcd(x³, m), not the cofactor. The proof renames it d_X, which is correct.
- Theorem C gives g ≤ 10 and d_X ≤ 27, so P ∤ x. With r < 6250 < P this gives e₀r | d.
- That yields q ≤ 4ϱ − 2 and |τ| ≤ 2·56.66·27^(1/4)·ϱ^(3/4) = 258.31·ϱ^(3/4) < 259·ϱ^(3/4). With the condition
  6|τ|qd² ≤ dP this gives exactly the stated P₀. I predicted all of this before reading the proof.
- Lemma W re-derived line by line: the even shift 2qd removes every parity condition, unlike XII-9's odd-q wall; the
  half-integer step (7) and the bound |ρ| ≥ 2ε are correct.
- Composite d, d with square factors, and d sharing factors with 2, 3, 5 need nothing special. P > d always.

**Slip:** §0 says the only cofactors d ≤ 10 not proved for P ≥ P₀(d) are 4, 7, 8. That is not true yet for d = 1 and
d = 3:
- d = 1: 10⁶ < P < 6,880,923 is open.
- d = 3: 333,334 ≤ P < 3,700,000 is open.

Both wait on the exact run in progress. §6 is right ("each with its own threshold"). d = 9 is covered.

**Why some cofactors are settled and some stay open:**
- d = 2, 6 (m ≡ 2 mod 4) and d = 5, 10 (5 | m) have no nice number at all, by parity and by digit count mod 5.
  Correct.
- The reason given for d = 4, 7, 8 is right. The wall sits at P = m/d > m/10. d = 4 and 8 have real end-passing
  pairs. The even-q classes for d = 7 have no bound below m/7.

**Recomputed and tested** (my own code, exact integers; cube-digit formula checked on 12,458 digits; my ends program
matched the definitions on 920 digits):
- Constants: B₁ = 2,496,644, R = 6,250, H = 56.6571. P₀ for d = 11, 12, 16, 27, 100, 10⁴, 168,723, 10⁶; for example
  P₀(11) = 4.542981·10⁶, P₀(168,723) = 1.473127·10¹⁸, P₀(10⁶) = 8.731041·10¹⁸.
- Every constant in Corollaries 4, 7, 8 and U′ also checks.
- Lemma W on 21 bases (d = 1 to 100, all digits, small q, with 6|τ|qd²/m up to 0.999): 0 wall points where neither
  pair repeats; 0 windows longer than the claimed bound.
- Lemma W on 144 constructed wall points (d up to 10⁶, at the edge of the hypothesis): 0 failures.
- Control runs with the hypothesis broken do fail, so the test can detect a failure.
- Corollary W against exact J and K: 0 violations.
- Real bases inside the range, exact ends: m = 49,972,901 (d = 11), 69,253,572 (d = 12) and 203,686,064 (d = 16).
  Largest ends 0.0495m, 0.0625m and 0.0625m. At d = 16 the digit m − 2 has K = P + 7.

**Not checked:**
- Theorem C itself; I relied on its two earlier readings, and the case r > 1 is still untested by anyone.
- All digits of a base in range: I tested only the Theorem C classes, the multiples of P, and a sample of about 1 in
  5,000 (1 in 20,000 at d = 16).
- One seventh of one base below the threshold (d = 11, m ≈ 2.5·10⁶).
