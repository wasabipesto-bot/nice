# Pull request 220 (`low-sampler`), referee B

Started 11:46 UTC; `FIRST.md` 11:50 UTC before the proofs; report from 11:59 UTC (`date -u`), 2026-12-28. Files in
`B/`: `FIRST.md`, `b_checks.py` (my code from the pinned definitions; the contributed `check.py` read for the toy
partition only, not run or copied), `b_checks.out`. Two foreground M4 runs, 5 s each. Lean not compiled by me.
The other referee's files and everything under `contrib-checks/pr218/` were not read.

## Verdict

**First: no error, no counterexample, no hypothesis that nothing satisfies.** Every finite claim I tested
reproduces, and every mutant fails. The reduction of §9 is sound **as a reduction from its inputs**. I rebuilt it
myself and give the argument below. Its inputs are two written proofs that are not verified: §3 (O extended to a
growing exponent, with deadlines) and pull request 218 as modified in §7.

- Claim (i), the suffix sampler: **NOT ESTABLISHED beyond the written level, conditional on §3.** §4 to §6 are
  sound given (3), and I re-derived their counting (the match law, (8), the double sum). §3 is O's projection,
  re-derived at A ≤ 9 only (R1, R2, pull request 206). Here it is applied with A, n and C_n growing. I re-derived
  every exponent and threshold of §3.1 and §3.3 in the growing regime and all of them hold. The structural step
  "tests with deadlines factor across the cut and are covered by O's projection" I only read: it is plausible and
  not re-derived.
- Claim (ii), the joint statement: **conditional on (i), on pull request 218, and on the tolerance changes of §7.**
  §8 is sound and tested: the window identity, one bin per position, .03^|I| and .4^|I|.
- Claim (iii), §9: **sound as a reduction from (ii), for the modified predicate only.** It says nothing about the
  pinned `JoinPasses` or about conjecture 4, in either direction.

## (a) The statements against `W3/C4-QS.md`

- **Proposition E** asks for public data **computed and then fixed** (b, moduli, residues, markers, Z_D, Z_S). It
  asks for PRE and SUF with success ≥ 2^(−ε(d)d) **for every vector**, and for the full window in (S2), (S3)
  (S(y) = E(y) ∪ win(y)), on a **separated family**.
- Claim (i) gives: Pr over public **and** private draws ≥ 2^(−o(b)) for each fixed V. It treats the low words only
  (E(y), all 2s slots, 0 excluded), with y = Q^s·η. This is weaker than SUF in two ways: the data are averaged, and
  (S2) and (S3) are missing their window parts.
- **The family is not separated.** x = p^s·H + p^(2s)·t has v_p(Mx) = s and v_p(My) = 0, so the third family
  condition α + 2γ ≥ a(2s + e) fails (s < 2s + e). Theorem P and Lemma Z therefore do not apply, and the window
  depends on x through H. The contribution does not use them. It uses C4.39 `forced_exact` (true for every x, y:
  B divides xB, so the low digits of n², n³ are those of y², y³) and the C4.41 identity.
- So **nothing of (P1) to (P3), (S1) to (S3) with fixed public data is established**, and **Theorem I is not
  applied**: §9 is a separate reduction for a separate predicate.
- **The modified predicate** (`Witness.passes I`, read):
  - n ∈ A_b: kept.
  - the forced list (all four parts: both low words, both capped common lists) without repeats: kept.
  - no forced digit among the window digits at the positions j ∈ I: the window test is restricted to I.
  - The output, and the output charge in the running bound, are those of this predicate.
  - `full` states that passes(range s) ↔ JoinPasses (pinned). So the predicate is the pinned one exactly when
    I = all s positions, which this scheme cannot reach (§8).
- **Neither direction transfers.** A bound for the modified join is a different statement: its output is a superset
  of the pinned output, and the pinned predicate implies the modified one. Under OV, falsity of the bound for the
  modified join does not imply falsity of conj4. Conj4 does not imply that bound. A bound for the pinned join does
  not give a modified-join algorithm. **The record must not carry (iii) as a statement about conjecture 4.**

## (h) §9 rebuilt from Theorem I (my reconstruction; what changes)

Steps of Theorem I, and how each changes here:

