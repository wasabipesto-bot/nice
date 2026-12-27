# N11: the 2-adic frequencies at b = 2ℓ: what Lemma S_avg is, and whether a family of odd n removes it

Report of brief `Z12/BRIEF-N11.md`. Evidence in `Z12/n11/` (`odd.py` → `complete.out`, `witness.out`, `cond.out`).
Labels: [P] proved on paper here, [L] read in the Lean text (declaration named), [C] computed (file named), [J]
judgement. No source text of the outside package is copied. Notation as in N9: b = 2ℓ ∈ F₂, H = `height`, G = `guard`,
inner window a + m + a after the cut w (`bridge_at`), Θ the coprime spectrum, "level" of an inner frequency r = the
2-adic valuation f of the reduced denominator of r/b^(2a+m); "2-adic" means f > a, "cleared" f ≤ a.

## State and next step

- 02:50 UTC (`date -u`): brief read; file created.
- 02:53–02:55 UTC: read `WeightedRows` (`response`, `response_cap`, `response_saves`, `row_identity`) and `TierAll.summed`;
  `n11/odd.py` parts `witness`, `cond`, `complete` run on ivory one at a time (nice 19, ionice, ulimit, `timeout 20`,
  load ≤ 0.08, each a few seconds). One web search (Stewart's two-base bound), §1.
- This version: whole report. Nothing of mine runs anywhere; the M4 and eventeo were not used.
- **Next step (not mine):** referee; then, if wanted, a session on the diagonal digit statement D of §3.4 (or a decision
  to record route R as blocked).

## 0. Result in brief (limits first)

- Nothing about existence is claimed. Nothing here is refereed. No Lean.
- **A1 confirmed [P]:** S_avg (a sum of non-negative terms over at most b⁶H³ frequencies) is equivalent, up to the
  factor b⁶H³, to the pointwise bound at every 2-adic small k; at k = A·c/2^f it is a statement about every odd c. An L²
  bound over c is equivalent to the worst c up to the factor 2^f ≤ H. N9's sentences "the averaged form is the one to
  attack" and "should go by an L² bound" are withdrawn (edited in N9, §5).
- **A2 confirmed in substance [P for the run bound, J for the totals]:** the Liouville run argument gives only
  b^(−O(log f)); the need is a count of order b/ln b of digits of c·ℓ^f away from one value; the best known bound for
  every c·ℓ^f is logarithmic in f (Radcliffe, arXiv 2511.15850 v2, Theorem 3, as read by the referee; §1.3).
  **Route R is blocked by that digit statement.**
- **Precision correction to N9 [L, as the referee read `Rows.low_mass`, `tiers`]:** the H^(−25) of S_avg is an artefact
  of routing through `Rows.near`. Replacing `diff_mass` by an L¹ field needs L¹ ≤ about e^(−508b)·b^(−8) at the 2-adic
  frequencies (budget e^(−108b) of `tier_bottom`, mass `billAL` ≈ b⁸e^(400b)). Still a digit statement of the same kind.
- **Lead B: the restriction to odd n does NOT remove the 2-adic estimate. Exact failure point: the mixed diagonal
  pairs**, square frequency at level f and cube frequency at level f − 1 (phase (u n² + v n³)/2^K with u odd, v₂(v) = 1).
  Proved [P]: for K ≥ 4 the complete sum over odd n mod 2^K vanishes for every other primitive (u, v) (pure square,
  pure cube, and all off-diagonal mixed cases); computed [C] `complete.out`: K ≤ 8, the diagonal sums have modulus
  2^(−(K−3)/2)·2^(K−1). Consequences: (i) N9.1's witness averages to 0 over odd n [C `witness.out`, P]; (ii) a mixed
  mask-by-mask witness e(−(n² + 2n³)/2^F) survives with average 2^(−(F−3)/2) over odd n [C, F ≤ 20], so `BridgeInput`
  stays false on the odd family, and `SparseEstimate` too with the referee's repair (E2, §6); (iii) in the bridge's pairing (`response`) the pure 2-adic pairs —
  in particular (2-adic r₁, r₂ = 0), the dangerous one — drop out up to boundary errors [P for the conditional law, J
  for the errors], but diagonal pairs remain with response not uniformly small, so a bound on Ŵ₂(r₁)·Ŵ₃(r₂) at
  diagonal pairs is still needed (statement D, §3.4, open). The restriction narrows the need (one product, levels
  a < f ≤ f*, f* ≈ w + 2620b, referee E4) but does not remove it, and no restriction of n removes the diagonal
  (referee §7, §6 below).
- Main term, local factor at 2, the four N10 sites under the restriction: §3.3, all [J]; the local factor at 2 is
  positive (an odd nice number exists, e.g. 69 in base 10) but its evaluation in the model is not done.

## 1. Part A: what Lemma S_avg is

### 1.1 A1 [P]
S_avg bounds Σ_{k ∈ K₂}|Ŵ(k)| ≤ H^(−25), K₂ = the 2-adic small frequencies, |K₂| ≤ |smallAL| ≤ b⁶H³ (`Rows.short` [L]).
Each term is ≥ 0, so S_avg ⇒ |Ŵ(k)| ≤ H^(−25) for every k ∈ K₂; and sup ≤ H^(−28)/b⁶ ⇒ S_avg. With the product formula
(`transformAJ` [L]) |Ŵ(k)| = Π_i |f̂_i(x_i)|, x_i = k·b^i/A mod 1, masks χ_β off I: the statement is Π_{i∉I} K(β − x_i)·
Π_{i∈I}|f̂_i(x_i)| small for every k ∈ K₂, every β, every I and every choice of masks on I (worst case: those atoms are
1), K(t) = |sin πbt|/(b|sin πt|). At k = A·c/2^f (exact; q₂ = 1, no offset) x_i = c·b^i/2^f = c·ℓ^i/2^(f−i) mod 1, i.e.
the base-b expansion of c/2^f = c·ℓ^f/b^f: a statement on the base-b digits of c·ℓ^f, for EVERY odd c < 2^f.
L²: Σ_{c mod 2^f}|Ŵ(c/2^f)|² ≤ X gives sup ≤ X^(1/2), and sup ≤ Y gives the sum ≤ 2^f·Y²: the two are equivalent up to
2^f ≤ H. So no averaging over c makes the statement weaker in substance. A1 is right; N9's two sentences are withdrawn.

### 1.2 A2 [P for the run bound; J for the totals; the u_r reformulation not checked]
If ‖β − x_i‖ ≤ 1/(4b) and ‖β − x_{i+1}‖ ≤ 1/(4b), then δ_i := ‖x_{i+1} − x_i‖ ≤ 1/(2b), and since x_{i+2} − x_{i+1} ≡
b(x_{i+1} − x_i) mod 1, δ_{i+1} = b·δ_i. For exact k = A·c/2^f and i < f, (b − 1)x_i has odd numerator over 2^(f−i), so
δ_i ≥ 2^(−(f−i)). Hence a run of such positions starting at i has length ≤ (f − i)/log₂ b + 2, and each run ends in a
position with K ≤ K(1/(4b)) ≈ (sin π/4)/(π/4) ≈ 0.90. The number of runs in [0, f) is then O(log₂ b · ln f) at least
in the worst arrangement, so the total saving is 0.9^(O(log b · log f)) = b^(−O(log f)) — far from both e^(−502b) and
H^(−25). With the threshold b^(−1/2) instead of 1/(4b) no dynamics constrain the runs: the question is whether c·ℓ^f can
have all but a small fraction of its top base-b digits (balanced) within √b of one common value (the value fixed by β).

### 1.3 What route R needs, what is known, and the verdict
- **Exact need (route R through `Rows`):** S_avg as in N9 §3.4 (bound H^(−25)). **Exact need with an L¹ field in place of
  `diff_mass`** [L, as the referee read `Rows.low_mass`, `diff_mass`, `tiers`]: Σ_{r₁∈K₂}|Ŵ₂(r₁)| ≤ e^(−108b)/(3·`billAL`
  b depth H), about e^(−508b)·b^(−8), and the same for the cube word (`billAL` = b⁸·H^(4/10⁶) ≈ b⁸e^(400b); projected
  side ≤ 2H^(−38) by N9.4). Pointwise of that size is necessary for this pairing; times b^(−6)H^(−3), sufficient. In digit form (necessary): for every odd c < 2^f, a < f ≤ log₂ H, every
  common value, c·ℓ^f has at least about 2·508·b/ln b balanced base-b digits at distance ≥ √b from that value among
  the top a + (positions below f in the middle) positions, after removing ρb arbitrary positions; plus the analogue
  with an odd part q₂ and an offset.
- **Known (as read by the referee, `Z12/N11-REFEREE.md` E1, §3c; I have not read these papers):** Bugeaud–Kaneko
  (arXiv 1704.00432) state Stewart's theorem as: for multiplicatively independent a, b, a^n in base b has more than
  (log n)/(2 log log n) nonzero digits. Radcliffe (arXiv 2511.15850 v2) gives Senge–Straus as Period. Math. Hungar. 3
  (1973) 93–100 (digit sum of a^n in base b tends to infinity iff log a/log b is irrational; no explicit bound), and
  proves (Theorem 3, elementary): if a ∣ b and N is divisible by a^n but not by b, the base-b digit sum of N exceeds
  C·log n for large n, any 0 < C < 1/log(log b/log a). With a = ℓ, b = 2ℓ, N = c·ℓ^f (c odd, so b ∤ N): every c·ℓ^f has
  base-b digit sum > C·log f. So the known bound for exactly our numbers is logarithmic in f; the need is of order
  b/ln b digits away from a common value. My earlier wording ("log log, Stewart via arXiv 1704.00432", "Senge–Straus
  1971") was wrong and is replaced. The referee found no linear-count result either.
- **Verdict [J]:** route R should be recorded as **blocked by the digit statement** (worst-case, every odd c), not as
  "open with an averaged form to attack".

## 2. Part B: where the set of n enters [L]

- `A b` (`sieveRoots b 2 3`) is the only set of n. It enters: `functional` (both sums over `A b`, normalised by |A b|),
  `Discrepancy` and `UniformCount` (per target, scale |A b|·e^(−b)), `value`/`localValue` (sum over `A b` of
  per-n kernel sums), `ExteriorEstimate` (Σ_{n∈A b} assignments vs `expectedInjections` = |A b|·…), `MainEvaluation`
  via `main_of_parts`, `two_bands`/`band`, `BridgeInput` (sum over the band, budget |A b|), and inside the bridge only
  through `response` (Σ_{n∈A b} `fixedEnds`(n)·`weightPair`(middle(n²), middle(n³), r)) and `response_cap`/
  `response_saves` (`WeightedRows`).
- Statements that do not mention n: the Fourier coefficients of the words and of their projections (`Rows` fields
  `near`, `raw`, `projected`, `short`), `restore`, the large sieve, `PermutationEstimate`'s per-n statement (it is
  quantified over n ∈ A b but is pointwise in n).
- So restricting to A' = A b ∩ {n odd} changes: the definition of A (one more residue condition, mod 2, merged with the
  mod (b − 1) condition into a condition mod 2(b − 1)), every normalisation by |A|, `ExteriorEstimate`'s expected count,
  `response`, and the high-side bound `response_saves` (`masked_average`) — the last must hold for the odd family.

