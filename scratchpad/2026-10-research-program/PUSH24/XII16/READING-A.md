# XII-16 reading A: `PUSH24/XII16/PROOF.md` (walls, Law B′, Theorems L and P, Corollary 12)

Recorded by the research coordinator from the referee's returned text (2026-12-16, about 07:30 UTC). The harness
refused the referee's own write of this file; the referee did not try another route, returned the report as text
and asked that it be saved here. It is reproduced unchanged in substance. The referee's code and outputs are in
`PUSH24/XII16/readA/` (`walls.py`, `lawb.py`, `table.py`, `extra.py`, `ledger_mine.py`, and the outputs in
`readA/ev/*.out`). Reading A follows the text line by line and re-derives; it did not read reading B.

## Verdicts

- **Proposition 4 and Corollary 5 (a)–(e):** PROVED AS STATED.
- **Proposition 6:** PROVED AS STATED.
- **Theorem B′** (with Lemma 8 and Proposition 7): PROVED AS STATED.
- **Theorem L, Proposition L′, Theorem L⁺, Theorem L₀:** PROVED AS STATED. One argument in L⁺ is only sketched; it
  is written out below (gap G1, expository).
- **Proposition M:** PROVED AS STATED.
- **Theorem P:** PROVED AS STATED.
- **Corollary 12:** PROVED AS STATED. It is conditional on the cited [C12], [X5.1], [S](a),(b), [V], and the
  cofactor theorems C12.13, C12.15 + C12.16, C12.32 and C12.34.

**Statement that may be recorded.** For every base b with m = b − 1 ≥ 2·10¹⁷ and m₆ = m/(2^{v₂(m)}·3^{v₃(m)}) >
10,560, there is no nice two-run number. More precisely, this holds for every m ≥ 2·10¹⁷ that is not of the forms
(α′), (β′), (γ′) of Proposition L′. The version with 31,886 and the forms (α), (β), (γ) is weaker and also proved.

## Line-by-line results

- **Lemma 1:** re-derived, including the type I and type H integrality and that k^± are integers.
- **Lemma 2:** both wrap cases checked.
- **Lemma 3:**
  - G = m(n/2)(ζDw + t) − npτqD²/2 + nDτ/m re-derived, using w = s − 1 − pqD.
  - (b/m)·G gives H/2 − Ω + nσε, using D²/m = D/N.
  - The parity claims are correct: type I with n even, and type H with p even (w even, t even).
- **Proposition 4:** the signed intervals re-derived for both signs of τ. The endpoints nε − j₂ε = −pε and
  nε + j₁ε = pε are right.
- **Corollary 5:** every equivalence re-derived.
  - |2Ω| or |Ω| < 1 follows from each hypothesis.
  - The conditions j₂ε < 1 hold.
  - All the "in particular" forms hold: (a) 6|τ|qD² ≤ m; (b) 7|τ|qD² ≤ m at qD = 2; (c) 19|τ|; (d) 2|τ|qD²;
    (e) 11|τ|.
- **Proposition 6, type I with ω ≠ 0:**
  - r|ω| > a always holds.
  - r ≤ 4|τ| + 1.
  - r²|ω| ≤ (a + 1)² < (4|τ| + 2)² ≤ N/2, by the convexity of a²/y + 2a + y on [1, a]. So the centred residue of
    r²·4τqD is r²ω.
  - j₂ε < 1.
- **Proposition 6, type H:** r′ is odd and ≤ 2|τ| + 1. r′²|ω′| ≤ max((a′ + 2)², 9a′) < (2|τ| + 3)² ≤ N/2;
  9a′ < (2|τ| + 3)² holds for every τ.
- **Proposition 6, translation cases:** both wraps re-derived, using c′ = c + 2qD (respectively s + 2qD), with
  4ε < 1 (respectively 2ε < 1).
- **Proposition 7:** the count 2n_I − 1 − 2λ ≥ Γ is right; λ is an integer.
- **Lemma 8:** N | gY ⟺ N₀ | Y. Part (c) is right: gcd(2u, N₀) = 4, and the parity of A decides which wall type is
  solvable.
- **Theorem B′ (i)–(iv):** each Γ re-derived.
- **Theorem L, Step 0:** re-derived, including v₂(m) = 2 for (4; 1; 16), since v₂(4mA ± 16) = 4 ≠ 3.
- **Theorem L, Step 1:** the algebra (100c₁ + 60)(σ − 11) ≥ 0 is right.
- **Theorem L, Step 2(b):** S·p₁ ≥ 11 holds because 2 ∈ Π always and 3 ∈ Π for (3; 1; 9). H is prime because
  m > 10·H\*².
