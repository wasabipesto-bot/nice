# C4-A2, Referee A (follows the text)

Written 2026-12-30 (times from `date -u`: started 06:15 UTC, programs 06:20 to 06:23 UTC). Brief:
`W3/BRIEF-C4A2-REF.md`, part "Referee A". Report under review: `W3/C4-A2.md` (255 lines). My files: `W3/c4a2/refA/`
(programs `law_check.py`, `real_root.py`, `lemma4.py`, `consts.py` and their `.out` files). S = the low-sampler notes
(C4.44), P = the prefix-sampler notes (C4.43), C4.60 = the matched-bins notes, all in the read-only working copy
`contrib/lumen/`. Marks: [P] proved by me in writing, [L] read elsewhere (place), [C] computed by my program (file;
exhaustive or not), [J] judgement. I did not read `W3/c4a2/refB/` or Referee B's report.

## Failing steps first

**None found.** No step of Lemmas 0, 1, 2, 4, Propositions E1, E2, E3, Proposition 4 or §3.5 fails; no hypothesis is
empty (the range S(1) is non-empty and every inequality used holds on all of it, §5 below); no counterexample at the
sizes I ran; no cited place says less than the report takes from it; no constant is wrong. What I found are slips of
statement, none of which changes a bound:

1. [P] §0 line 25 says "three statements of it are corrected in form (§3.6)"; §3.6 lists six, (i) to (vi). Two of the
   six, (iv) and (v), are about S §4 (S lines 379 to 383), not S §5. None of the six is an error of S: (i) and (iv)
   are over-counts that remain valid bounds, (ii) and (vi) are true as S states them, (iii) and (v) make an O(·)
   explicit. "Corrected in form" is accurate; "three" is not.
2. [P] §3.2: E2 is stated "for every 0 ≤ i ≤ s − 1" (s depths) but Φ2 = 2(s − 1)(m + 1)·e^(−10bε²) counts s − 1.
   With s depths the prefactor is 2s(m + 1) ≤ 2b², so the stated bound Φ2 ≤ 2b²·e^(−p^(4/5)/4) stands [C `consts.out`].
3. [J] §3.2 and §3.5 say S §6 "uses only the lower side of (E2)". True per count (f ≥ τ − ε − 1/b), but because
   Y_i/b − σ_i = −(X_i/b − ρ_i), the lower side for background counts is the UPPER tail of X_i: both tails of X_i
   are used whenever both types occur. The report proves E2 two-sided (factor 2), so nothing is lost; the phrase
   should read "the lower side of each count, i.e. both tails of X_i".
4. [J] Lemma 2 is stated for events determined by (V, T₀); E3 applies it to Z, which is not a function of (V, T₀).
   The one-population version (colour "in Z" with probability z/|C|, cost |C| + 1) holds by the same proof
   (Lemma 0 gives Z a uniform z-subset of C; z = |C|·(z/|C|) is an integral mean; 0 < z < |C|) [P]. Lemma 2 should
   say so; Proposition 4 needs no joint law of (V, T₀, Z) since it is a union bound.
5. [J] §3.5, C4.60 (1): "the term b·p^(−1/20) of F now carries the definite constant 1.3" — in (1) the single
   constant C₁ multiplies all of F; what is definite is this step's contribution exp(1.3·b·ε^(1/2)) to S (9). The
   report's parenthesis says this; the sentence before it overstates it.

Loose but valid (not slips): Lemma 1's π_RR error is 4ε + 1/p (stated 4ε + 3/p); E1's Σc_j² is at most 4/p (each
line letter lies on at most two points, and on one when c1 ≠ c2), stated 8/p; Lemma 4's "at most 4 windows" is at
most 3 for b ≥ 4; κ ≤ .0682 on b ≤ 20000 against the stated .095 [C `consts.out`].

## Verdicts on the [P] items

