# Pull request 254 (`contrib/lumen/matched-bins/`, claim 253), referee A

Read in the working copy at `352068ec` (read only). Files: `contrib-checks/pr254/A/` (`FIRST.md`, seven scripts with
their `.out`). Marks: [L] proved in Lean (the contributed file, read by me, not compiled by me), [W] written proof in
the notes, re-derived by me, [P] proved here by me in writing, [R] read (place), [C] computed (own exact program),
[J] judgement, [N] not checked. `FIRST.md` was written at about 17:50 UTC (`date -u` 17:50:14 in the call that made
the folder) after reading NOTES §1 and the sources only; the rest of the notes, the Lean files and `check.py` after.
**Lean not compiled by me.** Conjecture 4 is OPEN; C4.55 is on paper, conditional, asymptotic, read here only.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW** for what the notes mark as proved (§2's conditional law and per-bin tail,
§4's grid inequality, §5's averaging and output equivalence); **(1) is a correct written deduction from its cited
inputs**, which stay cited (C4.43 at the new modulus, C4.44 (3), (6), (9) and the other three events of C4.44 §5).
No error found, in the contribution or in the record. The gaps are of form (G1 to G4); none changes a statement.

## Errors and gaps first

- **In the contribution: no error.** Gaps of form:
  - **G1** [W, not Lean]: that the matched outcomes for a fixed root ARE a `MatchedLaw` (Ω the matched
    (permutation, schedule) pairs with multiplicity, W = T ∖ E, both `Sample.exchange` clauses) is the written counting
    proof of §2 lines 62-82. I re-derived it (swap two exterior letters x, y ∉ D: a bijection of matched outcomes taking
    "contains D ∪ {x}" to "contains D ∪ {y}"; the complement likewise) and confirmed by enumeration (point (k)).
  - **G2** [R, cited]: §3 intersects the bin event with the other three events of C4.44 §5 (line fractions for all four
    type pairs, remaining-type counts, prefix triple tests) by a union bound, each taken as 1 − o(1) from C4.44 §5's
    martingale paragraph, which is still a sketch. So item A2 is delivered for the per-bin bullet only.
  - **G3** [W]: `joint` is an elementary inequality about finite sums; the identification of rows, of the uniform
    hidden digits (`fiber_size` of C4.58) and of the conditional independence of the two private draws is written §5.
  - **G4** [W]: the zone-T count "for each resulting e" is written §5 lines 243-255 from C4.58's `complete`,
    `shift_count`, `bottom`, `window`, `low_power`; I checked these statements: `shift_count` is for ANY η coprime to p
    and ANY h (its fiber), so it covers every passing lower choice. It is not one Lean statement (as at pull request 248).