1. *Preparation* (base for d). This is new and replaces Proposition E's data. I checked it numerically
   (`b_checks.out` §5): at d = 10^9 … 3·10^15 one gets 10 | b, (p, Q) = 1, d ≤ b/100, 100d ≤ b < 100d + 20p, and
   p⁶ ≤ Q ≤ p^(2L). (1) holds with A = 2L, and A ≥ 16 > 7.
   - Caveat (not an error): L = 8 for every d with log₂log₂ d < 9^10. So log_b p ≈ 0.11 at every realistic d. It
     tends to 0 only as L → ∞, and the 2^(−o(b)) of P (cost 2s·log_b p) is asymptotic in this sense only.
   - The text says this itself ("no evaluated starting base").
2. *Encoding.* Theorem I needs **every** vector encoded, with expected cost N·2^(ε(d)d). Here each vector gets one
   private trial per repetition, and failures are dropped.
   - This is legitimate because the reduction never needs all vectors. **Soundness holds on every draw:** each
     retained x_u, y_v is verified.
   - D(x_u) ⊆ Z ∪ U with U ⊆ D(x_u), and E(y_v) ⊆ T ∪ V with V ⊆ E(y_v). Z, T, M are disjoint, so
     D ∩ E = U ∩ V as sets.
   - The window at I lies in T ∖ E(y_v) (the trial tests it). It is disjoint from E(y_v), and from D(x_u) ⊆ Z ∪ M.
   - n ≡ x + y ≡ 0 (mod b − 1) and b(b − 1)/2 ≡ 0 (b even), so the digit-sum sieve passes. The lengths come from
     the band (C4.39 `band`).
   - Hence the modified predicate holds **iff U ∩ V = ∅**, for every retained pair and every draw.
   - **Completeness needs only the one witness fixed before the draws:** Pr[both of its entries retained]
     ≥ 2^(−o(b)) is exactly claim (ii).
   - This is why the average over public data suffices. The randomness of the public data sits inside a one-sided
     Monte-Carlo test, and no union over vectors or pairs is taken.
   - I confirm this step, and I would have expected it to break (`FIRST.md` (1)). It does not.
3. *Valid lists.* Labels are recovered as D ∩ M = U and E ∩ M = V, so there are no duplicates after
   de-duplication. x/B ∈ [1/2, 199/200) gives B/b ≤ x < B = b^(L−s), and y < B.
4. *Passing iff orthogonal*: as in step 2. The Lean `pair` states this equivalence; its hypotheses match the text
   one for one (statements read).
5–7. *Determinism and the cutoff simulation*: unchanged in substance. Cut at C′b^k(2 + ⌈n₀^(2−δ′)⌉). On a no
   instance the output is empty, so the run halts within the cut with m[0] = 0. On a yes instance with the witness
   kept, the answer is a timeout or a nonempty output. The simulation cost is as in step 7.
8. *Total.* Each repetition costs n₀^(2−δ′)·polylog. With ⌈n₀^(δ′/3)⌉ repetitions:
   - time n₀^(2−2δ′/3+o(1)) = O(n₀^(2−δ′/2));
   - miss probability ≤ (1 − n₀^(−o(1)))^(n₀^(δ′/3)) → 0, since b = O(c·log n₀) makes 2^(−o(b)) = n₀^(−o(1)) at
     fixed c;
   - the error is one-sided. This holds for every c, against OV with ε = δ′/2. Correct.

What carries the weight is therefore claim (ii) for **one fixed pair, uniformly in the pair**.

## (b) §3: O at a growing exponent, with deadlines (exponents re-derived; structure read)

The constants are those of pull request 206 §2.1 with A general. R2 re-derived them at A = 9, with thresholds
"for large p". I checked that each threshold survives A = A(p) → ∞ with A = O((log log p)^(1/10)):

- **Class-test atoms.** The next letter is bounded by (p^(v−1) + Q)/(p^v − Q) ≤ 4/p at v ≥ A + 2. The top
  t-string has probability ≤ 3/b^t if p^(v−t) ≥ Q^(t+1)·p², i.e. v ≥ A + (A+1)t + 2. At (n, t₀) this needs
  n − (A+1)t₀ − A = 10 ≥ 2. At (t₀, k₀) it needs t₀ − (A+1)k₀ − A = 2 ≥ 2. Exact, uniform in A.
- **Box sum.** b^(2m₀) ≤ p^(2m₀(A+1)) ≤ p^(i/50). The exponent per unit i is ≤ 1/50 + 1/800 − 1/4 < −1/20, with
  (i ln p)² absorbed at i ≥ p^(2/5).
- **Parseval.** p^(l′−m₀) ≤ p^(−i/(200(A+1)))/2 needs i ≥ 200(A+1)(h + 2), where h ≈ (A+1)³. This holds at
  d₀ = p^(2/5) because A = (log log p)^(o(1)).
