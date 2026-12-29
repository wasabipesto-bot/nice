# C4-FW, Referee A (follows the text; the suffix side)

Brief: `W3/BRIEF-C4FW-REF.md` (sections "What is claimed", "Common to both", "Referee A", "Hand-back"). Files:
`W3/c4fw/refA/`. Started 06:40 UTC 2026-12-29 (`date -u`). One referee, no agents, Referee B's files not read. Marks:
[P] proved by me in writing, [L] read elsewhere (place, line), [C] my own program (file; exhaustive or not), [J]
judgement. **Nothing here proves or refutes conjecture 4.**

## Failing steps first

**None found on the suffix side.** No step of Lemma W, facts (a)/(b), D1 to D5, D6's suffix bookkeeping, Proposition H,
Lemma T or F0 to F4 fails. Corrections (none changes the theorem):

1. **The pinned-size run does not use the theorem's δ** [C, my check of the inequality]. At (p, Q, s) = (7, 1000, 700)
   the least δ with Q^δ·p^(3δ) ≥ b·p^(2s) is **215**, not 214; 214 is the least δ for the weaker Q^δ·p^(3δ) ≥ p^(2s)
   (which is all the identities T1 to T4 need). With δ = 215, zone L is positions 0 … 54 (55, not 58). The toy split
   (5, 4096, 12, 3) of `deep_check.py` also misses the theorem's inequality (and has p = 5, not > 5); (7, 10⁴, 16, 5)
   and (11, 2²⁰, 14, 4) meet it, δ least. The weaker δ is not harmless for the theorem: my mutant MD (δ one below the
   least, weak inequality met) gives η ≥ p^s·Q^δ and y ≥ B after step (4) in every run (§C below). The identities tested
   by the author do not use the b factor, so his [C] still supports what it tests.
2. **D3 invokes fact (b), whose hypothesis "W mod Q^s unchanged" is false there** (D3 itself says the change moves
   W mod Q^s at Q-depths ≥ s − 3δ). Fact (b) holds with "W mod Q^(i+1) unchanged", which is what D3 has (G ≡ 0 mod
   Q^(s−3δ) always); digits 0 … i are fixed by W mod b^(i+1) by the Chinese remainder theorem [P]. Holds, corrected.
3. **D6 cites C4.44 `pair` for the pass equivalence; `pair` does not apply as stated** [L `low-sampler/Witness.lean`
   lines 36–49: hypotheses x = p^s·h + p^(2s)·t, y = Q^s·η, and the F1 window `win b Q s η h`]. The equivalence still
   holds by the same proof without the window rewrite: `band` and `forced_exact` are stated for general x, y [L
   `selected-masks/Selected.lean` lines 20, 60], and the window hypothesis is replaced by the checked fact joinWindow
   ⊆ T ∖ E(y) [P, §D below].
4. **"On C4.44's matches every bin holds ≥ ⌈.03p⌉"** is not a property of every match: it holds on the seeds counted
   in C4.44 §6 (§B below). D6's factor "Pr[C4.44 match]" must read "the mass of C4.44 §6's counted (good root, matched
   seed satisfying §5) pairs", and "min_h Pr[PRE]" must read "min over suitable public data and all h". Holds, corrected.
5. **`ShiftCount.shifts` does not cover zone T.** It is about the F1 form dig(A + Q^s·C·h) [L `ShiftCount.lean`
   `at_most`, `both`]; D4's product over the top 3δ digits of h_p (through the CRT with h_Q) is a new argument. It is
   correct [P, §C] and my exact counts confirm it [C].

## A. The text, step by step (point 5): verdicts on every [P] item