- **Theorem L, Steps 3–5, class by class:**
  - The D chosen is odd wherever type H walls are used.
  - N₀ is as stated, and coprime to u (respectively 2u).
  - The A-parity split for (4; 1; 8), (9; 1; 54), (9; 2; 54) is right, with A odd forced when Q = 2.
- **Theorem L⁺, Step 6:** all classes checked.
- **Proposition L′:** the H\*\* values recomputed: 577, 962, 2,177, 2,688, 10,560, 11,201. The step σ ≥ 110 ⟹
  10c₁σ/(σ − 10) ≤ 11c₁ is right.
- **Forms (α)/(β)/(γ) and (α′)/(β′)/(γ′):** they cover every non-G·P row of the table.

**Corollary 12: the chain closes.**

- [V] removes 5 | m and m ≡ 2 (mod 4), which also covers G = 2, 5, 6, 10.
- [C12]: a ≠ 0 and a ≠ c are in its setting. The cases a = m and c = m are handled correctly.
- Theorem L then gives m = G·P with G ∈ {3, 4, 8, 9} and P ≥ 2.2·10¹⁶.
- Each cited result was opened:
  - **G = 3:** C12.16 Theorem C (M ≥ 44,184,955, under (H)). XII-13 Corollary C′ states explicitly that Theorem E
    of C12.15 (every prime M ≥ 631) implies (H). The two definitions of 𝒦₃ agree ((1; ±1) means 3x′³ ≡ ±1 mod M).
    ⌈13m/100⌉ − 1 ≤ L − ⌈7m/100⌉ checked by the referee.
  - **G = 4:** C12.32, every prime P ≥ 4·10⁶, no further hypothesis.
  - **G = 8:** C12.34, every prime P ≥ 2·10⁶, no further hypothesis.
  - **G = 9:** C12.13 Theorem C, every prime M ≥ 4,775,437, no hypothesis.
- No case is left.
- Theorem P uses only the bar 1/10: L/2 ≥ (m + 1)/10 > m/10.

**Ledger (§10):** every number recomputed with exact rationals (`ledger_mine.py`), and all match: 1.0168·10¹⁰;
481, 631, 541; 14,022,181; 105,656,515; 152,997,506 (with H\* = 24,040 of (9; 3; 27)); 4,813,046; 61,469,461;
1,441; 7.06·10⁷; W ≥ 2,689 and W ≥ 10,561 for every f; g·H\* ≥ N_min in all 15 classes.

## Gaps

- **G1 (expository, Theorem L⁺ only; not used by Corollary 12).** For (2; 4; 4), "H ∈ {P, 3P, 5P}" is shown only
  by examples. The full argument:
  1. If H has a prime factor p ≥ 7 with H/p > H\*, take h = p.
  2. Otherwise every prime factor of H is 3, 5, or greater than H/H\*, and there is at most one prime of the last
     kind. So H = 3^i·5^j·P′^{0 or 1}.
  3. If 3^i·5^j ∉ {1, 3, 5}, then 9, 15 or 25 divides H. Take h ∈ {9, 15, 25}: then 2h ≥ 11 and H/h ≥ H/25 > H\*.
  4. If P′ is absent, then 3^i·5^j ≥ 10¹⁷ and the same choice of h works.
  5. So H ∈ {P, 3P, 5P}.

## Slips

1. **Proposition 6 proof:** "(if it is, r|ω| = a + |ω|)" is unnecessary. r = ⌊a/|ω|⌋ + 1 > a/|ω| always.
2. **Remark (1) after Proposition 6:** min(8|τ|, N/3) ≥ a needs N ≥ 12|τ|(1 + 1/m). That holds under the remark's
   own N ≥ N_min, but the first sentence reads as if 6|τ|qD² ≤ m alone were enough.
3. **Step 5, (9; 1; 27) and (9; 3; 27) with f = 2:** "3·55·3·H\*" does not say which class's H\* is meant. The
   inequality needs the larger one, H\* = 24,040 of (9; 3; 27), which is what ledger line 12 uses.
4. **Table entry (4; 1; 8) at 8P (not an error).** The table, and Proposition M at 8P, over-include this case.
   With A even and D = 1 (N₀ = 2P), the two wall types interleave into one class modulo P (re-derived:
   e₀ ≡ c₀ + (P − 1)/2 mod P). That gives m/16 + 18 < m/10. The argument goes through Proposition 7 directly and is
   not one of Theorem B′'s cases (i)–(iv), since gcd(N₀, 2u) ≠ 1. The table is an implication, so nothing is wrong;
   it is only not sharp there.
