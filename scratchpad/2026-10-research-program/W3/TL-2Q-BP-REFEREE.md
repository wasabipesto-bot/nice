# Referee report on W3/TL-2Q-BP.md

*Independent referee (the referee of `W3/TL-2Q.md` and `W3/TL-2Q-PE.md`, author of Proposition TV), working alone.
Started 11:06:05 UTC 2026-12-24 (`date -u`). Evidence `W3/tl2q-bp-ref/`. Labels: [P] checked here step by step,
[C] computed (program, range), [J] judgement, [L] taken from elsewhere unchecked.*

## State and next step

(11:11:57 UTC, `date -u`.) **Complete; handed back.** **Still running:** M4 run2 (`~/claude/w3-tl2q-bp-ref/run2.sh`,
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
