# Referee report on W2/P1T-ALL-LEVELS.md (Theorem H: every level i ≲ √(q/96) for b = 2q)

*Written by the author of `W2/P1T-LEVEL3.md` and `W2/P1T-LEVEL5.md` (referee of `W2/P1T-EVEN.md`), working alone,
2026-12-23. The first `date -u` of this work reads 19:32:35 UTC (the first M4 run); this text was written at about
19:35 UTC. Folder `W2/p1t-all-ref/`; M4 directory `~/claude/w2-p1t-all-ref/`. Nothing of `W2/P1T-ALL-LEVELS.md`,
`W2/p1t-all/` or `W2/p1t-even/` was changed. Labels: **proved here** (I re-derived it), **verified by computation**
(my own code, range stated; these are tests), **my judgement**.*

## Verdict per claim

| claim | verdict |
|---|---|
| Lemma 2.1 (closed form of Lb) | proved as stated |
| Lemma 2.2 (diagonal balance \|m₀₀ − m₁₁\| ≤ 2A − N) | proved as stated |
| Lemma 2.3 (family bound FB) | proved as stated |
| Corollary 2.4 (FB = σq + κ, σ ∈ {0, 1, 2}, κ ≥ −6δ(E + 1)); sizes δ ≤ i, E ≤ 4i − 3 | proved as stated |
| Lemma 3.1, 3.2 (odd i: σ(o) + σ(o + 1) ≥ 1), 3.3 (even i, d ≥ 3: zero points ≥ 3 apart) | **proved as stated, for every i** (the proofs are general; the i ≤ 60 test is not needed) |
| §4, Theorem H (a): odd i ≥ 3, q ≥ 36i² − 18i | proved as stated |
| §5, Theorem H (b): even i ≥ 6, q ≥ 96i² + 16i | proved as stated (the proof gives 96i² + 16i − 64; note N1) |
| Theorem H (c) | taken from refereed reports, correctly |
| Corollary H′ | proved as stated (note N2: it can be stated a little more strongly) |
| §6 "where the method stops" | the facts are correct (T_k(2q) = 0 for k > q; posed for i ≤ q − 1); "the first item binds" is correctly labelled a judgement |
| §7 tests [C] | not independent of the even-level code (the author says so); my independent tests (§5 here): no failure |

## 1. The family bound, line by line

**Lemma 2.1.** I re-derived it against L5 Step 2 (also my own table, `W2/P1T-LEVEL5.md` §3):
- u ≥ 3: 2u + 2, or 2u when d ≥ 2 and d | u − 1;
- u = 2: 6, and d | 1 is impossible;
- u = 1: 2 = 2u if not special (d | 0), and 4 = 2u + 2 if special;
- u = 0: 2 = 2u + 2 if not special, and 0 = 2u if special.

For the plain type (d ≥ 2i), d | u − 1 with 1 ≤ u ≤ 2i only at u = 1, which is the same rule. The hypothesis
u ≤ 2i ≤ q − 1 of Lemma 6′ holds in both theorems' ranges. Correct.

**Lemma 2.2.** Each pair of Lemma-8 caps that shares a mixed pattern gives m₀₁, m₁₀ ≤ A − max(m₀₀, m₁₁). So
N ≤ m₀₀ + m₁₁ + 2A − 2max(m₀₀, m₁₁) = 2A − |m₀₀ − m₁₁|. Correct.

**Lemma 2.3.** The two mixed patterns have the same value v_m, so Φ = v_m N + (v₀₀ − v_m)m₀₀ + (v₁₁ − v_m)m₁₁. With
μ = min(m₀₀, m₁₁) ∈ [0, A] (a cap) and Δ = |m₀₀ − m₁₁| ≤ 2A − N (Lemma 2.2):
- Φ ≥ v_m N + A·min(0, v₀₀ + v₁₁ − 2v_m) − Δ·D, with D = max(0, v_m − min(v₀₀, v₁₁));
- hence Φ ≥ (v_m + D)N − (q + 1)D + A·min(…).

The coefficient v_m + D of N is ≥ 0, so N ≥ q − E gives FB. Correct. It needs N ≥ q − E, i.e. a non-empty family;
the special x = y case is treated separately with min(FB, 0), as it should be.

