# Consultation 2026-12-01: is a join through the middle digits of a product known, or known to be hard?

- **Why:** conjectures 2 and 4 of `DAN12/README.md` (the wall of CEIL, BX, N5). One closed literature question,
  then one reply, as the rules in `README.md` ask.
- **Model:** `openai/gpt-6.2-astra` (reasoning effort high). Checked this morning: OpenRouter's list has nothing
  newer than 2026-11-20 outside Anthropic; the public FrontierMath v2 tables of November put GPT-6.2 Astra first
  among non-Anthropic models (Tier 4 at the top, Tiers 1–3 about 93 %); Gemini 4 Neon stays dropped (no answer
  text three times on 2026-11-30).
- **Sent:** only the mathematics (`2026-12-01-middle-join.prompt.txt`, `.reply-1201-2.prompt.txt`).
- **Cost:** $0.35 + $0.19 = **$0.54** (808 and 2,101 tokens in; 8,505 and 4,240 out).
- **Answers, verbatim:** `.reply-1201-1.txt`, `.reply-1201-2.txt` (raw JSON beside them).

## What it said, and my check of each item

1. **No algorithm known** to it that lists pairs from two arbitrary lists under a sparse test on an interior block
   of a product or power in subquadratic time plus output; **no lower bound known** either. Marked as its guess.
2. **Bilinearity alone does not force a quadratic scan:** simplex range reporting (Matoušek 1992, "Efficient
   partition trees", Discrete Comput. Geom. 8, 315–334: M planar points, M^(1/2+ε) + t per triangle query) lists
   point–triangle pairs in M^(3/2+ε) + K, and each side test is bilinear in the two records. It does not
   transfer: an interior block is reduced mod B, so one query is a periodic family of about B² strips, not a
   range of bounded description. *My check:* the reference is real and the statement standard. For leading
   digits, where there is no reduction, the predicate for fixed x is a one-dimensional range in y; using it is
   the same work as a deeper top list (checked by counting: the sub-intervals per x are the longer prefixes).
3. **A reduction it wrote out on request (second turn): listing the pairs with frac(x·y/B) in an interval of
   length about M⁻² is at least as hard as reporting point–line incidences on integer data (Hopcroft's
   problem).** Encode a point (u, v) as x = [u] + [v]R + R² and a line au + bv + c = 0 as
   y = [hc] + [hb]R + [ha]R² with R = p³, B = pR², p a prime above max(3H², 2M²), h random in F_p*; then
   ⌊xy/R²⌋ mod p = [h(au + bv + c)], every incidence passes and a non-incidence passes with probability at most
   M⁻². *My check:* the identity by hand (the R² coefficient is [u][ha] + [v][hb] + [hc]; lower terms total less
   than R²; higher terms are multiples of p³) and numerically on 8,919 random instances (`check_hopcroft_reduction.py`: no violation; all 673 incidences pass).
   **What it means for conjecture 4:** for *arbitrary* lists and a test as expressive as an interval on an
   interior block, an exponent δ above 2/3 would beat the n^(4/3) of Hopcroft's problem (best known: Chan and
   Zheng 2022; matching lower bound in Erickson's partitioning model, 1996). So a join through the middle has to
   use what our lists are (digit trees with certificates) or what the digit predicate is; a general-list
   statement, as conjecture 4 is worded, should not be expected beyond δ = 2/3. The reduction needs B polynomially
   larger than M and a sparse interval; it says nothing in the dense regime, where the output dominates anyway.
4. **It refuted an estimate of mine:** I had claimed the count of x < X with frac(αx² + βx + γ) in an interval
   could be had in about X^(2/3) steps by convex-hull stepping. With α of order 1 every column is a hull vertex
   (second differences of ⌈f(i)⌉ exceed 2α − 2 > 0), so the stepping method gives nothing; it knows no sublinear
   method. Accepted: the idea "count instead of list along an interval of x" has no known engine at this
   curvature.

## Reading

No new direction for the search. Two things kept: the Hopcroft reduction (a checkable reason why the general-list
form of the middle join is hard, worth passing to Dan with the accounting of conjecture 4), and the correction of
my counting estimate. Also noted while writing the question: the "affine blocks" at digits s…2s−1 of both powers
are nothing but the bottom tree continued (they depend on x only through its low digits), so that angle in the
DAN12 table was the overlap join in other words.