| item | verdict |
|---|---|
| Lemma 0 (exact law) | holds [P, C exhaustive] |
| Lemma 1 (explicit (5)) | holds, given S (3) |
| Lemma 2 (two colours, cost (m+1)(|C|+1)) | holds; add the one-population case used for Z (slip 4) |
| Lemma 3 (McDiarmid) | holds as the standard inequality (from memory of the literature, see below) |
| Lemma 4 (atoms (√b+14)/b) | holds [P, C] |
| Proposition E1 | holds, given S (3) and Lemmas 1 to 3 |
| Proposition E2 | holds; union count s, not s − 1 (slip 2), same bound |
| Proposition E3 | holds, given S (3); uses the one-population Lemma 2 (slip 4) |
| Proposition 4 and Φ | holds, given C4.60 (2) [L] and the above; Φ as stated |
| §3.5 consequences | hold; wording slips 3 and 5 |
| §3.6 corrections (i)–(vi) | each true as stated; there are six, not three (slip 1) |

## The checks, step by step

**Setting (§1)** [P]. b = pQ ≥ p^7, so b ≥ 7^7. With z = ⌊3b/4⌋ ≥ (3b − 3)/4, d ≤ b/100, m = b/5:
.24b ≤ l ≤ .25b + 1 and .04b ≤ k = l − m + a ≤ b − z − m ≤ b/20 + 3/4 (a ≤ d). [C `consts.out`, b = 100..20000.]
Test count: J has endpoints on b^6 + 1 mesh points (a degenerate J gives L = 0), α has 1.5b^4 + 1 values (b even),
β has b^6, e has b: the product is ≤ .7501·b^23 at b = 10 and → .75·b^23 [C]. Matches P lines 228 to 258 [L].

**Lemma 0** [P]. For a fixed schedule S the matched permutations are (bijection of E[S] onto the a requested marker
positions) × (injection of E ∖ E[S] into the l T-positions) × (bijection of C onto the remaining b − m positions:
z + (d − a) + k of them); the count a!(l)_(m−a)(b − m)! does not depend on S, so S stays uniform, V = E[S] is a
uniform a-subset, and the ordered partition of C is uniform and independent of S. Same as S lines 419 to 438 and
C4.60 lines 62 to 81 [L]; S's T₀ = C4.60's W = T ∖ E. [C `law_check.out`, EXHAUSTIVE over all permutations and
schedules: the report's own case n = 7, E = (2, 5, 6), d = 2, z = 1 (supports 12, 36, 12 as in its `law.out`) and two
cases of mine (n = 8, m = 4 and m = 3, a up to d = 3, k = 0 included): match count per schedule = a!(l)_(m−a)(n − m)!,
(V, Z, unused, T₀) uniform on its predicted support, and the JOINT (V, T₀) uniform on (a-subsets of E) × (k-subsets
of C). All OK.]

**Lemma 1** [P, given S (3)]. S_i ∖ S_s = R_i (E has no zero), C = S_s ∪ {0}. On non-loop points,
1_R(ℓ1)1_R(ℓ2) expands to H(i,i) − H(i,s) − H(s,i) + H(s,s); each is H_s of a line test with deadlines in {i, s}²,
within ε of w·λ_j1·λ_j2 by (3); λ_i − λ_s = (m − 2i)/b = |R_i|/b, λ_s = |C|/b, |w − 1| ≤ 1/p. π_RC = H(i,s) − H(s,s)
+ (points with ℓ2 = 0), π_CC = H(s,s) + (points with exactly one zero coordinate); each coordinate is a bijection of
its bin, so zero occurs at most once per coordinate, and ℓ1 = ℓ2 = 0 is a loop. Bounds 4ε + 1/p, 2ε + 2/p, ε + 3/p.
[C `real_root.out`: the four identities hold exactly on the actual lines of four clean completed roots at p = 7,
Q = 10, every depth 1..6.]