- **Cost against error.** log(4^i·16^(2i)) + 2t + L* = O(i) + O(p^0.26) + O(n·A·log p). This is
  o(i·log p/(A+1)) at i ≥ p^(2/5), since A + 1 = o(log p).
- **C_n = exp(O(n²)).** n = O(A³) gives n² = O((log log p)^0.6), so C_n = (log p)^(o(1)) and e^K = p^(o(1)).
  t_i ≤ p^(1/4)·e^(K/10) ≤ p^0.26; max A_i ≤ exp(O(K(L* + 1))) = exp(p^(o(1))); tail ≤ exp(−p^0.15/2).
- **Over s ≤ p^(A+1) steps:** p^(A+1)·exp(−p^0.15/2) → 0, Σ 2e_{i−1} → 0, union below d₀: p^(−1/5).
- **Deadlines** (read). A tuple's membership in S_min(i, j_q) is a product of per-position indicators "≠ q" before
  j_q. So it factors across O's cut position by position, and a deadline inside a block is sandwiched as in §3.2.
  The drift (4) with that sandwich I read and find plausible. **I did not re-derive O's projection itself at
  growing n.** The dependence on n is asserted to be "polynomials in n and a fixed number of factors exponential
  in n". I checked this only for the factors written out (3^(2n), n²·3^(2n), 4^i·16^(2i)).

**Statement that results.** (3) for b = pQ, p⁶ ≤ Q ≤ p^A, A = O((log log p)^(1/10)), with error ε = p^(−1/10) and
an asymptotic threshold. It is at the written level. It is not covered by R1 and R2 beyond A = 9, nor beyond their
fixed block sizes.

## (c)–(e) §4 to §6 (counting re-derived; inputs (3), (5) taken from §3)

- **(5).** 1_{R_i} = 1_{S_i} − 1_{S_s}, so deadlines {i, s} per coordinate give the four products. The targets are
  λ_i − λ_s = (m − 2i)/b and |C|/b = 1 − m/b. Zero costs O(1/b).
- **Prefix triple tests** (P (9)) have atoms O(b^(−1/2)) ≤ C/p because b ≥ p⁷. Their count is O(b^23) ≤ b^40.
- **(6).** k_c = mp/b + O(pε + 1). Then log(1/F_s) = b∫_0^{m/b} log(1 − x) dx + O(bε + Q), and O(Q) = O(b/p) =
  o(b). #good ≥ N(1 − o(1))/max F. Sound.
- **(7) and the conditional law.** Given a match, the scheduled letters are the letters at the scheduled slots. A
  uniform schedule makes them a uniform a-subset of E. The partition of C is uniform by symmetry. The histogram
  argument is sound: the integer means a, z, d − a, l − m + a are modes, so an exact histogram costs at most
  1/#histograms.
- **Concentration.** Σ cost² = O(1/p), with tails 2exp(−c·p^(4/5)) against b^O(1)·(b + 1)^5 = exp(O(A·log p)).
  Every bin has ≥ .03p letters of T₀ (mean ≥ .04p) and ≤ .26p letters of T, over Q ≤ p^A bins.
- **(8)** is an identity (tested). **(9):** a relative cost 1 + O(ε^(1/2)) when both factors are ≥ ξ. The other
  pairs, at most bξ + 1 of them, cost b² each, and b·p^(−1/40)·log b = o(b) by log b ≤ (A+1)log p. The background
  factors are ≥ (l − m + a)/b − O(ε) ≥ .04 − o(1), since l ≥ .24b and m = .2b.
- **§6 double sum.** The path probability is ∏_{i=1}^{s−1} 1/(p·q_i) = 1/(N∏q_i). For one seed the terminal roots
  are disjoint events. Summing (1 − o(1))π of the seeds over the good roots of (6) gives
  |G|·b^m/(N(b)_m)·e^(−o(b)) ≥ e^(−o(b)). The residue costs 1/(b − 1). Sound.
- **`cancellation`** (read) is the abstract form: |S|·Σ_G F ≤ K·N·Σ_S Σ_G mass, given |good y| ≥ |S|·M,
  mass·N·q = 1 and F·q ≤ K·M. The analytic content is entirely in its hypotheses hcount (§5) and hcost (§4, (9)).

## (f) §7, compatibility with P (read against P's text; P itself not refereed by me)

- **Translate.** The least representative gives the grid index (j + ξ)/N_x with ξ ∈ [0, 1) arbitrary. TRANSFER
  (C4.37) is stated for arbitrary real ξ and N, in any integer base (read). The pr214 referees re-derived the
  translate as "only ξ changes" for C4.37/C4.38 (`pr214/CHECK-A.md` (e), `CHECK-B.md` (e)). b = pQ with Q a general
  multiple of ten is allowed by TRANSFER's statement. O is stated for b = pR, R prime to p.
