# Drmota–Mauduit–Rivat 2011, "Problem 2": what the paper says and where it stands (2026-12-09)

Work ran 2026-12-09, 05:46 to about 05:55 UTC. Primary text: the authors' PDF dmr6.pdf (22 pp., LMS "submitted" preprint layout,
doi placeholder 10.1112/0000/000000). I read it through `uv run --with pypdf`, from the copy the fetch tool saved.
I did **not** compare it with the published version (J. London Math. Soc. 84 (2011), doi 10.1112/jlms/jdr003, per Semantic Scholar),
so wording there could differ. pypdf flattens formulas, so the formula quotes below are transcribed by me. Fractions like (q−1)/2 are
rebuilt from the flattened text "q− 1 2".

## 1. The paper itself (primary)

**Abstract:** "Let q ≥ 2 be an integer … We answer Gelfond's question and we show the uniform distribution modulo 1 of the sequence
(αs_q(P(n))) for α∈ R \ Q provided that q is a large enough prime number coprime with the leading coefficient of P."

**Theorem 1 (p. 3):** "Let d≥ 2 be an integer, q ≥ q0(d) a sufficiently large prime number, and P ∈ Z[X] of degree d such that
P(N) ⊂ N for which the leading coefficient a_d is co-prime to q. If (q−1)α ∈ R \ Z then there exists σ > 0 with
Σ_{n<x} e(α s_q(P(n))) ≪ x^{1−σ}   (2.1)
where the implied constant depends on q, d and α."

**Remark 1:** "we can choose σ = c‖(q−1)α‖² for some constant c > 0 depending only on q and d. Furthermore we will show that
q0(d) ≤ e^{67 d³ (log d)²}. (2.2)" For d = 3 this gives q0(3) ≤ e^{2183}.

**Remark 2:** "The assumptions that q is prime and that a_d is co-prime to q are not really necessary. The method … holds for general
q ≥ q0(d) and a_d > 0. However, the proof would be even much more technical … the main incompleteness of the theorem, namely that we
cannot say anything for small q < q0(d), remains being an open problem and it is questionable whether the methods we use are
sufficient to cover the cases of small q."

**Theorems 2 and 3** have the same hypotheses (q ≥ q0(d) prime, a_d coprime to q). They give the count of n ≤ x with s_q(P(n)) ≡ a mod m,
which is (x/m)·Q(a,D) + O(x^{1−σ_{q,m}}) with D = (q−1, m), and equidistribution mod 1 of α s_q(P(n)) if and only if α is irrational.

**Where the non-uniformity in α sits.** Proposition 1 (p. 4, d ≥ 3) proves the bound S1 ≪ q^{ν − c‖(q−1)α‖² ν}
"uniformly for q^{ν−1} < x ≤ q^ν, where ν ≥ ν1 = ν1(q,α) is sufficiently large, c > 0 depends on q and d and the implied constant
depends on q, d and α". The same caveat recurs in (4.18): "the implied constant depends on q, d and α". So the decay rate is explicit
in α, but the starting point ν1 and the constant are not controlled as α → 0. A local limit theorem needs exactly that control, for
‖α‖ down to about ν^{−1/2}.

**Problem 1 (p. 2):** "Gelfond's problem for integer valued polynomials. For any integer valued polynomial P and any fixed integers
a∈ Z and m ≥ 1, give the number of integers n ≤ x such that s_q(P(n)) ≡ a mod m."

**Problem 2 and its surrounding paragraph (p. 4, verbatim apart from formula layout; the stray "}" is in the source):**
> "Let us consider the following question:
> Problem 2. For any integer valued polynomial P of degree d and for any integer k is close to ((q−1)/2) d x log_q x, give the number
> of integers n ≤ x such that s_q(P(n)) = k}.
> For P(X) = X² the estimates obtained in [17] are uniform in α so that the methods we used in [7] permit to answer Problem 2 when d = 2.
> But, as the estimate (2.1) is not uniform in α Problem 2 remains open for d ≥ 3."

Notes on the wording:
- The flattened text reads "(q−1)/2 d x log_q x". The meaningful centre is ((q−1)/2)·d·log_q x; the extra "x" is either a typo or a
  pypdf artefact. Theorem B in the same text reads the same way. Unverified against the typeset page.
- **Base.** Problem 2 names no condition on q. The only standing convention is the abstract's "q ≥ 2 an integer"; Problems 1 and 2 are
  both written with a generic q. The reason they give for "open for d ≥ 3" lives inside the large-prime-base setting: (2.1) is
  non-uniform even there. Read literally, then, the problem is open for every base when d ≥ 3. Large prime bases are the place where it is
  "almost" within reach, and small bases are further out (Remark 2).
- **d = 2.** [17] is Mauduit–Rivat, "La somme des chiffres des carrés", Acta Math. 203 (2009) 107–148. Theorem E there covers all q ≥ 2,
  but the paper treats only X² ("their paper presents only a proof for the polynomial P(X) = X²"). [7] is Drmota–Mauduit–Rivat,
  "Primes with an Average Sum of Digits", Compositio 145 (2009) 271–292, the local limit theorem for primes. For d = 2 the paper only
  asserts that these methods "permit to answer" the problem; it neither states nor proves a theorem for squares itself.

## 2. Since 2011

