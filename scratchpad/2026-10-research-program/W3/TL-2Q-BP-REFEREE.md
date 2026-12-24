# Referee report on W3/TL-2Q-BP.md

*Independent referee (the referee of `W3/TL-2Q.md` and `W3/TL-2Q-PE.md`, author of Proposition TV), working alone.
Started 11:06:05 UTC 2026-12-24 (`date -u`). Evidence `W3/tl2q-bp-ref/`. Labels: [P] checked here step by step,
[C] computed (program, range), [J] judgement, [L] taken from elsewhere unchecked.*

## State and next step

**Round 2 complete** (11:56:32 UTC, `date -u`): §10 confirms the repairs D1–D6 and referees §§8–9; Theorem P proved as
stated (two harmless numerical slips, D7, D8). Nothing of mine runs anywhere (run2 and run3 ended, markers read once).

*Round 1 state (kept):* (11:11:57 UTC, `date -u`.) **Complete; handed back.** **Still running:** M4 run2 (`~/claude/w3-tl2q-bp-ref/run2.sh`,
`lc2.py` at n = 3), PID 12712, started 11:11:32 UTC; marker `run2.done` absent at 11:11:57 UTC (read once). It only
extends the Lemma C″ tests; no verdict waits on it. Next for whoever resumes: once `run2.done` exists, copy
`lc2_out_n3.txt` into `W3/tl2q-bp-ref/` and replace the "still running" sentence of §5 with its lines.

## Verdict table

| # | statement (line) | verdict |
|---|---|---|
| 1 | Proposition W (l. 113–162) | **proved as stated** [P]. Remark (2)'s restriction to *product* weights on positions r…j − 1 is unnecessary (any [0, 1]-function of those letters alone is admitted), harmless (D6) |
| 2 | Lemma C″ (l. 172–183) | **proved as stated** [P]; small-parameter enumeration in §5 |
| 3 | Proposition U (l. 192–218) | **proved as stated** [P] |
| 4 | Corollary B″ (l. 222–240) | **proved as stated** [P] (given Theorem A, recorded) |
| 4′ | "(B′) implies (B″)" (l. 242–245) | **proved after a notational repair** (D2): PE's (B′) has its own ε ∈ (0, 1/2); the report uses the same letter for ε > 1/2 |
| 5 | model bound exp(−q/(4.2·10⁶)) (l. 247–254) | **proved as stated, given Hoeffding** [P given L] |
| 6 | Theorem A′ (l. 258–278) | **proved as stated** [P]; every constant recomputed (`arith_out.txt`) |
| 7a | lead 1 (i) (l. 52–57) | **proved after a repair** (D3): "Λ is at least the product of these factors" is false as written (the lower-level factors multiply it down); the conclusion survives with the lower factors bounded below |
| 7b | lead 1 (ii) [P factor, J necessity] | factor correct; rest [J], fairly labelled |
| 7c | lead 2: Lipschitz [P]; prefix-weight range [P] | **proved as stated**; the "fails by > 19" arithmetic is [J] and depends on D1 |
| 7d | lead 3 [P part] | **proved** (it is Proposition U); list budget [J], depends on D1 |
| 7e | lead 4 obstruction [P] | **proved as stated** (a statement about τ_l of Lemma C) |
| 7f | lead 5 "a positive-weight moment recursion exists" [P] | **Proposition W part proved**; the weighted one-step relation is asserted, not written (D5) |
| 8 | §5, "why the routes cannot prove (B″)" [J] | **argued, not shown; one stated premise is false** (D1): "any balance notion that Lemma C can use at ε = 3/5 has threshold t ≤ q/50" fails for notions that also bound the parity imbalance |
| 9 | §6 [C] | the T_j of `bal.c` equal my own recounts at b = 22 (all 11 depths), 26 (k ≤ 6) and 34 (k ≤ 5) and the record at 26, k = 7; the balance statistics not recomputed |

**What the report proves.** Unconditionally (with the recorded Theorem A and Proposition TV): Theorem A′, the weak tail
law |T_d/M_d − 1| ≤ 3q^(−1/30) for d ≤ 0.066·b, b ≥ b₀ (ln b₀ ≥ 2,760 and large enough); Proposition W; Lemma C″;
Proposition U; and the reduction: (B″_ε) on b/16 − n″ < j ≤ (1 − ε)q − n″ implies |T_d/M_d − 1| ≤ 4q^(−1/6) for all
d ≤ (1 − ε)q. **Not proved:** (B″), (B′), the weak tail law for 0.066b < d ≤ b/5, and the "cannot close" claims of §5.

