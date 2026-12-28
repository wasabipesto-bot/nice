# PR 220 (`low-sampler`), referee A: line-by-line reading with exact arithmetic

Started 11:50 UTC, written 12:02 to 12:04 UTC (each read by `date -u`). Files: `contrib-checks/pr220/A/FIRST.md`
(written after NOTES §1, issue 219, the record and P §1–§2, before any proof), `A/arith.py` → `A/arith.out`
(exact integer/Fraction checks, ivory, under one second, niced, capped). Nothing ran on the M4. Contributed
`check.py`, `reproduce.sh` not run (not opened). **Lean not compiled by me.** NOTES.md sha256 79c2b5cc…,
`Witness.lean` 6cadabf6…, `ShiftCount.lean` 57f0a910…, as merged (no change between 3f88ef06 and the clone's HEAD).

## Verdict

**First: no error, no counterexample, no hypothesis nothing satisfies, no difference between a Lean statement and
the notes.** One small gap filled (G1), one scope fact the record must carry (G2), and two places where the text
asserts a structural extension that I read against its source but did not re-derive in full (G3, G4).

- **(i) the suffix sampler:** PROVED, WITH THE GAPS FILLED BELOW, at the level "written, read once line by line;
  every explicit inequality recomputed; the extension of O's projection to deadline tests and the drift (4)
  read against O §3.3–§3.4, not re-derived". Conditional on C4.36 (O) and its check reports, nothing else.
- **(ii) the joint statement:** PROVED CONDITIONALLY ON P (PR 218), with the P statements listed under (f). §7's
  own changes to P (random Z, θ = p^(−1/20), δ = p^(−1/40), the translate) re-derived; P itself not refereed.
- **(iii) §9:** PROVED AS AN IMPLICATION FOR THE MODIFIED PREDICATE, conditional on (i), (ii). It says nothing
  about conjecture 4 in either direction.

## The statement that may be recorded

*Let b = pQ with p > 5 prime, p ∤ Q, 10 | b, s = b/10, p⁶ ≤ Q ≤ p^A, A ≥ 7 an integer, A = O((log log p)^(1/10)),
and log_b p → 0 (which forces A → ∞). Public data: a uniform permutation giving d ≤ ⌊b/100⌋ ordered markers, Z of
⌊3b/4⌋ letters and T of the rest, a uniform residue r mod b − 1. (i) For every fixed V ⊆ markers, a poly(b) trial
returns FAIL or y = Q^s·η < B, y ≡ r, E(y) repeat-free, V ⊆ E(y) ⊆ T ∪ V; its success probability averaged over
the public and private draws together is ≥ 2^(−o(b)), uniformly in V (not for every public draw). (ii) Conditional on
PR 218: with one more public uniform shift H < p^s and prefixes x = p^s·H + p^(2s)·t, x ≡ −r, x/B ∈ [1/2, 199/200),
for every set I of o(b) window positions fixed in advance and every fixed pair (U, V), both trials succeed together
with probability ≥ 2^(−o(b)), with D(x) repeat-free, U ⊆ D(x) ⊆ Z ∪ U, and the window digits at the positions of I
in T ∖ E(y); every pair of verified outputs passes the join with clause (iv) restricted to I iff U ∩ V = ∅.
(iii) If the pinned time bound held for that modified join, for some poly-time rule I(b) with |I(b)| = o(b), the
randomized Orthogonal Vectors conjecture would be false.* Level: written, contributed; read line by line once by
referee A; asymptotic with ineffective thresholds; the Lean files (not compiled by me) carry only the finite
lemmas `pair`, `full`, `cancellation`, `shifts`.

**Must not state:** Proposition E (data are random, not fixed; guarantee averaged, not per vector; the window is
controlled at o(b) positions only; the translated grid is not a separated family, see (a)); SUF of Proposition E
(the window, (S2)–(S3), is not controlled); any statement on the pinned join or on conjecture 4 from (iii);
"2^(−o(b))" without the scope fact G2; anything at a computed base.

## Gaps and remarks, in order of seriousness

- **G4 (dependency, not a defect).** §7 line 573 "All constants in the transfer and start used in P§3 are uniform in
  the shift" is not argued in 220; it is P's own line 145 ("The shift ξ is arbitrary") applied at
  ξ = (H/p^s + t₀)/(b − 1) ∈ [0, 1), a value outside (1/(b−1))ℤ. That form is TRANSFER §1 as stated; PR 214's
  referee A (e) records that ξ enters none of its estimates and that it had been applied outside (1/(b−1))ℤ only at
  C4.41's translate. Whether TRANSFER (5) and C4.38 hold at P's bases b = PQ is item (b) of PR 218; 220 inherits it.
- **G3 (read, not re-derived).** §3.1 lines 228–244: O's separation and projected law extend to tests with
  deadlines. Against O §3.3–§3.4 (lines 203–290): the sign identity and the bin variables Z_c need only that the
  test factor as a product over positions of indicators "letter ∉ F_l"; a deadline test has F_l = {q : j_q > l}, a
  product of deadline tests has unions position by position, and (2) is evaluated on the projected path. I found it
  consistent; the drift (4) with a deadline inside a block (lines 295–306, the sandwich) I read and found consistent.
- **G2 (scope the record must carry).** (1) needs log_b p → 0, so A → ∞; in §9, A = 2L with
  L = max(8, ⌊(⌊log₂⌊log₂ d⌋⌋)^(1/10)⌋), which is 8 for every d with log₂ log₂ d < 9¹⁰ ≈ 3.5·10⁹. Below that,
  log_b p ≈ 1/8 (`arith.out`: 0.105 to 0.121 at d = 10⁵ … 10⁶⁰) and the loss 2s·log_b p ≈ b/40 of P §8 is Θ(b). The
  statement is correct as an asymptotic one; its "o(b)" is about b/(5L) with L of order (log log d)^(1/10). The §3
  thresholds are also huge (below): all ineffective, as in O.
- **G1 (small, filled).** §8 lines 648–650: the upper bound .4^|I| "for each suffix surviving (2)" needs p ∤ η (else
  3Q^sη²H is constant mod b^s and the shift does not move the window). Filled: p | η gives b | y, so the two lowest
  digits of y² are 0 and E(y) has a repeat; every y surviving (2) has p ∤ η (`arith.out`, last line). The lower bound
  is on trial outputs, where u ≡ 2 (mod p) makes η a unit.

## Per section (what I re-derived [R], what I only read [r])

**(a) Statements against `W3/C4-QS.md`.** [R] Proposition E asks fixed data computed in d^κ operations and, for
EVERY u, Pr ≥ 2^(−ε(d)d) with (P1) Mx | x under the family conditions, (S2)–(S3) including the full window. 220
gives: random public data, averaged guarantee (i); window at I only (ii). The translated x has v_p(x) = s + v_p(H)
in general, so (S3) of Lemma S (b^(2s) | 3xy²) fails at p: the pairs are not in a separated family, Theorem P does
not apply, and the window moves with H (my own expansion in FIRST.md, equal to C4.41's `window`). The modified
predicate of §9 = `Witness.passes I`: clause (i)+(ii) (n ∈ A b), clause (iii) (forced digits repeat-free, ALL 2s low
slots and the whole capped D(x)) unchanged; clause (iv) only for window positions j ∈ I; output = the pairs passing
it, output charge on that list. Relation to the pinned join: `full` shows passes(range s) = JoinPasses; for
|I| < s the modified predicate accepts a superset of the pairs on general lists, so neither an algorithm nor a
hardness statement transfers between the two in either direction. The record must not carry (iii) about conj4.

**(b) §3, O at growing A [R for every explicit constant, r for the structure, G3].** k₀ = A+1,
t₀ = (A+1)k₀ + A + 2, n = (A+1)t₀ + A + 10 = Θ(A³) = O((log log p)^(3/10)); C_n = exp(O(n²)) = (log p)^(o(1)) since
n² = O((log log p)^(6/10)). Next letter at v ≥ k₀ + 1: (p^(v−1) + Q)/(p^v − Q) ≤ (p+1)/(p² − 1) = 1/(p − 1) ≤ 4/p
(Q ≤ p^A). Top strings: 2p^v/Q ≥ 2p^((A+1)t+2) ≥ 2p²b^t ≥ b^t + 3, and v ≥ A + (A+1)t + 2 holds at (n, t₀) (with
8 to spare) and at (t₀, k₀) (equality); exact at p = 7, 11, 13, A = 7, 8, 10, 16 with Q = p^A, the worst case. O's
three range limits (R1: §4 at ρ > 8, (800, 80) at ρ > 80/9, §3.1 at ρ ≥ 17/2) are exactly these two bounds and the box
sum, now scaled with A. Boxes: b^(2m₀) ≤ p^(2(A+1)m₀) ≤ p^(i/50); summed exponent max(i/50 − ⌊i/4⌋,
i/50 + m₀ − ⌊i/2⌋ + ⌊i/4⌋) ≤ −i/20 − 0.178i (exact minimum over i ≤ 4·10⁴, A = 7, 8, 16, 40), so (i log p)² and the
O(1/N) rounding are absorbed. Line bound: (8p^(−i/20) + p^(l′−m₀))^(1/2) ≤ p^(−i/(400(A+1))) once
i ≥ 200(A+1)(h + 2) (least i 9.7·10⁵ at A = 7, 1.8·10⁷ at A = 16), i.e. for p^(2/5) beyond it (p ≳ 10¹⁵ to 10²⁰).
Cost 4^i·16^(2i) = 2^(10i) against p^(−i/(400(A+1))) → p^(−i/(1000(A+1))): needs log₂ p ≥ 20000(A+1)/3 (53,333 at
A = 7), plus log N_* = O((n+41)(A+1) log p) and 2t ≤ 2p^(.26), all o(i log p/(A+1)) at i ≥ p^(2/5): holds as
A = o(log p). Summation: t_i ≤ p^(1/4)e^(K/10), e^K = p^(o(1)) as K = exp(O(n²)); max A_i ≤ exp(O(K(L+1))) =
exp(p^(o(1))); t_i·ε ≥ p^(.15); s·exp(−p^(.15)/2) → 0 over s ≤ p^(A+1)/10 steps; Σ e_i geometric, → 0;
2e_(i−1) ≤ 1/b trivially. Result: (3) for O's tests, the bins and ≤ b^40 additional tests of length ≤ 3 with atoms
≤ C/p, error ε = p^(−1/10), on ν_s-mass 1 − o(1), for p ≥ p₀ (ineffective; grows with A).

**(c) §4 [R].** Slopes Q^(−i−1)(2u, 3u²) ≡ Q^(−i−1)(4, 12): the cube quotient is 3× the square quotient plus a
constant, so the tests are the Q²p slope-3 bijections × deadlines in {i, s}²; atoms 1/p. P's line tests: family
(7)–(8) of P transcribed exactly (mesh b^(−4), ‖qα‖ ≥ 6/b, O(b^23)); atoms O(b^(−1/2)) ≤ C/p as b ≥ p⁷. (5): with
1_(R_i) = 1_(S_i) − 1_(S_s), (λ_i − λ_s) = (m − 2i)/b, four deadline tests, error 4ε; C³ mass w(1 − m/b)³ + O(ε).
(6): k_c(s) = mp/b + O(pε + 1) by the bin tests; per bin, monotone comparison of Σ_(j<k) log(1 − j/p) with
p∫ costs ≤ log 2 (cap at 1/2), so O(Q) over bins; the change of upper limit O(pε + 1) per bin; Σ_(j<m) log(1 − j/b)
vs b∫₀^(1/5) differs by ≤ log(5/4). Hence #good ≥ N(b)_m/b^m·exp(−O(bε + Q)), and bε + Q = o(b) (Q = b/p).

**(d) §5 [R].** (7): images of m distinct letters uniform without replacement: a!(l)_(m−a)/(b)_m, constant over
schedules. Conditional law: scheduled letters = uniform a-subset of E (schedule uniform), C split uniformly. Mean:
category pairs × marginals (a/m, 1 − a/m on R_i; 0, (l−m+a)/(b−m) on C) gives ρ_i, σ_i exactly, sampling without
replacement O(1/m) = O(1/b) ≪ ε. Sizes (exact over b ≤ 2·10⁵, d ∈ {0, ⌊b/100⌋}): .24b ≤ l ≤ .25b + 1,
l − m + a ≥ .04b, z ≥ .7b; hence T₀ ≥ .03p and T ≤ .26p per bin up to O(pε). Concentration: integer means, so
the multinomial mode is the target histogram (the exchange ratio ≥ (nπ_s + 1)/(nπ_d)·π_d/π_s ≥ 1); ≤ (b+1)³ ≤ (b+1)^5
histogram pairs; line costs 2/p on 2p letters (Σv² ≤ 8/p), counts 1/b, P-tests Σv² ≤ max·sum = O(b^(−1/2));
tails 2exp(−cpε²) = 2exp(−cp^(4/5)) beat (b+1)^5·poly(b) = exp(O(A log p)). All four type pairs covered before the
schedule is read. L(Z): mean = mass in C³·(z)₃/(b−m)₃ = w(z/b)³ + O(ε).

**(e) §6 [R].** (8): marker counts a, …, 1 and background l, …, l−m+a+1: ∏ f_j = a!(l)_(m−a)/b^m = π(b)_m/b^m.
(9): with ξ = ε^(1/4), ε/ξ² = ε^(1/2); background factors ≥ (l − m + a + 1)/b ≥ .04; marker factor < ξ at most bξ + 1
times; q_i ≤ 1 ≤ b²f f′. Loss O(bε^(1/2) + bξ log b) with log b ≤ (A+1) log p: o(b). Path probability: s − 1 draws
among pq_i children, 1/(p^(s−1)∏q_i). Double sum: disjoint terminal roots per seed; Σ_g (1 − o(1))π/(Nπ(b)_m/b^m
·e^(o(b))) ≥ e^(−o(b)) by (6); residue 1/(b−1); bit costs (1 − 2^(−b))^(poly) = 1 − o(1). `cancellation` (below)
is exactly this inequality with M = π/2, F = F_s (so it uses ν_s(G) ≥ 1 − o(1) instead of the count (6); both
work).

**(f) §7 [R for the changes, P taken as claimed].** Translate: least representative p^sH + p^(2s)t₀, t₀ < b − 1
(p a unit mod b − 1); N_x = B/((b−1)p^(2s)) = b^(s − 2s log_b p − 1); P's N ≥ b^((1−c+6γ)s) needs
2 log_b p < .2394, true. Background: §5's last bullet gives L(Z) ≤ (3/4)³(|J|/b² + 2/b) + O(ε) (z/b ≤ 3/4,
w ≤ |J|/b² + 2/b) and |z/b − 3/4| ≤ 1/b: P (11) with θ′ = O(p^(−1/10)) ≤ θ = p^(−1/20). Every use of θ, δ in P:
(11) → (12) [P §5: kθ ≥ b^(1/8 − 1/140) ≫ 24 log b for the O(b^24) union; k log(1/θ) ≤ b^(1/8) log b = o(θ²√b) as
θ²√b ≥ b^(1/2 − 1/70); h/b = O(b^(−1/4)) = o(θ) as θ ≥ b^(−1/140); k = o(h) unchanged]; P §6 cell size (expected
boundary events O(sδ), Markov at b√δ: o(1); needs δb → ∞); P §7 (13) relative O(θ/δ) = O(p^(−1/40)), rounding
O(b^(−2)) = o(θ); P §8 loss h + s − R + bθ/δ + b√δ log b = b^(3/4) + 2s log_b p + O(1) + bp^(−1/40) + O(bp^(−1/80)(A+1)
log p) = o(b) by (1) (needs log_b p → 0: G2). P §3 needs only z ≥ .7b; P §6 retention uses the background slot
⌊2s/3⌋ + 1, unaffected. The prefix bound holds for every Z with (11)′ and every H, so no independence from the
suffix draw is needed; Pr[window ok ∧ prefix ok] ≥ 2^(−o(b))·Pr[window ok] as the prefix bound is uniform in H.
**My verdict on §7–§9 depends on these statements of P (the reports can be joined on PR 218's items):** P §2 (grid
u = (j+ξ)/N, trial, interval cells, bounded-bit factor) = 218 (c); P §3 (3)–(6) with the cited TRANSFER (5),
C4.38 §2–§3 at P's bases AND at arbitrary ξ (G4) = 218 (b), (d); from P §4 ONLY the test family (7)–(8), the atom
bound (9) and the concentration (10) (used for the thinning in P §5), NOT the derandomisation or (11) as proved
there = 218 (e) in part; P §5 (12) = 218 (f); P §6 = 218 (g); P §7 (13) = 218 (h); P §8 (15) and the product =
218 (i). Not used: 218 (a), (j), (k), (l). A failure of any used item fails (ii) and (iii), not (i).

**(g) §8 [R].** Window: ⌊n³/B²⌋ mod B = x³B + 3x²y + 3xy²/B + ⌊y³/B²⌋ with 3xy²/B = 3Q^sη²(H + p^s t) an integer
and x³B, 3x²y, 3Q^sη²p^s t ≡ 0 mod B: window = low s digits of ⌊y³/B²⌋ + 3Q^sη²H (= C4.41 `window`, carry of y³
included). Step i: increment b^i·Q^(s−i)·3η²·t′, one bin, bijective as Q^(s−i−1)·3η² is a unit mod p (p > 3, p ∤ η).
Exact test: 2,885 random (η, H, t) at (p, Q) = (7, 10), (11, 10), (13, 20) against the digits of n³: 0 failures;
each step's p letters distinct in one bin. Lower bound .03^|I| from T₀ ≥ .03p per bin; upper .4^|I| under the bin
check (with G1); H independent of the suffix trial (it ignores H). "Fails at full width" is about this scheme only
(.4^s = e^(−0.092b)); the text itself says it does not exclude suffix choices depending on H.

**(h) §9 [R].** Base: p ∈ [⌈d^(1/L)⌉, 2⌈d^(1/L)⌉]; of two consecutive multiples of 10 at most one is divisible by p,
so 100d ≤ b < 100d + 20p, d ≤ ⌊b/100⌋, 10 | b; log_p Q = L − 1 + o(1) ∈ [6, 2L]; checked exactly at
d = 4·10⁵ … 10⁶⁰ (`arith.out`). 0 ∈ R_b as b is even (b(b−1)/2 ≡ 0 mod b − 1). Validity: x ∈ [B/2, B) ⊆ [b^(s−1), b^s),
y < B; no repeats via label recovery (D ∩ M = U as Z ∩ M = ∅; E ∩ M = V). Sieve: `band` (λ(n) = 4s + 6s = b on
[b^(2s)/2, b^(2s))). Pass iff disjoint: `pair`. Completeness: one witness fixed before the draws, joint probability
2^(−o(b)) = n₀^(−o(1)) per repetition; soundness holds for EVERY public draw because outputs are verified — this is
why an average over public data suffices for a decision. Cut C′b^k(2 + ⌈n₀^(2−δ′)⌉) ≥ the bound at M ≤ n₀, δ′ < δ;
⌈n₀^(δ′/3)⌉ repetitions: failure ≤ exp(−n₀^(δ′/3 − o(1))); time n₀^(2 − 2δ′/3 + o(1)) = O(n₀^(2−δ′/2)), against the
conjecture with ε = δ′/2 for every c. Matches Theorem I steps 5–8 with the modified output.

**(i) Lean [r; Lean not compiled by me].** Scan of both files for the brief's rule-5 tokens: no hit.
`keep I w` = {w[j] : j ∈ I, j < |w|}; `passes I b x y` = n ∈ A b ∧ forcedDigits repeat-free ∧ no forced digit in
`keep I (joinWindow b x y)`. `all_entries`: keep(range |w|) w = set(w). `full`: passes (range (rootLen b/2)) ↔
`JoinPasses` — the pinned predicate at full width, unconditionally. `label Z D U M` = U ⊆ M ∧ D ⊆ Z ∪ U ∧ U ⊆ D.
`pair`: b = pQ = 10s, s > 0, x = p^s h + p^(2s) t, B ≤ 2x < 2B, Q^sη < B, x + Q^sη ≡ 0 (b − 1), Z, T, M pairwise
disjoint, `common` and `low` repeat-free, label Z (key x) U M, label T (set low) V M, keep I (win … h) ⊆ T ∖ set(low)
⟹ (passes I ↔ U ∩ V = ∅). No primality or coprimality needed (the window identity is algebraic). `cancellation`:
an abstract double-sum inequality (|S|·Σ_G F ≤ K N Σ_S Σ_G mass) from |S|M ≤ |good y|, mass·N·q = 1, F q ≤ K M;
the two last are the text's §5 and (6)+(9), not proved in Lean. `at_most`, `split_shifts`, `both`, `shifts`: for
b = pQ, p ⊥ Q, p ⊥ 3η², and per-bin counts (complement of E ≤ p − lo, E ≤ hi),
∏_(j<s)(j∈I ? lo : p) ≤ #{h < p^s : keep I (win … h) ⊆ E} ≤ ∏(j∈I ? hi : p). The bin counts .03p, .4p, the
probability and the uniformity of H are not in Lean. `allowed`, `pathBound` as their names say.

**(k) Cited revision [R].** `git diff 5e9060c 3f88ef06 -- contrib/lumen/prefix-sampler/`: empty. The cited P is the
merged P.

**(l) Kill rules of issue 219 [R, read-only `gh issue view`].** Public-data and schedule losses counted (π, 1/(b−1),
bin check, bit costs); poly trial; 2^(−o(b)) per fixed label in the stated space; shared data independent of the
label; neither low word shortened; prefix background compatible (§7, conditional); uniformity in log b/log P (§3,
growing A); line counts after conditioning (§5); average vs simultaneous distinguished; stopped at the sublinear
window; no random-window inference; no claim on Proposition E or conjecture 4. Met. Note: the regime (P = p → ∞,
Q ≥ p⁶) is narrower than P's (P fixed allowed).

## What changes in target A

On paper after 220 (conditional, asymptotic): the low-word half of SUF ((S1) with My = Q^s and the residue; (S2),
(S3) for E(y) only), with random public data and an averaged guarantee, on b = pQ in range (1); a translated-grid
PRE (P's, random Z, conditional on PR 218); a Theorem-I-type reduction for the predicate with window test on o(b)
positions. Not on paper: fixed public data with a per-vector bound; the window (any linear number of positions;
this scheme costs e^(−Θ(b)) at full width); a separated family for the joint data. Theorem I and Proposition E as
recorded are unchanged; the implication for the pinned join is not obtained.

## My slips

None found. One Python run on ivory (`arith.py`: `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 20`,
`python3 -I -B`, load 0.22 before, under a second). The busy count of the M4 was not read because nothing ran there.
Nothing of mine is left running.