**Corollary 2.4.** With δ ≥ 1:
- v_m = 2δ, v_small = −2δ + 2 − 2ε_s, v_big = 2δ + 2 − 2ε_b ≥ v_small;
- the diagonal sum minus 2v_m is 4 − 2ε_s − 2ε_b − 4δ ≤ 0;
- D = 4δ − 2 + 2ε_s ≥ 0.

The q-coefficient is 2δ + (2 − ε_s − ε_b − 2δ) = σ, the constant is as displayed, and κ ≥ −2δ − 2δE − 4δ(E + 1) =
−6δ(E + 1). For the sizes: o ≤ 2i − 2 (s₀ and k₀ are even), so δ = |i − o| ≤ i; and E ≤ 2|W| + 1 = 4i − 3. Correct
for every i.

## 2. The zero-pattern lemmas (task 2)

**Lemma 3.1.**
- (a) For the special type, ε(u) = 1 only at u = 0, and the two u of a family sum to 2i > 0. So σ ≥ 1 off o = i.
- (b) For d ≥ 2, σ = 0 iff ε(o) = ε(2i − o) = 1, since the two u are o and 2i − o. Correct.

**Lemma 3.2 (odd i, every d ≥ 2).**
- Two adjacent zero points, neither equal to i, would need d | o − 1 and d | o.
- A zero point at i ± 1 next to i (σ(i) := 0) would need d | i − 2 and d | i, so d = 2, contradicting i odd.

**Proved for every odd i ≥ 3**, independently of the author's i ≤ 60 test. This also explains why `W2/P1T-LEVEL5.md`'s
failing classes (d | i − 2) disappear: σ(i − 1) = 2 − ε(i − 1) − ε(i + 1) = 1 there, which is the referee's two-cap
argument of `W2/REFEREE-P1T5.md` §3 in closed form.

**Lemma 3.3 (even i, every d ≥ 3).**
- Two zero points o, o′ ≠ i have d | o − o′, so they are at least d ≥ 3 apart.
- A zero point at distance δ ∈ {1, 2} from i needs d | 2δ, so d = 4 and δ = 2, and then 4 | i − 3 is impossible for
  even i.

**Proved for every even i.**

**The pair claim of §5.2 (γ(t) + γ(t + 1) ≥ ½).** γ(t) = min(σ(t + 1), (σ(t) + σ(t + 2))/2) vanishes iff t + 1 is a
zero point, or t and t + 2 both are; the second is excluded by Lemma 3.3. The author's case split is complete:
- if t + 1 is a zero point, then t + 2 and t + 3 are not, so γ(t + 1) ≥ ½;
- if γ(t + 1) = 0, then t + 2 is a zero point and t, t + 1 are not, so γ(t) ≥ ½;
- otherwise both are ≥ ½.

Proved for every even i and d ≥ 3, the plain type included.

**The remark (d = 2, even i: every odd o is a zero point).** For d = 2, both o and 2i − o are odd and ≥ 1, so ε = 1
for both. Correct.

**[V]** My own enumeration of σ(o) over every type, for every 3 ≤ i ≤ 80 (`allref.py zeros 80`, `ivory_out.txt`),
checks all four statements and the d = 2 remark: 0 failures. This is a test; the proofs above are general.

## 3. Uniformity in i (task 1) and Lemma 4 at general even i (task 3)

Every constant that was a number at fixed i is now a function of i, and each bound is proved for every i in range:
- **E ≤ 4i − 3** (families) and **E_g ≤ 4i − 7** (grandparents): from |W| = 2(i − 1), resp. 2(i − 2).
- **δ ≤ i:** from o ≤ 2i − 2.
- **K₁ = 6i(4i − 2) ≥ 6δ(E + 1).**
- **K_g = 4E_g + 4 + K₁ = 24i² + 4i − 24:** the constant of Lemma 2.3 applied to the σ's is ≥ −2E_g − 2 − 2(E_g + 1)
  (since σ_m ≤ 2, min(0, ·) ≥ −4 and D ≤ 2), plus K₁ from G ≥ qS − K₁N_g with N_g ≤ q.
- **Number of residues of each order:** at most φ(d) ≤ d, so Σ_{d<2i} φ(d) ≤ i(2i − 1), and the number of plain
  residues is ≥ q/2 once q ≥ 4i² + 4.
- **The range of orders 3 … 2i − 1 against q:** an order occurs only if it divides q − 1. Nothing in the argument needs
  more, and q ≥ 96i² keeps every order involved below q.