## 3. Part B: what must hold at a 2-adic small frequency for odd n

### 3.1 Complete sums [P, C]
**Lemma N11.1 [P].** Let K ≥ 4, u, v integers not both even, S = Σ_{n odd mod 2^K} e((u n² + v n³)/2^K). Then S = 0
unless u is odd and v₂(v) = 1.
*Proof.* (v odd) Replace n by n + 2^(K−1): the phase changes by u n + u·2^(K−2) + (3vn²)/2 + 3vn·2^(K−2) + v·2^(2K−3)
≡ 1/2 mod 1 (n, v odd; K ≥ 3), and n ↦ n + 2^(K−1) permutes the odd residues; so S = −S. (v even, u odd, 4 ∣ v) Replace
n by n + 2^(K−2): change u n/2 + u·2^(K−4) + 3v n²/4 + 3vn·2^(K−4) + v·2^(2K−6) ≡ 1/2 (K ≥ 4); S = −S. (u even, v even)
excluded. ∎ So nonzero only on the diagonal u odd, v₂(v) = 1, i.e. square at level f, cube at level f − 1.
[C] `complete.out` (all primitive (u, v), K ≤ 8): every off-diagonal class is 0 for K ≥ 4; the diagonal maximum is
1, 0.707, 0.5, 0.354, 0.25, 0.177 of 2^(K−1) for K = 3..8, i.e. 2^(−(K−3)/2) from K = 4 on.
Pure cases (v = 0 or u = 0) are off-diagonal: pure square vanishes for K ≥ 4, pure cube for K ≥ 3 (lead B confirmed).

