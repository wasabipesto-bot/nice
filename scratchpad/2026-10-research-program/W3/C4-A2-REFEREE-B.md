# Referee B on `W3/C4-A2.md` (conjecture 4: the three remaining events of C4.44 §5 under a match)

Referee B, from the foundations. Written 2026-12-30 (`date -u`: started 06:15 UTC; `FIRST.md` at 06:16; programs run
06:25 to 06:27). Brief: `W3/BRIEF-C4A2-REF.md` (Common to both, Referee B). Files: `W3/c4a2/refB/` (`FIRST.md`,
`rb_tree.py` → `tree.out`, `rb_inst.py` → `inst.out`, `rb_atoms.py` → `atoms.out`, `run_all.sh`). S = the
low-sampler notes (C4.44), P = the prefix-sampler notes, C4.60 = the matched-bins notes. Marks: [P] proved by me in
writing, [L] read (place), [C] computed by my own program (file; exhaustive or not), [J] judgement.
Conjecture 4 is OPEN; nothing here decides it, and nothing here raises C4.55 above "on paper, conditional, asymptotic,
read here only, by no person".

## Failing steps first

**None found.** No step of Lemmas 0 to 4, Propositions E1, E2, E3, Proposition 4, §3.5 or §3.6 fails under my reading
and my computations; no constant is wrong; no hypothesis is empty in the stated range; no counterexample at any size
was found on real instances. Four points of form only (none changes a conclusion), §7 below.

## 1. Order of work, and FIRST.md against the report [J]

I read S lines 14 to 157 and 361 to 505 and report lines 28 to 63 only, then wrote `FIRST.md` (06:16 UTC), then the
whole report, then S §3 (lines 158 to 360), S §6 to §8 (507 to 679), P §4 (223 to 318), C4.60 lines 60 to 178.
FIRST.md against the report, statement by statement:
- Conditional law: my statement = Lemma 0 (same bijection count a!(l)_(m−a)(b−m)!, same independence).
- Means of q: my four formulas = §3.1's signed corrections exactly: (M,M) and (B,B) below the product, the mixed pairs
  ABOVE it by α(1−α)/(m−1) ≤ 1/(4(m−1)), R×C exact, C×C (B,B) below. I had flagged the mixed sign as the first likely
  failure of S's sketch; the report states it correctly (§3.1, §3.6 (iii)), and E1 avoids it by working under P_ind.
- Concentration: my plan (independent colours conditioned on the two counts, binomial mode, cost (m+1)(|C|+1); cost
  2/p per colour on ≤ 2p letters, Σc² ≤ 8/p; tail exp(−pε²/4) = exp(−p^(4/5)/4)) = Lemma 2 + E1 step (5). My slack
  constant (≤ 4ε plus O(1/p), weighted) is the report's 1.2(4ε + 3/p); the report's is the careful one.