**The two sentences asked for.** (B″) at ε = 3/5 is correctly stated as the single hypothesis of Corollary B″ for
d ≤ b/5 — the missing inequality of this route, not shown necessary (and with Theorem A′ it is needed only for
j > 0.066b − n″, a remark the report does not make). It is implied by (B′) for every κ ∈ (0, 1/6) and large b, once
(B′) is read with PE's own parameter ε′ ∈ (0, 1/2) (any ε′, since its range (1 − ε′)q contains (1 − ε)q).

## 1. Proposition W against Theorem R's proof, step by step [P]

- (a) Sign identity: the weights are functions of the letters, fixed once the letters are; G depends on x only (positions
  < r), the w_i on positions r…j − 1, which are digits of W; so Ω(N) = 4^d·E_σ[S⁺_σ(x)φ_σ(W)] with S⁺, φ ∈ [0, 1]. Correct.
- (b) Error: F* = φ_σ − Π*φ_σ is a function of W alone with |F*| ≤ 1 and F̂* zero on the range of Π*; the TV step needs
  (a, C) ↦ |E_zF*(C + (2a, 3a²)z)|² ∈ [0, 1], true; survival count unchanged; Cauchy–Schwarz needs only 0 ≤ S⁺ ≤ 1.
  Correct. **Threshold:** Proposition TV needs only τ(b^r) ≤ b^(m/16), i.e. ln b ≥ 77 at b = 2q; that is the only use of
  TV, so ln b ≥ 77 is enough for Proposition W (an un-normalised inequality). ln b ≥ 2,760 is needed only where the error
  is divided by p_d and compared with b^(−d/300) (`TL-2Q-PE-REFEREE.md` §2.3): Proposition U, Corollary B″, Theorem A′,
  each of which states it.
- (c) Main term: W mod 2^m q^k fixes W mod b^k, hence the letters r…j − 1 and their weights; the upper block is uniform in
  its classes mod 2^n, independently; sign averaging per value of U′ gives ω(v)·g_n(U(v) ∪ A; cl_n(v, s)). Correct.
- Why weights at positions r…j − 1 must be functions of W's letters only (not joint with the letters < r): a joint
  weight would make F depend on x beyond (a, C(x)) and break the TV replacement. Products are not needed (D6).

## 2. Lemma C″, Proposition U, Corollary B″, (B′) ⇒ (B″), the model [P]

- **Lemma C″.** f_min ≥ q − 2j ≥ βq + 2n; F′ ≥ 2εq + 2 ⇒ b²/(F′(F′ − 1)) < ε^(−2), and |θ| ≤ max(1, ε^(−2) − 1) < ε^(−2)
  (ε^(−2) > 1). Tame: factor ≤ q(ι + 2l + 1)/(βq)² ≤ (ι + 2n)/(β²q) ≤ 1/64 + 1/64 (q₁(ε)); Λ ≤ 2^(−5(n−1)) ≤ q^(−2) since
  n − 1 = ⌈0.4log₂ q⌉. Bracket: D ≤ 2d − 2, F′ − 1 = 2q − 2d + 1, D/(F′ − 1) < d/(q − d) ≤ (1 − ε)/ε < 1; bracket < 3.
  Correct; and indeed the parity imbalance enters only through f_min ≥ βq.
- **Proposition U.** The identity ρ_d − ρ_{d−1} = E₁/p_d − E₂/p_{d−1} + R/(b^j p_{d−1}) re-derived; |R| ≤ 3q^(−2)ΣW_v +
  ε^(−2)Σ_wild W_v; ΣW_v = b^j(q_{d−1} − E₂); W_v ≤ 1; p_{d−1}/p_j: 2(n − 1) factors ≥ 1 − 2d/b ≥ ε. Correct, and it
  indeed needs no lower bound on T (both directions).
- **Corollary B″.** x_d ≤ (1 + 3q^(−2))x_{d−1} + 3q^(−2) + ε^(−2n″)q^(−2) + 3b^(−(d−1)/300) from Proposition U and
  ρ_{d−1} ≤ 1 + x_{d−1}; ε^(−2n″) ≤ ε^(−4)q^((4/5)log₂(1/ε)) ≤ 16q^(4/5); the sum gives 16q^(−1/5); the final ≤ 4q^(−1/6)
  needs q^(1/30) ≳ 18, i.e. ln q ≳ 87, far below ln b ≥ 2,760. The lower end j > b/16 − n″ follows from d ≥ ⌊b/16⌋ + 1.
  Correct.