### 3.2 What the pairing produces [L, P, J]
`row_identity` [L] writes Σ_{n∈A} (outer)·(inner square word)·(inner cube word) = Σ_r Ŵ₂(r₁)Ŵ₃(r₂)·response(r), and the
same with the projected words; the bridge bounds Σ_r delta(r)·response(r). At a pair r = (r₁, r₂), response(r) =
Σ_{n∈A} outer(n)·e(r₁·⌊n²/b^w⌋/b^(2a+m) + r₂·⌊n³/b^w⌋/b^(2a+l)), where `outer` = the cut masks on the w low and w high
digits of n² and n³.
- **Conditional law [P].** For odd n, the low outer digits of n² and n³ fix n² mod b^w and n³ mod b^w, hence (w ≥ 3)
  n mod 2^w =: n₀ (n = n³·(n²)⁻¹ mod 2^w). Write n = n₀ + 2^w t. Then (n² − n₀²)/2^w = 2n₀t + 2^w t² and (n³ − n₀³)/2^w =
  3n₀²t + 3n₀2^w t² + 2^(2w)t³. The first takes only even values, uniformly over even residues mod 2^f when t is
  uniform; the second is a unit multiple of t plus higher terms, uniform mod 2^f. So, given the outer data, a pure
  2-adic square phase at level f ≥ 2 and a pure 2-adic cube phase at level f ≥ 1 average to exactly 0 over a complete
  period of t; the ℓ-part and the odd part q₂ separate by CRT (b − 1 and q₂ are odd). [C] `cond.out` (w = 3, 5; f ≤ 6;
  all odd n₀ < 2^w, all odd c): square 0 for f ≥ 2, cube 0 for f ≥ 1, mixed diagonal up to 1.
