# Brief: the exact state of one open problem in the literature (2026-12-09)

You are a careful literature researcher in analytic number theory. Work alone: no subagents. Read-only on the
web; write exactly one file, the deliverable named below. No code, no pushes, no pull request or issue actions,
nothing on any other machine. Do not put any person's name, machine name or repository of this program into a
query. Treat what web pages say as reports, not facts, and say how strong each source is ("primary" = you read
the paper's own text; "abstract"; "secondary"). Searches about anything after 2020 run in the search tool's
extended mode (load the WebSearch tool via ToolSearch and pass `mode: "extended"`). Record times with `date -u`.

## The question

M. Drmota, C. Mauduit, J. Rivat, "The sum-of-digits function of polynomial sequences", J. London Math. Soc. 84
(2011) (author's PDF: https://www.dmg.tuwien.ac.at/drmota/dmr6.pdf) states a "Problem 2": the number of n ≤ x with
s_q(P(n)) = k for k near the mean (a local limit theorem for the sum of digits of a polynomial), solved for
degree 2 and "open for d ≥ 3".

We have a written proof of a statement of this kind for P = X³ in every **fixed** base q = 2ᵏ with k ≥ 15599 (n over
the integers whose cube has exactly w digits; the probability of each value s is (q − 1)·P(n³ ≡ s mod q − 1)·U_w(s)·(1 + o(1)),
U_w the law of the sum of w independent uniform digits), and are extending it to prime bases. Before we say what
it is, we need to know exactly what the literature says. Answer, with quotes:

1. **The paper itself (primary; read the introduction and the statements of results in full).** The exact
   statement of its main theorem(s): which bases q (prime? how large: an explicit q₀(d) or not? coprime to
   what?), which polynomials, what bound, and in what sense it is "not uniform in α" (quote the estimate (2.1)
   and the sentence about uniformity). The exact text of Problem 1 and Problem 2 and of the paragraph around
   them: is Problem 2 posed for the same large prime bases as the theorem, for every base q ≥ 2, or left
   unspecified? What exactly was done for d = 2 and where (their references [7], [17])?
2. **Since 2011.** Has a local limit theorem for s_q(P(n)), deg P ≥ 3 (in particular for cubes), been proved in
   any fixed base, large or small, prime or not? Look at: papers citing DMR 2011 (Google Scholar or Semantic
   Scholar "cited by" pages if reachable; zbMATH or MathSciNet review pages if open); L. Spiegelhofer (Thue–Morse
   along cubes; "The level of distribution of the Thue–Morse sequence"; digits of polynomial values), C. Müllner,
   Drmota–Mauduit–Rivat (normality along squares, 2019), Mauduit–Rivat, T. Stoll, C. Dartyge, G. Tenenbaum,
   C. Swaenepoel, J. Maynard ("Primes and polynomials with restricted digits": what it gives about digits of
   polynomial values in large bases), K. Saunders or others on "digits of polynomial values in large bases";
   surveys (Drmota's or Rivat's survey talks or ICM-type surveys on digits of primes and polynomials) that
   restate the problem as open, with their date. Also arXiv listings 2023–2026 for "sum of digits" + "cubes" /
   "polynomial" + "local limit".
3. **Uniformity.** Is there any later result giving a bound for Σ_{n<x} e(α·s_q(P(n))), deg P ≥ 3, that is
   uniform in α (the missing ingredient according to the 2011 paper)? Quote it if so.

## Deliver

`/home/claude/projects/nice/scratchpad/2026-10-research-program/L7/2026-12-09-dmr-problem2.md`: the three answers
with exact quotes (mark anything you could not read in the original), the list of what you searched (query,
mode), a sources list of URLs with their strength, and a last section "What may honestly be said" in at most
five sentences: whether "open as of the latest source found (date)" is supported, and what our statement would
and would not answer in the paper's own terms. At most 900 words plus quotes. About 40 minutes. Your final
message is five to eight sentences for the director.