- **In the record: nothing shown wrong, no unstated hypothesis found.** The contribution agrees with referee A's
  corrections 4 and 5 on C4.55 (bound on counted seeds; zone T by the report's product) and with referee C's Inputs S, P.
  Two remarks, not errors: (i) the bin tail needs the single-bin accuracy .001, i.e. ε = p^(−1/10) ≤ .001, p ≥ 10^30,
  which is consistent with C4.44's "eventually"; (ii) the Lean grid hypothesis Q ≥ p^23 is stronger than referee C's
  exact threshold log_p Q ≥ 22.063: on C4.44 §9's schedule (log_p Q ≈ L − 1 + (ln 100 − L·ln c′)/ln p, c′ ∈ [1, 2]) it
  is safe from L = 25, and at L = 24 only when c′ ≤ 100^(1/24) [P]. The notes claim only "eventually" (line 203).

## (a) Statement audit

| Lean name | statement (ordinary mathematics) | carries | marking right? |
|---|---|---|---|
| `containing`, `Sample` | outcomes whose sample contains D; Sample: k ≤ |C|, every W(w) ⊆ C of size k, exchange of x, y ∈ C ∖ D | §2 l. 62-82 | yes |
| `incidences`, `card_product_sum`, `next_letter` | double counting; (|C| − |D|)·N(D ∪ {x}) = N(D)·(k − |D|) (ℕ subtraction = max(0, ·)) | §2 l. 98-106 | yes |
| `extension` | 1000k ≤ r|C|, r ≤ 1000 ⇒ 1000·N(D ∪ {x}) ≤ r·N(D) | l. 107-108 | yes |
| `expose`, `tail` | if every outcome of F ⊆ Ω has ≥ (d + 1000(|D| + t))/1000 hits in B ⊆ C and 200·r·|B| ≤ 199·d, d > 0, then #F·200^t ≤ #Ω·199^t | l. 110-120 | yes |
| `MatchedLaw` | Sample for W and for C ∖ W (size |C| − k), 50|C| ≤ 1000k ≤ 64|C| | "sample and bin hypotheses" | yes |
| `Typical`, `bad` | B ⊆ C, .798p ≤ |B| ≤ .802p; bad = |B ∩ W| < .03p or > .056p | l. 88-93, (2) | yes |
| `one_bin`, `all_bins` | #bad·200^⌊p/1000⌋ ≤ 2·#Ω·199^⌊p/1000⌋; the union over i < Q with factor Q | (2) | yes |
| `margins` | |J| = p, Typical(J ∩ C), C ∩ T = W, not bad ⇒ 3p ≤ 100|J ∩ W| and 100|J ∩ T| ≤ 26p | l. 138-140 | yes |
| `density_bounds` | b ≥ 1000, z = ⌊3b/4⌋, 5m = b, 100d ≤ b, a ≤ d, l + z + d = b, k + m = l + a ⇒ 50(b−m) ≤ 1000k ≤ 64(b−m) | l. 85-87 | yes |
| `typical_of_test` | C = {0} ∪ S, p ≥ 1000, .799p ≤ |J ∩ S| ≤ .801p ⇒ Typical C (J ∩ C) p | l. 88-95 | yes |
| `saving`, `denominator`, `grid` | b = pQ, Q ≥ p^23, 3δ ≤ s, 0 < δ, fit at δ, failure at δ − 1, s ≥ 700 ⇒ ((b−1)p^(2s)Q^(2δ))^5000·b^(3803s) ≤ b^(5000s) | §4 | yes |
| `joint` | rows with weights ≥ 0, |good i| ≥ L^d, pre ≥ a ≥ 0 on good ⇒ (Σw)(L/p)^d·a ≤ Σ w_i·Σ_good pre/p^d | §5 | yes |
| `full_pair` | b = 10s, b^s ≤ 2x, x, y < b^s, x + y ≡ 0 (b − 1), Z, T, M pairwise disjoint, common and low lists repeat-free, U ⊆ key ⊆ Z ∪ U, V ⊆ E(y) ⊆ T ∪ V, U, V ⊆ M, window ⊆ T ∖ E(y) ⇒ (`JoinPasses b x y` ⇔ U ∩ V = ∅) | §5 l. 277-287 | yes |

Scan of the six files [R]: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`,
`macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`; one `set_option exponentiation.threshold 5001
in` before `grid` (harmless). 16 theorems (4 + 2 + 3 + 2 + 3 + 2), as claimed. The "sample and bin hypotheses" of the
Lean statements are `MatchedLaw` (sel, rest, low, high) and `Typical` for every bin; the written §2 proves the first
two clauses for the matched law [W, G1], `density_bounds` gives low/high [L], and `typical_of_test` gives `Typical`
from the root's single-bin test [L], whose accuracy .001 is C4.44 (3) on good roots [R low-sampler l. 160-171, 365-369,
385: the single bins are among §4's tests, so every good root satisfies it; centre u_s = λ_s = 1 − 2s/b = .8].

## (b) The exact conditioning [P, C]

Derived: the m letters of E have uniform injective images under the inverse permutation; a match puts the a
marker-slot letters on the a requested marker positions (a! orders) and the m − a others on T positions ((l)_(m−a));
π = a!(l)_(m−a)/(b)_m for every schedule, so given a match the schedule stays uniform; the V-letters are the
marker-slot letters of E (a uniform a-subset of E); the k = l − m + a remaining T positions receive a uniform
k-subset W of C = [0, b) ∖ E, independent of the schedule and of the injection; its complement is uniform of size
|C| − k. Zero lies in C (E is nonzero on good roots: weight zero otherwise, low-sampler l. 131). **`matched_law.out`**:
ten configurations (n = 7, 8; a = 0, 1, 2; d = 0 to 3; k = 0 to 3; zero inside E as a control outside the
application; π = 0 at l = 2 < m − a = 4; k = 0 at l = m − a): π matches the formula for every schedule; given a match
the schedule is uniform, W runs over ALL k-subsets of C uniformly and is independent of the schedule; at π = 0 there is
no match. In the application l ≥ .24b > m = .2b, so π > 0 always [P].

## (c) The concentration

Derived [P]: lower side, on F = {X < .03p} the complement sample has > .768p hits in B, so with d = 767p and t =
⌊p/1000⌋, d + 1000t ≤ 768p ≤ 1000·hits; gap 200·950·.802p = 152,380p ≤ 199·767p = 152,633p; density of the complement
1000(|C| − k) ≤ 950|C| ⇔ `low`. Upper side: d = 55p, r = 64, 55p + 1000t ≤ 56p; gap 10,265.6p ≤ 10,945p. The lower
side closes only for |B| ≤ .80333p (`sizes.out`): the margin over Typical's .802p is thin but sufficient. `margins`:
|J ∩ T| ≤ |J ∩ W| + |J ∖ C| ≤ .056p + .202p = .258p ≤ .26p; |J ∩ W| ≥ .03p, so ≥ ⌈.03p⌉ (an integer).
**Exact hypergeometric tails** (`tails.out`, worst admissible n and k/|C|, |C| = 8p and 40p): log10 P[X < .03p] =
−1.48, −2.26, −4.44, −7.95 at p = 10³, 2·10³, 5·10³, 10⁴ against log10 (199/200)^⌊p/1000⌋ = −.002 … −.022; upper
tails −0.67 … −1.91. The bound is very weak and true. **From which p on** [C, `thresholds.out`, exact integers]:
2Q(199/200)^⌊p/1000⌋ < 1 for every p ≥ 20,278,000 at Q = p^6 and every p ≥ 83,854,000 at Q = p^23; < 1/2 from
20,425,000 and 84,000,000. All of this is far below p ≥ 10^30, which the accuracy .001 needs anyway (there the bound
is 10^(−2.18·10^24)).
**"The single-bin test is accurate to .001"** is C4.44 (3) for the single-bin test with deadline s on a good root
(§4's list), so the bound is "for each fixed good low root", conditional on its match. "Good" is C4.44 §4's root
event; §3 then intersects with the other §5 events, so the event summed is C4.44 §6's counted seeds (good root,
matched seed satisfying §5): referee A's corrections 4 and 5 on our report are respected, and §3 says in words that
"the probability of a bare match" may not be used (l. 177-178). **Bin quality is nowhere inferred from a match alone**:
it comes from the root's bin test (|J ∩ C| ∈ [.798p, .802p]) and the tail over the uniform W.

## (d) The other §5 events and the proposal weights (§3)

Order [R, W]: for each good root, condition on its match; the four events (bins of (2); line upper bounds for all
four type pairs; remaining-type counts; prefix triple tests) each fail with conditional probability o(1) [cited C4.44
§5 except the first], so at least π/2 of all seeds are counted, eventually; on each, C4.44 (9) with ξ = ε^(1/4)
bounds q ≤ π·D_m·exp(O(bε^(1/2) + (bξ + 1)log b)); the path probability is 1/(N₀q); summing over the ≥ N₀D_m
exp(−O(bε + Q)) good roots of (6) [cited] gives ≥ exp(−C₁F)/2, then ×1/(b − 1) for the kept residue check, which is
exact because r is uniform and read by the low trial only in its final check [P]. One half of the factor 4 is here.

## (e) The grid and the prefix input (§4)

Re-derived [P]: fit at δ gives p^(2(s−δ)) ≤ b^δ; Q ≥ p^23 gives p^24 ≤ b; so p^(26(s−δ)) ≤ b^s. Failure at δ − 1 times
Q·p³ = b·p² gives Q^δp^(3δ) ≤ b²p^(2s+2); then (b−1)M ≤ b·p^(2s−6δ)(b²p^(2s+2))² = b^5 p^4 (p^(s−δ))^6 ≤ b^6(p^(s−δ))^6
(p^4 ≤ b); so ((b−1)M)^26 ≤ b^(156+6s), and the conclusion needs 5000(156 + 6s) + 26·3803s ≤ 26·5000s ⇔ s ≥ 695.2.
`grid` therefore states N ≥ b^(0.7606s) with N = b^s/((b−1)M) exactly as P §3's TRANSFER needs (1 − .24 + 6·10^(−4)).
**Boundary** (`grid.out`, 90-digit logarithms, least δ verified by both inequalities, margins printed; p = 7, 11, 13,
1009; Q the nearest admissible value to p^22 or p^23, coprime to p): at Q ≈ p^22 the ratio log_b N/s rises to .7600
and never reaches .7606 (s = 100 … 10^9 and the application's b = 10s): **the mutant Q ≥ p^22 fails** (asymptotic
deficit 6/25 = .24 > .2394). At Q ≈ p^23 the ratio is ≥ .7606 already at s = 600 (.7617) and tends to 10/13 = .76923:
**the mutant 0.77 fails for every s**. s = 699 versus 700: the inequality itself holds at both (.7644, .7646); only the
Lean hypothesis s ≥ 700 separates them (the proof needs s ≥ 696). Q just below p^23: holds (consistent with 22.063).
A larger split δ + 1: fails at s = 600, holds from s = 695 (the least split matters only at small s). In the
application s = pQ/10 ≥ p^24/10, so s ≥ 700 is automatic. Referee C's threshold 22.063 is the exact asymptotic one;
the Lean threshold 23 is a sufficient finite one; they agree [C, P].
The substitution (written, l. 206-230) is the one Input P needs: N enters TRANSFER, the start O(b^(T*)/N), R (largest
even with b^(R+4) ≤ N, s − R = 2s log_b p + 2δ log_b Q + O(1), R > 2s/3 + 2 since 6/(t+3) < 1/3), the thin-cell
rounding O(q′/N), O(b^(−h) + 1/N), and the local count O(b^(i+2)/(NΔ)); this is referee B's and C's list
[R C4-FW-REFEREE-C "Input P (a)"]. Uniformity in the shift is CITED (P §3, C4.44 §7), not re-proved [N].

## (f) The shared shift (§5)

Written out: rows i = (counted low outcome with its residue agreement, H mod p^(2s−3δ), H mod Q^(2δ), the middle
block m, the zone-L choices); weight w_i = their probability; the hidden 3δ top p-digits of H are uniform on the
p^(3δ) fiber points and independent of the row, because the suffix reads only the visible part [P from D3, R].
Given (permutation, r, H) the prefix's private draws are independent of the suffix's [by construction], so
Pr[both] ≥ Σ_i w_i Σ_{H ∈ good_i} Pr[PRE | permutation, r, H]/p^(3δ) ≥ (Σw)(L₀/p)^(3δ)·exp(−C₂G), with the prefix bound
taken for EVERY H and every suitable permutation, never averaged over H. **No independence is assumed after averaging
over the shift.** Own example (`avg.out`): p = 3, one hidden digit, two rows, prefix success 1/10 exactly on each row's
good shift: joint 1/30 = the bound (tight); the product of the unconditional probabilities gives 7/30 and the
"prefix bound averaged over H" gives 7/30, both above the joint mass: these mutants fail; 3,000 random exact
instances: the inequality never fails, the product mutant exceeds the joint mass in 1,702, the averaged one in 103.
**Every passing lower choice**: yes (G4): for every zone-L path (no dead end: `children` with ≥ ⌈.03p⌉ ≥ 1), `complete`
fixes u without reading hidden digits, `bottom` keeps the zone-L letters, `shift_count` gives ≥ L₀^(3δ) fiber points
for that η. It uses C4.58's lemmas directly; pull request 252 is not needed.

## (g) The output check

`full_pair` unfolds the pinned `JoinPasses` (band membership, `forcedDigits` repeat-free, no forced digit in
`joinWindow`; [R] `Statements.lean` l. 93-95) and rewrites `forcedDigits` = low ++ common by `forced_exact`: it gives
the WHOLE pinned predicate, not the suffix-side `passes`. Assumed: the hypotheses in (a), in particular "window ⊆ T ∖ E(y)"
for the actual `joinWindow b x y`; on SUF⁺'s outputs this is the final check plus D1 (C4.58 `window`: the window depends
on x only through x mod M). No restricted form of x, y (it uses `band` at general x, y): the point of correction 3 on our
report. Both directions re-derived [P]. This closes "the pass equivalence" listed as left at pull request 248.

## (h) The joint statement (1), factor by factor [P given the inputs]

(3/100)^(3δ) ≤ (⌈.03p⌉/p)^(3δ) (zone T, `shift_count` with `Bins` from `margins`); 1/(b − 1): the kept residue
check; 4 = 2 (union bound, π/2 of seeds) × 2 (bounded-rank draws, (1 − 2^(−b))^poly ≥ 1/2, C4.44 §8). F: bε = bp^(−1/10)
and Q from (6); bε^(1/2) = bp^(−1/20) and (bξ + 1)log b, ξ = p^(−1/40), from (9). G: h ≈ b^(3/4), the O(1), s − R =
2s log_b p + 2δ log_b Q, bθ/τ = bp^(−1/40) and b√τ log b = bp^(−1/80) log b from P §8 with C4.44 §7's θ = p^(−1/20),
τ = p^(−1/40). All o(b): Q/b = 1/p; 2s log_b p = (b/5)/(1 + t); 2δ log_b Q ≤ 4s/(t + 3) + 4; δ ≤ 2s/(t + 3) + 2
(re-derived: δ(t + 3) ≥ 2s + t + 1); log b ≤ (A + 1) log p = o(p^(1/80)); 3δ ln(100/3) = O(b/t). It is D6 of our
report written as one statement: the minimum over suitable data and all h of the prefix bound, times the mass of
C4.44 §6's counted event, times the window factor inside the expectation over the top digits; same strength (one
fixed pair, random public data, ineffective constants), more explicit; window loss 3δ·log₂(100/3) ≈ 3.04·b/(t + 3)
bits, as referee C reads it. Still conditional: the chain C4.36 to C4.44 behind (3), (6), (9); C4.44 §5's other
three events; C4.43 at the new modulus (TRANSFER and the uniformity in the offset); all constants ineffective.

## (i) Against the record

It writes out the per-bin concentration of C4.44 §5 in full (finite core in Lean) and D6 as one written statement
with explicit o(b): item A2, with G2 (the other §5 events remain C4.44's sketch). No sentence of C4.44 §5, C4.55 or its
three referee reports is shown wrong or to need an unstated hypothesis.

## (j) The claim's rules (issue 253)

Uniform control per good root under the match incl. zero, rounding, a = 0: met ((b), (c), `density_bounds` over all
a ≤ d; `typical_of_test` handles zero). All bins at once, intersected with the other §5 events before the proposal
weights: met (§3; the other events cited). Exact small enumeration: met (theirs and mine). Bin quality not from a match
alone: met. No independence after averaging over the shift: met. Residue check kept: met (one 1/(b − 1)). Changed grid
and transfer threshold: met (`grid`, Q ≥ p^23). Every passing lower choice: met (G4). No fixed-data or conjecture claim:
met (§1 last lines).

## (k) My programs [C] (exact; ivory, under the rules' wrapper with `timeout 20`, each under ten seconds)

`matched_law.py` (b), `tails.py` (c), `thresholds.py` (c), `grid.py` (e), `avg.py` (f), `sizes.py` (finite sizes),
`counts254.py` and `moments.py` (l). `density_bounds` holds for every b ≥ 1000 with 5 | b (fails up to b = 605; with
10 | b up to 410), every d ≤ b/100, a ∈ {0, d}; the application's k/|C| lies in [.0500, .0631]. `typical_of_test`'s
upper step needs exactly p ≥ 1000. **Mutants**: no factor 2, ⌊p/100⌋, 99/100: each breaks the PROOF (no d satisfies
hits and gap for ⌊p/100⌋; the 99/100 gap fails on the lower side, 76,190p > 75,933p; one tail per bin is not two),
but NONE fails as an inequality on any case I reached (true tails are far smaller, `tails.out`); threshold .05 with
the same accuracy: fails as an inequality from p = 5000 (log10 P[X < .05p] = −0.0000 to four places) and in the proof (needs d ≥ 765.7p,
has 747p); 0.77 and Q ≥ p^22: fail (e); product of unconditional probabilities: fails (f).

## (l) The contributed `check.py` (read, not run)

Reproduced by formula (`counts254.out`): 3,815,184 (role, schedule) pairs and 384 matches over b ∈ {10, 20},
d ≤ b/10, a ≤ d, with (20, 2, 0) the impossible match (l = 3 < m − a = 4). Its toy has p = 5 and k ∈ {0, 1}, so the
histogram and extension identities it tests are near-trivial there, and nothing in it reaches `Typical` or the tail
bound (p ≥ 1000): vacuous for (2). Its moment bounds (Markov on falling factorials at p = 10^6) reproduce
(`moments.out`: log10 ratios −34.60 and −3.45 against −2.18; 2Q(199/200)^1000 < .14): they test the constants, not the
Lean proof. Its shared-shift toy: 8/875 ≤ 26/2625 < 5114/109375, re-derived by hand.

## (m) The record

May state: "Pull request 254: proved in Lean (16 theorems, namespace `Lumen.Matched`, read twice; compile below): for a
fixed-size sample with the exchange property and density bounds, the per-bin tail #bad·200^⌊p/1000⌋ ≤ 2·#Ω·199^⌊p/1000⌋
for every bin with .798p ≤ |J ∩ C| ≤ .802p, its union over Q bins and the margins ⌈.03p⌉ / .26p; the size bounds for
b ≥ 1000; the grid inequality N ≥ b^(0.7606·s) for Q ≥ p^23, s ≥ 700 at the least split; the averaging inequality;
and the whole pinned `JoinPasses` ⇔ U ∩ V = ∅ for general x, y under the band, list and window hypotheses. Written
here and read: the matched law (W a uniform k-subset of the exterior, given the root and its match) satisfies those
hypotheses on good roots when p ≥ 10^30, and D6 of C4.55 as one statement (1) with explicit o(b)." Item A2 then reads:
the per-bin bullet of C4.44 §5 is written in full (finite core in Lean); its other three bullets remain C4.44's sketch;
(1) is written and conditional. **Must not state**: that the cited estimates of C4.43 and C4.44 are verified; a
guarantee for fixed public data; an effective threshold; that C4.55, D6 or Theorem D is in Lean; anything on
conjecture 4 beyond "open".

## Not checked

C4.44 (3), (6), (9), §3 and §4 estimates; the martingale sketch of C4.44 §5 for its other bullets; C4.43 §§2-8 and
TRANSFER (cited); C4.44 §8's bounded-rank sentence (read); the Lean proofs line by line beyond the statements and the
arithmetic of `expose`, `one_bin`, `margins`, `grid` (re-derived); `Selected.lean`'s `band` and `forced_exact` proofs
(statements only); the `Pinned` extraction in `reproduce.sh`.

## Compile report

Read at 18:00 UTC (`date -u` 18:00:28), after the verdicts above were written (the file existed from 17:56; I opened
it only now). It reports all six modules and `Check254` at exit 0 with warnings as errors, 16 axiom reports (13 on the
three standard axioms; `card_product_sum`, `saving`, `denominator` on two), the six built in a folder of their own with
an 81-line `Pinned` (byte-identical to the earlier `Selected` compile's) and `Selected`, `Join`, `Mass` hashed as
before. Its printed statements of `Sample`, `MatchedLaw`, `Typical`, `bad`, `tail`, `one_bin`, `all_bins`, `margins`,
`density_bounds`, `typical_of_test`, `grid`, `joint`, `full_pair` agree with my reading in (a) clause by clause. It
also notes the `[DecidableEq α]` instance and the `set_option`; neither changes a statement. No difference.

## Rules

ivory only (the M4 was not used); every Python run under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 20`,
load read before each (≤ 1.30). One run of `tails.py` hit the 20-second limit (exit 124) and was shrunk and rerun;
one in-place edit of my own script by a niced Python heredoc. Nothing under /tmp or /dev/shm; no contributed script
run; no Lean, lake, cargo or npm; no git command; nothing written outside `contrib-checks/pr254/A/` and this report.