- **Boundary errors [J].** The offset (k/A − c/q), the high outer digits (piecewise constant in n) and the incomplete
  periods of the modulus 2^(w+f)·ℓ^w·q₂·(b − 1) ≤ b^(w+1)H² cost at most about b^(2w+2)H²·(number of residue classes)
  per pair; against the L¹ masses (≤ b¹⁶e^(800b)) and the budget e^(−101b)|A| this is fine for b large because
  |A| ≥ b^(rootLen−2) and w ≤ rootLen/10 [J, not written out].
- **So:** pairs (r₁ 2-adic, r₂ of any other level) and (r₂ 2-adic, r₁ of any other level) contribute only boundary
  errors: nothing must hold there. Pairs on the diagonal (level of r₁ = level of r₂ + 1, level of r₁ ≥ a + 1) remain;
  for those, response(r) is a stationary-phase sum whose size, given n₀, can be the full fibre (`cond.out`: 1 at small
  f) and is not uniformly small. **Exact shape (the referee's §6, [P, C] by the referee):** for f ≤ w + 1 the
  conditional average over t has modulus exactly 1 on a fraction 2^(−(f−2)) of the odd classes n₀ and 0 elsewhere; for
  f ≥ w + 1 it is 2^(−(f−w−1)/2) on one class mod 2^w and 0 elsewhere. The worst `outer` picks that class, so
  |response| ≤ |A|·min(1, 2^(−(f−w−1)/2)). Against the masses `billAL`² = b¹⁶e^(800b) and the budget e^(−108b) this is
  enough once f ≥ f* ≈ w + 2620b (referee E4; my "2900b + O(w)" did not follow from the stated sizes).
- **Which case the pairing produces:** all three appear in the sum over r; after the restriction only the mixed
  diagonal one survives. It is not a term of bounded 2-adic level (levels a + 1 … f* are unbounded in b), so it cannot
  join the main term without a spectrum containing 2-power denominators up to 2^(f*−a), which N6.2′ forbids at the
  large-sieve position ℓ whenever f* − a ≥ … ≥ ℓ, i.e. for all large b [J].

### 3.3 Main term, sites, local factor [J unless marked]
- `PermutationEstimate` is pointwise in n: unchanged. `ExteriorEstimate` must be re-proved for the odd family with an
  expected count that includes the bounded-level parity constraints of the lowest digits (d₀(n²), d₀(n³) odd); Z12.11
  already treats the prime 2 by projection to classes mod 2^n, so this is the same kind of work [J].
- N10's four sites: `clear_dyadic` is the bridge itself (this report); `Low.eventual_exterior` (counts, monotone under a
  subfamily up to a factor 2 in normalisation) [J]; `Core.band` and `UpperLayout.upper_estimate` are exponential-sum
  bounds with cancellation and are not monotone under a subfamily: they need restating with n restricted to a class
  mod 2 (equivalently a phase (−1)^n inside the sums) [J; not read]. Z12.9–Z12.11's paper replacements: same remark.
