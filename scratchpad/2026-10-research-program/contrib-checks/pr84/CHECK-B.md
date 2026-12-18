# PR 84 (`unit-arcs`, issue 83): referee B (written 2026-12-18, 18:40 UTC)

## Verdict: PROVED AS STATED

I found no gap. I re-derived every step of §1–§3 and the diagonal application by hand
(`pr84/B/derivation.md`). I implemented the proof's construction independently and checked its conclusion
digit by digit on 944,640 ends. The theorem's conclusion (J, K < ⌈m/10⌉, with a window collision at
|k| ≤ √(2m) + 3h² + 1) holds on 109,064 ends at h = 2…40. None of my attempts to break it succeeded.

## Recordable statements

1. **Theorem.** Let h ≥ 2, m = b − 1 = hN ≥ 2048(h² + 2)², 1 ≤ a < h, gcd(a, h) = 1, Z ∈ {1, −1}, and suppose
   x = Z + aN satisfies gcd(x, m) = 1. Then J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. At each end the cube digit at
   some k with 2 ≤ k (high) or k ≤ −1 (low) and |k| ≤ √(2m) + 3h² + 1 equals the square digit at an address of
   the window of XII15 Lemma B. A non-reduced a/h reduces to a smaller h, which only weakens the size
   condition. This covers XII15 Proposition 6, which needed m ≥ 10¹², for all m ≥ 14,108,672 at h ∈ {2, 3, 9}.
   Cited: XII15 Lemmas A and B (at g = 1) and T, as stated there.