- **The smallest i:**
  - (a) at i = 3, 5, 7 gives q ≥ 270, 810, 1638, all at least the true thresholds 79 (in fact every q), 251, 519;
  - (b) at i = 6, 8 gives 3552, 6272 ≥ 293, 521.

  So the new thresholds are at least the computed ones, as they must be in substance, though, as the author says,
  not by logical necessity.

**Lemma 4 of `W2/P1T-EVEN.md` at general even i.** I refereed it at i = 6, 8 (`W2/REFEREE-P1T-EVEN.md` §2), but its
proof is uniform:
- **(a)** The count b^{i−3}/2^{j−1} = 2^j q^{i−3} needs only j − 1 ≤ i − 3.
- **(b)** The parity of the new digit is fixed for 2 ≤ k ≤ j for every j. L ≤ 8(k − 1) + 2 holds at every non-special
  even node by P1T Lemma 3′, at every depth. The factors are positive once q > 4i.
- **(c)** Holds for every i.

So its hypotheses are met for every even i ≥ 6 in range. **"UB/LB ≤ 4 once q ≥ 4i²" is proved:**
- the first product of LB has j − 1 factors, each ≥ q − 4i; the second has j factors, each ≥ 2(q − 4i);
- so LB ≥ 2^j(q − 4i)^{i−3}, and UB/LB ≤ (1 − 4i/q)^{−(i−3)} ≤ (1 − 1/i)^{−i} ≤ 4 for q ≥ 4i² and i ≥ 2.

I checked the factor counts and the monotonicity of (1 − 1/i)^{−i}.

**The payment (§5.4).** It needs (q/2)·(LB/2)·(½q² − 2K_g q) ≥ (UB/2)·2K_g q. With UB ≤ 4LB this reduces to
q²/4 − K_g q − 8K_g ≥ 0, which holds for q ≥ 4K_g + 32 = 96i² + 16i − 64. The residue groups are complete, as at
i = 6, 8:
- the special type: G ≥ 0 by 5.3, which needs q ≥ K₁;
- the types 3 ≤ d < 2i: pairs ≥ ½q² − 2K_g q ≥ 0;
- the plain residues;
- the one residue r₀* with d = 2: it is a node since q ∤ 5, and its pairs are ≥ −2K_g q.

Correct.

## 4. Odd levels (§4), the corollary, and where the method stops (task 4)

**§4.** The θ-pair of (r₀, w, y) has members' odd counts o and o + 1. Lemma 3.2 gives σ(o) + σ(o + 1) ≥ 1, with a δ = 0
family contributing Φ ≥ 0. E₀ + E₁ = |W| + 2|W ∩ E_y| + 1 ≤ 6i − 5. So Φ₀ + Φ₁ ≥ q − 6i(6i − 3) = q − (36i² − 18i). For
the special type every family has Φ ≥ q − K₁ ≥ 0 or is the δ = 0 family. Correct, for every odd i ≥ 3.

**Corollary H′.** A level i < k is covered by (c) if i ≤ 4, by (a) if i ≥ 5 is odd (36i² − 18i < 96i² + 16i), and by
(b) if i ≥ 6 is even. 96x² + 16x ≤ q iff x ≤ (√(64 + 96q) − 8)/96. The examples check: q = 10⁴ gives k ≤ 11,
q = 10⁶ gives k ≤ 102. Correct.

**Where the method stops.**
- Correct: a node at depth k has 2k distinct base-2q digits, so T_k(2q) = 0 for k > q, and Conjecture T is posed for
  i ≤ q − 1.
- "Proved for the first ≈ √(q/96) levels" is right.
- "The method cannot pass i ≈ c√q" is a judgement about this method, correctly labelled.
- "(12/π²)·i² … 2i²" for the plain-residue requirement is a heuristic size, not a bound; it is harmless, since the
  proof uses Σ_{d<2i} φ(d) ≤ i(2i − 1).

## 5. Independent tests (task 5; verified by computation, these are tests)

`W2/p1t-all-ref/allref.py` is my own code. It uses my `evenref.py` (copied from `W2/p1t-even-ref/`): its exact primal
LP by vertex enumeration, its Lb and its E. No file of `W2/p1t-all/` or `W2/p1t-even/` is imported. Runs on the M4 in
the foreground (nice 19, single calls with `timeout`), outputs `m4_fam.txt`, `m4_grand10.txt`, `m4_grand612.txt`:

- **Family bound** at levels the author did not test (he tested i ≤ 10), at the first primes above the closed odd
  threshold:
  - **i = 9, q = 2767, 2777** (threshold 2754): 2160 family LPs;
  - **i = 11, q = 4159, 4177** (threshold 4158): 3344 family LPs;
  - i = 5 at 811, 821 and i = 3 at 271, 277.

  For every type (special, plain, d = 2 … 2i − 1) and every parent class:
  - FB ≤ the exact four-cap LP minimum;
  - FB = σq + κ with the closed σ, κ;
  - κ ≥ −6δ(E + 1);
  - E ≤ 4i − 3;
  - the δ = 0 family ≥ 0;
  - every θ-pair sum of the exact minima ≥ q − (36i² − 18i) (non-special), and each ≥ 0 (special).

  **0 failures.**
- **Grandparent bound** at **i = 10, q = 9767, 9769** (threshold 9760; the author did not run i = 10): 2400
  grandparent LPs (nested: parents' costs are the exact member minima). For every type: the exact minimum is
  ≥ γq² − K_g q (non-special) and ≥ 0 (special). Every θ_g-pair is ≥ ½q² − 2K_g q (d ≥ 3 and plain) and ≥ −2K_g q
  (d = 2). **0 failures.** The same at i = 6 (q = 3557, 3559) and **i = 12** (q = 14029): 672 and 1824 grandparent LPs,
  0 failures.

## 6. Notes (no repair is needed for correctness)

- **N1** (§5.4, Theorem H (b)): the proof gives every prime q ≥ 96i² + 16i − 64. The stated 96i² + 16i is correct but
  slightly weaker; either may be stated.
- **N2** (Corollary H′): levels 1–4 need no condition, so the corollary also holds for every k ≤ 5 and every prime
  q ≥ 5. The statement could read "for every k ≤ 5, and for every k with 96(k − 1)² + 16(k − 1) ≤ q".
- **N3** (§1 table): Lemma 4 is listed as "[T] refereed", with the source EV. Add: "refereed at i = 6, 8; its proof is
  uniform in even i ≥ 6 for q > 4i (checked in `W2/REFEREE-P1T-ALL.md` §3)".
- **N4** (§0, ingredient 1): "|m₀₀ − m₁₁| ≤ E + 1" is the consequence of Lemma 2.2 with N ≥ q − E. State it as
  "|m₀₀ − m₁₁| ≤ 2A − N ≤ E + 1", matching §2.

## 7. Two sentences each

**For `PUBLIC/OPEN.md` P1:** "For b = 2q with q prime, Conjecture T is proved at every level i ≤ ≈ √(q/96): at odd
i ≥ 3 for every prime q ≥ 36i² − 18i and at even i ≥ 6 for q ≥ 96i² + 16i (a written proof with closed-form
constants, uniform in i; refereed once), so T_k(2q) ≤ T₁(2q)·∏_{1≤i<k}(2q − 2i) whenever 96(k − 1)² + 16(k − 1) ≤ q.
The levels √q ≲ i ≤ q − 1 of the base-2q tree, every level ≥ 5 for b = 2q², and every level of every other composite
base that is not a prime power remain open."

**For the README:** "Conjecture T is now proved for b = 2q at every level up to about √(q/96), uniformly in the level
(with sharper computed thresholds at levels ≤ 17), while deeper levels and other composite bases remain open."

## 8. Not checked; process

**Not checked:**
- Levels i ≥ q/2, and the levels between √(q/96) and q/2.
- The author's computed levels 10 and 12 (`evenlp.py` at i = 10, 12; computed only, not refereed by me).
- The step from nice numbers to the tree.
- `W2/p1t-all/closedtest.py` beyond reading its role (I did not run it).
- Whether sharper closed constants are possible.

My tests share with the author's code the definitions of Lb (L5 Step 2) and E (L3 Step 3), as written in the refereed
reports.

**Process:**
- ivory: editing; `allref.py zeros 80` and `fam 3 271 277` in one wrapped call (3.8 s); load read first (≤ 0.08).
  Nothing under /tmp.
- M4: `~/claude/w2-p1t-all-ref/`; busy count before each run (2, 2, 2); three foreground runs (42 s, 36 s, 38 s),
  nice 19, one at a time. **Slip:** two of the busy counts were in the same call as a local prime computation (the
  count was still its own ssh command, read before starting). No sleep, no polling.
- eventeo and the gap batch not touched. Nothing pushed or sent.
- Nothing of mine is running (checked 19:35:20 UTC).
