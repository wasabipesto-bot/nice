# C6A: referee C's check (third reading, 2026-12-15, 02:51–03:36 UTC)

## Verdict

**PROVED AS STATED** (with the corrections listed in the note at the top of `PROOF.md`; I add no new gap). For every
k ≥ 27 with 4 ∤ k, the explicit n_k of §1 lies in I_b (b = 2ᵏ) and its square and cube use at least 3b/4 distinct
digit values; k₀ = 27.

## The statement that may be recorded

As in `CHECK.md` / `CHECK-B.md` ("the theorem as I would sign it"); I implemented §1 from the text (`checkC/c6.py`) and
get the paper's parameters at k = 27 (j = 8, m = 1280, s = 20234, V = 307, δ = 1785, J = 2, ρ = 663) and the same
lane-bound values at every k I ran. Scope: the constructive form for every b = 2ᵏ ∈ ℬ with k ≥ 27 (not for every
b ∈ ℬ; the open k are listed in `CHECK-B.md`, k = 3, 5 being settled by Lean witnesses).

## Gaps

None new. The gaps the earlier readings closed (existence of the canonical member and Lemma 3.2's side conditions
for every k; Ext′ enlarged per piece; H1b redundant; third-1 margin needs s ≥ 18) I confirm. The first two and the
fourth I also check numerically for every admissible 22 ≤ k ≤ 2000 with my own code (`paramscan.py`; exact integer
length bounds, no floats). On H1b: once a lane's extent is shorter than p, the columns being disjoint as integers is
enough, and parity is not needed.

## Slips

None new beyond the header note. A minor point that only makes the bound conservative: `lanebound.py` subtracts 6 from
N_S for X₁ = 0, but 3 is enough. Half-1 lane values are distinct, so there is at most one X₁ = 0 per half-1 lane. At
k = 27 exactly one such position occurs.

## What I recomputed and tested (all my own code, `C6A/checkC/`)

1. **Parameters and lengths**, 22 ≤ k ≤ 2000 (all admissible k): the canonical member exists and is unique; s ≥ 2;
   the even-k numerators are divisible by 3; 10(s+1+2c*) < 4b, 6(v₀+m+1) ≤ 5p, v₂+m < p, v₁ᶜ − 2(m−1) ≥ 2, o ≥ 0;
   the H1a step minima; and ℓ(n²)+ℓ(n³) = b from n/b^{L−3} ∈ [c*p², c*p²+b²). 0 failures.
2. **Big integers** (`smallcheck.py`): 26 members at k = 11, 13, 14, 15, 18, 19, with four phase pairs each. I
   checked n ∈ I_b, W₃ₛ = 0, Lemmas 2.2, 2.3, 2.4 and 4.1 exactly, and the Lemma 3.2 digit against the true digit at
   every used position: **0 mismatches**, G ≤ D everywhere.
3. **Exact G** (`gcount.c`): the digit is ⌊bx/pᵉ⌋ at every used position, and the margin is checked at every
   position (0 violations). At k = 27 the prefixes come from a **direct convolution** A³, A² mod p³, so they do not
   depend on Lemma 2.2. Lemmas 2.2 and 2.3 agree at all prefixes. I validated the program against true big-integer
   digits at (18, 6) and (19, 4).

   | k | G/b | comment |
   |---|---|---|
   | 27 | **0.754570** (G = 101,276,666) | N_S, N_C, \|C\|, \|S∩C\| identical to §6 |
   | 29 | 0.773507 | |
   | 30 | 0.793241 | |
   | 31 | 0.802439 | |
   | 33 | 0.774413 | run after I read the earlier reports |

   All are ≥ 3/4 and ≥ the paper's L(k). At k = 29–33 the third-wise pre-carry values were injective
   (|C| = N_C at 29, 30, 33).
4. **Lane bound** (`mylane.py`, written from the statements of Lemmas 4.2–5.4): H(k) holds and L/b equals §6/§9 to
   four or more decimals at 27, 29–35, 37–39, 41, 42, 43. Lemma 4.2's congruence holds at every row.
5. **§7 by hand**: the band picture (15 + 12 contact pairs, overlap p/6, 8U gaps), every deviation in (b), the
   constants 342/162/279/438, and max(113.4/x + 162x²) = 1194.5. `anabound.py` evaluates the exact bound
   5p/6 − 45b/m − 342s − 162m² − 279m − 438 ≥ 3b/4 and 2η*+2 < p/180 for every admissible 41 ≤ k ≤ 2000: true
   (0.81727b at 42, 0.83281b at 61). It is false at 37–39, so the computed range up to 41 is really needed.
6. **Lemmas 1.2, 3.1, 3.2, 4.1, 4.3, 5.1–5.4** read line by line: the X_hi/X_lo split, the term rows m−1−ρ and
   m−1−ρ₂ and which thirds they hit, the tail bound, the carry count, and the union bound. Correct.

## Not checked

- True digits of n², n³ at k ≥ 22. My Python big-integer run at k = 22 did not finish in 9 minutes. Referee A did
  this with GMP at 26, 27 and 29.
- Exact G at 34, 35, 37–41, which is too large to compute. §8, C6M, and poly(b) beyond reading.

## Against the earlier reports

All three readings agree: no error, the same G(27) decomposition, and the same L(k).

**Found earlier but not by me:**
- B's GAP 2 (the third-1 margin uses e₁ > 0).
- The "+s" slip and k = 3, 5 (both are in the header note, which I had read).
- A's exact D(27) = 0.757844b with GMP, which is stronger than my G at 27.

**Found by me but not earlier:** exact G at k = 31 and 33. B had 29 and 30 and A had 29, so every admissible k ≤ 33
now has an exact proved count. Only 34, 35 and 37–41 rest on the lane bound alone.

## Relation to the Lean proof F6A (k ≥ 36)

The Lean length, prefix and digit layer (`root_len`, `Gset_sub`, the prefix lemmas) is proved under the hypotheses
`Side k` and `HeadOK k`. Both hold numerically for 27 ≤ k ≤ 35 (my item 1), but Lean discharges them only for k ≥ 36
(`side_of_ge`). Lean's count is a different, weaker set (4/5 packing, no contact pairs) that is below 3b/4 for k ≤ 34.

So the written proof for 27 ≤ k ≤ 35 rests on three things Lean does not cover:
- (a) the exact G at k = 27;
- (b) Lemmas 4.2–5.4 (the injectivity, the carry count and the union bound with the corrected Ext′) together with
  the computed L(k) at 29–35;
- (c) Lemmas 1.2 and 3.2 instantiated at those k.

**How solid that part is:**
- **k = 27:** very solid. G was computed four times independently (author, A, B, C), and A computed the true D
  with GMP.
- **k = 29, 30, 31, 33:** solid. Exact G ≥ 3b/4 was computed independently of §4–5; A also has the true D at 29.
- **k = 34, 35:** the weakest point of the whole result. They rest only on the hand-proved Lemmas 4.2–5.4 (read by
  three referees) and on L(k) computed by three independent programs (0.7899b, 0.8005b; margins 0.040b and 0.050b).
  No machine check and no exact count covers them.

## My rule breaches

None that I know of. On ivory I ran each script niced, capped and under 5 s, with load ≤ 1.9; nothing was written
under /tmp. On eventeo, in `~/research/reading-c6a-c/`, I ran one foreground process at a time at nice 15, about 32
core-minutes in total. Two Python runs were ended by their own `timeout` (k = 22 at 550 s; (19, 8) at 250 s). I
deleted the 1 GB k = 33 bitmap, and nothing of mine is running on either machine.