| item | verdict |
|---|---|
| Lemma W (window = ⌊Q^(s−3δ)ζ³/p^(2s)⌋ mod B; t-free; locality) | holds [P; C] |
| fact (a) bins | holds [P] |
| fact (b) step | holds with hypothesis W mod Q^(i+1) (item 2) [P; C] |
| D1 | holds (= Lemma W) |
| D2 low words, same event as C4.44 step | holds [P; C]; event identity in §B |
| D3 zone L in step, no dead end | holds on C4.44's counted seeds (items 2, 4) [P; C] |
| D4 zone T by the unread digits of h_p | holds [P; C exhaustive count] |
| D5 parameters | holds [P; C]; needs the b factor in δ (item 1, mutant MD) |
| D6 assembly, suffix side | holds with items 3, 4; the prefix at M_x is not mine (Referee B) |
| Proposition H | holds [P] |
| Lemma T | holds [P] |
| F0, F1 (incl. "window fixes η up to 3 values given h"), F3, F4 | hold [P] |
| F2 | the inequalities hold [P]; "carry-free and in step" is loose, read as [J] |
| §1 alphabet arithmetic, δ bound in "Setting" | holds [P] |

Details I checked by hand [P]:
- **Lemma W.** n = Q^k(η + p^sQ^δx), so n³/b^(2s) = Q^(s−3δ)ζ³/p^(2s) (needs 3k ≥ 2s, i.e. s ≥ 3δ). x ↦ x + M_x moves ζ
  by p^(3s)Q^(3δ), G by a multiple of p^(3s)Q^s = p^(2s)B. W mod b^(i+1) is fixed by G mod p^(2s+i+1)Q^(i+1), and G mod
  Q^(i+1) = Q^(s−3δ)·(ζ³ mod Q^(i+1−s+3δ)).
- **Step slope.** If ζ' − ζ = p^(2s+i)z and G' ≡ G (mod p^(2s)), then ⌊G'/p^(2s)⌋ − ⌊G/p^(2s)⌋ = (G' − G)/p^(2s) exactly,
  ≡ p^i·Q^(s−3δ)·3ζ²·z (mod p^(i+1)) and ≡ 0 (mod Q^(s−3δ)); p ∤ 3ζ since p > 3 and ζ ≡ η (mod p).
- **D3.** In zone L (i < s − 3δ) digit i is a function of η mod p^(2s+i+1) and h_p mod p^(s+i+1) (no Q-part since
  G ≡ 0 mod Q^(s−3δ)); higher η-digits and u in step (4) (η += p^(3s−3δ)u) leave W mod b^(s−3δ) fixed. SUF⁺ therefore
  reads h_p mod p^(2s−3δ) and nothing more before step (5).
- **D4.** Δ ≡ p^(2s−3δ+j)z (mod p^(2s)), Δ ≡ 0 (mod Q^(2δ)) moves ζ by p^sQ^δΔ ≡ 0 (mod Q^(3δ)) and ≡ p^(2s+i)Q^δz (mod
  p^(2s+i+1)), i = s − 3δ + j; G mod p^(2s) and G mod Q^s are unchanged, so W mod Q^s and digits below i stay and digit
  i sweeps its bin. Digit i reads h_p only below depth 2s − 3δ + j + 1. Side remark [P; C]: for j < δ the condition
  Δ ≡ 0 mod Q^(2δ) is more than needed (G moves only at Q-depth ≥ s − 2δ); irrelevant to the theorem.
- **D5.** e < p^(3s−3δ), u ≤ b − 2 ⇒ η < p^(3s−3δ)(b − 1) ≤ p^sQ^δ ⇔ (b − 1)p^(2s) ≤ Q^δp^(3δ): true by the choice of
  δ; y = Q^kη < B. Q and p are units mod b − 1 (pQ ≡ 1), so u exists in [0, b − 2]. η ≡ Q^δη′ (mod p) and η′ ≡ Q^(−s)u₀
  with u₀ ≡ 2 (mod p), so p ∤ η.
