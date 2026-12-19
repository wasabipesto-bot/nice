# PR 94 (`contrib/lumen/unit-residuals/`, working copy `973a8c0`): referee A

Brief: `contrib-checks/BRIEF-CHECK.md`, assignments `ASSIGNMENTS-2026-12-19.md` (section "PR 94"). Working files:
`contrib-checks/pr94/A/` (ivory) and `~/research/contrib-check-pr94-a/` (eventeo). I read `verify.cpp`, `sample.cpp`,
`test.py` and `reproduce.sh`. I did not run or copy any of them. `FIRST.md`: the text is short and I opened it in a
single read, so I saw the proof before I wrote my first notes (said there).

## Verdicts

- **(a) Small squares: PROVED AS STATED.** No finite computation is used. I recomputed the final inequality in exact
  rationals with rigorous bounds for π, sin and √. The margin at m = M is ≥ 0.0019589 (main term .011976 against
  costs .0044878 + .0055293). The text's looser chain, .007344 > .00556, also checks. The inequality first fails near
  m ≈ 8.72·10⁶, well below M. The hypothesis m‖X/m‖ ≥ 21 enters only at n = 0, ξ = ±1. At m = M, t₀ ≥ 16 would
  already suffice, so 21 has slack.
- **(b) Rational shifts: PROVED, WITH ONE-LINE GAPS FILLED BELOW** (none of them changes the statement).
  Coverage is complete: every (m, x) of the claim with 16,000,000 ≤ m < 10⁹ lies in a row of the enumeration or in a
  skipped row, which §1 covers (argument verified). **My own certificate**, independent code with exact 128-bit interval
  arithmetic at scale 2⁻⁸⁰, certifies **every row and every shift, with 0 unresolved** (totals below).
  Closed by each tool:
  - |Z| = 1, h = 1 (x = 1, m − 1): Lemma T.
  - |Z| = 1, 2 ≤ h ≤ 9: C12.60, whose size condition is at most 2048·83² = 14,108,672 ≤ M. h = 10 would need
    21,307,392, and it is in the certificate.
  - |Z| = 1, 10 ≤ h ≤ 100, and 101 ≤ h ≤ 231 with (6); |Z| = 2, 1 ≤ h ≤ 64, and 65 ≤ h ≤ 159 with (6), including
    x = 2 and x = m − 2 (h = 1, eight rows): the certificate, for 16,000,000 ≤ m < 10⁹.
  - Rows with h > 1 and h | u (x² ≡ Z² mod m): §1, with d = Z².
  - m ≥ 10⁹: C12.62.
- **(c) Assembly with 92: a CONDITIONAL statement, correct as an implication.** IF 92's list holds as stated in its
  head, THEN no unit digit has a long end for any m ≥ 16,000,000. Case by case:
  - t₀ ≤ 20 gives X ≡ Z³ and H_Z ≤ 231/159 with that same Z. This is exactly (b) at the relaxed caps; (6) is
    equivalent to X ≡ Z³.
  - t₀ ≥ 21 (t₀ is an integer, so "> 20" is the same) gives (1), which is exactly (a) (same d, same 21), or H_Z ≤
    100/64, which is (b) at the ordinary caps.
  - Overlaps are harmless, since each alternative alone suffices.
  - Z and −Z are separate rows; both signs are enumerated.
  - x = Z itself (h = 1): Lemma T for ±1, the certificate for ±2.
  I do not vouch for 92.

## Recordable statements

(a) For m ≥ 16,000,000, a unit x with x² ≡ d (mod m) for some 1 ≤ |d| ≤ 5 and m‖x³/m‖ ≥ 21 has J(x), K(x) < ⌈m/10⌉.
(b) For m ≥ 16,000,000 and a unit x, Z ∈ {±1, ±2}, h = m/gcd(m, x − Z): both ends are short if
- |Z| = 1 and h ≤ 100;
- |Z| = 1, h ≤ 231 and x³ ≡ Z³ (mod m);
- |Z| = 2 and h ≤ 64; or
- |Z| = 2, h ≤ 159 and x³ ≡ Z³.

