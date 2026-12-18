# Pull request 68 (`heavy-seven`), referee B (written 2026-12-18, finished 05:43 UTC by `date -u`)

Contribution read in `~/projects/niceness-conjectures/contrib/lumen/heavy-seven/` (PROOF.md, NOTES.md, Seven.lean;
bounds.py, test.py, reproduce.sh were not run and not used). My files: `contrib-checks/pr68/B/` (FIRST.md, written
before the proof; `ledger_b.py`, `digits_b.py`, `ends_b.py` and their `.out`, run on the M4 in
`~/claude/contrib-check-pr68-b/`, one process at a time, nice 19). I did not read referee A's files.

## Verdicts

- **(i) Local theorem: PROVED AS STATED** (two harmless slips, below).
- **(ii) Synthesis (§6): the LOGIC of the handoffs is correct.** Every (class, shape) cell that Theorem L, its table,
  Proposition L′ and Corollary 12 leave open above 2·10¹⁷ lands in exactly one input, and each input is used in the
  form and range in which it is stated. The synthesis is a conditional statement; its pending inputs are #64, #66 and
  (for its third reading) #60.

## Recordable statements

**(i) Local theorem.** Let m = b − 1 = 7·2^i ≥ 2·10¹⁷ (i ≥ 55). If n = [a]^u[c]^v (a ≠ c, a ≠ 0, u, v ≥ 1) is nice in
base b, then neither run has length ≥ m/10 with a digit x such that gcd(x², m) = 7 (x odd, 7 | x). Proved on the way
(single digit, no partner): a digit with gcd(x², m) = 7 and an end ≥ ⌈.085m⌉ has x³ ≡ ±49 (mod 7m) (exactly two
such digits, summing to m), and no such digit has an end ≥ ⌈.115m⌉. Inputs: [C12] (with "the forced digits are digits
of n², n³", XII2 §0), [X5.1], XII15 Lemmas A–F, H and the proofs of Propositions 1, 2 (re-run here at the bars .085,
.115 and with an external cube), XII8's cube expansion (re-derived here). Not Theorem S, not any pending PR.

**(ii) Synthesis.** IF [V] (XII14 Prop. V); [C12]; [X5.1]; [S](a) from 10¹⁶ and (b) from 2·10¹⁷; XII16 Theorem L, its
table, Proposition L′ and Corollary 12 (with [C3], [C4], [C8], [C9]) at m ≥ 2·10¹⁷; the rows C12.35 (3^e, e ≥ 16),
C12.37 (2^e, e ≥ 24), C12.38 (4·3^j, j ≥ 14), C12.39 + C12.40 (9·2^i, i ≥ 21), C12.41 (3·2^i, i ≥ 23), each "no nice
two-run number"; #60 = C12.45 (2^i3^j, i, j ≥ 3, m ≥ 10¹⁶, no nice two-run number); #64 (m ≥ 10¹⁶, class (4;2;16):
J, K < m/16 + 100√m); #66 (m ≥ 10¹⁶, 7 ≤ m₆ ≤ 31,886, gcd(x², m) = 9: J, K < ⌈m/10⌉); and (i) above — THEN no base
b with b − 1 ≥ 2·10¹⁷ has a nice two-run number.

Cells (m ≥ 2·10¹⁷, after [V]: 5 ∤ m, m ≢ 2 mod 4; units by [S](b); m₆ = m/(2^{v₂}3^{v₃})):

| cell | closed by | form used / range stated |
|---|---|---|
| m₆ > 10,560 (incl. 3P, 4P, 8P, 9P) | Cor. 12 + L′ ([C3/4/8/9] from P ≥ 4.5·10⁷) | whole base / m ≥ 2·10¹⁷ |
| m₆ = 1: 2^e, 3^f, 4·3^f, 3·2^e, 9·2^e | C12.37, .35, .38, .41, .39+.40 | whole base / thresholds ≤ 2·10¹⁷ |
| m₆ = 1: 2^e3^f, e, f ≥ 3 | #60 (C12.45) | whole base / from 10¹⁶ |
| m₆ = 1, e = 1 | [V] | — |
| 7 ≤ m₆ ≤ 10,560: (4;2;16), α′ | #64 | single digit / from 10¹⁶, every odd cofactor |
| 7 ≤ m₆ ≤ 10,560: all g = 9 classes, β′, γ′ | #66 | single digit / from 10¹⁶, 7 ≤ m₆ ≤ 31,886 |
| m = 7·2^e (m₆ = 7): (7;1;49) | (i) | PAIR statement / from 2·10¹⁷ |
| m₆ > 1: (3;1;9), (4;1;8), (4;1;16), (8;1;64) | Theorem L table itself (shapes need m₆ = 1 or G·P) | — |