- **(B′) ⇒ (B″).** κ-balanced ⇒ ε-tame (q^(1−κ) ≤ ι_ε and n″ ≤ n_κ for large q) — correct. **D2:** (B′) is PE's statement
  with a parameter ε′ ∈ (0, 1/2) (PE §4); writing "q^(−2−2log₂(1/ε)) ≤ q^(−2)" with the ε ∈ (1/2, 1) of this report mixes
  the two. Repair: "(B′) with any ε′ ∈ (0, 1/2) gives (B″_ε), because (1 − ε′)q ≥ (1 − ε)q and q^(−2−2log₂(1/ε′)) ≤ q^(−2)".
  (Remark for the record: PE itself took ε = 3/5 for d ≤ b/5 although its Theorem B fixes ε ∈ (0, 1/2); I checked that
  Theorem B's proof uses only ε ∈ (0, 1), so this was harmless; I missed it in my PE report.)
- **The model.** imb ≤ 2^(h−2) + max_s Z_s(U) (triangle inequality, signs chosen per class); |EZ_s| ≤ 2^(h−2); Hoeffding
  without replacement, range 2, sample 2j: exp(−2t²/(2j·4)) = exp(−t²/(4j)); union over ≤ 2n″·2^(2^(n″−2)) patterns with
  2^(n″−2) ≤ q^(0.4); (q/1600)²/(1.6q) = q/4.096·10⁶. Correct given Hoeffding [L].

## 3. Theorem A′ and 0.066 [P]

Recomputed (`arith.py`): (2 − √3)/4 = 0.066987; z = 0.264: z/(1 − z)² = 0.48736 = 0.264/0.541696; 1/(8·0.264) = 0.47348;
e^(2·0.47348) = 2.5779, 0.48736^(−3) = 8.6388, product 22.27; log₂ 0.48736 = −1.03695; bracket 0.3273 < 0.33;
22.27·0.33 = 7.35; 0.132·7.35 = 0.970; 1.72·0.971 = 1.670; 0.0368 > 1/30. The chain (2j ≤ 0.264q − 2n, I + 2l + 1 <
0.264q + 2^(n−l−2), f_min − 2l − 1 > 0.736q, 2^n ≤ q/2, n − 1 ≥ log₂ q − 3) is right. Theorem A′ holds; 0.066 < 0.06699 is
the worst-case method's limit, as PE §3 already said.

## 4. §1 and §5

- **D3 (lead 1 (i), l. 54–56).** "the BOUND Λ of Lemma C is at least the product of these factors" — Λ is the product of
  all n − 1 factors, and the ≤ log₂ b + 1 lower ones can be < 1. Repair: each factor is ≥ f_max(2l + 1)/f_min² ≥ 1/q, so the
  lower levels cost at most q^(−log₂ b − 1) = exp(−O(log² b)), and Λ ≥ exp(Ω(q^κ) − O(log² b)): the conclusion stands.
- Lead 2 Lipschitz ±2(j − j₀): correct. Prefix weight needs r = d − ⌊d/6⌋ ≥ j₀: correct; d ≥ 1.2j₀ exceeds the windows
  (0.2j₀ ≥ q/40 for j₀ ≥ b/16). Correct.
- Lead 4 obstruction: τ_l moves x_l to the other half of its class mod 2^(n−l), so a weight on classes mod 2^h survives
  only the levels n − l ≥ h + 1. Correct.
- **D5 (lead 5, l. 103–107).** "with Lemma C and the algebra of Proposition U the weighted count satisfies the one-step
  relation with error …": plausible (G is a per-node weight and factors out of Lemma C), but the weighted relation needs
  Proposition W at (d, n) and (d − 1, n − 1) with the same prefix weight, i.e. j₀ ≤ (d − 1) − ⌊(d − 1)/6⌋, and its own
  normalisation; not written. Label [J] or write it.
- **D1 (§5, l. 288–290; used in §1 leads 2, 3, 5 and in §0 "cannot prove").** The premise "any balance notion that Lemma C
  can use at ε = 3/5 has threshold t ≤ q/50" uses f_min ≥ βq = q/5, the worst case over parities. A notion that also bounds
  the parity imbalance has f_min ≈ q − j − |u₀ − u₁|/2 ≥ 0.5q and allows linear thresholds of a much larger size:
  **counterexample** [P, `arith.py`]: |u₀ − u₁| ≤ 0.2q and I_h ≤ 0.17q give every factor of Λ ≤ 0.476 < 1/2 for every
  j ≤ 0.4q, with (the report's generous) gains t²/σ² of 0.12q (classes) and 0.083q (parity), not ≤ 0.0037q. With these
  numbers lead 2's grid comparison (loss 0.072q) and lead 3's budget (N_avail/N_need ≈ 0.43/K instead of < 10⁻²) are no
  longer decided by the stated arithmetic (with the honest Chernoff exponent t²/(2σ²) the grid still loses, 0.06q and
  0.042q against 0.072q, but that is a different and closer comparison). So §5 shows only that the routes fail **for
  parity-free notions such as ε-tame**; for (B″) itself one may run the induction with a stronger intermediate notion.
  Repair: restrict §5's claims to parity-free notions, or redo the arithmetic with f_min as a function of the parity
  bound. Every "cannot close" in §5 is argued, not shown (it is labelled [J], correctly; the arithmetic inside is exact
  except this premise). Other numbers of §5 check: 0.0722q, 0.0037q, ratio 19.7, 0.0194/K, 7.5·10⁻⁶/K, σ² ∈
  [0.109q, 0.25q].

## 5. What I checked by computation

- `arith.py` → `arith_out.txt` (ivory, under a second): every constant of §3.3, §4 and §5 and the counterexample of D1.
  (One printed line of mine, "sum … in units of q: 0.144", is a misprint of my script; the right value
  (0.4² − 0.125²)q/2 = 0.0722q is the report's.)
- **Lemma C″ at small parameters** (`lc2.py`, built on my own Lemma C checker `lc.py` from the PE referee round; M4).
  For d < q/2 I take ε := 1 − d/q (the largest allowed), n ∈ {2, 3}, j = d − n, |U| = 2j, U random or adversarial (one
  parity filled as far as f_min ≥ βq + 2n allows — the case Lemma C″ says is harmless — and U led by a class mod 4), every
  class c. Checked per case: Lemma C itself (θ against Λ·bracket, the involutions at n = 2, formula (2.1)), bracket < 3,
  |θ| < ε^(−2), f_min ≥ βq + 2n, and each factor of Λ ≤ q(I_{n−l} + 2l + 1)/(βq)². Results, 0 failures:
  b = 26, n = 2, d = 6 (ε = 0.538): 640 cases, max bracket 1.667, max |θ| 1.200 (< ε^(−2) = 3.45);
  b = 34, n = 2, d = 8: 640 cases, max bracket 1.916, max |θ| 1.211 (< 3.57); b = 38, n = 2, d = 9: 480 cases, max bracket
  2.009, max |θ| 1.078 (< 3.61) (`lc2_out_n2.txt`). At n = 3 (b = 34, d = 8, 12 sets; b = 38, d = 9, 6 sets; every class; G₃ via completions) run2 was still running when I handed back (marker not present at 11:11:57 UTC); its output will be `~/claude/w3-tl2q-bp-ref/lc2_out_n3.txt`.
  The tame bound |θ| < 3q^(−2) itself cannot be tested at small q (it needs 2n″ ≤ β²q/64, q ≳ 10⁴ at ε = 3/5); what is
  tested is every inequality it is built from.
- §6's T_j against my `rc.c` counts of the first round (b = 22 all depths, 26 to 6, 34 to 5) and the record (26, k = 7):
  equal.

## 6. Defects, by weight

1. **D1** §5 premise "t ≤ q/50 for any balance notion" false (counterexample above); §5's conclusions hold only for
   parity-free notions; §0's "§5 shows … why the routes … cannot prove it" overstated.
2. **D2** (B′) ⇒ (B″): the ε of (B′) (PE, ε′ ∈ (0, 1/2)) and the ε of (B″) (∈ (1/2, 1)) are the same letter; repair as in §2.
3. **D3** lead 1 (i): "Λ at least the product of these factors"; repair as in §4.
4. **D4** Corollary B″/§7: with Theorem A′ the hypothesis (B″) is needed only for j > 0.066b − n″ (start the induction at
   ⌊0.066b⌋ with x ≤ 3q^(−1/30); the result then is 4q^(−1/30)), a trade the report could state; not an error.
5. **D5** lead 5: weighted one-step relation asserted, not written.
6. **D6** Proposition W remark (2): "only as a product of one-letter weights" is more restrictive than the proof needs.

No error in Proposition W, Lemma C″, Proposition U, Corollary B″, the model bound or Theorem A′.

## 7. Not covered

§6's balance statistics (I_2, I_3, |u₀ − u₁| against the Monte-Carlo model, the descendant ratios) were not recomputed;
the [J] parts of §1 (lead 1 (ii) necessity, lead 4's second coupling) beyond reading; Hoeffding's inequality itself [L];
an explicit b₀ for Theorem A′ and Corollary B″ beyond "ln b ≥ 2,760 and large enough"; whether a parity-controlled notion
actually makes any route of §5 close (my counterexample only removes the stated obstruction).

## 8. My leads (leads, not results)

- **L-a [J].** Run Corollary B″'s induction with a parity-controlled intermediate notion (|u₀ − u₁| ≤ c₁q, I_h ≤ c₂q with
  Λ-factor < 1/2): the Chernoff room is then linear in q with a constant ~0.04–0.1 instead of 3.6·10⁻⁶, and the list-tilt
  budget of §5 (1) is of order 1 instead of 10⁻⁵. Whether the parity imbalance itself can be controlled along the tree is
  the new question: §6's data show it slightly heavier-tailed than the model (twice the model's 99.9 % share at b = 26).
- **L-b [J].** Proposition U is additive and two-sided; an analogous additive relation for the count of wild nodes
  itself (T_j^wild as a weighted tree count via Proposition W with a prefix indicator of wild ancestors at depth ≤ r)
  would turn (B″) into a statement about a linear recursion with one bad coefficient; the obstacle is that wildness at
  depth j is not a product weight on the letters r…j − 1 (D6 shows any function of those letters alone is admissible,
  which helps for the class counts of the last block).

## 9. Hygiene

ivory: editing, `arith.py` (load 0.07 read in the same call), one 20-second-limited smoke test of `lc2.py` that the
timeout stopped at 20 s (load 0.08) — longer than "a few seconds"; all under `nice -n 19 ionice -c3`,
`ulimit -v 1500000`, `timeout`. M4 (`~/claude/w3-tl2q-bp-ref/`, `nice -n 19`, `nohup`, busy count 0 read in a call of
its own before each start): run1, PID 12620 (child 12621), started 11:09:55 UTC; I read its folder at 11:11:01 and its
output at 11:11:08 (no marker yet), then stopped it at 11:11:16 UTC (`kill` of those two PIDs; gone at 11:11:20) because
its n = 3 part counted G₃ directly and would have taken hours; its n = 2 part had finished (`lc2_out_n2.txt`). run2,
PID 12712, started 11:11:32 UTC. Nothing under /tmp or /dev/shm; eventeo not used.
**Slips:** (i) the 20-second smoke test on ivory; (ii) reading run1's output while it ran (once, which led to the stop).

## 10. Round 2: confirmation of the repairs, and the referee of §§8–9

*Read the report as of its State line of 11:50 UTC (756 lines) from 11:51:55 UTC (`date -u`); the before-repairs copy
`W3/tl2q-bp/TL-2Q-BP.before-repairs.md` was diffed against it.*

**Round 1 run2 (Lemma C″ at n = 3):** marker `run2.done` read once at 11:51:55 UTC; output copied to
`W3/tl2q-bp-ref/lc2_out_n3.txt`: b = 34, n = 3, d = 8: 768 cases, 0 failures, max bracket 1.916, max |θ| 0.053;
b = 38, n = 3, d = 9: 384 cases, 0 failures, max bracket 2.009, max |θ| 0.151 (ε^(−2) ≈ 3.6). This replaces the "still
running" sentence of §5.

### 10.1 The repairs

| defect | status |
|---|---|
| D1 | **repaired**: §0, §1 (leads 2, 3, 5), §5 (heading, a new opening paragraph naming the error, the premise restricted to parity-free notions, (1)–(3), the closing paragraph), §7; parity-controlled notions are moved to §8 |
| D2 | **repaired** (ε′ ∈ (0, 1/2) for PE's (B′), ε ∈ (1/2, 1) for (B″); range inclusion via (1 − ε′)q ≥ (1 − ε)q) |
| D3 | **repaired** (each lower factor ≥ f_max(2l + 1)/f_min² ≥ 1/q, at most ⌈log₂ b⌉ of them) |
| D4 | **repaired** (Remark (D4): start at ⌊0.066b⌋, result 4q^(−1/30)); the remark is correct |
| D5 | **repaired** (marked [J, NOT WRITTEN], with the right range (d − 1) − ⌊(d − 1)/6⌋ ≥ j₀) |
| D6 | **repaired**, and extended: any [0, 1]-function of the letters r…j − 1, and any [0, 1]-function H of the top block (g_n^H). The extension is correct: H is a function of W, so it can sit inside φ_σ, and step (c) gives q^(−2n)·Σ H over the pairs |

### 10.2 Verdicts on §8 and §9

| statement | verdict |
|---|---|
| Lemma C♮ | **proved as stated** [P] (f_max ≤ (1 − y + a/2)q, f_min − 2l − 1 ≥ gq, I_h + 2l + 1 ≤ J_h q + 2n, D ≤ aq + 2n) |
| Corollary C♮1 | **proved as stated** [P] (monotone in y for y < 1/2; ∏(1 + 2^(h−2)/(qa/2)) ≤ e^(1/(8a)); n − 1 ≥ log₂ q − 5; B♮ ≤ 2.2) |
| Corollary C♮2 | **proved as stated** [P] (the h = 2, 3 factors 1.76q^(−0.3), the factor 0.71847 = 0.61·0.41/0.59² at y = 0.4, 0.71847^(−7) = 10.12, product ≈ 36.7q^(−1.077)) |
| Proposition U♮ | **proved as stated** [P] (Proposition U's proof with 𝒩, η*, ε̂) |
| Corollary B^par | **proved as stated** [P] |
| Corollary B‴ | **proved as stated** [P] (ε̂ = 3/5, q^(1.474)·q^(−3) = q^(−1.526) per step) |
| model bounds of §8.2 | **proved, given Hoeffding** [P given L] (exp(−a²q/(4y)) with E(u₀ − u₁) = 0) |
| Lemma C^ω | **proved as stated** [P] (the four-term decomposition in (ε₂, ε₃); τ keeps H since exchanged letters share their parity; the weighted Fix ratio Λ·r^(2(n−1))) |
| observation (d), top-letter formula | **proved as stated** [P] (exact mean 1 + [(s_C + s_C′)(cosh τ − 1) + (s_C − s_C′)sinh τ]/f_π) |
| §8.4 (i)–(iv) | [J] with arithmetic; the arithmetic I recomputed checks (44.86·t²/(2^h K), K = 2.474, ≤ 4.5t², t ≥ 0.47, 1.75·0.47 = 0.82; dy_eff/d(−y) ≥ ln 2/(2L_e)); each "fails" is a consequence of the stated accounting, not a proof that no route closes — correctly labelled [J] |
| Lemma P1 (a), (b), (c) | **proved as stated** [P] (§10.3) and **checked by my own enumeration** [C] (§10.5) |
| Consequences (i)–(iii) of P1 | **proved as stated** [P] |
| Proposition P2 (P2.1), (P2.2), lower tail | **proved as stated** [P] (§10.3); enumeration [C] §10.5 |
| Facts (monotonicity of F, F_κ; p_j ≥ e^(−2qh(j/q))) | **proved as stated** [P] |
| Proposition P3 | **proved as stated** [P]; the constant could be 4e^(2λ+1) (the report's 4e^(2λ+2) is larger, harmless) |
| Theorem P | **proved as stated** [P], given the recorded Theorem A′/Theorem A/Proposition TV, with two numerical slips that do not affect it (D7, D8) |
| "the method reaches every c < 0.0901" [C] | P2.1 route: my recomputation gives y₁* = 0.17566 (c = 0.0878), as the report says; the F_κ route (0.18033, c = 0.0901) I did not recompute |
| §9.5 | [J] leads only, correctly labelled |

**Theorem P in one sentence:** Theorem P is proved as stated — |T_d(2q)/M_d(2q) − 1| ≤ 4q^(−0.0158) for every
1 ≤ d ≤ 0.17q = 0.085b once ln b ≥ 2,760 — resting on Theorem A′ (hence Theorem A, Theorem R′ and Proposition TV,
all refereed) and on Lemma P1, Propositions P2, P3, Corollary C♮1, Proposition U♮ and Corollary B^par, each checked here.
**New in kind:** yes — it is the first range in this line beyond the worst-case limit (2 − √3)/4·b, and it gets there by
bounding the number of parity-unbalanced nodes through a large-deviation count over all residues (the digit parities
of N², N³ form a nearly fair chain given the 2-adic part, Lemma P1), not by a bound valid for every letter set.

### 10.3 Lemma P1 and Proposition P2, line by line [P]

- **Digit recursion (a).** X − X_(<i) ≡ d_i b^i (mod b^(i+1)); mod 2^(i+1) (i + 1 ≤ j): t − X_(<i) ≡ d_i·2^i q^i, so t − X_(<i)
  ≡ 0 (mod 2^i) and its bit i is d_i mod 2 (q odd). Measurability: π_i is a function of μ (through t) and the prefix.
- **Uniformity (b).** ρ ↦ ρ^e is a homomorphism of (ℤ/q^j)^×, so Y = ρ^e is uniform on its image; the image is the full
  preimage R of R₁ = {r^e mod q} (Hensel: e·x^(e−1) is a unit mod q since q ≥ 5 ∤ e and x is a unit); for i ≥ 1 the q
  lifts of Y mod q^i are all in R, equally weighted. X mod b^i ↔ (t mod 2^i, Y mod q^i) with t fixed, so 𝒢_i = σ(Y mod q^i).
  d_i ≡ 2^(−i)(Y − X_(<i))/q^i (mod q) is a bijection from the lifts onto ℤ/q; with the parity fixed by (a), d_i is
  uniform on the q letters of parity π_i (the letter 0 is just one of them). At i = 0 this fails (d_0 mod q is uniform
  on R₁ only), as the report says; my mutation test confirms it (§10.5).
- **(c).** C := (t − X_(<i−1) − π_(i−1)b^(i−1)) mod 2^(i+1) is 𝒢_(i−1)-measurable; d_(i−1)b^(i−1) = π_(i−1)b^(i−1) + k_(i−1)2^i q^(i−1);
  t − X_(<i) ≡ 0 mod 2^i gives C = 2^iβ_i, and bit i of t − X_(<i) is β_i ⊕ (k_(i−1) mod 2). (q + 1)/2 of the q values of k are
  even. Correct.
- **Even μ, units, nodes.** Nothing depends on the parity of μ (t = μ^e mod 2^j, any value). Only units ρ are used, and
  a node has q ∤ N (if q | N then N² ≡ N³ mod q and mod 2, so digit 0 of N² and N³ coincide). Correct.
- **P2.1.** Given 𝒢_i (1 ≤ i ≤ j − 2), Z_(i+1) = ±(−1)^(k_i mod 2) with a 𝒢_i-measurable sign, k_i uniform; n₊ ∈ {(q ± 1)/2};
  E[e^(λZ) | 𝒢_i] ≤ ((q + 1)e^λ + (q − 1)e^(−λ))/(2q) = cosh λ + sinh λ/q = m(λ) (λ ≥ 0). Supermartingale over the j − 2
  increments Z_2, …, Z_(j−1); |Z_0 + Z_1| ≤ 2. Correct, exponent j − 2 right.
- **P2.2.** c_i is 𝒢_i-measurable; A_i fails iff k_i ∈ K, |K| = c_i ≤ j − 1 ≤ (q − 1)/2 ≤ q − n₊, so the worst case removes
  only −λ terms: ≤ m − c_i e^(−λ)/q ≤ m(1 − κ_q c_i/q) (m ≤ cosh λ(1 + 1/q)). W_i (Z_2…Z_(i+1), A_1…A_i) is a
  supermartingale; on the event, Σ_(i=1)^(j−2) c_i ≥ (j² + S²)/4 − j/2 − (j − 1) ≥ (j² + s²)/4 − 3j/2 (c_0 = 0, c_(j−1) ≤ j − 1,
  S ≥ s ≥ 0). Correct. Lower tail: the same with n₋. Correct.
- **P3.** Split |S₂ + S₃| > aq ⇒ |S₂| > aq/2 or |S₃| > aq/2; count over all residues (μ, ρ unit) ≤ b^j·max_μ P_μ; two
  tails, two exponents: 4b^j m^(j−2)e^(−λ(aq/2−2)); (j − 2)ln m ≤ qy ln cosh λ + 1; M_j ≥ b^j e^(−2qh(y)) (left Riemann
  sums of the decreasing ln(1 − x)); F decreasing in y (dF/dy = −ln cosh λ + 2ln(1 − y) < 0). Correct.

### 10.4 Theorem P: the numbers and the chain

- **Numbers** (`tp.py` → `tp_out.txt`): φ = 0.489180 ✓; δ₁ = 0.031564 ✓; cosh 0.721 = 1.271377 (report 1.271345),
  0.17·ln cosh = 0.040817 (report 0.040813), **F(0.17, 0.21, 0.721) = 0.004195** (report 0.004200) — D7; λ = 0.721 is the
  optimum; 4e^(2λ+2) = 125.0 ≤ 126 ✓; exponent 2 + 2log₂(1/0.83) = 2.5376 ✓; the room 125·e^(−0.004195q) ≤ q^(−2.5376) holds
  for every q ≥ 6,458 ✓ (the report's "ln q ≥ 10" suffices). C₁ = 388.4 ≤ 400 ✓. **D8:** δ₃ = δ₁/2 = 0.015782, written
  0.0158; the stated bound 4q^(−0.0158) is still true because the proof has room (|ρ − 1| ≤ (3 + C₁)(1 + o(1))q^(−δ₁),
  ≤ 4q^(−0.0158) once q^(0.0158) ≥ 98, ln q ≥ 291).
- **The chain.** Theorem A′ gives x ≤ 3q^(−1/30) up to d₀′ = ⌊0.066b⌋. For d₀′ < d ≤ 0.17q: n = ⌊log₂ q⌋ − 3; Theorem R′
  needs d ≥ 12n + 6 and n ≤ m − 1 with m = ⌊d/6⌋ ≥ ⌊0.066b/6⌋ ≈ 0.022b ≫ log₂ q ✓; Lemma C♮ needs 2^n ≤ q/8 ✓; the depths
  where (P_par) is used are j = d − n ∈ (⌊0.066b⌋ − n, 0.17q − n] ⊂ [3, 0.17q], where Proposition P3 gives it with room ✓;
  ε̂ = 1 − y₁ = 0.83 and ε̂^(−2n) ≤ q^(2log₂(1/0.83)) ✓. ln b ≥ 2,760 enters only through the normalisation of Theorem R′'s
  error (Proposition U♮, Theorem A′); Lemma P1, P2, P3 need only q ≥ 5 (P3's room needs q ≥ 6,458).

### 10.5 What I computed

- **Lemma P1 and Proposition P2, my own enumeration** (`p1ref.py`, written from the statements only — `p1.py` was not read;
  M4 run3; output `p1ref_out.txt`). For e = 2 and 3, every μ mod 2^j and every unit ρ mod q^j: (a) π_i equals bit i of
  t − X_(<i) and is the same for every root with the same μ and prefix; (b) for 1 ≤ i ≤ j − 1, given (μ, d_0…d_(i−1)), d_i
  takes all q letters of one parity, equally often; (c) for 2 ≤ i ≤ j − 1, given (μ, d_0…d_(i−2)), P(π_i = 0) is exactly
  (q ± 1)/(2q). **0 failures** at (q, j) = (5, 6), (7, 5), (11, 4), (13, 4), (17, 3) (e.g. 9.6·10⁶ checks of (a), 299,904 of (b)
  and 59,904 of (c) at (5, 6)), and again at (5, 3), (7, 4), (11, 5), (13, 4), (17, 4).
  P2.1 and P2.2 (with the distinctness of all j letters), both tails, against the exact tail of S for every μ, every
  3 ≤ s ≤ j and λ ∈ {0.2, 0.5, 0.9, 1.5, 2.5} at (q, j) = (5, 3), (7, 4), (13, 4), (11, 5), (17, 4) (all with j ≤ (q + 1)/2):
  **0 violations**; the largest tail/bound ratio is 0.857 (q = 13, j = 4).
  **Mutation test** (`p1mut.py`): asking (b) also at i = 0 and (c) also at i = 1 gives 16 + 16 failures at (7, 3): the checks
  bite, and the report's exclusion of i = 0 in (b) and of i = 1 in (c) is necessary.
- `tp.py` → `tp_out.txt` (ivory, under a second): the numbers of §10.4.
- `arith.py` (round 1) for §8.4's arithmetic was extended by hand only (the values quoted in §10.2).

### 10.6 New defects (round 2)

- **D7** (§9.3 l. 705–707): cosh 0.721 = 1.271377, not 1.271345; F = 0.004195, not 0.004200. Harmless (the room condition
  uses 0.0042q ≥ 2.538 ln q + 5 and holds with 0.004195 as well, from q ≈ 6,500 on). Repair: correct the digits.
- **D8** (§0, State, Theorem P): δ₃ = 0.015782 is rounded up to 0.0158. Harmless (room). Repair: write 0.0157, or keep
  0.0158 and say the proof has room.
- **D9** (P3, l. 693–695): the constant 4e^(2λ+2) can be 4e^(2λ+1); not an error.

### 10.7 Not covered (round 2)

The F_κ route and its reach 0.18033 (P2.2 is checked; `range.py` was not rerun); §8.4's scripts `region.py`, `wchain.py`
and their outputs; the model bound P(I_h > q^0.7) of §8.2 in detail; §9.4's own enumeration and the "(iv) false" ratios
(my enumeration tests (a)–(c) and P2, not (iv)); §9.5 (leads).

### 10.8 Hygiene (round 2)

ivory: `p1ref.py` smoke tests at (5, 3) and (7, 3) and the mutation test (each under a second, load 0.02), `tp.py` (under
a second, load 0.07), all under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`. M4: busy count 0 read in a call
of its own; run3 (`run3.sh`, `p1ref.py` sequentially), PID 13374, started 11:55:00 UTC (`date -u` in the starting call);
marker `run3.done` read once at 11:56:25 UTC; `ps -p 13374` empty at 11:56:32 UTC. Round 1's run2 marker read once at
11:51:55 UTC. No look at a running output in this round. Nothing under /tmp or /dev/shm; eventeo not used. Nothing of
mine runs.