- **Random Z.** P uses Z only through (11), z ≥ .7b, and independent thinnings (§5, whose concentration (10) is over
  thinning bits for a fixed Z). So the deterministic selection is replaceable by §5's last bullet, with error O(ε).
  I re-did P§5's arithmetic with θ = p^(−1/20):
  - k = ⌈b^(1/8)⌉ gives kθ ≥ p^(7/8 − 1/20) ≫ log b;
  - k·log(1/θ) = o(θ²√b) (θ²√b ≥ p^3.4);
  - the comparison error O(b^(−γh/5)) against (2θ)^k is easier than in P, since log(1/θ) < log b.
  The contributor's list names "two error terms"; the third (comparison) term also holds.
- **The cost (13) and the total.** The relative error O(θ/δ) = O(p^(−1/40)) goes into (13). The total is
  bθ/δ + b√δ·log b = b·p^(−1/40) + b·p^(−1/80)·(A+1)·log p = o(b), and 2s·log_b p = o(b) by (1). Correct.
- **Steps of P used here.** P's own θ and δ enter through (11) → (12) → (13), P§6 (thin cells) and the total of
  P§8. The deterministic selection enters through P§4 only. The absence of a shift enters through P§2/§3 grid
  counts only.
- **Not checked by me:** whether any other step of P needs θ ≤ b^(−1/16) or δ ≤ b^(−1/32) specifically. That
  would need P's proofs in full, which the referees of 218 hold.
- **Which 218 findings this depends on.** (b) of 218 (the cited inputs at these bases, now with P = p prime large
  rather than 3), (d) the restricted recurrence (5), (e) and (f) (only through (11)/(12), with θ replaced), (g),
  (h) the local fractions (13), and (i). Join the reports on these letters.

## (g) §8 (re-derived and tested)

- **The identity.** ⌊n³/B²⌋ = x³B + 3x²y + 3xy²/B + ⌊y³/B²⌋. The term 3x²y ≡ 0 (mod B), since p^(2s)·Q^s divides
  it. The term 3xy²/B = 3(H + p^s·t)·Q^s·η², which is ≡ 3H·Q^s·η² (mod B). So the window is the low s-digit word of
  ⌊y³/B²⌋ + 3Q^s·η²·H, with the full carry of y³ and no dependence on t.
- **One bin per position.** The increment at digit i of H is b^i·Q^(s−i)·3η²·t′, and Q^(s−i−1)·3η² is a unit mod p
  (η ≡ Q^(−s)·u, u ≡ 2). So it is one bin per position, bijective, with the residue mod Q fixed by the lower
  digits. Hence the bounds ≥ (lo/p)^|I| and ≤ (hi/p)^|I|. `shifts`, `both`, `split_shifts` and `at_most` (read)
  state exactly these product bounds, with "every bin has ≥ lo letters of E" written as the complement having
  ≤ p − lo letters.
- **Independence.** H is public, and the suffix trial ignores it until the final test. "Fails at full width" is
  shown for this scheme only (an upper bound .4^s for H independent of y under the public bin check). Rightly
  limited.

## (i) Lean (statements read; Lean not compiled by me)