At 7·2^e the only classes Theorem L allows are (7;1;49) and (4;2;16) (3 ∤ m; (4;1;8) only at 2^e, 4P, 8P;
(4;1;16) only 4P; g ∈ {2, 8} need v₂(m) ∈ {1, 3}; g = 28 is no class), so the row is closed by (i) + #64 at the level
of the nice number, which is how §6 uses it. No cell lands nowhere; no input is used outside its range.

## Gaps and slips (none affects a verdict)

1. Slip, §2: the plateau condition "p − r ≥ d₀ + 2g/M" is stronger than the needed d₀ + 2/b; harmless.
2. Slip, §5 table: the "error ≤" column is a crude upper bound (their closed-form A, B); my exact series give
   smaller errors (below), so the inequalities hold with more margin than claimed.
3. Remark, §2 "R is odd since N is even": for gcd(RX, m) = 7 this suffices (v₇(m) = 1, R and X odd); correct.

## What I recomputed and tested

- **Every row of §5** from XII15 §5 (exact trapezoid series, N = 200,000 + tails) at m = 2·10¹⁷, with support and
  plateau conditions in exact fractions (`ledger_b.out`): left/error = 9.0 (extraction, λ = .023831), 17.0 (long,
  d₀ = .6879 ≤ .712), 11.7 (U₀ = 7, Q = 3, d₀ = .4893 ≤ .494), 11.3 (Q ≥ 4 and 14 ≤ U₀ ≤ 400), 7.8 (cross g = 1, 4,
  q = 8), 56 (interior). Supports .59 ≤ .595, .804 ≤ .805, .084 ≤ .085: tight but exact. Spans 4.80 > 4, 20.3 > 7.
- **By hand:** windows = XII15 Lemma B; Lemma A and Corollary A use the cube only through F and z, so an external
  cube is allowed; Lemma D(i) with d = gcd(X, m) = 7 and both axes ≥ m/(7q²|·|); d₀ = XII15 Prop. 2's t̄ with g = 7,
  u = U₀; 49 | τ; parity kills Q = 2 at U₀ = 7; "other run > .085m, g ∈ {1, 4, 7}"; the step ±392/m mod 4 along k ≡ 0
  (8); equal signs ⇒ a = c, opposite ⇒ a + c = m; X = 3ac² − 2c³ ≡ 5a³ ≡ ±245 (mod 7m), odd; the middle F(k)
  (from b^j ≡ 1 + jm + C(j,2)m² mod m³; the f ≤ v terms move b·{F/m} by < 4/b⁴, and F/m ∉ ℤ as m ∤ X).
- **Exact digits** (`digits_b.out`): the two (7;1;49) digits by brute force for i = 5…10 (sum = m); 2,700 digit
  comparisons of real words n², n³ (i = 7, 8, 9, both orders) against the low-cube, low-square, high-square and
  middle-segment formulas: 0 mismatches. At i = 55, 56, 64, 100: for each seven digit, both orientations, a random
  partner with g = 1 and with g = 4, I located the proof's circuit centre (step = ±392/m exactly) and checked every
  position with |j| ≤ 1,500 where Lemma A predicts a collision: 20,422 checked, all equal by exact digits, nearest
  collision |j| ≤ 14. Middle segment (a + c = m) at the same i: centre (step ∓245/m exactly), 14,360 predicted
  collisions, all equal, nearest |j| ≤ 1.
- **Control far below range** (`ends_b.out`): exact J, K of every gcd-7 digit at m = 7·2^i, i = 6…13: longest end
  .0915m (i = 9, a ±49 digit); no end ≥ .115m; above .085m only the class digits.

## Not checked

XII15's lemmas themselves (relied on as read twice); the cited inputs #60, #64, #66, the rows and [C3/4/8/9]
(their statements only); Lean (B does not compile; scan of Seven.lean: only two `#print axioms`, no forbidden
construct; it proves the sign/sum/lift algebra (`middle`) and the circuit selection (`circuit`), not the theorem).

## Rule breaches

None. Nothing of mine runs on the M4 or ivory.
