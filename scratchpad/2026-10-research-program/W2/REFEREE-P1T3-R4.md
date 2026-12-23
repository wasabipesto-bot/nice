# Referee report on R4 of W2/REFEREE-P1T3.md: level 3 for b = 2p², p ≥ 13

*Written by the author of `W2/P1T-LEVEL3.md`, acting as referee of the proof in `W2/REFEREE-P1T3.md` §8a, on
2026-12-23. Nothing in `W2/REFEREE-P1T3.md` or `W2/p1t3-ref/` was changed. My scripts and outputs are in
`W2/p1t/level3/` (`r4table.py`, `r4table_out.txt`, `run2p2.sh`, `tk_2p2_K4.txt`).*

## Verdict

**Proved as stated.** For every prime p ≥ 13 and b = 2p²: T₄(b) ≤ (b − 6)·T₃(b). The three bases b = 50, 98, 242
(p = 5, 7, 11) are settled by exact count. I recounted them with my own program, and also b = 338 (see the last
section). No repair is needed. One remark on the wording is at the end.

## Line by line

1. **Setting.** For b = 2Q with Q = p², every node has p ∤ r₀ (TB.4 §4a, refereed). Lemmas 2, 3′ (a), (b), 5, Corollary
   4, Theorem B (i) and Theorem C hold with q replaced by Q (TB.4 §4a). Lemma 8 needs only b ≡ 2 (mod 4), Q odd and P
   even: it holds. R₃(2Q) is the set of all even depth-3 nodes.

2. **p-special.** The definition is r₀ = 2s with p | 1 − 3s. These are the p residues s ≡ 3⁻¹ (mod p) of s mod p². All
   of them are nodes, since p ∤ s and 2s ≢ 1 (mod p²). The set contains the "special" residue of the 2q argument
   (3s ≡ 1 mod p²).

3. **Collision term.** For an even node with Π₂ = Π₃, the collision set is the solution set mod Q of
   2s(1 − 3s)τ ≡ (c′ − c)/2.
   - Not p-special: the coefficient is a unit mod p², so there is exactly one solution.
   - p ∥ 1 − 3s: there are 0 or p solutions.
   - p² | 1 − 3s: there are 0 or Q solutions.

   So the term "+p (or N = 0)" in E covers every p-special case; it is an upper bound in the last one.

4. **Lemma 6 for 2p².** In the coordinate y on E_Π, φ(y) = 3s·y + w′ with 3s a unit mod Q.
   - **S = K with both letters fixed:** both preimages lie in C, so |C| ≥ 2. Then |C| ∈ {p, Q}, and L ≥ 2p ≥ 10.
   - **A swap:** (3s + 1)(y_α − y_β) ≡ 0 (mod p²) with y_α ≢ y_β (mod p²). This forces p | 3s + 1, whatever v_p(y_α − y_β)
     is (0 or 1). Then p ∤ 1 − 3s, because p | (3s + 1) + (1 − 3s) = 2 would follow. So |C| = 1 and TB.4's argument
     applies: τ_c ∈ S would make d₂(τ_c) a fixed point of φ inside a 2-cycle, which is impossible.

   Correct. My own first judgement (in `P1T-LEVEL3.md` §5) was wrong exactly here.

5. **Lb ≤ L with "special" read as p-special.**
   - u = 1, p-special: C = ∅ gives S ≠ K (a τ in S ∩ K would lie in C), so L ≥ 4. C ≠ ∅ gives |C| ≥ p, so L ≥ 10, or
     L = b.
   - u = 0, p-special: L ≥ 0.
   - u ≤ 1, not p-special: |C| = 1.

   Correct.

6. **Step 1.** h = Q·b² = 4Q³, so Q³ | h, and both 2-adic valuations are ≥ 4 > 3. Members come in pairs τ = t mod Q.
   **Step 3 (c).** At most (Q + 1)/2 integers in [0, 2Q) lie in a residue class mod 4 (2Q ≡ 2 mod 4). **θ.**
   θ(p) = p + 2Q² is TB.4 Theorem B (i) for 2p², and it keeps r₀, hence p-specialness. Correct.

7. **Class bounds, recomputed independently** (`r4table.py`, exact fractions, A = (Q + 1)/2, and min with 0 where a
   p-special family with x = y may be empty).
   - Non-p-special rows: those of Theorem E with q → Q. They give (Q − 79)n₀₀ + (Q − 23)n₁₁, (Q − 41)n₀₀, and ≥ 0.
   - p-special rows:
     - (0,0), w₁ = 0: 6(Q − 8 − p) − 12A = −54 − 6p;
     - (1,0) and (0,1), w₁ = 0: Q − 19;
     - (1,1), w₁ = 0: ≥ 0;
     - (0,0), w₁ = 1: 4(Q − 6 − p) − 6A = Q − 4p − 27, or 0;
     - mixed, w₁ = 1: Q − 9;
     - w₁ = 2: ≥ Q − 2p − 9 ≥ 0.
   - Sums per (r₀, w₁): (Q − 6p − 73)n₀₀ + (Q − 19)n₀₁ for p-special w₁ = 0, and ≥ 0 elsewhere for p ≥ 7.

   Every entry agrees with §8a.

8. **Where 13 comes from.** The binding coefficient is Q − 6p − 73 (p-special, w₁ = 0, a (0,0) parent with its
   θ-image). It is −78, −66, −18 at p = 5, 7, 11 and +18 at p = 13. Non-p-special classes need Q ≥ 79, i.e. p ≥ 11. My
   `r4table_out.txt` shows all class sums ≥ 0 exactly for the primes 13 ≤ p ≤ 59 tested, and some negative for
   p = 5, 7, 11.

9. **Exact counts, my own program** (`tk.c` of the first assignment: full 128-bit arithmetic mod b⁴; M4, one process,
   nice 19, PID 90655, started 17:47:28 UTC; output `W2/p1t/level3/tk_2p2_K4.txt`). Excesses (b − 6)T₃ − T₄:
   - b = 50: T₃ = 71034, T₄ = 2689152, excess 436344;
   - b = 98: T₃ = 680018, T₄ = 58095415, excess 4466241;
   - b = 242: T₃ = 12035855, T₄ = 2758299707, excess 82162073.

   These equal the referee's three figures. b = 338 (p = 13): T₃ = 33952602, T₄ = 11038832692,
   excess 233431172, equal to the referee's figure; the run finished by 17:49:46 UTC (`run2p2.done`).

## Remark (wording, not a repair)

§8a says Lemma 6 "does not change". Its proof does change: the "fix both" case now ends with |C| ≥ p instead of the
contradiction |C| ≥ 2 > 1. The statement is unchanged.

## Not checked

Levels ≥ 5 for 2p². The referee's code (I compared outputs only). p ≥ 61 in `r4table.py` (the bounds are
polynomials in p with positive leading terms, and the coefficients are ≥ 0 for every p ≥ 13: Q − 6p − 73 increases
for p ≥ 3).
