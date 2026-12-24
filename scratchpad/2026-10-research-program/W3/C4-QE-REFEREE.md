# Referee report on `W3/C4-QE.md` (conjecture 4, leg 4: the trade-off and the verdict on Proposition E)

Brief: `W3/BRIEF-C4Q-REF.md` (rules) and the director's message of 2026-12-24. My files: `W3/c4qe-ref/`
(`qe_ref.py`, my `pinned_ref.py`, outputs from the M4 folder `w3-c4qe-ref`). Started 19:26 UTC (`date -u`).
No code of the author's was used.

## 1. Verdict table

| # | Statement | Verdict | One line |
|---|---|---|---|
| 1 | Exact parameters | **proved**, one slip | s, e fixed by b, e ≤ 1, a prefix has exactly s + e digits, a suffix at most s; §2 then says "the suffix length is s exactly" (defect 1). |
| 2 | Lemma T0 | **proved after a small repair**, in the form WITH v_p(3) | False without v_p(3) (b = 30: X = {10449, 12393}, Y = {20000} of `W3/C4-Q.md` §5). Needs X, Y of nonzero entries and inside the valid ranges (defect 2). |
| 3 | Proposition T | **proved as stated** | Sum of the second and third condition; Mx < U and My < B from two entries; my enumeration agrees. |
| 4 | Deduction from (A) | **valid as arithmetic** | 4s − O(1) entries, ≤ 2(f_x + f_y) ≤ 2s + 2e/3 + O(1) designed, ρ ≤ 0.81, min density ≤ 0.81^(s−O(1)) = e^(−0.021b+O(1)). |
| 5 | (A) | **not stated precisely**; one half supported, one half pure model | §2. |
| 6 | "No regime escapes" | **covers all separated families**, through T0 and T, but only under (A) plus a further [J] | The further [J] is |D(x₀)| ≥ 2s − O(1) (defect 3). |
| 7 | "Under (A) no separated family supports Proposition E" | **fair only after adding the |D| assumption to (A)** | As written it claims slightly more than it shows. |
| 8 | Restated (Q_S), family G form | **sufficient for (Q), not equivalent** to the first report's (Q_S) | It fixes the family to G. |

## 2. Details

**T0.** For each prime p | b, v_p(x³), v_p(3x²y), v_p(3xy²) are minimised at a pair of minimisers, and (S1)–(S3) at
that pair are the three conditions with t = v_p(3). Correct for nonempty X, Y of nonzero integers (if Y = {0} no
γ_p exists; take My = B or exclude y = 0), and X ⊆ F_x needs X inside [U/b, U), i.e. valid lists. Without v_p(3)
it is false at p = 3: the b = 30 rectangle above satisfies (S1)–(S3) on both pairs with α₃ = 5, γ₃ = 0, while the
old third condition needs α₃ + 2γ₃ ≥ 6.

**T.** 3(α + γ) + 2t ≥ (3s + 2e)v; over p: (Mx·My)³·9^[3|b] ≥ b^(3s+2e) (primes outside b only enlarge Mx, My).
Two multiples in [U/b, U) give Mx < U, so |F_x| ≤ (U − U/b)/Mx + 1 ≤ 2U/Mx; likewise |F_y| ≤ 2B/My. Correct.

**(A), the two halves.** "Each free digit decides at most two constrained entries": consistent with Lemma A of
`W3/C4-QC.md` (one newly final entry per list per top digit, within ⌊W/b^p⌋ + 2 values), with C4.4 Lemma B1 (one
bottom digit moves a pair along a line) and with Lemma R2 (one designed square entry per digit); none of them
proves "at most two", nor that log_b|F| counts the "free digits" of a progression (undefined for a progression,
and non-integer). "Every other entry is good with probability ≤ ρ, independently" (and over which randomness: the
sampler's, or uniform on F) is pure model. A precise form would say: for every sampler of cost poly(b) on F_x
(resp. F_y), Pr[output good] ≤ b^O(1)·ρ^(2s − 2f_x − O(1)) (resp. ρ^(2s − 2f_y − O(1))).

**The extra [J].** The count "4s − O(1) constrained entries" uses |D(x₀)| ≥ 2s − O(1), labelled [J] in §2 ("the
measured mean is 2s − 2") and argued ("shortening costs as much as an entry"), but it is not part of (A). The
extremal rectangles of `W3/C4-Q.md` §2 use exactly short D(x), so this assumption is not idle. Repair: add it to
(A), or count only E (2s entries a side for the suffixes), which gives min density ≤ ρ^((2s − 2f_y)) with f_y alone
and no conclusion when f_y is near s: so the |D| assumption is needed for the claim.

**"No regime escapes."** Through T0 and T the bound f_x + f_y ≤ s + e/3 + O(1) holds for every separated family,
so with (A) and the |D| assumption the conclusion is general, not by examples. The zero-window remark is
irrelevant to the count (the 4s entries exclude the window) but not wrong in effect.

**Restated (Q_S).** It names Mx = P^(2s+e)Q^e, My = Q^s; Corollary P′ and Proposition G give (Q). The first
report's (Q_S) allows any family, so the restated one implies it and not conversely (unless one shows that
(Q_S) can always be realised in family G, which is not shown). "Smallest sufficient statement" should read "a
sufficient statement". Its model counts are [J] and labelled so.

## 3. Defects

1. §2 "The suffix length is s exactly": a suffix has at most s digits (y = 1 has one). The count of E (exactly 2s
   entries) is unaffected.
2. T0: nonzero entries, valid ranges; state "with v_p(3)" as essential (it is written, correctly).
3. The |D(x₀)| ≥ 2s − O(1) assumption must be part of (A) for the verdict sentence.
4. (A) needs a precise form (above).

## 4. Own checks

- **Parameters** (`params.out`): 43 bases (30–60 and 64, 81, 100, 125, 128, 150, 200, 243, 256, 300, 343, 400),
  with the pinned `len`, `commonTop`, `lowDigits`: s in [(b − 6)/10, (b + 3)/10], e ∈ {0, 1}, the ends and 50 random
  valid prefixes have s + e digits, |D(x)| ≤ 2s, |E(y)| = 2s, suffixes have at most s digits; the freedom bound
  column agrees with the author's table at every common base. 0 failures.
- **Proposition T** (`T.out`): every b in [7, 400], every prime (3 | b included), every exponent pair (α, γ) up to
  a(2s + e) + 1 satisfying the conditions with v_p(3) (3,751,213 pairs): the per-prime inequality holds; every
  combination of per-prime Pareto pairs (4,273,495, at the 351 bases where there are at most 2·10⁵; 42 bases
  skipped): the product bound and, with both sides ≥ 2, the size bound hold in exact integers. 0 failures; the
  largest ratio |F_x||F_y|/bound is 0.120 (b = 387). Non-Pareto exponents only shrink the sizes.
- **Lemma T0** (`T0.out`): 111 random three-by-three rectangles at bases 7–300 divisible by 3 with (S1)–(S3) on every
  pair: the minimal valuations satisfy the conditions with v_p(3) in all; they violate the version without v_p(3)
  in 11. Not exhaustive.

## 5. Not covered, slips, what runs

Not covered: the model counts of §3 (only their labelling); the [J] claim that shortening a list costs a digit.
Run: PID 21935 on the M4 (19:27:26 UTC, busy count 0 before), ended with its marker. Nothing of mine runs. Slips:
none.