2. **Diagonal application.** Let x be a unit with m | Q(x³ − Z) and m | rQ²(x² − 1), and put D = gcd(m, rQ²).
   Then x ≡ Z (mod m/D), and h := m/gcd(m, x − Z) divides D. Either x ∈ {1, m − 1} (Lemma T, m ≥ 71), or x has
   the form of 1 with this h, provided m ≥ 2048(h² + 2)². An upper bound on rQ² may replace h in that test.
   For the unit line of divisor-ranks §3 (caps rQ² ≤ 10, 28, 45), this holds for every m ≥ 8,414,676,992
   (h ≤ 45), so it holds at 9·10¹². That line has m | rQ²(x² − 1), which I re-derived from the definition of r
   in divisor-ranks §1.
   The largest h allowed at each threshold: h ≤ 9 at 1.6·10⁷, h ≤ 26 at 10⁹ (so 88's h ≤ 24 is fine),
   h ≤ 66 at 4·10¹⁰, h ≤ 148 at 10¹², h ≤ 257 at 9·10¹².

## Gaps, slips

No gaps. Some small points:

- In §2 (orbit case), "the midpoints … one lies on that side" needs the side to be a closed interval of length
  ≥ 1/2 and the coset spacing to be ≤ 1/2. Both hold. The 1/20 piece then fits because the side is longer
  than 1/10. These are true but left implicit.
- In the shared case, the congruence u·(J₀(k + u) − J₀(k)) ≡ u uses (1) multiplied by C(u) and by k, and
  h | eu. I checked it; it holds for every even representative u.
- The constant is tight but correct: η + 2(K* + 12)/m ≤ 1/32 + 1/512 = 17/512 < 1/30 (510 < 512).
- In §3, 3ah ≤ C(W) is an equality at h = 2. The strict bounds on κ still hold, because of the terms 2W and
  W/m.

## Derivations for h = 2 and h = 3 (details in `B/derivation.md`)

- **h = 2.** A unit forces 4 | m. Then c = 0, u = 0, R = 1, e is odd, and we are in the shared case with k odd.
  The start is ε/4 and τ ∈ {1/4, 3/4}. Neither arc ([1/4, 7/20] or [3/4, 17/20]) meets 0 or the cut, so the
  piece is the full 1/10.
- **h = 3.** The orbit case never occurs. If N ≢ 0 (mod 3), being a unit forces N ≡ Za, so c = u = 0: one cut,
  a piece ≥ 1/20. If N ≡ 0, then e ≡ 0 and we are in the shared case with u ∈ {2, 4}: a piece ≥ 1/30.

## Controls (all on the M4, own code; outputs in `B/`)

- **Digit code.** `arcs_b.c` computes digits from the definitions: long division for the high digits, b-adic
  digits for the low ones, with exact base-m arithmetic. Each window collision it finds is re-verified with
  modular powers.
  - Check against a separate pure-Python implementation (`check_small.py`): all 43,768 unit-form digits with
    80 ≤ m ≤ 1,500 (J, K and first collision), 0 mismatches.
  - `check_mid.py` checks 52 ends with m up to 10¹³, again 0 mismatches.
- **Above the bound** (`above.out`). For every h from 2 to 40:
  - Bases: 48 consecutive N from the bound, 24 random N, N prime, N a power of 2, h³ | N, N ≡ 1 (mod h³),
    a smooth N, a square N, and m ≈ 10¹¹, 10¹², 4·10¹².
  - Coverage: all reduced units, both ends: 54,532 units and 109,064 ends.
  - Results: no long end, and every end has a verified window collision with |k| ≤ K*. The longest end was
    0.0039·m (h = 3, m = 247,851).
  - The brute-force first collision sits closest to K* at h = 2, 3: largest ratio k/K* = 0.85 (h = 3, m = 729,468).
- **XII15 Proposition 6's range** (`prop6.out`). I took one base near 10¹² for every N mod h³ at h = 2, 3, 9.
  - These cover all 11,824 reduced classes. XII15's 17,656 also counts the 5,832 classes a ∈ {3, 6} at h = 9,
    which reduce to h = 3.
  - Each class has a collision with |k| ≤ the new, smaller K*.
- **The proof's own construction** (`mech.py`, exact rationals; `mech_above.out`). For each end:
  - Steps checked: the identities of §1, the selection of §2 in both cases, the sweep of §3 (first hit in the
    piece shortened by (K* + 12)/m), Lemma A (i) and (ii), the address in [7, m/10 − 7], the window, and |k| ≤ K*.
  - Finally, the actual digit equality of cube and square at the predicted address.
  - Coverage: h = 2…40, with every N mod h³ just above the bound for h ≤ 12 and 600 random residues for
    h > 12, plus random and far bases.
  - Results: 944,640 ends, 0 failures. Smallest selected piece 0.0339 (h = 11), which is ≥ 1/30. Largest
    k/K* is 0.967.
  - At h = 9 the smallest piece is 0.0494. This is below XII15's optimal-table value 41/810, which is
    expected, because the rule here does not choose the optimal arc.
- **Below the size bound.**
  - The theorem's conclusion (`below.out`) was checked exhaustively in N for h ≤ 6, and on 600 sampled N per h
    down to bound/10⁴ for 7 ≤ h ≤ 40.
    - The largest m with a long end are 120, 396, 480, 410, 348 for h = 2…6.
    - The largest m with no window collision within K* are ≤ 1,125, and 539 for h = 7.
    - For h ≥ 8, the sampled range (down to bound/10⁴) found none.
  - The proof's construction (`mech_below.out`) first fails ("no hit in the shortened piece") at m between
    0.07 and 0.25 of the bound, for example 2,815,047 at h = 9. So the constant 2048 is the proof's own
    margin, not a sign that the statement is sharp.

## Not checked

- `Arcs.lean`: I read it. The scan is clean (only `#print axioms`). Its statements match the text's
  selection and period steps in units of 1/(60W). Referee A compiles it; I did not.
- The sweep and the application are in writing only, as the contribution says. I checked them by hand and by
  `mech.py`.
- I did not re-check the caps r ≤ 10, 7, 5 of divisor-ranks.

## Rule breaches

None. I ran nothing of the contribution. All computing was on the M4, inside `~/claude/contrib-check-pr84-b/`,
one niced process at a time. Two waiting shell loops on the M4 ran the jobs in sequence. Both have finished
and nothing of mine is running on the M4 or on ivory. I ran one smoke test of `mech.py` on ivory (5 bases,
under a second, niced, with a memory cap). Nothing was written under /tmp.