- **Setting.** δ ≤ (2s ln p + ln b)/(ln Q + 3 ln p) + 1 ≤ 2s/(log_p Q + 3) + 2 since ln b < ln Q + 3 ln p.
- **Proposition H.** On F1, R = ζ³ mod p^(3s) and W = ⌊Q^sR/p^(2s)⌋; digit i of h₂ moves R by 3η²p^(2s+i)z (mod p^(3s)),
  so W by Q^s·p^i·3η²z (mod B): residue mod Q fixed, bijective in z on the bin. Exposure of digits k … s − 1 of h₂,
  independent of y by hypothesis, gives ≤ .4^(s−k). Holds as stated (h₁ arbitrary).
- **Lemma T.** On F0, W = A = ⌊Q^sη³/p^(2s)⌋ < B; over the block A grows by ≥ Q^sp^(s−3r)·3c² − O(1) ≥ (3/4)B/p^r − O(1),
  which must stay below b^(s−j).
- **F1.** W mod Q^s = ⌊Q^sρ/p^(2s)⌋ (ρ = R mod p^(2s)) is injective in ρ when Q ≥ p²; X³ ≡ ρ has ≤ gcd(3, p − 1) ≤ 3 unit
  roots mod p^(2s). **F4.** ∏ℓ^(μ+2γ) ≥ b^(2s); y < B^(2/3) for A = 0.

## B. Suffix-side inputs at their source (point 6)

- **Condition (2)** [L low-sampler §1, lines 38–43]: y = Q^sη < B, y ≡ r (mod b − 1), E(y) repeat-free, V ⊆ E(y) ⊆ T ∪ V.
  The trial [L §2, lines 101–119] works with a root u mod p^s from u ≡ 2 (mod p), letters distinct and nonzero, and
  sets η = Q^(−s)u mod p^s at the end, then verifies (2) including the residue.
- **What a match is** [L §5, lines 419–431]: for a fixed good root, the a marker slots hold exactly the requested markers
  and all other slots hold letters of T; probability π, constant over schedules. **The per-bin bound is not part of a
  match**: §5's concentration (lines 465–474) says that, under the match conditioning, with probability 1 − o(1) every
  bin (residue class mod Q) holds at least .03p letters of T₀ = T ∖ E and at most .26p of T. §6 (line 510: "For a
  matched seed satisfying §5") sums only over such seeds, each good root keeping a (1 − o(1))π fraction (lines 542–
  545). §8 (lines 633–635, 662–663) uses this bound with `shifts` at lo = ⌈.03p⌉, whose hypothesis is on **every** bin
  [L `ShiftCount.lean` `both`, `ceilingInBins Q (p − lo) (range b \ E)`].
- **Answer to point 6.** The property is (iii) of the three options: not of every match by definition, not of every
  match counted in §5 (§5 counts all matches and gives 1 − o(1)), but of **every seed counted in §6's lower bound**,
  for every bin. D3 and D4 need it on the event the lower bound sums over, which is exactly that event, so they
  stand (correction 4).
- **Same event, same bound (D2).** For i < s the low words of n = xB + Q^kη equal those of Q^sη′, η′ ≡ Q^(−δ)η (mod p^s):
  Q-part 0 since 2k ≥ s and 3k ≥ s, p-part Q^(2k)η² = Q^(2s)η′² and Q^(3k)η³ = Q^(3s)η′³ mod p^s [P; C]. Hence the ordered
  low list, the slot letters, the match and the §5 concentration are the same objects for the root u = Q^sη′ mod p^s,
  and step (1)'s success event is C4.44's (with its residue test dropped or kept: a factor 1/(b − 1) at most).
- **Size of y.** Nothing in §2 to §6 uses y or η beyond u = η mod p^s: the reference law lives on N = p^(s−1) roots mod
  p^s (line 129), the tests (3)–(5) are on the low list, §6's path probability is 1/(N∏q_i) over lifts of u (line 540),
  and the residue is a separate factor 1/(b − 1) (lines 545–547), here replaced by step (4). Size enters only through
  (2)'s y < B, which D5 supplies.

## C. Own computations [C] (`W3/c4fw/refA/refA_check.py` → `refA_full.out`; random, NOT exhaustive except where said)