- **Scan:** none of the rule 5 words occurs in either file. **`full`:** `passes (range (rootLen b/2))` ↔ `JoinPasses`:
  the pinned predicate at full width. **`pair`:** under b = pQ = 10s, x = p^s·h + p^(2s)·t, B ≤ 2x < 2B, Q^s·η < B,
  x + Q^s·η ≡ 0, disjoint sets, repeat-free lists, the two labels, window at I ⊆ T ∖ E: passes I ↔ U ∩ V = ∅ (step
  2/4 above). **`cancellation`:** as in (e). **`shifts`:** as in (g), without the probabilities (.03, .4 are the
  text's). **What no lemma carries:** §3 to §7 entirely.

## (j) Tests (`B/b_checks.py`, output `B/b_checks.out`; 0 failures, every mutant rejected)

- **Seven symbols** (b = 7, m = 4, d = 2, l = 4, slots holding the letters 3, 0, 5, 1, not the identity): 144
  matches for each of the 11 schedules, at a = 0, 1, 2. (7) holds exactly, and (8) holds on every match.
  - Mutants: an ordered marker match (72 at a = 2), b^m in place of (b)_m, and f_j not decremented: all fail.
- **p = 7, Q = 10, b = 70, s = 7:**
  - 117649 roots, and 27346 clean (14 distinct nonzero letters from my transcription of `lowDigits`).
  - y = Q^s·η < B and y ≡ u (mod p^s) for all roots.
  - At every level and prefix, each new letter runs bijectively over one bin, and the cube quotient is 3 times the
    square quotient. The slope-2 mutant fails.
  - The first clean root in lift order with balanced word[1:] is y = 1216070000000. The toy T is the greedy one,
    and the exterior is {0, 1, 6, 7}.
  - Pinned `joinWindow` on x = p^s·H + p^(2s)·t, x + y ≡ 0 (mod 69), over **all** 823543 H: counts 823543, 0, 2898,
    0. The formula agrees on the first 20000 H.
  - Mutants: no carry ⌊y³/B²⌋, and H → pH: both fail.
  - The product bounds of `shifts` hold (lo = 0, hi = 1).
- **Second splits.**
  - The general identity, exhaustively over all (H, η, t < 12) at (P, Q, s) ∈ {3, 5, 7}×{2, 4, 6, 10}×{1, 2}
    (47160 cases).
  - At b = 110, 130, 140, three η each: pinned `joinWindow` = formula on every H < p⁴ (positions 0 to 3 depend
    only on H mod p⁴, so these positions are exhaustive), and one bin per position, exhaustively, at positions
    0 to 3.
- **What small bases cannot show:** anything of §3 to §7 (b = 70 is outside (1); the toy alphabet misses .03p).

## (k), (l)

- **(k)** `git diff` 5e9060c..3f88ef06 and ..HEAD of `prefix-sampler/` are empty (read-only): the cited revision is merged.
- **(l)** Issue 219's kill rules are met in substance (polynomial trial, 2^(−o(b)) per fixed label in the stated
  space, shared data independent of the label, full low words, compatible backgrounds conditionally, average vs
  simultaneous success distinguished, stop at the sublinear window). "Uniformity as log b/log P grows" is met only
  up to log b/log p ≤ A + 1 = O((log log p)^(1/10)): enough for §9, far from all of log P = o(log b).

## What the record may state

- **(i)** "At b = pQ, p > 5 prime, p ∤ Q, 10 | b, p⁶ ≤ Q ≤ p^A, A = O((log log p)^(1/10)), with a uniformly random
  public partition (d ≤ b/100 markers, |Z| = ⌊3b/4⌋, T the rest) and residue, a polynomial-time trial outputs
  y = Q^s·η with both full low words repeat-free and V ⊆ E(y) ⊆ T ∪ V. Its success probability, averaged over
  public and private draws, is ≥ 2^(−o(b)) for each fixed V."
  - Level: written. Read by B (§4 to §6 re-derived; §3 constants re-derived and structure read). Conditional on
    the extension of O (C4.36; R1/R2 at A ≤ 9) to growing A with deadlines. Not compiled except `cancellation` as
    an abstract inequality.
- **(ii)** The same with P (pull request 218, unverified) and a shared random shift: for one fixed pair and
  |I| = o(b), joint success ≥ 2^(−o(b)), with the window at I in T ∖ E(y). Conditional on (i), on 218, and on §7's
  θ = p^(−1/20), δ = p^(−1/40) replacement.
- **(iii)** "If the pinned running bound held for the join whose window test is restricted to a polynomial-time
  computable I(b) with |I(b)| = o(b) (output and charge for that predicate), randomized OV would fail." Conditional
  on (ii). Reduction re-derived by B.
- **It must not state:**
  - Proposition E or SUF (the public data are not fixed, there is no per-vector bound on fixed data, and the window
    is not controlled);
  - a separated family;
  - Theorem I applied;
  - anything about the pinned join or conjecture 4, in either direction;
  - an evaluated threshold.
- **Target A.** No item of (P1) to (P3), (S1) to (S3) is newly on paper with fixed data. What separates the work
  from Proposition E: fixed public data with a per-vector guarantee, the full window, and a separated family (or a
  window controlled through H for all s positions).

## Rule slips of my own

- Both M4 runs were foreground (5 s each), each after a busy count of 0 read in a call of its own. **Slip:** the
  memory bound inside the script was refused by the M4 (RLIMIT_AS, DATA, RSS: ValueError); the first run went on
  without a bound, the second had only a resident-size watchdog thread (exit above 2 GiB), not an OS bound. Peak use
  is small. Nothing ran on ivory beyond file writing, `git diff`, `gh issue view`; nothing of mine is left running.