- My expected failure places 2 to 4 (deadline pairs (i,s), (s,i) on the trial's own line; the slope-3 line; zero) are
  settled in §2 to §4 below: all hold.

## 2. Point 4(a): what a good root gives [L S lines 158 to 175, 361 to 385; P]

- (3) [L S line 167] bounds |H_s − u_s| ≤ ε, ε = p^(−1/10), **at the end time s only** (S's proof in §3.3 controls every
  depth, line 353, but the good-root definition, line 385, and Lemma 1 use time s), simultaneously for at most b^40
  additional tests of length ≤ 3 whose coordinates put mass ≤ C/p on any letter, on ν_s-mass 1 − o(1). Deadlines j_q
  are arbitrary in [0, s]; at time s the q-th letter is tested in S_(j_q).
- S §4 bullet 1 (lines 365 to 369) includes every line (c1, c2, β), slope 3, weight 1/p, loop discarded, with both
  deadlines in {i, s} for every 0 ≤ i < s. So H(i,i), H(i,s), H(s,i), H(s,s) are all covered, for every line and
  every 1 ≤ i ≤ s − 1, on every good (completed) root. Atom 1/p per coordinate (each coordinate is bijective on a bin).
- Centre: by S's notation (lines 148 to 150) u_s = w·∏ λ_(min(s, j_q)) = w·λ_(j1)·λ_(j2). This is what Lemma 1 uses.
  [P] Lemma 1 holds: 1_R = 1_(S_i) − 1_(S_s) since E ∌ 0; π_RR within 4ε + 1/p, π_RC and π_CR within 2ε + 2/p, π_CC
  within ε + 3/p (two points through 0, |w − 1| ≤ 1/p). Verdict: **holds**.
- The prefix triple tests (S §4 bullet 2) enter (3) with deadline s only; their atoms (Lemma 4: ≤ 2/√b ≤ 2p^(−7/2))
  meet S's C/p requirement. Whether (3) itself is true is S §3's claim; I did not referee S §3 (§8).

## 3. Point 4(b): the line the trial uses [P, and C on real instances]

[P] Write δ_k for the depth-i digit of W_(k,i+1) at the child u + p^i t (i ≥ 1). W_(k,i+1) ≡ W_(k,i) mod b^i (both are
≡ u^k mod p^i and ≡ 0 mod Q^i), so the words extend and δ_k = (W_(k,i+1) − W_(k,i))/b^i ∈ [0, b). Mod Q:
p^i·δ_k ≡ −W_(k,i)/Q^i, independent of t, so δ_k stays in one bin c_k. Mod p: Q^i·δ_k ≡ (u^k − W_(k,i))/p^i +
k·u^(k−1)·t, since (u + p^i t)^k ≡ u^k + k u^(k−1) p^i t mod p^(i+1) for i ≥ 1. Writing δ_k = c_k + Q·x_k, x_k moves
with slope Q^(−i−1)·k·u^(k−1) = Q^(−i−1)·(4, 12) (u ≡ 2 mod p); each map t ↦ x_k is a bijection of F_p (p > 3,
p ∤ Q); so x_2 = 3·x_1 + β for one β depending only on u mod p^i. This uses no property of the earlier root beyond
u ≡ 2 mod p, and the exact integer W includes every carry. S §2 lines 121 to 127 are **correct**.
[C] `rb_tree.py` → `tree.out`: the trial run from the definitions (W_(k,i) = Q^i·(Q^(−i)u^k mod p^i), low first,
square before cube), checking at every node the extension, digit range, one bin per slot, both bijections, slope 3
with one β, and the slope values Q^(−i−1)·(4, 12):
| (p, Q), b | nodes checked | how |
|---|---|---|
| (7, 10), 70 | 19 608 + 1 800 | **EXHAUSTIVE**: every root reached at every depth 1..s − 1 = 6; plus 300 random paths |
| (7, 20), 140 | 19 608 + 2 600 | exhaustive for depths 1..6 of 13; 200 random full paths |
| (11, 10), 110 | 16 105 + 2 000 | exhaustive for depths 1..5 of 10; 200 random full paths |
| (7, 30), (11, 20), (13, 10) | 2 400, 2 233, 3 580 | exhaustive for depths 1..4, 1..3, 1..4; 100 random full paths |
Failures: 0 of 592 370 children. About two thirds of the children have a quotient that wraps mod p relative to t = 0.
Also every line rebuilt from a completed root's own pair at depth i and slope 3 equals the set of the trial's children
there (`inst.out`, 15 completed roots, all depths: 0 mismatches). Verdict: **holds** (now [P] here, not only cited).

## 4. Point 4(c): the pool [P, and C]

[P] On a match: letters used before depth i are exactly E_i; a marker slot accepts an unused letter of M[V] = V ⊆ E,
so A_M = R_i ∩ V; a background slot accepts an unused letter of T, and T ∖ E_i = (E ∖ V ∖ E_i) ∪ T₀, so
A_B = ((R_i ∖ V) ∪ T₀) ∖ {0}; within the pair the letters must differ. Nothing else is in the slot tests [L S lines
101 to 105, 113 to 116]: the .4p check (S §8, line 646) rejects public data, the window test (S §8) and the residue
(S §2, line 117) are separate tests, and the bin cap is in the reference weight only. As t ↦ x is a bijection (§3),
pool = p·q(P1, P2). Verdict: **holds**.
[C] `rb_inst.py` → `inst.out`: matched configurations built from the definitions (a schedule, a permutation placing the
scheduled letters on the requested markers and the rest of E in T, the rest of C at random), then the actual trial at
every depth along the root's path: 1 740 comparisons of the trial's pool with p·q from the report's formula
((7,10): a ∈ {0, 2, 4}, 3 roots each, 20 configurations, 6 depths; (7,20): 2 roots, 10, 13; (11,10): a ∈ {0, 3},
2 roots, 10, 10): **0 mismatches**; the path child is in the pool every time, the forced pair passes at depth 0.
Random, not exhaustive over configurations. The toy sizes need d relaxed (S(1) allows d ≤ ⌊b/100⌋ = 0 here); a = d = 0
is included.

## 5. Lemma 0, the means and the signs on real instances [C], and Lemmas 2, 3

- **Lemma 0** by exact sequential counting (each letter takes a uniform remaining position), for each completed root:
  Pr[match | S] for **every** schedule S (1, 91, 1 001 at b = 70; 378 at b = 140; 1, 1 540 at b = 110) equals
  a!(l)_(m−a)/(b)_m exactly; the exact conditional law of (|T₀ ∩ X|, |Z ∩ X|) for X = the C-letters of each depth's
  line equals the hypergeometric product of Lemma 0 (total variation 0, exact rationals). This is exact counting at the
  real size, not an enumeration of permutations (70! is out of reach). Verdict on Lemma 0: **holds** ([P] and [C]).
- **Means**: on all 15 roots, all depths, four type pairs (exact rationals): E_ind q ≤ τ1τ2 + Σ g g |π_AB − |A||B|/b²|
  (Lemma 1's slack on that real line): 0 violations. Signs: E_unif − E_ind ≤ 0 for equal types, in
  [0, 1/(4(m − 1))] for mixed types (largest .14 of that bound): 0 violations. Example (b = 70, root u = 38551,
  a = 2, depth 1, (M,B)): E_unif q = .021025, E_ind q = .019679, τ1τ2 = .004648, slack .015031.
- **Exhaustive laws of q**: for p = 7 (b = 70 and 140), at depths 1, s/2, s − 1, over every colouring of the line's
  letters with exact hypergeometric weights: 132 laws; each total weight 1 and each mean equal to the pair formula
  exactly; 528 tail values Pr[q ≥ E q + λ], λ ∈ {.1, .2, .3, .5}, all below exp(−pλ²/4) even WITHOUT the cost
  (largest ratio .263). With the cost (m + 1)(|C| + 1) the bound is vacuous at these sizes, as expected.
- At toy size the real lines are far from "good": max |π_AB − |A||B|/b²| = .50 (7 points per line). This tests the
  statements (law, line, mean, signs), not the asymptotic range.
- **Lemma 2** [P]: under P_ind, V given |V| = a is uniform, T₀ given |T₀| = k likewise, independent, so
  Pr[· | match] = P_ind[· | |V| = a, |T₀| = k] for the JOINT (V, T₀). The binomial with integer mean nθ has its mode
  there (ratio test as in the report) and the mode has probability ≥ 1/(n + 1). Edge cases: a = 0 gives factor 1;
  a = m is impossible (a ≤ b/100 < m = b/5); κ = k/|C| ∈ [.05, .075] for b ≥ 100, never 0 or 1; Z alone: z/|C| ∈ (0, 1),
  z = ⌊3b/4⌋ ≤ |C|. E1, E2 are functions of (V, T₀), E3 of Z alone (cost |C| + 1). **Holds.**
- **Lemma 3** [L, from memory of the literature, not checked at the source]: McDiarmid's bounded-differences
  inequality, Pr[f − Ef ≥ λ] ≤ exp(−2λ²/Σc_j²), each tail; used one-sided in E1, E3 and two-sided (factor 2) in E2.
  Correctly used. (Hoeffding 1963 for sampling without replacement, as cited in E2: also from memory.)

## 6. Propositions, constants and Φ: verdicts [P unless marked]

- **E1: holds.** Step (2): dropping the points through 0 only lowers E_ind q. Step (3): Σ_A g_P(A)|A|/b = τ_i(P).
  Step (4): (g(R) + g(C))² ≤ (1 + κ)², κ ≤ (b/20 + 1)/(4b/5) = 1/16 + 5/(4b) ≤ .075 at b ≥ 100, so the factor is ≤ 1.16
  (report: ≤ 1.2, fine); 1.2(4ε + 3/p) ≤ 5ε + 4/p. Step (5): each letter is first coordinate of ≤ 1 point and second
  of ≤ 1, so cost 2/p, ≤ 2p letters, Σc² ≤ 8/p, tail exp(−pλ²/4). At λ = ε: 6ε + 4/p ≤ 10ε as p^(−1) ≤ p^(−1/10).
  The four type pairs are covered by the union before the schedule is read; the actual pair is a function of V, which
  is harmless for an event bound. Φ1 = 4(s − 1)Q²p(m + 1)(b − m + 1)e^(−p^(4/5)/4) ≤ 4b^5 e^(−p^(4/5)/4) (with
  (s − 1)Q²p ≤ b³/(10p), (m + 1)(b − m + 1) ≤ b²).
- **E2: holds.** Under the match X_i is exactly hypergeometric; Y_i = (m − 2i − X_i) + k, so the identity
  Y_i/b − σ_i = −(X_i/b − ρ_i) is exact ([C] checked on all 1 740 matched comparisons). Σc² = (m − 2i)/b² ≤ 1/(5b);
  tail 2(m + 1)exp(−10bλ²); 10bε² ≥ 10p^(6.8) ≥ p^(4/5)/4; Φ2 ≤ 2b²e^(−p^(4/5)/4). The 1/b for equal types is right.
- **Lemma 4: holds.** From P (7), (8) directly: d_l ≤ (1/b)·#{r : l ∈ {r, c, f}}; slot r: 1 value; slot c: N ∈
  [x_r − 1, x_r + 2), the x_r span < 2b², at most 4 (in fact 3) windows, each meeting ≤ 3 values of r (spacing
  αb ≥ b/2, window b + 3): ≤ 12; slot f: two hits force ‖(r − r′)α‖ < 3/b, so by (8) |r − r′| > ⌊√b⌋, at most
  √b + 1 values. (√b + 14)/b ≤ 2/√b iff b ≥ 196. Σd_l = 3w. [C] `atoms.out`: exact rational coefficients for 40
  admissible tests at b = 196, 400, 900, 1600: Σd_l = 3w exactly, w ≤ |J|/b² + 2/b, max d_l ≤ .20 of the bound,
  at most 2 values of r per letter in slot c (bound 12) and at most 9 in slot f (bound √b + 1 = 41). Count of tests:
  ((b^6 + 1)²/2)(1.5b^4 + 1)b^7 ≈ .75b^23 ≤ b^23 for b ≥ 10: **holds**.
- **E3: holds.** E_ind L(Z) = (z/|C|)³L(C); L(C) ≤ L(S_s) + d_0 ≤ wλ_s³ + ε + 2/√b; (z/|C|)³λ_s³ = (z/b)³;
  Σd_l² ≤ 6/√b, tail exp(−λ²√b/3); at λ = ε, 2/√b ≤ 2p^(−7/2) ≤ ε gives 3ε; ε²√b ≥ p^(3.3) ≥ p^(4/5)/4 · 3;
  Φ3 ≤ b^24 e^(−p^(4/5)/4). [C] `atoms.out` on a real completed root at b = 70: for 6 admissible tests, E L(Z) by
  EXHAUSTIVE enumeration of all C(56, 4) complements equals (z)_3/(|C|)_3·L(C) exactly; the mean is below
  (z/b)³w + |L(S_s) − wλ_s³| + d_0 in all 6; tails below exp(−λ²√b/3) without the cost.
- **Proposition 4 with Φ: holds.** Φ1 + Φ2 + Φ3 ≤ (4b^5 + 2b² + b^24)e^(−p^(4/5)/4) ≤ 7b^24 e^(−p^(4/5)/4) (even
  2b^24). Φ0 = 2Q(199/200)^⌊p/1000⌋ is C4.60 (2) [L C4.60 §2, display (2)], stated for p ≥ 10^30 (via ε ≤ .001) and
  uniform in the root and labels; its event is (E0) as the report states it. My own arithmetic at p = 10^30:
  ln Φ0 = ln 2Q − 10^27·.0050125… ≈ −5.01·10^24 for Q ≤ p^1000 (ln 2Q ≤ 7·10^4); ln(7b^24e^(−p^(4/5)/4)) =
  −2.5·10^23 + O(1.7·10^6). So Φ ≤ 1/2, as C4.60 §3 needs. Uniform in the root, a ∈ [0, d], line and depth.
- **§3.5: holds.** τ1τ2 − f1f2 ≤ (ε + 1/b) + ε ≤ 3ε (τ, f ≤ 1), so q_i ≤ f f + 13ε; with both factors ≥ ξ = ε^(1/4)
  the ratio is ≤ 1 + 13ε^(1/2), over s = b/10 pairs exp(1.3bε^(1/2)); background factors ≥ k/b ≥ .04 deterministically
  (k ≥ b − ⌊3b/4⌋ − b/100 − b/5 ≥ .04b). Only the lower side of E2 is used.
- **§3.6 (i) to (vi): hold** as corrections of form: (b + 1)³ pairs of histograms is the right count
  ((m + 1)·C(|C| + 2, 2)); (iii)'s signs are those of §5 above; (v) and (vi) agree with my Lemma 4 and E-costs.
- Constants of 4(d), each checked: 4ε + 3/p; 5ε + 4/p; 10ε; 8/p; ε and 1/b; (√b + 14)/b, 12, √b + 1, 6/√b; b^23;
  Φ1, Φ2, Φ3; 7b^24; 13ε; 1.3. **None wrong.** (Lemma 4's "4 windows" can be 3; it is an upper bound.)

## 7. Points of form (no conclusion changes) [J]

1. E1, E2 and E3 use λ both for the deviation and (as λ_j) for the deadline centres; rename one.
2. §3.1's sentence "The two path letters are one point of the line (cost ≤ 1/p, already inside the bound)" plays no
   role in the proof (the union over the four type pairs already covers the actual pair); it can go.
3. §1 says "only (E0) needs p ≥ 10^30"; (E1) to (E3) as written also use b ≥ 196 and b ≥ 100 (Lemma 4, step (4)),
   which hold on S(1) (b ≥ p^7). Worth saying once.
4. Lemma 1's "for every line and 1 ≤ i ≤ s − 1": S's tests include i = 0 as well; the report never needs it (q_0 = 1).

## 8. Point 4(e): what S §6, §7 and C4.60 §3 take from §5 [L S lines 507 to 614; C4.60 lines 145 to 178]

- S §6 (9) needs exactly: (E1) at every depth 1 ≤ i ≤ s − 1 for the actual line and the actual type pair (covered by
  all four); the LOWER side of (E2) at those depths (f ≥ τ − ε, used through τ1τ2 − f1f2 ≤ 3ε); nothing at i = 0
  (q_0 = 1, paid by the b² term, line 530); the background floor .04 is deterministic; the identity (8) is exact.
  No event beyond (E0) to (E3) is needed; (E0) enters through S §8 and C4.60 §3, not (9).
- S §7 takes only the last bullet of §5, i.e. (E3) one-sided, as the input P (11) with error O(ε) (lines 576 to 579),
  and needs O(ε) = o(θ), θ = p^(−1/20): 3ε = 3p^(−1/10) = o(θ). z = ⌊3b/4⌋ is deterministic, so |z/b − 3/4| ≤ θ.
- C4.60 §3 uses the line upper bounds for all four type pairs, the remaining counts at all depths, (E3), and (2) (= E0)
  under the same conditioning, then needs the failure probability ≤ 1/2 for "at least π/2 of the seeds": the report's
  restatement with Φ is faithful, and Φ ≤ 1/2 holds for p ≥ 10^30, Q ≤ p^1000 (§6 above).

## 9. Mutants (each must fail; all did, except one mild variant, stated)

| proposition | mutant | result |
|---|---|---|
| E1 | mixed-type correction with the wrong sign (E_unif q ≤ E_ind q for (M,B), (B,M)) | **fails** 164 times (every a > 0 case) |
| E1 | line fraction without the deletion of E_i (used letters treated as available) | **fails**: its mean exceeds τ1τ2 + Lemma 1's slack in 196 cases |
| E2 | remaining background count with T₀ left out | **fails** the identity in all 1 740 comparisons (off by k/b) |
| E3 | mean (z/|C|)³·w in place of (z/b)³·w | **fails**: 1.76 to 2.10 times the exact mean on 6 real tests; as an input it would exceed P (11)'s (3/4)³w + θ |
| Lemma 4 | slope condition (8) dropped | **fails** for α = 1 and 3/2 at all four b (max d_l up to .89 against .085); the mild variant α = 1/2 + 1/(4b) stays within the bound |
| Prop. 4 (Lemma 2) | conditioning cost dropped, Pr[B | match] ≤ P_ind[B] | **fails** for B = {|V| = a} on every root with a > 0 (10 roots) |

## 10. Verdicts in one place

| item | verdict |
|---|---|
| Lemma 0 | holds ([P]; [C] exact counting on real roots) |
| Lemma 1 | holds (given S (3)) |
| Lemma 2 | holds |
| Lemma 3 | cited correctly (not checked at the source) |
| Lemma 4 | holds ([P] from P (7), (8); [C]) |
| E1 | holds, constant 10ε |
| E2 | holds, ε (and ε + 1/b for the second slot of equal types) |
| E3 | holds, 3ε, one-sided |
| Proposition 4 | holds, Φ ≤ 2Q(199/200)^⌊p/1000⌋ + 7b^24 e^(−p^(4/5)/4) for p ≥ 10^30 on S(1) |
| §3.5 consequences | hold (13ε, 1.3) |
| §3.6 corrections (i) to (vi) | hold, form only |

## 11. The sentence the record may state

"C4-A2 writes out the three events (E1) to (E3) that C4.44 §5 sketches, for one fixed good completed root,
conditionally on a match, with explicit errors 10ε, ε, 3ε (ε = p^(−1/10)), and shows that together with C4.60's bin
event they fail with probability at most 2Q(199/200)^⌊p/1000⌋ + 7b^24·exp(−p^(4/5)/4) for p ≥ 10^30 in S(1); referee B
found no failing step. Conditional on: S (3) for the tests of S §4 (the good-root property, an estimate of S §3 not
refereed here), C4.60 (2) (for (E0)), and McDiarmid's bounded-differences inequality (cited). The line identification of
S §2, cited by the report, is proved by referee B in writing and checked exactly on real toy instances. On paper,
asymptotic; conjecture 4 remains OPEN."
**Weakest link:** S (3) itself (S §3's drift and summation for the deadline line tests and the triple tests); every
step of C4-A2 downstream of it is elementary and checked here.

## 12. What I did not read or check

- Not refereed: S §3's proof of (3); S (6); S §6's (9) beyond the use of (E1) to (E3); P outside §4; C4.36, C4.37,
  C4.41; C4.55 and its referee reports; `W3/C4-FW.md` (D6 not checked by me); the record entries; Lean files; the
  contrib-checks files the report cites; the contributed scripts (not read, not run).
- Not read by rule: the author's programs in `W3/c4a2/` and its outputs; referee A's folder and report.
- McDiarmid 1989 and Hoeffding 1963 not checked at the source (stated from memory).
- At toy sizes the lines are far from good (S(1) starts beyond any computable size): my runs test the law, the line,
  the pool, the means, the signs, the identities and Lemma 4's counts, not the asymptotic range or (3).

## 13. Slips against the rules

- Two Python runs on ivory (a 3-depth `rb_tree.py` check and a one-line parse of `inst.out`) used `nice -n 19` and
  `timeout 20` but not `ionice -c3` and the `ulimit -v 1500000` cap of `TOOLS/IVORY-RULES.md` rule 2; the second did
  not read the load in the same call (it was .02 one call earlier). Both ended in under two seconds.
- On the M4 one batch of six runs failed at once on argument splitting (the shell there does not split a quoted
  variable); its error output (with a home path) was overwritten by the rerun, which had its own busy count (0).
  My programs bound no memory inside themselves (all ran in seconds with small state).
- Every other M4 run had its own busy count (0 or 1) in a separate call; the one detached run (`run_all.sh`, marker
  file) was looked at once, when done.