**Lemma 2** [P]. Under P_ind, given |V| = a and |T₀| = k, (V, T₀) is uniform × uniform, independent; by Lemma 0 this is
the law of the joint (V, T₀) under a match [C `law_check.out`]. Hence Pr[B | match] = P_ind[B | counts] ≤
P_ind[B]/(Pr[Bin(m, α) = a]·Pr[Bin(|C|, κ) = k]). Mode: b(j+1)/b(j) = (n − j)θ/((j + 1)(1 − θ)) ≥ 1 iff
j ≤ nθ − 1 + θ, so the mode is at the integer nθ and its mass is ≥ 1/(n + 1) [C, n ≤ 30 exhaustive]. Edge cases:
a = 0 gives factor 1; a = m is impossible (a ≤ b/100 < b/5); κ = 0 needs k = 0, impossible (k ≥ .04b); κ = 1 needs
k = |C|, impossible (k ≤ b/20 + 1 < 4b/5). Events: q is a function of A_M = R_i ∩ V and A_B = ((R_i ∖ V) ∪ T₀) ∖ {0},
X_i of V: functions of (V, T₀). Z: slip 4; its cost |C| + 1 is right. S's multinomial mode argument (S lines 484 to
489) is correct: moving one unit from a surplus x_c ≥ np_c + 1 to a deficit x_c' ≤ np_c' − 1 multiplies the
probability by (x_c/(x_c' + 1))(p_c'/p_c) ≥ (np_c + 1)/(np_c') · p_c'/p_c > 1. S's (b + 1)^5 over-counts
(m + 1)·C(|C| + 2, 2) ≤ (b + 1)³ (E has two colours, C three).

**Lemma 3** [J; not reached at the source]. I rely, from memory of the literature only, on McDiarmid (1989), the
independent bounded-differences inequality: for f of independent coordinates with one-coordinate changes ≤ c_j,
Pr[f − Ef ≥ λ] ≤ exp(−2λ²/Σc_j²), same for the lower tail, 2exp(·) two-sided. I believe it is Lemma 1.2 there; I
could not open the paper. Uses: E1 one-sided upper, E3 one-sided upper, E2 two-sided with the factor 2: all correct.
Hoeffding 1963 Theorem 4 (sampling without replacement is dominated by sampling with replacement) is also standard.

**Lemma 4** [P, against P (7), (8) at P lines 228 to 278]. P (7): N mod b² = bc + f, c the high digit, f the low
digit; x_r = α(br + e) + β, N(r,t) ∈ [x_r − 1, x_r + 2). Slot r: one index. Slot c: the x_r span < 2b², so N meets
at most 3 (stated 4) windows kb² + [lb, lb + b); for each, x_r lies in a set of length b + 3 and consecutive x_r
differ by αb ≥ b/2, so ≤ ⌊(b + 3)/(b/2)⌋ + 1 = 3 indices (b > 6): ≤ 12. Slot f: f(r,t) = f(r′,t′) gives
αb(r − r′) ∈ bℤ + (−3, 3), so ‖(r − r′)α‖ < 3/b < 6/b, which (8) forbids for 1 ≤ |r − r′| ≤ ⌊√b⌋; points of [0, b)
pairwise > ⌊√b⌋ apart number ≤ ⌈b/(⌊√b⌋ + 1)⌉ ≤ √b + 1. Each r contributes ≤ 1/b. Σd_l = 3w (three distinct
letters). (√b + 14)/b ≤ 2/√b iff b ≥ 196. This is P (9) made explicit. [C `lemma4.out`: 36 exact tests (rational
arithmetic) at b = 196, 400, 900, half with slopes near 1 + 1/(⌊√b⌋ + 1) to stress slot f: Σd_l = 3w exactly,
w ≤ |J|/b² + 2/b, slot-c count ≤ 2, slot-f counts 9, 16, 14 against bounds 15, 21, 31, max d_l ≤ .33 of the bound.]

**E1** [P, given S (3)]. Step (1): distinct letters have independent colours; g as stated, g = 0 on E_i. Step (2): the
points through 0 and the loop are dropped from q, and contribute ≥ 0 to Σ g g π_AB. Step (3): κ(b − m) = k. Step (4):
Σ_{A,B} g1(A)g2(B)·(slack) = slack·(Σ_A g1)(Σ_B g2) ≤ slack·(1 + κ)² ≤ 1.2·(4ε + 3/p) ≤ 5ε + 4/p. Step (5): c_j ≤ 2/p
on at most 2p letters, Σc² ≤ 8/p, exp(−2λ²p/8) = exp(−pλ²/4). Step (6): cost (m + 1)(b − m + 1). At λ = ε:
6ε + 4/p ≤ 10ε since 1/p ≤ ε; pε² = p^(4/5). Union over 4 type pairs, s − 1 depths, Q²p lines: prefactor ≤ 4b^5
with room (ratio ≤ 2.3·10^(−3)) [C]. The type pair is a function of V, and the union is taken before reading it:
correct. Without-replacement signs (§3.1, a remark only, not used in the proof): R×R (M,M), (B,B) ≤ 0, mixed
α(1 − α)/(m − 1) ∈ [0, 1/(4(m − 1))], R×C 0 (V independent of T₀), C×C (B,B) ≤ 0 [P]. [C `real_root.out`: 288 rows
(4 real clean roots, a ∈ {0, 1, 3}, depths 1..6, four type pairs): exact E_unif q and E_ind q from the law, the bound
E_ind q ≤ τ1τ2 + Σ g g |π_AB − |A||B|/b²| and all sign claims hold; largest mixed difference .096 of 1/(4(m − 1)).]

**E2** [P]. E_ind X_i = α(m − 2i) = ρ_i·b; Σc² = (m − 2i)/b²; 2exp(−2λ²b²/(m − 2i)) ≤ 2exp(−10bλ²); cost m + 1 (V
only, the T₀ factor not needed). Y_i = (m − 2i − X_i) + k identically, hence Y_i/b − σ_i = −(X_i/b − ρ_i). The f_j
claims: before slot 2i + 1 the marker count is X_i, the background count Y_i (zero counted, as S §6 counts it); the
second slot loses 1/b only if its type equals the first's. 10bε² ≥ p^(4/5)/4 on S(1) [C]. Slip 2.

**E3** [P, given S (3)]. Z uniform z-subset of C; E_ind L(Z) = (z/|C|)³L(C); L(C) ≤ L(S_s) + d_0 (triples in C³ ∖ S_s³
contain 0); L(S_s) = H_s ≤ wλ_s³ + ε by (3) at deadline s (S lines 370 to 379 include these tests with deadline s);
λ_s = |C|/b; Σd_l² ≤ max d·Σd ≤ 6/√b; exp(−2λ²√b/6). At λ = ε: 2/√b ≤ 2p^(−7/2) ≤ ε, ε²√b ≥ p^(3.3) [C]. Exact-law mean
(z)₃/(|C|)₃·L(C) ≤ (z/|C|)³L(C) as S line 477 says. One-sided upper: the side P (11) states.

**Proposition 4** [P, given C4.60 (2)]. Φ1 ≤ 4b^5, Φ2 ≤ 2b², Φ3 ≤ b^24 (b^23(b − m + 1)), all times e^(−p^(4/5)/4);
4b^5 + 2b² + b^24 ≤ 7b^24 [C]. C4.60 (2) [L lines 122 to 143, arithmetic re-done P]: case X > .056p, r = 64, c = 55p,
200·64·.802 = 10265.6 ≤ 199·55 = 10945; case X < .03p on the complement, r = 950, c = 767p,
200·950·.802 = 152380 ≤ 199·767 = 152633 (tight but true); outside the event, |T ∩ J| ≤ .202p + .056p ≤ .26p; it needs
p ≥ 1000 and ε ≤ .001, i.e. p ≥ 10^30. I did not check C4.60's Lean files or its `density_bounds`.
**ln Φ at p = 10^30** [C `consts.out`, 80-digit decimals]: for Q = p^6 and for Q = p^1000 alike, ln Φ0 =
−5.012542·10^24, ln(7b^24·e^(−p^(4/5)/4)) = −2.500000·10^23, ln Φ = −2.500000·10^23 (the second term dominates);
Φ ≤ 1/2 in both. On S(1): 24 log b ≤ 24(A + 1) log p = o(p^(4/5)), log Q = o(p): Φ → 0 [P].

**§3.5** [P]. τ1τ2 − f1f2 = τ1(τ2 − f2) + f2(τ1 − f1) ≤ (ε + 1/b) + ε ≤ 3ε (τ, f ≤ 1; 1/b ≤ ε): 13ε. With
ξ = ε^(1/4): q/(f1f2) ≤ 1 + 13ε/ξ² = 1 + 13ε^(1/2); (1 + 13ε^(1/2))^s ≤ exp(13sε^(1/2)) = exp(1.3·bε^(1/2)). The
background factors ≥ k/b ≥ .04 deterministically (T₀ ⊆ C is never used). C4.60 §3 needs Φ ≤ 1/2 (π(1 − Φ) ≥ π/2):
holds. D6 as amended on 2026-12-29 (`W3/C4-FW.md` lines 193 to 194, read) rests on "the mass of C4.44 §6's counted
pairs (good root, matched seed satisfying §5)": these events, now written. Slips 3 and 5.

## Answers to the common points

**(a) What a good root gives.** [L S lines 142 to 170, 363 to 385] (3) bounds |H − u| only at the END time s, for
every test with every deadline vector, with ε = p^(−1/10), on a set of ν_s-mass 1 − o(1); good roots are the
retained roots satisfying it for the tests of S §4. The line tests carry deadlines {i, s}² for every 0 ≤ i < s, so at
time s they give exactly H(i,i), H(i,s), H(s,i), H(s,s) for every line and every 1 ≤ i ≤ s − 1 on the completed root;
the centre is u_s = w·∏λ_min(s, j_q) = w·λ_j1·λ_j2, as Lemma 1 takes it. (That centre is a property of S (3), not
checked by me or by the report.)

**(b) The line the trial uses.** Yes [P, C]: W_k,i+1 ≡ W_k,i mod b^i (both ≡ u^k mod p^i and ≡ 0 mod Q^i), the new
digit δ has δ·p^i ≡ −W_k,i/Q^i mod Q (bin fixed by u mod p^i) and quotient x ≡ Q^(−i−1)k·u^(k−1)·t + const mod p,
slopes Q^(−i−1)(4, 12) since u ≡ 2 mod p, so x2 = 3x1 + β, each coordinate bijective on its bin, for every
representative and with all carries. [C `real_root.out`: p = 7, Q = 10, every node at depths 1 to 4 (all roots,
clean or not, EXHAUSTIVE) and 300 random nodes at each of depths 5 and 6: extension, two bins, bijectivity, slope 3,
no failure.]

**(c) The pool.** Yes [P]: S lines 101 to 116: a marker slot takes an unused letter of V, a background slot an unused
letter of T, distinct and nonzero; on a match V ⊆ E, E ∖ V ⊆ T = (E ∖ V) ∪ T₀, the used letters are E_i, unused
markers M ∖ V and Z are never available, so pool/p = q(P1, P2) and nothing else enters the slot tests (the bin cap is
in the reference weight, not in the trial). [C `real_root.out`: pool = p·q in all 288 rows, from the slot rules
directly.]

**(d) The constants.** All recomputed: 4ε + 3/p, 5ε + 4/p, 10ε, 8/p, ε and 1/b, (√b + 14)/b, 12, √b + 1, 6/√b,
b^23, Φ1/Φ2/Φ3 counts (Φ2: slip 2), 7b^24, 13ε, 1.3 hold [P, C `consts.out`].

**(e) What S §6, §7 and C4.60 §3 take from §5.** [L S lines 507 to 550, 576 to 582; P lines 319 to 356; C4.60
lines 145 to 178] S (9) needs, at depths 1 ≤ i ≤ s − 1 only, q_i ≤ f_(2i+1)f_(2i+2) + O(ε) for the actual line and
types (E1 for the actual line, plus the lower side of each count, i.e. both tails of X_i, from E2); i = 0 (the forced
pair, q_0 = 1) and the pairs with a factor below ξ are paid by the crude b² and b·ξ + 1 counts, with no event; the
background bound .04 is deterministic; and "(1 − o(1))π of seeds" needs Φ = o(1). S §7 takes only the upper side of
E3 as P (11) (z = ⌊3b/4⌋ ≤ 3b/4 deterministic, w ≤ |J|/b² + 2/b, error 3ε ≤ θ = p^(−1/20)); P uses (11) only in its
§5 mean bound (P line 343). C4.60 §3 uses the three events plus its (2) under the same conditioning, with
probability ≥ 1/2. Nothing beyond (E0) to (E3) as the report states them is needed.

## Small cases redone, own programs (toy sizes, outside S(1))

`law_check.py` → `law_check.out` (EXHAUSTIVE, Lemma 0 and the joint (V, T₀) law, including the report's case n = 7);
`real_root.py` → `real_root.out` (real roots at p = 7, Q = 10; (b) exhaustive to depth 4; (c), Lemma 1 identities,
exact means and signs on 4 clean completed roots, d relaxed to 3, z = 52, l = 15; not exhaustive over roots);
`lemma4.py` → `lemma4.out` (36 exact tests, not exhaustive); `consts.py` → `consts.out`. These test statements of
law, line, pool, mean and atoms, not the asymptotic range. All ran on ivory, under `nice -n 19` and `timeout 20`,
each in under two seconds, load ≤ .27 before each run; nothing ran on the M4.

## Kill criterion and verdict

No failing step. E1, E2, E3 and Proposition 4 hold as written, with Φ ≤ 2Q·(199/200)^⌊p/1000⌋ + 7b^24·e^(−p^(4/5)/4)
for p ≥ 10^30 in S(1), up to five slips of statement (none changes a bound). From my side the report may be recorded.

**The sentence the record may state:** "Conditionally on S (3) for the tests of S §4 (C4.44 §3, written, not checked
here), on C4.60 (2), and on McDiarmid's bounded-differences inequality, the three events of C4.44 §5 (line fractions
q ≤ τ(P1)τ(P2) + 10ε, remaining counts within ε of ρ_i, σ_i, prefix tests L(Z) ≤ (z/b)³w + 3ε) hold for one fixed
good root, conditionally on a match, simultaneously with C4.60's bin event, except with probability at most
2Q(199/200)^⌊p/1000⌋ + 7b^24·exp(−p^(4/5)/4), for p ≥ 10^30 in S(1); written in C4-A2, read twice here." It decides
nothing about conjecture 4, which is OPEN, and raises C4.55 no higher than "on paper, conditional, asymptotic, read
here only, by no person".

**Weakest link:** S (3) for the line and prefix tests (S §3), on which Lemma 1 and E3 rest entirely and which neither
the report nor I checked; next, C4.60 (2) (its arithmetic re-done here, its Lean not read).

## What was read, what was not

Read whole: `TOOLS/IVORY-RULES.md`; the brief; the "Rules" section of `W3/BRIEF-C4A2.md`; `W3/C4-A2.md`; S lines 1
to 833 (all; §3.1 and §3.2 read but not checked). Read in part: P lines 223 to 360 (§4, §5); C4.60 lines 1 to 200
(§1 to §4 start); `W3/C4-FW.md` lines 187 to 198 (D6 and its amendment); the author's `law.out` (first 30 lines) and
a grep of `lines_small.out` for configurations. Not read: the author's programs and other outputs, `FIRST.md`;
Referee B's files; P §1 to §3, §6 to §9; C4.60 §4 on and its Lean files; S's Lean files; any contributed script (none
run). Not checked: S (3) itself (S §3), S (6), C4.60's Lean statements, McDiarmid at its source.

## Rule slips of my own

- Four one-line edits of my own programs were made with Python one-liners, each under `nice -n 19 timeout 20` after
  a load reading. One run of `real_root.py` ended in a traceback (missing guard for k < 2) whose text named the home
  path; that output file was overwritten by the corrected run and keeps no path.
- None other known.