- Local factor at 2 is positive: 69 is nice in base 10 (69² = 4761, 69³ = 328509: digits 4761328509, each once) [P by
  inspection]; for odd n the lowest digits of n², n³ are odd and distinct mod ℓ is possible; the model's main term over
  odd n is not evaluated here.

### 3.4 Does the restriction make CommonSparse provable without `Rows`? [J]
No: the mixed diagonal survives in the functional too (it is the n-sum that vanishes off the diagonal, and the
functional is an n-sum with the same pairing). In the consumer's class a diagonal witness needs both words to carry a
2-adic character at levels f, f − 1, i.e. per-position phases on about f positions each, so CommonSparse is still
plausible; but its proof still needs:
**Statement D (open, exact; the referee's weighted form, E3).** There is N such that for every b ∈ F₂ with b ≥ N,
every inner window (a, m, l, w) produced by `bridge_at`, every β ∈ ℝ, and masks f, g with cap 1 and f_i = g_i =
`betaAL` β off sets I, J with |I|, |J| ≤ ρb:
Σ { |Ŵ₂(r₁)|·|Ŵ₃(r₂)|·min(1, 2^(−(f−w−1)/2)) : r₁ ∈ smallAL(b^(2a+m), H), r₂ ∈ smallAL(b^(2a+l), H),
level(r₁) = f ≥ a + 1, level(r₂) = f − 1 } ≤ e^(−108b)/2,
where e^(−108b) is the budget `tier_bottom` applies to the small box (times `response_cap`'s |A|) [L, as the referee
read `Rows.tiers`]. The weight makes the cut-off f* automatic. D follows from S_avg for either word at precision about
e^(−508b)·b^(−8); for the worst masks one of the two words must have a small 2-adic coefficient (square at level f or
cube at level f − 1), so D is the worst-case digit statement again, at precision ≈ e^(−908b)·2^((f−w−1)/2) [referee §7;
J].

## 4. Kill criterion
- **Lead B killed as stated [P, C]:** the odd restriction does not remove the need for an estimate at the 2-adic small
  frequencies; the exact failure is the mixed diagonal (N11.1 and `witness.out`). A negative answer.
- **Mask-by-mask statements on the odd family.** `BridgeInput` (per band): false, the mixed witness of `witness.out`
  with F = G + 2 [P as re-checked by the referee, §5]. `SparseEstimate`: false **with the referee's repair (E2)**:
  `functional` indexes masks by word position and the odd family may have two bands with square lengths s < s′, so build
  the witness on band s′ and add one exceptional mask at position s (1 on even digits, 0 on odd digits). In band s that
  position is the cube's digit 0, odd for odd n (b even), so band s and its kernel model vanish; in band s′ it is the
  square's leading digit (kept by `splice`), which restricts n to long intervals, and the average 2^(−(F−3)/2) survives;
  |T| = 1 ≤ ρb for large b. My unrepaired claim did not control the shifted band.
- **No restriction of n removes the diagonal** (the referee's §7, [P for the mechanism, C]): fixing n mod 2^j is the
  conditional law with w replaced by j; the diagonal survives at every level above j + 1, and levels ≤ j become
  constants, i.e. main terms needing 2-power denominators in the spectrum (the N6.2′ obstruction); removing it would need
  j ≥ f* + w = Θ(b). Restricting to n coprime to ℓ acts on the ℓ-part only (CRT).
- **Route R blocked [J]** by the worst-case digit statement (§1.3), with or without the restriction; the restriction
  shrinks the needed set (diagonal pairs only, levels a + 1 … f*) but not its kind.
- Not killed: CommonSparse itself (no witness in the consumer's class found; N9 and its referee §C).

## 5. Edits to N9, what was read, what was not, slips
- **N9 edited (A1):** the sentences "the averaged form is the one to attack" (§0) and "should go by an L² bound …"
  (§3.4) are marked withdrawn, with a pointer here.
- **Read [L]:** `WeightedRows` (`response`, `fixedEnds`, `response_cap`, `response_saves` statement, `row_identity`),
  `TierAll.summed` (statement, body head); from N9: `Rows`, `RowSpec`, `billAL`, `transformAJ`, the A b definitions.
- **Not read:** `masked_average` (the high side for an odd family), `tiers`, `low_mass`, `Core.band`,
  `UpperLayout.upper_estimate`, `Low.eventual_exterior`, `ExteriorEstimate`'s proof; no paper of §1.3 (that paragraph
  rests on the referee's reading); the coordinator's u_r reformulation (not checked). The boundary errors of §3.2 and the diagonal decay are not written out.
- **Slips:** none known. Python on ivory only under the wrapper, three runs of a few seconds; nothing under /tmp; no
  Lean; nothing sent; the M4 and eventeo unused.

## Corrections after the referee (`Z12/N11-REFEREE.md`; applied 03:10 UTC, date -u)

- E1 accepted: §1.3 "Known" rewritten from the referee's reading (Bugeaud–Kaneko arXiv 1704.00432 on Stewart; Radcliffe arXiv 2511.15850 v2, Senge–Straus 1973, Theorem 3: a bound logarithmic in f for every c·ℓ^f); §0 adjusted; verdict "blocked" kept.
- E2 accepted: `SparseEstimate` on the odd family stated with the referee's band repair (one exceptional mask at position s), §4.
- E3 accepted: Statement D restated in the referee's weighted form with min(1, 2^(−(f−w−1)/2)) and budget e^(−108b)/2 (§3.4).
- E4 accepted: f* ≈ w + 2620b; direct-pairing need about e^(−508b)·b^(−8), marked [L] as the referee read it (§0, §1.3).
- Taken over, credited: the exact diagonal response (boundary f ≤ w + 1, size 2^(−(f−w−1)/2)) in §3.2, and "no restriction of n removes the diagonal" in §4.
- N9 edited per the referee's §8 (dated line in its state section). Nothing contested. No Python run for this repair.
