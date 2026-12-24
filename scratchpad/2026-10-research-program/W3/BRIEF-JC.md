# Brief JC: the tail law at b = 2q above 0.085·b, by the sequential measure and joint control of the letters

Written by the director, 2026-12-24, for the author of `W3/TL-2Q-BP.md` (leg 4 of the same assignment). Program
directory P = `~/projects/nice/scratchpad/2026-10-research-program`. **New report file: `W3/TL-2Q-JC.md`; working
files `W3/tl2q-jc/`** (these names are fixed: they keep the files out of the public copy). `W3/TL-2Q-BP.md` is
refereed, recorded (TL.3) and published: do NOT change it; cite it. Rules as in `W3/BRIEF-BP.md` and
`TOOLS/IVORY-RULES.md`, with your id `tl2q-jc` (M4 folder `~/claude/w3-tl2q-jc/`; read the busy count in a call of
its own before every start; nothing on eventeo today). Create the report in your first ten minutes and keep its
"State and next step" section current. Labels [P], [C], [J], [L] as before. Times only from `date -u`.

## Where this stands

Theorem P: the weak tail law for d ≤ 0.17q. Corollary B^par gives it for d ≤ y₁q, every y₁ < 1/3, from the one
count (P_par): #{v ∈ N_j : |u₀ − u₁| > aq} ≤ q^(−K)·M_j. Proposition P3 proves (P_par) by counting over ALL
residues and paying the whole cost of distinctness (the term 2h(y₁)); that is why it stops at y₁ < 0.1757. Your
[J]: beyond that one needs joint control of the square and cube letters. This leg attacks exactly that.

## The assignment

Prove (P_par), with the a that Corollary C♮1 needs, on a range y₁ > 0.17: any explicit larger y₁ is a result;
every y₁ < 1/3 gives the tail law to b/6; then say what the same method does for (B‴) and b/5. If it does not
close: ONE explicit inequality about a named statistic, strictly simpler than (P_par), with the exact step where
you stop. A complete proof of less is worth more than a sketch of the whole. A polynomial loss in q is free; a loss
e^(ηq) is allowed when η is below the gain's rate.

## Leads of the director (derived quickly, NOT checked; verify each, say early where one is wrong)

1. **Count inside the tree, by the sequential measure.** Let P_seq choose each child uniformly among the
   surviving children, c(v) their number. Then T_j = E_seq[∏_{i<j} c(v_i)] and
   #{v ∈ N_j : bad} = E_seq[∏ c(v_i)·1_bad]. Under P_seq the new square letter is uniform on the surviving set
   S(v) of its class, so no cost of distinctness is paid: the Chernoff exponent is λa − y·ln cosh λ minus
   bias terms, positive for every a > 0. The price is the weight W = ∏ c(v_i), which is not constant.
2. **The one-step structure (from Lemma P1's proof; check the exact form, the levels 0, 1 and the carries).**
   At a level, both new letters are affine bijections of the same free digit: k^(3) = α·k^(2) + γ mod q, with α
   fixed along the path (my computation: α = 3ρ₀/2 mod q) and γ = γ(v) a function of the lower digits. So
   S(v) = class minus K minus α^(−1)(E′ − γ), where K = used square letters and E′ = used cube letters of the
   classes concerned, and c(v) = q − |K| − |E′| + r(v) up to O(1), with the overlap
   r(v) = #{x ∈ K : αx + γ(v) ∈ E′}, the number of representations of the shift t = γ(v)/α as a difference
   between E = α^(−1)E′ and K. Its mean over all t is |K||E′|/q exactly.
3. **Linear statistics close under the drift, and Gronwall replaces the worst case.** For a function f on the
   class, the conditional mean under P_seq of f(new letter) is
   [Σ_class f − Σ_K f − Σ_{x: αx+γ ∈ E′} f + Σ_both f]/c(v). The parity that decides the next sign is bit 1 of
   the letter; in shifted coordinates (k + s mod q) mod 2 = k mod 2 ⊕ s mod 2 ⊕ 1[k ≥ q − s], so the family
   "parity times interval", or better the family of all additive characters e(ξx/q) (q of them: a union bound
   costs a factor q), in direct and in α-dilated coordinates, is closed under the drift except for the term
   Σ_both. If X is the sup of the family, the drift of X is at most C·X/c(v) plus the term from Σ_both plus
   martingale noise: a Gronwall bound X ≲ q^(1/2+ε)·(1 − 2y)^(−C) plus the integrated Σ_both term, with no
   threshold at 0.09 or at 1/3. The term Σ_both is at most r(v); even the crude r ≈ y²q gives an integrated
   bias near ∫₀^y (s/(1−s))² ds·q, which is 0.008·q at y = 1/4, far below the a·q ≈ 0.1·q that C♮1 allows there.
4. **The weight W: the overlap r is controlled in mean square by the characters.** Σ_t (r(t) − |K||E|/q)² =
   (1/q)·Σ_{ξ≠0} |Ê(ξ)|²|K̂(ξ)|² ≤ max_{ξ≠0}|K̂(ξ)|²·|E|. So if every nontrivial character sum of K (a linear
   statistic of lead 3) is at most ηq, then for all but a fraction O(η²y/η₁²) of the shifts t the overlap is
   within η₁q of its mean. If the shift t = γ(v)/α is close to uniform on a set of at least (1 − 2y)q values
   given the path two levels up (my computation: the coefficient of ρ_{i−1} in γ_i is 3ρ₀ρ₁, nonzero unless
   ρ₁ = 0; carries and the cases ρ₁ = 0 to be checked), then each level is "bad" (|r − mean| > η₁q) with small
   conditional probability p, the number of bad levels is dominated by a binomial, and
   P_seq(more than η₂q bad levels) is super-exponentially small. A bad level costs a bounded factor
   (c(v) lies between (1 − 2y)q and (1 − y)q); the good levels cost e^(O(η₁·yq)) at worst, and only e^(O(η₁²q))
   if the relative fluctuation of c is conditionally centred. Then E_seq[W·1_bad] ≤ sup W on the typical set
   times P_seq(bad) plus the rare part, against T_j = E_seq[W] bounded below on the typical set.
5. **Order of work.** (i) the exact one-step law under P_seq (lead 2), checked by enumeration at small (q, j)
   as you did for Lemma P1; (ii) lead 3 for the parity sum alone with the trivial bound on Σ_both and the
   worst-case bounds on c: this may already beat 0.17 or show the true bottleneck; (iii) lead 4. Constants in
   my numbers above are rough: compute the real budget before believing any of it.

## Hand back

One message in full sentences: what is proved (each statement in full, range, constants), what is computed, what
is judgement, where you stop and the inequality missing there, where a lead was wrong, what was not covered, any
slip against the rules, what still runs and where. A claimed proof goes to the referee before anything is
recorded: write so that each step can be checked without you.
