PROVED AS FAR AS CHECKED, CONDITIONAL ON THE MAIN PAPER: no gap found in either theorem of the companion; Theorem A's new estimate (Appendix A) read line by line; the main paper's sections it builds on were read, not refereed.

# Z-B2: reading of the companion "Distinct digits in the square and cube of the same integer"

Written 2026-12-23 03:43 UTC by agent Z-B2 of the round's brief. Source: a local clone of `github.com/zeolite311/Nice3-proof`, commit
`389b0ab`, file `stronger-results/Conjecture_3_Extensions.md` (377 lines, read in full), with the parts of
`paper/Conjecture_3.md` it cites (§1, §§8–10, §§15–17, read in full; cited below as M8 and so on). Author: the GitHub
user zeolite311 (the same contributor, "zeolite", who proved conjectures 7 and 11 on Dan's page); the README says the
work was "developed with AI assistance". Written only, not in Lean; the Lean package proves only the power-of-two
conjecture 3 (Z-A audits it).

Labels: **[V]** verified by me (how stated); **[R]** read only; **[C]** the source's claim, unchecked; **[J]** my judgement.
Work files: `Z3/b2/rates.py` (+ `rates.out`), `Z3/b2/identity6.py` (+ `identity6.out`), run on ivory under the
the program's machine-rules wrapper, each under ten seconds.

## 1. The theorems exactly

**Setting** [R]. b is a prime power with b mod 5 ≠ 1 and b mod 4 ≠ 3 ("admissible"); L = ⌈b/5⌉. A_b = the n whose
square and cube have b digits in all and n²(n + 1) ≡ b(b − 1)/2 (mod b − 1) (the same set as Dan's A_b). n is uniform
on A_b. The middle is cube positions L … 2L − 1 (units at 0); the exterior is all of n² and the other cube digits.
X: the b − L exterior digits are pairwise distinct. On X, D is the set of the L labels the exterior misses. Y: every
middle digit lies in D (repeats allowed). X ∩ Y is exactly the event of conjecture 3. U(n) is the number of distinct
labels among the digits of n² and n³, which is our D(n) (`Niceness.distinctLetters`).

**Theorem A** [C; constants verified, §2]. For all sufficiently large admissible prime powers b:
- Pr(X ∩ Y and U(n) > 0.949b) ≥ e^(−0.85b);
- Pr(X ∩ Y and U(n) > 0.950b) ≥ e^(−0.867b).

"Guaranteed frequency" means a proportion of A_b: at least e^(−0.85b)·|A_b| roots of A_b (respectively
e^(−0.867b)·|A_b|) satisfy both clauses of conjecture 3 and have more than 94.9 % (95.0 %) of all b labels among
their digits. Since |A_b| ≥ b^(L − O(1)), that is exp(b(0.2·ln b − 0.85 − o(1))) roots or more, astronomically many
[J]. The first line is conjecture 3 at its own count e^(−0.85b) with a coverage clause added; it applies to b = 2^k,
k ≥ 3, 4 ∤ k. Threshold: not given, ineffective; the window scales alone need E ≥ e^b and E ≤ N^(10^−9), i.e.
ln b ≥ 5·10⁹ at least, and the dense estimate uses Gowers norms up to order s₀ = 10¹³ [J, from M10 and M15].
Where 94.9 % and 95 % come from: with the two end windows of the middle (each about 0.166L digits, together a
fraction λ = 0.332 of it) forced to be an injection into D, and q = the fraction of the rest allowed to reuse those
end labels, the rate is C(λ, q) = 0.8 + 0.2[I(λ) + (1 − λ)·KL(q‖λ)], I(t) = t + (1 − t)ln(1 − t), and the
coverage is Z(λ, q) = 1 − 0.2(1 − λ)e^(−(1 − q)). (λ, q) = (0.332, 0.034) gives C = 0.84975, Z = 0.94915;
(0.332, 0) gives C = 0.8664, Z = 0.95085.

**Theorem B** [C]. There is an event ℰ ⊆ X ∩ Y (namely X ∩ Y ∩ {D typical}, typical = small Fourier bias and small
Gowers norms U² … U^(10¹³)) with Pr(ℰ) = (1 + o(1))·b!·L^L/(L!·b^b), on which, for N_d = the number of middle
positions carrying label d ∈ D:
- for every fixed j ≥ 0, (1/L)·#{d ∈ D : N_d = j} → e^(−1)/j! **in probability, conditionally on ℰ**, as b → ∞
  through admissible prime powers;
- hence U(n)/b → 1 − 1/(5e) = 0.926424… in probability on ℰ, and for every ε > 0 at least e^(−(0.8 + o(1))b) of
  A_b have X, Y and U ≥ (1 − 1/(5e) − ε)b;
- multivariate form: for any fixed partition of the middle into position sets of limiting proportions λ_l and one or
  two labels chosen by any rule depending on D, the occurrence counts are asymptotically independent Poisson(λ_l)
  (factorial moments converge).

The Poisson law is a law of the **occupancy profile of the L middle digits within D, conditional on the rare event
ℰ** (probability e^(−(0.8 + o(1))b)). Mode: convergence in probability; **no rate** is given (o(1) only). A side
claim, not part of the theorem, gives Pr(ℰ) = M_b(1 + O(b^(−11/180))) [C; the exponent −1/9 + 1/20 = −11/180 checked].
ℰ need not be most of X ∩ Y: the paper says there is no upper bound on the mass from atypical alphabets, so
nothing is said about a typical root of X ∩ Y in general [R]. No construction: "an existence and abundance result.
It provides no polynomial-time construction" (its words) [R].

## 2. Referee's reading

**Inputs** [R]. The companion uses M8–M9 (exterior count, inclusion and concentration on D), M10 (end comparison
(2e) and twisted estimate (1t), proved there for windows 0.01L ≤ g ≤ 0.03L), M15 (dense product estimate), M16
(projection on digit masks), M17 (sparse/dense split and reassembly). I read those sections in full but did not
referee them (Z-B1 reads the main paper; for b = 2^k Z-A audits the Lean, whose module structure differs from the
paper's sections, so the Lean cannot be cited section by section) [R].

**Theorem B: proved, conditional on the main paper** [V by reading]. Steps:
1. Fixed-position comparison (its (1), (2)): k prescribed labels at k positions are handled by replacing those
   membership masks by singletons. I checked each of the four changes to M17: (a) singletons are never expanded,
   so the centred coefficients still sum to one; (b) in the sparse Fourier cost (M17 (6)) a singleton digit has
   shifted-weight sum ≤ b instead of O(log b): a factor b^O(k), polynomial; (c) dense terms: singletons are
   arbitrary bounded factors, which M15 allows; (d) M16 with k exceptional masks: in the bound |c_θ| ≤ b^(−σk′/6)
   each singleton removes one active position, a factor b^(σk/6) against exp(−Ω((log b)²)), so the relative error
   survives. The main term picks up L^(−k) exactly (mask mean 1/b against L/b). Correct.
2. Factorial moments (its (4)) by summing (2) over at most L^r ordered position tuples; the absolute errors
   exp(−80b)·L^r are negligible against Pr(ℰ) = e^(−(0.8+o(1))b). Correct.
3. Point probabilities by Bonferroni truncation of the binomial identity (even and odd order bound the indicator
   from above and below), then concentration by the one- and two-label second moment (diagonal ≤ 1/L). Standard and
   correct; uniformity over the label rules comes from the uniformity of (1) in D-dependent choices.
**Weakest step:** 1(d), the claim that M16's pointwise estimate holds uniformly with a fixed number of singleton
masks in the core. I agree with the argument; it is stated in two sentences.

**Theorem A: proved, conditional on the main paper; no gap found; one step only spot-checked.**
1. *Counting and constants* [V, `rates.py`]: C(0.332, 0.034) = 0.8497518971, Z = 0.9491515184; C(0.332, 0) =
   0.8664 exactly (I(λ) + (1 − λ)·KL(0‖λ) = λ), Z = 0.9508513067: the table to ten places. The rate formula follows
   from (1) of its §3 by Stirling (injection factor (L)_m/L^m ≈ e^(−L·I(λ)); binomial factor ≈ e^(−(1−λ)L·KL)) [V by
   hand]. The coverage limit (2) follows from the Poisson(1 − q) law of each F-label among the a − h F-positions
   [V by hand]. The event implies X ∩ Y [V].
2. *Two-type alphabets* [V by reading]: E (end labels, density 0.0664) and F = D \ E (0.1336) each get their own
   balanced function, bounded by one since both densities are below ½; typicality of E and F under the reference law
   (D given X, then E uniform in D) follows because Pr(A ⊆ E) = Pr(A ⊆ D)·(m)_u/(L)_u, so M8's and M9's inclusion
   estimates transfer. Summing the per-split main term Pr(X, D)·m!/b^m·(m/b)^h(a/b)^(a−h) over typical (D, E, S) is
   exactly a reference-law average, so the lower bound is legitimate. M9 (3) indeed allows a different digit
   function at each designated position, so M15 accepts mixed g_E, g_F factors. The exact "ends permute E"
   indicator is removed in dense terms by inclusion–exclusion over subsets of E at cost 2^m (exact since there are m
   positions and m labels).
3. *Parameters* [V]: cuts w ∈ [g, w₁] = [⌊0.166L⌋, ⌊0.1663L⌋] offer about 0.0003L cuts, the sparse exclusion costs at
   most 2τL/σ = 0.00002L (τ = 10^−19, σ = 10^−14); E^(10⁶) ≤ N/B⁶ needs 1 − 6w/L ≥ 0.001 and 1 − 6·0.1663 = 0.0022;
   the dense designated positions lie inside 0.01L … 0.99L.
4. *Appendix A, the new mean-value estimate* Σ_{j,m,a}|S(j,m,a,k,l)|² ≪ₑ B⁴/N + B/√N for each (k, l) ≠ (0, 0)
   [V line by line]: the kernel D_J (squared Fejér, its four properties hold), the j-sum forcing shifts BT·h, the
   h = 0 term BT·M·A/N, the weight (1/H)·min(1, (H/h)²), the dyadic Cauchy step (both regimes U ≤ H and U ≥ H give
   ≤ 1), the second difference δ = 2Thd/N, the Fourier bound for D_A(x)D_A(x + δ), the phase θ, the two conditions
   (5), and the divisor count in §4. The integer identities of §4 (z, s′, the exact product (6), and the reduction of
   the second condition) hold exactly on 20,000 random integer tuples (`identity6.py`); the bounds |z| ≪ₑ W + X,
   |s′| ≪ₑ 1 + X + U/H, |r| ≪ₑ U, the zero case (at most one r since kTN − lB ≠ 0 when |l|B < N), and the final
   loss ≤ 8X³ per dyadic box [V by hand]. This is square-root cancellation on average, which is the right size.
5. *Appendix B* [V at the level of exponents]: R = E^10000, B ≥ R^100, N ≥ B⁶R^100; the (2) bound R^20(B⁶/N + B³/√N)
   gives O(R^−15) after Parseval; the k = l = 0 quadratic modes cost R^4.5·B^2.5/√N ≤ N^(−1/12+o(1)); the twisted
   linear modes are copied from M10. The replacement of M10's "B⁸ divides N" by "B⁶ divides N" is enough: the
   vertical-shift formulas M10 (3) need only BT² | N and T⁴ | N [V by hand].
**Weakest step:** the sentence "The remaining steps of M10 therefore give the untwisted comparison in this range"
(and Appendix B §3, "The later arguments of M10 use only T ≥ E^8000, B ≫ T², τ(BT) = exp(o(b)) and the displayed
powers of E"). M10 is stated for g ≤ 0.03L, and §3 of M10 (its N^(−0.14) cubic bound) visibly fails at g = 0.1663L,
which is why Appendix A exists. I spot-checked M10 §1 (boundary smoothing, needs B·E² < N), §4 (vertical modes) and
§5 (centred cases): their bounds are in T, E, R, Y only and I found no use of g ≤ 0.03L; I did not re-derive them.
Second weakest: the typicality transfer to E and F (one paragraph; I agree with it).

**Numerical plausibility** [V, `rates.py`; R for the counts]. The theorems are asymptotic with an astronomic threshold
and cannot be tested at computable bases: the event X ∩ Y itself has two roots in all bases ≤ 32 (`DEAD-ENDS.md`
§3a, exhaustive counts of `PUSH24/III/`; not re-run), and the model expects 0.75 such roots at b = 64, so Theorem A's
sub-family (a further factor e^(−0.05b)) is empty at every base the search reaches [J]. What can be tested is
consistency with the uniform-digit model, which these proofs reproduce term by term (their main terms are the model
probabilities of the sub-events): the model's best possible rate for X ∩ Y ∩ {U ≥ θb} is 0.8 + 0.2·J(κ), κ = 1 −
(1 − θ)/0.2, J the occupancy large-deviation rate of L balls in L boxes (saddle point checked against an exact
dynamic programme at L = 1200, agreement to 0.0025, a finite-size term). θ = 0.949: model 0.8135 ≤ claimed 0.8497;
θ = 0.950: model 0.8148 ≤ 0.8664. So the claims never beat the model, as they must not. At the conjecture's rate 0.85
the model would allow θ up to 0.9687 (0.9748 at 0.867); the companion's construction, optimised over its own
(λ, q) with λ ≤ 0.3326, tops out at 0.94917, so its 0.949 is the optimum of its method; without the window cap the
same construction would reach 0.9555 [V]. The cap λ < 1/3 is intrinsic to Appendix A: the h = 0 diagonal B⁴/N summed
over the ~B² pairs (k, l) is B⁶/N, which is ≥ 1 once each end window reaches L/6 [J].

## 3. Against our record

| our statement | where | relation | who is stronger in what |
|---|---|---|---|
| Lean θ = 0.6405, every b ≥ 2^100, b mod 5 ≠ 1 (EDGE.1 `theta_I`); θ = 0.633 (`Conj6.conj6_holds`) | README §6 | overlaps | ours: Lean, explicit range 2^100, every base b mod 5 ≠ 1; theirs: θ = 0.9508 but only admissible prime powers, ineffective threshold (ln b ≥ 5·10⁹ at least), written only |
| every θ < 0.6707 (C6E.1), every θ < 1 − 3/(5e) = 0.7793 (C6E.2), large b mod 5 ≠ 1, ≥ exp(−1.455b) per class | README §6, OPEN (h) | **superseded for admissible prime powers** | theirs: θ = 0.9508 at e^(−0.867b) of A_b, θ = 0.949 at e^(−0.85b); C6E.2 remains the best for non-prime-power bases and for prime powers b ≡ 3 mod 4 (and is per residue class; the companion states A_b only, though its inputs are per class) |
| designed roots: (5/6 − o(1))b (C6A, b = 2^k, k ≥ 27), 9b/10 − 311b^(2/3) (C6B.1, odd k ≥ 21), both explicit | README §6, OPEN (h) | overlaps | theirs: larger constant (0.9508 > 0.9), every admissible prime power (even k included), abundance; ours: explicit roots, computable in O(b·k²), effective error terms, non-vacuous from k ≈ 26. "Designed roots give more" (OPEN (h)) is now true only for explicit roots |
| cap W.3: few-lane roots have ≤ 0.76b + o(b) | README §6, DEAD-ENDS | independent | W.3 concerns structured (few-lane) roots, b − 1 prime; the companion's roots are generic. No contradiction: its roots above 0.76b are simply not few-lane roots |
| C6B.2: "the first explicit object of the kind the conjecture asks about" | README §3, DAN12 #3 | **needs qualification** | still the only explicit object of its kind known to us (one root, exterior distinct up to o(b) defects); exact objects (exterior fully distinct, middle in D) now exist in abundance by the main paper and Theorem A, non-constructively. Not wrong as worded ("explicit"), misleading by omission |
| typical coverage (Dan's repository, `attack/h4-typical-coverage/`): occupancy profile of a uniform root → Poisson(1), D/b → 1 − 1/e | RESULTS item 4 | independent (analogue) | Dan's: all b digits of a uniform root on I_b; Theorem B: the L middle digits within D, conditional on an event of probability e^(−0.8b), D/b → 1 − 1/(5e). Neither implies the other; same Poisson(1) form |
| EDGE.1 LLN (Lean), CLT.1, CLT.2 (rates b^(−1/6), b^(−1/4)) | RESULTS item 4 | independent | ours: unconditional, explicit rates, from 2^100; theirs: conditional on the rare family, no rate |
| C10.2 balanced-histogram law, C10.7 CLT given balanced histograms | EXPERIMENTS | independent | ours condition on events of probability e^(−o(b)); theirs on an e^(−0.8b) event and the middle only. First limit law on an exponentially rare event of this problem that I know of [J] |
| C3.1 (separation alone, exp(−0.624b), prime powers b mod 5 ≠ 1), C3.2 (Fourier route in the model), C6E.2(i) | README §3 | for Z-B1 | Theorem A adds a coverage clause on top of the main paper's result; the status of conjecture 3 is Z-B1's and Z-A's |

Contradictions: none found [J].

## 4. Sentences of our public files that must change or need a credit

The status of conjecture 3 is left to Z-B1 and Z-A. Below, "the outside proof" = zeolite311, `Nice3-proof`
(commit `389b0ab`), companion `stronger-results/Conjecture_3_Extensions.md`. Per the record's rule, the new text
replaces the old, no "new:" notes. The published files are generated; edit the sources they are generated from.

1. `README.md` §Conjecture 3 and `DAN12/README.md` #3, the C6B.2 bullet: "the first explicit object of the kind
   the conjecture asks about. It proves nothing about conjecture 3 (one root, o(b) defects)." →
   "the only explicit object of this kind known to us; it proves nothing about conjecture 3 (one root, o(b)
   defects). Roots meeting both clauses exactly exist in abundance by an outside written proof, non-constructively
   (see the status line)."
2. `README.md` §Conjecture 6, after the "Contributed: existence for every θ < 0.6707 …" bullet, add:
   "**Outside work** (zeolite, `zeolite311/Nice3-proof`, December 2026; written, not in Lean, read once here, no gap
   found, conditional on its main paper): for all sufficiently large prime powers b with b mod 5 ≠ 1 and b mod 4 ≠ 3
   (threshold not given, astronomically large), at least e^(−0.85b)·|A_b| roots have D(n) > 0.949b and at least
   e^(−0.867b)·|A_b| have D(n) > 0.950b (and satisfy conjecture 3's two clauses); existence only, no algorithm. For
   those bases it supersedes the contributed 0.7793 and exceeds the designed 9/10, which stays the largest explicit
   constant." In the "Open:" line, "Lean for the written constants θ < 0.7793" → "Lean for the written constants
   (θ < 0.7793 in every large base b mod 5 ≠ 1; 0.95 in admissible prime powers, outside work)".
3. `DAN12/README.md` #6, the record bullet "C6E.1, C6E.2 (…): existence for every θ < 0.6707, then every θ < 1 − 3/(5e)
   = 0.7793, for all sufficiently large b (…; Lean's 0.6405 from 2^100 not superseded)" stays; add a bullet:
   "**Z3 (2026-12-23, outside work by zeolite, read once here, no gap found, conditional on its main paper):** θ = 0.949
   at e^(−0.85b)·|A_b| and 0.950 at e^(−0.867b)·|A_b| for large admissible prime powers; existence only; supersedes C6E.2
   on those bases, not elsewhere". "Angles not yet tried: Lean for the written existence constants θ < 0.7793 (C6E.2)"
   → "… θ < 0.7793 (C6E.2) or 0.95 (outside work, prime powers) …".
4. `OPEN.md` (h): "Every θ < 0.7793 for all sufficiently large b (contributed, C6E.1, C6E.2); on b = 2ᵏ designed
   roots give more: θ → 5/6 …" → "Every θ < 0.7793 for all sufficiently large b (contributed, C6E.1, C6E.2); for
   admissible prime powers θ = 0.95 at e^(−0.867b)·|A_b| (outside work, written, existence only). Explicit roots on
   b = 2ᵏ: θ → 5/6 for the family of `C6A/PROOF.md` (its Theorem 7.1), and for odd k ≥ 21 at least 9b/10 −
   311·b^(2/3) distinct digits (C6B.1; …)." The "Remaining:" list is unchanged.
5. `OPEN.md` (b), last sentence: "Lean for the written existence constants θ < 0.7793 (contributed, …)" → add
   "or 0.95 in admissible prime powers (outside work)".
6. `DEAD-ENDS.md` §2, paragraph "For the existence form of conjecture 6: … Contributed written proofs (C6E.1,
   C6E.2) reach every θ < 0.7793 by other routes, for all sufficiently large b (threshold not evaluated)." → add:
   "An outside written proof reaches 0.95 for large admissible prime powers by counting roots whose two middle end
   windows are injective into the leftover alphabet (zeolite, `Nice3-proof`; existence only)."
7. `RESULTS.md` item 4, "No paper on the digits of n² and n³ jointly, or on the number of distinct digits of
   polynomial values in a growing base, was found (searches 2026-12-06, 2026-12-22)." → "… was found in the literature
   (searches 2026-12-06, 2026-12-22). Outside written work since then (zeolite, `Nice3-proof`, December 2026, not
   peer-reviewed) treats the digits of n² and n³ jointly in large prime-power bases, including a Poisson law for the
   middle digits on a conditioned family; it does not concern the laws above." No other sentence of item 4 changes:
   Theorem B concerns a conditioned family, not a uniform root [J].

No change needed [J]: README §6 status and table line (the pinned statements are proved; the companion is for prime
powers only, so it does not reprove the pinned `conj6`, which asks for all large admissible b); the W.3 rows; OPEN P11
(ceiling of designed skeletons, about explicit roots); DEAD-ENDS "How much must be controlled" (about constructive
methods); OPEN.md line 68 (a list of contributions to our repository).

## 5. What is worth doing with it here

- **A problem worth posing** (OPEN.md, new P-item) [J]: *coverage on the conjecture-3 family up to the model optimum.*
  For large admissible prime powers, show Pr(X ∩ Y, D(n) ≥ θb) ≥ e^(−0.85b) for some θ > 0.9492; the uniform model
  allows every θ < 0.9687 (0.9748 at rate 0.867). First statement: an end comparison (M10 (2e)) for end windows longer
  than L/6. Kill criterion: Appendix A's method cannot do it (its own diagonal B⁶/N reaches 1 at L/6), so a different
  mean-value argument is needed; if none is found, the remaining route is an occupancy large deviation inside the
  projected core, which needs Θ(L) singleton masks in M16 and loses b^(σ/6) for each: dead unless M16 is replaced.
  Not worth our compute now (a constant on top of a settled conjecture) [J].
- **A statement worth formalising**: nothing now [J]. Lean is optional and new research is preferred (the maintainer's
  answers of 2026-12-21); both theorems sit on a 1.6 MB outside Lean development whose audit is pending and would need
  M10 redone for long windows.
- **A construction worth making explicit**: nothing [J]. Both theorems count a family of density e^(−0.85b) to e^(−0.8b)
  with no construction; it suggests no explicit root above our 9/10, and nothing for the search at bases 60 to 100
  (the family is empty there in expectation).
- **Record correction**: the sentences of §4 (cheap, needed) [J].
