# C6 variant request (2026-12-14): the algorithm is not in the source, so nothing was run

Written 2026-12-14 19:08 UTC. Status: **stopped at step 1**. The algorithm the request describes could not be
identified unambiguously, so it was not implemented and nothing was computed (no eventeo use).

## The request

Brute-force "the algorithm of C6" on small bases with two edits: (i) remove a digit-sum condition check; (ii) let
the first factor of a parameter d, given per case as (115, 163, 163) and also quoted as (125, 163), range over
[81, 127] where the algorithm has 125 and over [115, 181] where it has 163.

## What was searched

- A fresh shallow clone of `danstoyell/nice_numbers_research` at `2c578d2` (2026-12-13), in
  `../../2026-11-external/dan-1214/`. Also the older clone `dan-1130/`.
- This program's conjecture-6 work, which the public conjectures page links: `DAN12/C6` (existence proof),
  `DAN12/C6C` (the explicit-family probe), `C6A` (k ≥ 27), `C6M` (Mersenne-prime k), `ADVISOR/*c6c*`.
- Every `.md`, `.tex`, `.py`, `.lean`, `.c` and `.txt` file in all of these was searched for 115, 125 and 163
  (alone and as a factor `125·x`, `163*x`), "first factor", "sweet", "digit sum"/"digit-sum" and "constructive".

## What was found

1. **No source states an algorithm with d's first factor 115, 125 or 163, and none has three cases.** The
   numbers appear only in unrelated places: factor tables in `attack/h4-typical-coverage/nice_number_search.py`,
   lines 20 and 31; "base about 125" in `conjectures/conjectures.tex`, lines 120 and 324. So the request's
   constants (115 or 125, 163, 163) cannot be checked against a document. Neither version can be confirmed.
2. **The request's intervals are the "sweet-spot" d ranges of the p1 report at k = 14 and 15.** In
   `attack/p1-structure/REPORT.md`, line 9 gives the family as n = (a·bᵐ + r)/d with d² ∈ [0.4b, b]. Lines 42–44
   add ord_{d²}(b) ≥ 0.4b and give "repeat-free (1.4–1.9% of members)". `sweet_spot.py` (lines 36–44) adds
   gcd(d, b) = 1. Exactly:
   - b = 2¹⁴: d ∈ [⌈√(0.4b)⌉, √b] = [81, 128], odd, so [81, 127];
   - b = 2¹⁵: d ∈ [115, 181].

   125 lies in the first range and 115 and 163 in the second, but nothing in the repository fixes d at those
   values. The p1 code takes every sweet d (`sweet_spot.py`, lines 81–83). Its sweet-spot measurements are at
   b = 104, 200 and 500 only (`results/sweet_spot_measure.txt`), and none at b = 2ᵏ. The report's verdict is
   "killed" (line 5).
3. **A digit-sum condition does appear, in a different text.** Open problem 9 of
   `attack/h4-typical-coverage/nice_number_handoff.md` (line 185) asks for n ∈ A_b. A_b is the set of roots that
   pass the digit-sum sieve n² + n³ ≡ b(b−1)/2 (mod b−1) (line 160; `DigitSumOK` in
   `conjectures/lean/NicenessConjectures/Basic.lean`, line 72). The conjecture itself
   (`conjectures/conjectures.tex`, lines 162–166; `conj6constructive` in `Statements.lean`, lines 149–155) asks
   only for n ∈ I_b. So the requester is right that a digit-sum check is not part of conjecture 6. But no
   algorithm in the sources combines that check with a sweet-spot d.
4. **This program's own explicit-family probe** (`DAN12/C6C/NOTES.md`, published as `C6C/`) uses repdigit and
   rational families (A to E), none with a sweet-spot d or a digit-sum check. The constructive proofs `C6A` and
   `C6M` use other parameters, for example (μ, γ) = (5, 9) or (15, 3) in C6A §1 and h, d = ⌊p/10⌋ − 4 in C6M §1.
   None has 115, 125 or 163.

## What is ambiguous, and what would unblock it

- Which text "the algorithm of C6" is. It is probably a post in the discussion itself (a proposed algorithm
  built on the p1 sweet-spot family), and that text is not available here.
- What "d's first factor" means. Is d a product d₁·d₂, with d₂ a function of k? What are the three cases (k mod 3,
  k mod 4, parity)? What ranges do a, r and m have?
- Which of 115 and 125 is the real first value.

To run the request, the algorithm's exact text is needed: the formula for n, every parameter with its range per
case, and the digit-sum check as written. With it, the plan in the brief applies unchanged: exact enumeration
on eventeo for b = 2ᵏ, 4 ∤ k, from k = 5 up, four variants, witnesses at D ≥ 3b/4 verified independently.
A possible substitute is the p1 sweet-spot family over every sweet d (the request's intervals), with and without
the A_b sieve. It was **not** run, because it would be a guess at the algorithm.

## Reproduce the search

```
cd ../../2026-11-external/dan-1214
grep -rn -E "\b(115|125|163)\b" --include=*.md --include=*.tex --include=*.lean .
python3 -I -c "import math;[print(k, math.ceil(math.sqrt(0.4*2**k)), math.isqrt(2**k)) for k in (14,15)]"
```