Ran on the M4, 06:52–07:06 UTC (`date -u` at start and at the look). Exact integer arithmetic from the pinned digit
definitions; none of the author's code.
- **Splits that meet every inequality of Theorem D** (p > 5 prime, p ∤ Q, 10 | b, δ the least with the b factor, 3δ < s,
  2k ≥ s; checked by the program): (7, 40353610, 7, 2), the smallest kind possible (the b factor forces δ ≥ 2, so s ≥ 7
  and Q ≥ p^9); (7, 117650, 13, 4); (7, 117650, 25, 7) (zone L = 4); (11, 1771570, 16, 5).
- **Identities**, 40 random (η, h) per split: Lemma W (t-independence, closed form, locality of W mod b^(i+1)); D2 (low
  words of n, not just of y); D3 at **every** zone-L level, **all** z, two random completions per child (digit i a function
  of η mod p^(2s+i+1), lower digits and low words fixed, one whole bin swept); D4 at **every** zone-T position, all z
  (bin sweep, lower digits fixed, digit unaffected by a higher h_p digit). **0 failures** (D3: 40/40/160/40 level tests,
  D4: 240/480/840/600 position tests).
- **Mutants, every one fails as it must:** MW (M_x with Q^(2δ−1): window depends on t) 40/40 per split; M2 (η′ = Q^(+δ)η)
  40/40; M3 (D3's step at the first zone-T position) 40/40; M4 (h changed by a plain integer, at position s − 2δ) 40/40;
  MD (δ one below the least, (11, 1771570, 16, 4)) 6/6 runs give η ≥ p^sQ^δ and y ≥ B. A first M4 at position s − 3δ did
  NOT fail; that is the side remark in §A (D4), not a defect.
- **SUF⁺ steps (2)–(5) end to end** with an alphabet holding exactly c letters in every bin (stand-in for T ∖ E(y);
  ⌈.03p⌉ = 1 at these p): at every zone-L level exactly c children kept (never a dead end), zone L in the alphabet,
  u < b − 1, η < p^sQ^δ, y < B, y ≡ r, p ∤ η, low words equal to those of Q^sη′; then the number of assignments of the
  top 3δ digits of h_p (h_Q and lower digits fixed) passing all zone-T positions is **exactly c^(3δ)**: by brute force
  over all 7^6 = 117649 assignments at (7, 40353610, 7, 2) for c = 1, 2, 3 (6 runs each, **exhaustive in the shift's
  unread digits**), and by exact depth-first count at the other three splits (c = 1, 2; c = 1 at s = 25). **0 failures
  in 52 runs.** This is D4's product bound with equality, and D3's "no dead end".
- Not exhaustive over η or h (impossible at splits meeting the inequalities: η ranges over p^s·Q^δ ≥ 10^20 values).

## D. Validity and the pass equivalence (points 4(b), 4(c))

- **Pinned lists** [L `Statements.lean` `JoinInput`]: X distinct with b^(L−s−1) ≤ x < b^(L−s), Y distinct with y < b^s;
  L = rootLen b = ⌊(b + 3)/5⌋ = 2s when b = 10s, so x ∈ [b^(s−1), B). x/B ∈ [1/2, 199/200) is inside; y < B by D5.
  **No band, length or residue is asked of y by the lists**; the residue enters only through n ∈ A_b, and Lean `band`
  [L `Selected.lean` line 60] needs only b = 10s, B ≤ 2x < 2B, y < B, x + y ≡ 0 (mod b − 1): x ≡ −r, y ≡ r by step (4).
  p ∤ η (D5) keeps E repeat-free possible (p | η would give b | y and two zero letters). Distinct entries: E(y) ∩ M = V
  recovers the label on retained outputs, duplicate vectors are removed first. Step (4) reaches y < B **only with the
  b factor in δ** (mutant MD).
- **Pass equivalence** [P]: by `forced_exact` (general x, y) the forced list is E(y) ++ D(x). On verified outputs E(y)
  and D(x) are each repeat-free, E ⊆ T ∪ V, D ⊆ Z ∪ U with Z, T, M pairwise disjoint, so E ∩ D ⊆ U ∩ V; the whole window
  lies in T ∖ E(y), disjoint from E(y) and from D(x) ⊆ Z ∪ U. Hence JoinPasses ⇔ U ∩ V = ∅. The window of **every**
  retained pair is the one SUF⁺ checked, because by Lemma W it depends on (y, h) only and every prefix is ≡ h mod M_x.
- **Repeats and zero in the window** [L `Statements.lean` `JoinPasses`: "∀ d ∈ forcedDigits b x y, d ∉ joinWindow b x
  y"; `Witness.lean` `full`]: the window may repeat letters and may contain 0; only forced digits are excluded. Confirmed.

## E. δ and the losses (point 4(a))

- Inequalities [P]: δ least with Q^δp^(3δ) ≥ b·p^(2s); δ ≤ 2s/(log_p Q + 3) + 2; 3δ < s and 2k ≥ s once log_p Q > 3 (for
  δ ≥ 2: then s ≥ 7 is forced); D5 as above. δ = o(s) in C4.44's regime because (1) states log_b p = o(1), i.e. log_p Q
  → ∞; but log_p Q ≤ A = O((log log p)^(1/10)), so δ/s ≥ 2/(A + 3) + o(1): δ is o(s) only at that rate [P].
- At §9 step 1 (L = max(8, ⌊(log₂log₂ d)^(1/10)⌋), A = 2L, log_p Q = L − 1 + o(1)) [P arithmetic, own figures]:

| L | δ/s | window loss .03^(3δ), bits per b | extra prefix levels 2δ·log_b Q, per s | C4.44's 2s·log_b p, per s |
|---|---|---|---|---|
| 8 | .20 | .30 | .35 | .25 |
| 20 | .09 | .14 | .17 | .10 |
| 100 | .02 | .03 | .04 | .02 |

  L exceeds 8 only when log₂log₂ d > 8^10 ≈ 1.07·10⁹. Both losses are o(b) only as L → ∞; at L = 8 they are constant
  fractions of b, as the report says. The Q^(2δ) loss falls on the prefix count N_x (Referee B's side).
- The author's runs: pinned δ = 214 is NOT the theorem's δ (215) (correction 1). Toy splits: see correction 1. Every
  claim tested there uses only Q^δ ≥ p^(2s−3δ), 3δ < s, p ∤ 3, which all four of his non-control splits meet.

## F. D6's bookkeeping (point 7)

- Order of draws: public (permutation → M, Z, T; r; bin check; h uniform mod p^(2s)Q^(2δ), i.e. h_p, h_Q independent by
  CRT); private suffix (schedule, lifts, m, zone-L choices; u is a function); private prefix. SUF⁺ reads h_p mod
  p^(2s−3δ) before step (5) (§A, D3) [P]. Given everything SUF⁺ has read and h_Q, the top 3δ base-p digits of h_p are
  uniform and independent of y; exposing them low first, window digit s − 3δ + j depends on digits ≤ j only and sweeps
  a bin holding ≥ ⌈.03p⌉ letters of T ∖ E(y) on a counted seed: Pr ≥ .03^(3δ) [P; C exact count].
- The prefix reads h; this does not need independence: given the public data the private draws are independent, so
  Pr[PRE ∧ SUF⁺] = E[Pr(PRE | pub)·Pr(SUF⁺ | pub)] ≥ (min over suitable pub, all h, of Pr(PRE | pub))·E[1_suitable·
  Pr(SUF⁺ | pub)]. "Suitable" (§5 last bullet, a property of Z) holds on every counted seed. The prefix factor at
  M_x = p^(2s)Q^(2δ) is the report's [J]; I did not check it.
- Bit costs: h and m are two more bounded-rank draws [L §8 lines 669–677]; nothing else changes.

## G. §9 at full width (point 4(d))

1. Step 1 [L lines 696–706] is unchanged; δ is computable in poly(d). Theorem D's inequalities hold eventually (L ≥ 8
   gives 3δ < s).
2. Step 2 [L lines 707–721]: draw the public data once, now with h mod p^(2s)Q^(2δ) in place of H; run PRE per vector of
   one side and SUF⁺ per vector of the other; keep successes. Validity: §D. Every retained pair (x, y) has its whole
   window equal to the window SUF⁺ checked (Lemma W), so it lies in T ∖ E(y) and misses D(x); with `forced_exact` the
   only forced repeats are shared markers; so the **pinned** JoinPasses holds iff the supports are disjoint. A witness
   fixed before the draws is kept with probability ≥ 2^(−o(b)) by Theorem D.
3. Step 3 [L lines 722–743] is unchanged and now applies to the pinned program, the pinned bound and the pinned output
   charge (no modified predicate). 2^(−o(b)) = n₀^(−o(1)) since b = Θ(d) = Θ(c log n₀) and the losses are
   O(b/L) with L → ∞.
- **|I| = o(b) is used only in the window cost** (".03^|I|", lines 633–637, entering step 2's "with probability at
  least 2^(−o(b))"). Validity, residues, labels, `forced_exact`, the cut and the repetitions do not use it [J from a
  line-by-line reading].
- **Statement that would follow:** if the pinned bound of conjecture 4 holds (some δ > 0, program, C, k), then the
  randomized Orthogonal Vectors conjecture of `W3/C4-QS.md` §1 fails, conditional on Theorem D and its inputs.

## H. The sentence the record may state, and the weakest link

"Theorem D (C4-FW §3) was read by Referee A on the suffix side and found to hold with five corrections, none of which
changes the statement: conditional on C4.44 (i) and its §5 per-bin concentration as used in §6, on C4.43 with C4.44
§7's changes at the prefix modulus p^(2s)·Q^(2δ), on C4.39 `band`/`forced_exact`, and on C4-QS §1 steps 5–7, C4.44 §9's
reduction goes through with every window position tested, so the pinned bound of conjecture 4 would contradict the
randomized Orthogonal Vectors conjecture; asymptotic, with losses O(b/L), L = (log log d)^(1/10)." Only if Referee B
also finds no failing step, and then at the level "written, read twice here, conditional".

**Weakest link** [J]: C4.43 at the changed modulus (unchecked by the author and by me), then C4.44 (i)'s §3–§6
estimates (read here only for what D2/D3 take from them, not re-derived).

## I. What I did not read or check

Not read: Referee B's files; prefix-sampler NOTES; pr218/pr220 checks; low-sampler §3, §4 beyond lines 361–415, §5's
concentration proof checked only for what it asserts (lines 465–505), §6's estimates (9) not re-derived; C4-QS §1
steps 5–7 (taken from §9's description); the Lean proofs of `band`, `forced_exact`, `shifts` (statements only).
Not checked: the prefix at M_x (D6's [J]); the C4.44 estimates themselves; §4's "equidistribution" paragraph and the
coordinator's second remark ([J] items, not [P]); the obstruction-section [C] runs of the author (read, not run).

## J. Slips, machines, processes

No Lean, cargo, lake or npm; nothing under /tmp or /dev/shm. ivory: two Python runs under `timeout 20` (one inequality
check, one table, each < 1 s; load 0.02, 0.08) and one Python edit of my own script under `timeout 20`. M4: busy count
before each start (0, then 1); one quick run (timeout 280 s, foreground), one detached full run (timeout 1500 s).
**Slip:** I looked at the detached run three times, not once: twice early (06:54:11 and 06:54:59, the second before my
own timer had elapsed) and once when due (07:06:28). The run had finished at that last look; nothing of mine is left
running there. A background `sleep` timer on ivory was used to wait (no computation); the harness keeps its tiny
output record under its own temporary directory, which I did not choose.
