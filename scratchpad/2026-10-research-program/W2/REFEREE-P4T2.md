# Referee report on W2/P4T2-BAND-JOINT.md (P4T2: one band digit jointly with E)

*Written 2026-12-24 01:12 UTC (`date -u` 01:12:12) by the referee of P4 and P4T, working alone. The author's files and
the record were only read. Labels: [P] proved by me here, [C] computed (program, range), [J] my judgement. Working files:
`W2/p4t2-ref/` (`u3ref.py` + `u3ref_out.txt`, `topk_exact.py` + `topk_exact_out.txt`, `check100*.txt`, `dbg.py`).*

## 1. Verdicts

| claim | verdict |
|---|---|
| Lemma TOP-k | **PROVED AS STATED** |
| Lemma JT⁺ | **PROVED AS STATED** |
| Theorem U3 (explicit bound, §4.1) | **PROVED AS STATED** (conditional on line E's E1, M1, Lemma 1.2, each checked once, and on P4/P4T lemmas, refereed) |
| Corollary U3 (ε ≤ 1/8, c₁ < 1/(6√3 ln 3), q ≤ c₁(ln b)³/ln ln b, m ≡ 1, b ≥ b₄, ratio in [1 − 2ε, 1 + 3ε]) | **PROVED AS STATED**; b₄ exists, not computed |
| Explicit values (3,158 at 2^100 … 4,104,428 at 2^1000) | reproduced to within the 2 % grid [C] |
| Proposition 1.2 (a)–(c) | **PROVED AS STATED**; the §0 consequences need repairs 2, 3 |
| "(CF_η) ⇒ (TBA)" | correct at the stated precision η ≤ b^(−3)P_b(1_J), with C_A = e^(4q(β+q)/b), for p₀ ∈ Θ₁ ⊆ 𝓔 |
| Lemma 2.1, Proposition 2.2, Corollary 2.3 | **PROVED AS STATED** |
| §2.4 items 1–2 (stopping point, "< 1/29 of each band") | proved as counting up to the stated approximations (≈); label accordingly (repair 5) |
| §0 / §2.4 item 3 ("no inverse theorem can close it", "even an optimal one would leave two thirds") | **NOT PROVED** as worded: a judgement about this route (repair 1) |
| C10U statements (§1.3) | conditions quoted correctly; one arithmetic slip (repair 4); the b^(1/138) cap is a [J] extrapolation of C10U's proof, worded as such in §1.3 but not in §0 (repair 4) |
| §4.5 "our chains stop near (ln b)³/ln ln b" | correctly worded as [J] |
| Tests | T1 "supports" and T2 "no evidence either way" are what the fixed rules give; T2 does not test JT⁺ as stated (the author says so); the shape deviation is declared |

## 2. Theorem U3 line by line

**Lemma TOP-k [P].** V = ⌊n^e/b^(t_k)⌋; the k digits sit at positions t_i − t_k < w of V, so V mod b^w lies in a set G with
|G| = q^k b^(w−k). For each r ∈ G the TOP′ argument with period b^(w+t_k) and window b^(t_k): #{j : S_j ≠ ∅} ≤
(B′^e − A′^e)/b^(w+t_k) + 2; lengths for j ≥ j₀ + 2 telescope to (B′ − A′)/b^w; the two first are ≤ 2b^(t_k)f′(A′^e) ≤
A·b^(1−d_k); with d_k = d₁ + w − 1, |G|·A·b^(1−d_k) = (q/b)^k A b^(2−d₁); integers +1 per S_j give (q/b)^k[2b^w +
(B′^e − A′^e)/b^(t_k)]. Every term checks. [C, `topk_exact.py`] exact counts on 90 random sub-intervals of I_b at b = 23,
25, 27 (one power, k = 2, 3, d₁ ≥ 2, q = ⌊b/3⌋): largest count/bound 0.30, no violation.

**Lemma JT⁺ [P].** TOP-k on each cell of 𝒫_r inside S_r; Σ_cells(B′^e − A′^e)/b^(t_k) ≤ 2b^(d′_k); N_rA b^(2−d′₁) ≤
3rA b^(2+d_r−d′₁) ≤ 3r b^(2−D)#I_b; d_r + w ≤ d′_k + 1 − D ≤ d′_k gives N_r·2b^w + 2b^(d′_k) ≤ 8r b^(d′_k) ≤
r b^(2−D)#I_b (d′_k ≤ L/2, D ≤ L/4); #S_r from Lemma JT. Correct.

**Theorem U3 [P].** Steps 0–5 of U2 hold with R′ ≤ R and the new D (Step 0 uses D only through c). The chain partitions
E_u by the first r with Z_(Θ_(r+1)) = 0, the rest being E_u ∩ A_(R′): **every root of E is counted** (the overlap of
Step 6′ (i) with the r = R′ − 1 term is an over-count, harmless for an upper bound). Step 6′ (i): on a level-(u, ĥ_(R′))
fibre in N_(R′), A_(R′−1) is constant (Θ_i ⊆ T′_(R′), i < R′), Y^𝓜 = m − c − z with z = Y^(Θ_(R′)) ≤ m − c, a 0/1 vector
(m ≡ 1) of weight ≤ k₀ supported in supp(m − c) ⊆ J: at most B(q, k₀) = Σ_(k≤k₀)C(q, k) vectors, each bounded by M1 and
W (e), (d) as K_(R′)P_b(m); nothing dropped. Step 6′ (ii): ≥ k₀ + 1 ≥ 2s₀ − 1 + 1 hits in Θ_(R′) put ≥ s₀ = ⌈(k₀ + 1)/2⌉
in one power (pigeonhole); union over the ∏_(i<R′)|Θ_i| ≤ b^(R′−1) tuples and ≤ 2C(|Θ_(R′)|, s₀) choices of (e, S); JT⁺'s
hypotheses (separation D within the tuple, d′₁ ≥ max d(Θ_(R′−1)) + D, d′_k ≤ L/2) hold by Step 0 (ii); 4q r²b^(1−D) +
4r b^(2−D) ≤ 8qr²b^(2−D) gives Π″. (R′ + 1)ξ counts R′ chain terms plus Step 6′ (i); (ii) needs no N. Correct.
Uses of line E: E1 (the exceptional set at σ, inside M1), M1 on fibres at levels (u, ĥ_i), i ≤ R′, ĥ_(R′) ≤ H′ ≤ H_* ≤
b/(64 log₂ b) − W, so (S) holds (P4 referee: E1 is stated for every h with (S)); pattern sizes ≤ |y| + K′ ≤ j; Lemma 1.2
for partial blocks; Lemma 1.1 for the shape. All inside their stated ranges.

**Corollary U3 [P], re-derived.** With H′ = b^(1−θ)/(40q): 5qĥ_i/b ≤ b^(−θ)/8 for i ≤ R′, R′ = (1 − θ)log₃ b − O(log ln b),
q|Θ_i|/b ≤ (b^(−θ)/8)3^(i−R′). Then −ln ∏_(i<R′)(q|Θ_i|/b) ≥ (R′ − 1)(θ ln b + ln 8) + (R′(R′ − 1)/2)ln 3 =
[2θ(1 − θ) + (1 − θ)²](ln b)²/(2 ln 3) − O(ln b ln ln b) = (1 − θ²)(ln b)²/(2 ln 3) − O(ln b ln ln b). With
s₀ = ⌈q/(θ ln b)⌉ + 1, k₀ = 2s₀ − 1: ln B(q, k₀) ≤ k₀ ln(eq/k₀) = (2q/(θ ln b))(ln ln b + O(1)) = (2c₁/θ)(ln b)²(1 + O(1/ln ln b)).
Term (i) → 0 iff 2c₁/θ < (1 − θ²)/(2 ln 3), i.e. c₁ < θ(1 − θ²)/(4 ln 3); maximal at θ = 1/√3 (1 − 3θ² = 0), value
2/(3√3)/(4 ln 3) = 1/(6√3 ln 3) = 0.0876 [P]. Term (ii): (e·b^(−θ)/(8s₀))^(s₀) ≤ b^(−θs₀) ≤ e^(−q)b^(−θ), so (ii)/P_b ≤ 8b^(−θ).
The D-choice makes the additive part of Π_(R′−1), times B ≤ 2^q, ≤ ε/b³. Final 1.338 < 1.375 at ε = 1/8. The exponent 3
comes from (ln b)² (ladder) times ln b/ln ln b (labels per band hit at cost b^(−θ/2) each); the error term is only
O(1/ln ln b) relative, so convergence is slow.

**Numbers [C, `u3ref.py` written from §4.1, M4, run once].** Bound minimised over every R′ ≤ R and, for each R′, over k₀
exactly (integer bisection for the crossing of the two last terms, ±4 around it), with Theorem B's Δ_B; 2 % geometric
grid in q, scanning upward (no failing grid point below the largest passing one at any base):

| b | mine (2 % grid) | his (bisection to 2 %) | (R′, k₀) mine / his |
|---|---|---|---|
| 2^100 | 3,164 (upper 1.313) | 3,158 | (23, 196) / (24, 204) |
| 2^200 | 31,469 | 31,378 | (51, 908) / (52, 925) |
| 2^400 | 267,121 (next grid point 272,463 fails) | 267,883 | (95, 3,376) / (103, 3,629) |
| 2^1000 | 4,107,070 | 4,104,428 | (247, 20,266) / (258, 21,019) |

Agreement within grid resolution. Caution [C]: the bound is very steep in k₀ (at b = 2^100, q = 3,158, R′ = 24 one step of
12 in k₀ moves a term by e^30); a 4 % k₀ grid in my first attempt gave 57.9 at q = 3,158, so the author's 5 % k₀ grid found
admissible choices but the reported optimum depends on the grid; any choice of (R′, k₀) is allowed by the theorem, so
the reported values are valid lower estimates of the reach.

## 3. Propositions 1.2, 2.2, Corollary 2.3

**Proposition 1.2 [P].** The identity (1.1) is exact (finite Fourier inversion on ℤ^J); inserting (CF_η) costs ≤ η after
integration over a torus of measure 1; the main term is E[1[·]P_g(1_J − c_𝓔)] by Fubini and §1.2; (c) follows from
Lemma W (e) (c ≤ 1_J, g − q ≥ b/2 as #𝓔 ≤ b/4 − q) and (d). Note: p₀ must lie in 𝓔 for (CF_η) to be plausible (with
p₀ ∈ 𝓜 the model treats a digit fixed to w as uniform); the implication itself holds either way. **(CF) ⇒ (TBA)** at
p₀ ∈ Θ₁ ⊆ 𝓔: η ≤ b^(−3)P_b(1_J) gives exactly (TBA)'s additive term b^(−3)#I_bP_b(1_J), with C_A = e^(4q(β+q)/b).

**Lemma 2.1 [P].** `es_chain` (D2, `LEAN610/BLUEPRINT-6.md` §4) is stated for every integer length X ≥ 1, so it applies to
Y; |S_Y| ≥ δX forces Y ≥ δX and |S_Y| ≥ δY; 2^80δ^(−26)M_e < Y^e follows from 2^80δ^(−29)M_e < X^e, which κ′ = 29d + 1
gives; the M₁ condition from admissibility with λ′, κ′; Lemma P's two cases and Proposition X's count use κ only via
Q ≤ b^κ and W = 4j + ρ + 2κ + σ + 3, both re-established with κ′, W′ = 178j + 59ρ + σ + 5. **Proposition 2.2 [P]:** the run
decomposition needs no structure of p (runs are intervals of x); per run 2δX·b^(2#J′) + |I|b^(−j−ρ); total error
N_pb^(−#J′)b^(−ρ)(1 + 2K_pX/N_p). **Corollary 2.3 [P]:** Bonferroni with relative error η_p in place of 2b^(−ρ); the tail
constant 2 + η_p ≤ 3 needs η_p ≤ 1 (assumed).

## 4. Repairs (numbered, with corrected text)

1. **§0 route (2) and §2.4 item 3.** Replace "Any inverse theorem for cubic sums has f ≥ 3 (§2.4), so even an optimal one
   would leave two thirds of each band" and the heading "No inverse theorem can close it" by: "*Our route fails* below
   the top ≈ ρ levels of each band. [P] every inverse theorem for cubic sums must allow major arcs of width ≥ δ^(−3)X^(−3)
   (example Σ e(cx³/X³)); [J] within this route (good positions plus partial summation against such a theorem) even an
   optimal inverse theorem would leave at least two thirds of each band; other routes are not excluded."
2. **§0 route (1):** "(TBA) holds with C_A = 1 + o(1)" → "(TBA) holds with C_A = e^(4q(β+q)/b) (= 1 + o(1) when
   q(β + q) = o(b)), β ≥ #𝓔, for every p₀ ∈ 𝓔".
3. **§0 route (1):** "and the two-sided P4 follows directly" → "and the upper bound of P4 follows; the lower bound follows
   from Proposition 1.2 (c) when Pr(Z_𝓔 ≥ 1) = o(1), or from Theorem B".
4. **§1.3 and §0 (C10U).** "D ≥ 2a′ = 2ℓ₂ exceeds the whole string" → "the two edges of width D ≥ 2a′ ≈ 0.8b each cover
   ≥ 1.6b > b positions" (2ℓ₂ ≈ 0.8b < b). In §0: "C10U's envelope condition would cap q at ≈ b^(1/138)" → "[J] C10U's
   proof, carried over with its envelope condition g·ln G/ln b ≤ 1/3 (g = 46) unchanged, would cap q near b^(1/138)".
5. **§8 table:** §2.4 items 1–2: "[P] up to the stated approximations (N_p ≈ X/b, V_t ≈ …)".
6. **§4.4:** add that the reported optimum depends on the k₀ grid (the bound is steep in k₀), and that the referee's exact
   k₀ search gives the same reach to within 2 %.
7. **§6:** the protocol itself listed {1002, 1003, 2003, 2004} as "all four shapes"; say the protocol's base list was
   wrong when written, not only that the run deviated.

## 5. Tests

Protocol file 00:54:50 (text 00:54:39), `topk.py` 00:55:06, run started 00:55:37: fixed before the run. T1: largest
(ratio − 1)/σ = 2.74 (b = 1002) ≤ 3 + slack: "supports" by the rule; it tests the main term of TOP-k at d₁ = 3, 5, where
the lemma's additive terms are small, i.e. a consistency check, not evidence for the proof. T2: 3.28σ above the slack
(b = 1002): "no evidence either way" by the rule; with q = b/4 and D ≤ 2, JT⁺'s additive term b^(2−D)·(…) ≥ 1, so JT⁺ is
vacuous there and T2 tests a stronger main-term statement, as the author says. Shape τ = 3 untested; declared.

## 6. What to record

*Established (written proofs, refereed once here, conditional on line E's E1, M1 and Lemma 1.2, each checked once):
for every ε ∈ (0, 1/8] and c₁ < 1/(6√3·ln 3) ≈ 0.0876 there is b₄ such that for every b ≥ b₄ with b mod 5 ≠ 1 and every
set J of q ≤ c₁(ln b)³/ln ln b labels, each prescribed exactly once, the number of roots of I_b in which each label of J
occurs exactly once among the b digits of n², n³ lies between (1 − 2ε) and (1 + 3ε) times #I_b·P_b(1_J); explicit
evaluation gives q ≈ 3.2·10³ at b = 2^100 and ≈ 4.1·10⁶ at 2^1000 for ε = 1/8. Also proved: (CF_η) at precision
b^(−3)P_b(1_J) implies (TBA); E1 and M1 with one marked position of any kind, relative error b^(−ρ)(1 + 2K_pX/N_p).
Open: (TBA) for c₁(ln b)³/ln ln b ≤ |J| ≤ b^(1/3−δ) (the narrowest open statement), and for multiplicities ≥ 2 also (BM).*

## 7. Not checked

C10U's proofs (only the cited conditions, which match `DAN12/C10U/PROOF.md` §0.3 and Lemma 7.4); es_chain's proof (D2,
taken as stated); line E itself; b₄; the composite-base absorption; run 2 of the author (`params_u3.py`) beyond the
comparison of results; the author's T1/T2 data beyond the per-base maxima.

## 8. Rules

ivory: reading; Python runs of seconds (`dbg.py`, `topk_exact.py`, two evaluations of `u3ref.py` at b = 2^100), each
under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`; load read in its own call before them (0.05–0.11), except
that one `u3ref.py` run followed its load reading one call later, after an edit in the same call. M4: busy count 2 read
in its own call; one process, `nohup nice -n 19 python3 -I u3ref.py 100 200 400 1000` in `~/claude/w2-p4t2-ref/`,
PID 44552, started 01:10:53 UTC, finished before 01:11:43 UTC (looked once). Nothing under /tmp or /dev/shm; no C on
ivory this round; nothing sent or pushed; nothing of mine runs.