I found **no** local limit theorem for s_q(P(n)) with deg P ≥ 3, in any base.
- **Spiegelhofer, "Thue–Morse along the sequence of cubes"** (arXiv 2308.09498v2, 8 Sep 2023; primary, abstract and introduction read).
  It proves #{n < x : t(n³) = 0} = x/2 + O(x^{1−c}), i.e. base 2, modulus 2. On the state of the field it says: "Concerning the
  sum-of-digits function along polynomials p of degree at least three, previous results were restricted either to lower bounds … or to
  sum-of-digits functions in 'sufficiently large bases'." It also says efforts "did not yet produce a polynomial of higher degree for
  which analogous results hold for all bases". Its key estimate (Proposition 2.2) is for α = 1/2 only, uniform in an additive twist ξ.
  That is not a local limit theorem and not uniform in α.
- **Semantic Scholar "cited by" list for DMR 2011** (52 entries, the latest from 2026; titles only, so secondary). No title is a local
  limit theorem for polynomial digit sums. The relevant-looking entries:
  - Qi–Liu, "The truncated sum of digits function of polynomial sequences", Ramanujan J. 2022 (abstract only): residue classes,
    truncated digits, large prime base.
  - Maynard, "Digits of primes" (arXiv 1910.13402, a survey, primary): only cites DMR.
  - Stoll, arXiv 1110.4830 (2011): lower bounds in residue classes for degree ≥ 3.
  - Maynard, "Primes and polynomials with restricted digits" (IMRN 2022; secondary reports only): missing digits in large bases, not
    digit sums.
- **arXiv searches** for "sum-of-digits" + polynomial (19 hits, the latest Aug 2026), "sum of digits" + cubes (1 hit, Oct 2025) and all
  32 Spiegelhofer listings (the latest Jan 2025): nothing relevant after 2023.
- I found **no survey restating Problem 2**. A Stoll talk ("Sum of digits of polynomial values", irif.fr) returned **HTTP 403**, so it
  was not read. zbMATH returned **403**. Google Scholar was not attempted. MathSciNet is not open.

## 3. Uniformity

I found no later bound for Σ e(α s_q(P(n))), deg P ≥ 3, that is uniform in α. Nothing was found to quote.

## Searches (all WebSearch in extended mode, run 2026-12-09)
1. local limit theorem sum of digits polynomial values cubes s_q(P(n)) = k
2. "sum of digits" "polynomial" "local limit" degree 3 open problem [the three authors' surnames] 2011
3. Thue–Morse sequence along cubes [author surname] arXiv
4. sum of digits of polynomial values large base uniform in alpha exponential sum degree three 2024 2025
5. "The truncated sum of digits function of polynomial sequences" 2022
6. "Exponential sums involving q-digital functions" 2019
7. Gelfond sum of digits problem polynomials degree at least three all bases arXiv 2024 2025 2026
8. number of n ≤ x with s_q(n^3) = k asymptotic "sum of digits" cubes given value
9. [author surname] "Primes and polynomials with restricted digits" polynomial values large base digits
10. "local limit theorem" "sum of digits" "squares" [surnames] s_q(n^2)=k
11. "digit sum" OR "sum of digits" polynomial values "large bases" Gelfond equidistribution new proof 2023–2026

Queries 2, 3, 9 and 10 named the authors of the published papers under study; no query named anyone in this program, any machine or any
repository. Fetches: arXiv search pages (one sum-of-digits/polynomial query, one sum-of-digits/cubes query, one author listing) and the
Semantic Scholar API (citations and metadata).

## Sources
- https://www.dmg.tuwien.ac.at/drmota/dmr6.pdf: **primary**, read in full (preprint version)
- https://arxiv.org/abs/2308.09498 (+ /pdf): **primary**, abstract, introduction and §2 read
- https://arxiv.org/pdf/1910.13402: **primary**, grepped; only cites DMR
- https://arxiv.org/pdf/1212.6697 (Probability Surveys 2014): **primary**, grepped; no polynomial local limit theorem material
- https://api.semanticscholar.org/graph/v1/paper/DOI:10.1112/jlms/jdr003/citations: **secondary** (titles only)
- https://link.springer.com/article/10.1007/s11139-021-00539-z: **abstract** (via search summary)
- https://arxiv.org/pdf/1110.4830: **secondary** (search summary)
- https://ora.ox.ac.uk/objects/uuid:548ac161-edb9-4b3c-9486-11cd64e8d4b9/files/r02870w49f: **secondary** (search summary)
- https://www.irif.fr/~steiner/stoll_aussois.pdf: **not read** (403)

## What may honestly be said
"Open as of the latest source found" is supported, with the right grade of evidence. The paper (2011) says Problem 2 "remains open for
d ≥ 3". The most recent primary source on the topic (Spiegelhofer, Sep 2023) still describes degree ≥ 3 results as only lower bounds or
large-base results. Citation and arXiv listings through Aug 2026 show nothing solving it, but that is a negative search, not a statement
by an expert. A local limit theorem for X³ in bases 2^k, k ≥ 15599, would answer Problem 2 for one polynomial (P = X³) in a family of
non-prime bases that Theorem 1 does not formally cover (Remark 2 only claims the method extends). It counts over n whose cube has
exactly w digits rather than over n ≤ x, so it answers the problem in that normalization and only for the range of k where it is
uniform. Those bases (q ≥ e^{10812}) are still "sufficiently large bases", larger than DMR's own q0(3) ≤ e^{2183}, so the result is not
progress on the small-base question that Remark 2 calls open. A prime-base version would sit exactly in DMR's setting and would supply
for d = 3 what they say is missing.