The dependencies of (b) are:
- C12.62 for m ≥ 10⁹;
- C12.60 for |Z| = 1, 2 ≤ h ≤ 9;
- XII15 Lemma T for x = ±1;
- (a) for the rows with x² ≡ Z²;
- the exact certificate (the contributor's and, independently, mine) for 16,000,000 ≤ m < 10⁹.

(c) Conditional on 92: no unit digit has a long end for m ≥ 16,000,000.

## Gaps and slips (none affects the conclusions)

1. §1, (5): "Average 1 − Re G(s,0)" uses that G(·,0) is real, that the expansion holds pointwise, and that
   Σ W = 1. All three are stated, but the step 1 − sinc(n/B) ≥ 1 − 1/π for |n| ≥ B deserves its line:
   |sinc v| ≤ 1/(π|v|) ≤ 1/π. The constant is (53/4)(3/2) = 19.875 ≤ 20.
2. §1, the r < T branch: r^{3/2}/(4T²) < 1/(4√T) because r < T. The text writes the bound with T = 799,997, which is
   valid for all m ≥ M since T grows with m. The S branch uses r ≤ m. Both are fine, but neither is said.
3. §1, the tail ∫_{18}^∞ 20/u² du: this is the Abel summation
   Σ_{|n|>324} W√|n| ≤ 18·T(325) + Σ_{B≥325} T(B)(√B − √(B−1)), with T(B) ≤ 20/B ≤ 20/u² on [√(B−1), √B]. It is
   correct; one line would make it explicit.
4. §2, the definition of u: the text says "u modulo Dh" without saying why it is well defined.
   - R is unique mod m, so DR is unique mod Dm, so u = (DR − 1)/N is unique mod Dh.
   - The text's v-formula gives it when gcd(x, h) = 1. When Z = ±2 and x is even (m odd), x² is not invertible
     mod Dh, but the construction only inverts x² mod h, so it still works.
   I computed u by the two defining congruences D | 1 + uN, Dh | c + ux² and asserted both on every row.
5. §2: the skipped-row argument (h | u ⇒ x² ≡ Z² mod m; t₀ ≤ 20 ⇒ X ≡ ±Z³ ⇒ x ≡ ±Z ⇒ h = 1) is correct. The phrase
   "we must check the sign against x" is resolved by the following paragraph.
6. §3, (8): the constants B, G, 50 check:
   - |δ − Z³Cλ| ≤ (3D|k| + 3|Z| + D + 1)/M, where the λ², λ³ terms fit in the +1 since
     8·39001 + 12 + 8/M < M.
   - |σ| ≤ (|Z|³|k| + 4D + 1)/M.
   - D + 2|Z| + 2 + 7D ≤ 38 ≤ 50.
   My certificate does not use these bounds. It evaluates δ, σ and the address correction exactly as polynomials
   in λ with directed rounding. A simplification I found: the address correction in (7) is exactly linear in λ,
   (Z³C + 3Dak/h + 3Za²/h² − 2εZa/h − τ + i)·λ, because the λ² and λ³ terms of δ, −εDλ², and −t_iλ cancel. So the
   text's extra error terms are slack, not needed.

## What I recomputed (files in `pr94/A/`, eventeo `~/research/contrib-check-pr94-a/`)

- `sec1_ledger.py` → `sec1_ledger.out`: §1 in exact rationals. Figures:
  - H(1) ≥ .2030;
  - a + |d|w < 1 and 1/w + |d|/a < 53 for every |d| ≤ 5;
  - at M: B₀ = 356, S = 4000/799997, tail ≤ 5.29·10⁻⁴, Fejér factor at ξ = ±1 ≤ .22676;
  - margin ≥ .0019589 at M, .0053 at 10⁸, .0068 at 10⁹;
  - first failure near m ≈ 8,724,000;
  - smallest t₀ that works at M: 16.
- §2 by hand: x² = D + cN, X = Z³ + Ne, the exact equalities A − j_i = τ − i + σ and F/m + εx²/m = V/h³ + δ, and (7).
  I also derived the effect of N → N + Dh²l: u mod Dh, X mod Dh and V mod Dh³ are unchanged, ⌊P/h²⌋ moves by Dla³
  mod Dh, and the address moves by ua³l/h. The shift set is therefore the multiples of gcd(u, h). I checked that the
  Lean statements `lift`, `cell`, `address`, `shift` and `stable` say exactly this.
- `cert.c` (my certificate; C with __int128). Enumeration: N₀ over [0, Dh²) directly, with gcd(N₀, D) = 1,
  gcd(x, h) = 1, and (6) above the ordinary caps. Phase 1: k = ε·j with j ≤ 250 (j = 1 allowed at the low end) over
  the whole range m ∈ [M, 10⁹ − 1], clearing shifts by an exact integer interval of n′. Phase 2: per remaining shift,
  integer bisection of the m-range, about 1,000 candidate k up to 38,979; leaves as described below. Results:

  | item | contributor | mine |
  |---|---:|---:|
  | rows (h, Z, a, N₀, ε) | 68,027,880 | 68,027,880 |
  | rows sent to §1 (h > 1, h \| u) | 1,092,528 | 1,092,528 |
  | shift bits | 4,657,183,832 | 4,657,183,832 |
  | bits needing refinement | 146,391 | 141,734 |
  | max split depth | 12 | 14 |
| interval nodes | 3,365,551 | 4,753,186 |
| exact single-m member tests (leaves with ≤ 3 real members) | — | 836,030 |
  | max index in refinement | 31,680 | 28,155 (nodes); 10,509 (member tests) |
  | unresolved | 0 | **0** |

  Rows, skips and bits agree exactly. Refinement counts differ by design (other k lists, k = −1 allowed, integer
  bisection). All rows were run, in two processes (rows split by index parity). Wall time: 45 min per process, 01:06 to 01:51 UTC, on eventeo at nice 15. Outputs: `A/run0.out` and `A/run1.out`.
  One difference from the text matters for completeness. My bisection stops at a sub-range that holds no real
  member. A real member is m = h(N₀ + Dh²l) with ua³l ≡ n (mod h). When at most 3 members are left, it tests each
  one exactly at its own m, scanning j ≤ 300,000. A first run that bisected over every integer m, like the text's
  overcover, reached single-m leaves at non-members with my k list; I stopped it by PID. Those leaves are not
  pairs of the claim. Its output is kept in `old/` on eventeo.
- `control.py`: 119 real (m, x) of all four Z, including caps, cap + 1 relaxed rows, h = 1 for Z = ±2, and N at both
  ends of the range. My witness k was checked against (1) computed directly from the definitions (exact Fractions,
  true R, both lifts). For 40 high ends, D(k) was checked equal to the square digit from long division. Results: 119
  OK, 0 failures, and the address agrees with my interval formula to 10⁻⁹.

## Lean (`Coordinates.lean`, sha256 d3ebf48c…a2a0c6)

- Scan: the only hits are seven `#print axioms` lines. There is no sorry/admit/axiom/native_decide/IO/unsafe/etc.
- It states seven local integer identities and congruences: `lift`, `cell`, `address`, `shift`, `stable`, `binomial`,
  `locate`.
- Statement audit: each is exactly the identity used in §1/§2 (see above). It proves none of the analysis, the
  coverage, or the certificate.
- Compile: on eventeo against the program's Lean v4.36.0 / Mathlib v4.36.0 packages (links as in
  `contrib-check-pr46-a/lean`, not the author's pin fc4f59e), in a systemd scope with MemoryMax 7500M.
  `lake env lean -o build/Coordinates.olean src/Coordinates.lean`: **exit 0**, no warnings or errors. My `Ax.lean`
  imports it and gives exit 0. Axioms: `cell` uses [propext]; `lift`, `shift`, `stable` use [propext, Quot.sound];
  `address`, `binomial`, `locate` use [propext, Classical.choice, Quot.sound]. Logs: `A/lean/`.

## Not checked

- 92 itself;
- C12.60, C12.62 and XII15 Lemmas A, B, C, T beyond their recorded statements (each is used within its stated form
  and range; I checked that);
- the classical Fejér convergence theorem (cited);
- the contributed programs (not run).

## Rule breaches of my own

None. Everything on ivory was a few seconds and niced. Nothing was written under /tmp. eventeo ran at most two
processes. The certificate was restarted three times, each time after stopping the previous two processes by
recorded PID. The work took about two hours, at the limit of the budget, because of the restarts. Nothing of mine is
left running on ivory or eventeo (checked 01:52 UTC).
