# Second reading of `PUSH24/XII7/PROOF.md` (Theorem P): the referee's returned findings, recorded by the director

Recorded 2026-12-15 03:48 UTC, on the maintainer's instruction of 2026-12-15 ("please make sure the report files are written,
whether you grant them explicit permission or write it yourself"). The referee (one Opus agent, alone; brief
`PUSH24/BRIEF-READING.md`; 2026-12-15 02:51–03:29 UTC) reported that the harness refused both of its report files
("subagents return findings as text") and asked that its returned text be recorded here. What follows is that text,
unedited. Scripts and outputs are in `checkB/`.

---

**Verdict: PROVED AS STATED.** That covers Theorem 1, Corollary P1 and Theorem P (prime m ≥ 6,880,923: every digit
has J, K < m/10, so there is no nice two-run number). It depends on [C12] and the XII5 lemmas. I found no gap and no
slip.

What I recomputed and tested:
- **Proof steps:** re-derived line by line, including the frequencies M | r_h and h = ±(2m+1), the Poisson identity
  (2), every κ constant, Lemmas H, S, D and Z, Corollary V, and §3.7. Lemma R is also correct; nothing uses it.
- **Constants (60-digit Decimal):** B_P = 14,287,922 is the least m; (C3) binds with margin 1.5e-8 and fails at
  B_P − 1. For G1, D_t(11/m) = 0.32676 < κ = 0.39766, and D_t(10/m) = 0.405 > κ, so |τ| ≤ 10 is exact.
- **Theorem 1 on real ends:** exact digits, primes and composite m = G·M up to 700, 18,031 ends. No failure. The
  identity (2) agrees to 1.5e-8. Corollary P1 also holds on these ends.
- **Lemmas tested exactly:** Lemma Z for every prime < 2,500; Lemma X's four identities plus J and K for b < 400.
  Lemma H (4,000 trials) and Lemma D (a grid) were tested numerically. No failures.
- **G2, own C program** (roots by brute force over every x, any repeat by the definitions): I re-ran 2,864 primes and
  74,690 digits in full, with no failure and no root-count error. Two whole author blocks match exactly: 6,940,923
  (33,642 digits, worst digit m = 6,945,749, x = m − 66,150) and the last block (11,206). All 371 block prime counts
  match, 458,509 in total.

**Not checked:** the XII5 inputs beyond tests on real ends; §5 numbers.

**Against `CHECK.md`:** we agree fully. It did more on G2 (every block's digit count). I added tests of Theorem 1 on
real ends and Lemma Z.