5. **Remark (2)** ("for N ≤ 8|τ| no pair is forced") is a heuristic. It is not proved and not used.

## What was tested (the referee's own code, exact integer/rational arithmetic, nothing shared with the prover's)

- **`walls.py`, all digits, q ≤ 3, three representatives of τ, every D | m, both wall types.** Range: m = 30–56, 64,
  69, plus "slow" digits at m = 72–800 and at 2048, 2187, 3000, 3375, 5184, 6075, 6561, 6912, 10368 (composite,
  even, 5 | m and prime-power values). Lemma 1: about 4.0M checks. Lemma 3 and the parity of H: about 4.4M checks.
  Proposition 4: about 470k walls where the criterion applies. Corollary 5: (a) 68k, (b) 89k, (c) 82k, (d) 42k,
  (e) 52k walls. Proposition 6: type I 110k walls with r = 1, 7.3k with r > 1, 3.6k in the translation case; type H
  47k walls with r′ = 1, 10.5k with r′ > 1, 972 in the translation case. Result: 0 failures. A sanity check of the
  cube-digit formula against long division also passed.
- **The data form of [W-D] at q·D = 2 is false.** The referee's own run found a failure at b = 70 and re-checked
  the prover's first three counterexamples, (70, 7, 2, −4, 1, 3), (130, 124, 2, 8, 1, −18) and (209, 18, 1, 8, 2,
  −3): in each, neither data-form pair collides, while the pairs of Corollary 5(b) do. Not all 135 were recounted.
- **`lawb.py`, own Theorem B′ (best D over all divisors, exact r and r′):** against all 80,025 exact long ends in
  `PUSH24/XII11/data/elines_1001_1e6.txt`: 79,584 have a bound, 0 violations; the tightest is 0.99991, at
  m = 999,928 = 8P, class (4; 1; 8), case (i), D = 2. Against the longest window of distinct exact cube digits over
  [−m, m] for 9,006 digits (m = 2000–2350 and 3000, 3003, 3584, 3888, 4036, 4096, 4374, 5045, 6009, 6561, 7063,
  8072, 9081, 12108, 20000, 24576, 26244, 28028, 32768, 40500, including 5 | m, 7P, prime powers and smooth m):
  0 violations; the largest window/bound is 0.9983.
- **`table.py`, independent table** (written before `tests/t6_table.py` was looked at; that file was never opened).
  Test: for every admissible class and parity of A, is there any divisor D and any case of B′ that excludes? If
  not, (class, m) must be in Theorem L's table, or in L⁺'s list. Inputs: G·P, G·p·P, balanced G·P₁·P₂, G·P², and
  heavy 2^e·3^f·H moduli, including 5 | m and m ≡ 2 (mod 4). Runs: 12,000 synthetic m at 2·10¹⁷ and 12,000 at
  1.02·10¹⁰, each half with the table constants and half with the L′ constants (about 147,000 class cases in all),
  plus 5,248 cases at the thresholds of Step 5 and Proposition L′. Result: 0 problems.
- **Proposition M:** at 400 synthetic 3P, 4P, 8P, 9P, the referee's best bound never exceeds the claim.
- **Table against the data:** all 45,787 long-end class digits of the data (5 ∤ m, m ≢ 2 mod 4, b ≥ 1,001) are in
  the table. This tests the statement only, far below the theorem's range.

## Not checked

- The cited results' proofs ([S], [V], [C12], [X5.1], C12.13/15/16/32/34): only their statements and hypotheses.
- The prover's test programs and outputs.
- The §5 data ratios ("0.98–1.00", "1.728 at qD = 9").
- §8.
- The C12.35–41 remark in §7.
- Exact ends above m ≈ 10⁶: the B′ tests reach only that far; above it, only the arithmetic was tested.
- `tests/t6_table.py`: not read.

## Against the earlier reports

Reading B was not read. While inserting its State line in the plan file the referee saw B's one-line summary
("PROVED AS STATED … two expository slips"), after all its findings were done. On that summary the two agree.

## Rule breaches reported by the referee

- The statement-first notes were not written before the proof was read (§0 was read and the reading went straight
  on); the file holding them was then refused by the harness.
- One eventeo call hit its ssh timeout while the remote process kept running; it was killed by its recorded PID.
- One run was cut by its own `timeout 540` and its output lost; it was re-run with a smaller sample.
- About 25 CPU-minutes on eventeo in total; nothing over 5 s on ivory.
