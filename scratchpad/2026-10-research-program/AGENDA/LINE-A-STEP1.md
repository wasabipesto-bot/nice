# Line A, steps 1 and 2: the lane calculus, the table, what the optimiser and the digit sets say

*Written 2026-12-21 09:08 UTC by the designer of line A (`AGENDA-2026-12-21.md` §2 A, §4), alone. Nothing here is checked by anyone
else. Computations on eventeo only (`~/research/agenda/`, one process at `nice -n 15`, every call under ten minutes, no
Lean); sources and outputs are beside this file (list at the end). Odd k throughout; even k is not treated.*

Labels: **[P]** proved in the record; **[derived]** derived here on paper and checked exactly by a script (named);
**[big-int]** compared with the true digits of n² and n³ computed with big integers; **[formula set]** an exact count
of the set of digits given by the digit formula of `C6A/PROOF.md` Lemma 3.2 at every used position (it is a lower
bound for the true count once that lemma is re-proved for the member; the lemma's side conditions are verified
numerically below, its proof is not re-read here); **[model]** the ideal lane picture (`lanepack.c`); **[mine]** an
argument of this session with no independent check. U = p/180, p = b − 1 = 2ᵏ − 1.

## 0. Verdicts

| aim | verdict | by which criterion | numbers |
|---|---|---|---|
| **A1** exterior of conjecture 3 for one root | **alive** | its kill test is passed as far as it could be run: digit formulas = big-integer digits at every used position at k = 17, 19, 21, 23 (§3.5); side conditions hold at k = 27 to 33; **not run at k = 29 and 31 with big integers** (no GMP on eventeo) | three-lane members: the four exterior families pairwise disjoint and injective at k = 25, 27, 29, 33; distinct exterior digits [formula set]: 97.8 % of the b − L exterior positions at k = 29, 98.9 % at 31, 98.0 % at 33 (there: every used exterior position distinct); true digits at k = 23: 84.9 % |
| **A2** θ ≥ 0.90 | **alive at exactly 0.90, no margin** | a geometry with ideal packing 0.90 and all side conditions exists; the same analysis gives 0.90 as the ceiling of the two-breakpoint skeleton | G/b = 0.8858 at k = 33, 0.8536 at 31, 0.8513 at 29 [formula set]; G/(used positions) = 0.9014 at k = 33; exact D/b = 0.7990 at k = 23 [big-int] |
| **A3** sup θ = 1? | **bar not met: no prover legs** | survival bar 0.97: nothing above 0.90 found; the "stop at once" rule is *not* triggered (three free phases with three breakpoints) | two breakpoints: ceiling 0.90 [mine, model]; three breakpoints: one skeleton with a dense square, table written, not optimised; four breakpoints: none with a dense square |

**Three rows of the agenda's table were wrong.** The lane counts "6, 3, 6", "3, 6, 6 / 6, 6, 3", "6, 4, 12; 9, 6, 18"
are not members: unequal lane counts in the outer thirds contradict a congruence the model did not have (§2.2 B1),
and 6, 3, 6 contradicts a parity rule (§2.2 B2). 13/15 is not attained by anything. The agenda's P5 must not be
posed as written (see §8). What exists instead is better: three lanes in both outer thirds.

## 1. The general lane calculus [derived; `calc_check.py`: 126 cases, 7 skeletons, no failure]

**Root.** b = p + 1, B = bᵐ, p·n = c\*·p³·b^(L−3) + b^E·A(B⁻¹), A(X) = u(X) + p·H(X) + p²·T(X), E = m·deg u.
- *Skeleton:* u = Σ_j ε_j·X^(σ_j), 0 = σ₀ < σ₁ < … (in blocks), Σ ε_j = 0. Then g = u/(1 − X) is a step function (the
  run digit of n in block ι before the resets), G = g/(1 − X), Sg = Σ g. C6A is u = 1 − Xˢ.
- *Resets:* H_ι = D\*·g(ι) + ρ_j·[ι = σ_j], D\* = (J·p − m)/3; T_ι = −D\*²·G(ι) + c_seg(ι) for ι < deg u, plus θ_j at
  ι = σ_j. Free: ρ_j (one per breakpoint), c_j (one per segment of g), θ_j (one per breakpoint).
- P₂, P₃ = prefix sums of the coefficients of u², u³; PP₂ = prefix sums of P₂; π(ν) = (P₂(ν − σ_j))_j.

**Cube.** With W_t = Σ_{ν≤t} [A³]_ν·B^(t−ν) mod p³, on every segment between two consecutive sums of three breakpoints:

  W_t ≡ P₃ + p·v′ + p²·w(t),  P₃ = ε·π,  **v′ ≡ ϱ·π**,  **w(t + 1) − w(t) ≡ λ = Λ·π**  (mod p),

  ϱ_j = 3ρ_j − m·ε_j,  Λ_j = st·ϱ_j + κ₀·ε_j + 3(c_j − c_(j−1)) + [j last]·3D\*²·Sg,  st = m + 2D\*,  κ₀ = C(m, 2) + J + 2m·D\*,

  **one congruence: 3·Σ_j Λ_j ≡ m·(Σ_j ϱ_j + m·Sg) (mod p)**;  phases: θ → θ + δ moves w by 3·δ·π.

So a skeleton with J breakpoints has J free row slopes ϱ, J block slopes Λ (small integers, one congruence), J free
phases, and every cube segment reads them through the same integer vector π.

**Square.** W′_t ≡ P₂ + p·y(t), y(t) ≡ st·PP₂(t) − m·P₂(t) + 2·Σ_j ρ_j·g(t − σ_j) (mod p): no freedom of its own.

**Digits and lanes** (C6A Lemmas 3.2, 4.1, unchanged in form). At row r of block i of a cube segment the pre-carry
value is w₀ + λ·i + r·v′ + C(r, 2)·P₃; of a square segment y₀ + i·st·P₂ + r·P₂.
- A cube segment with v′ = (ξ·p + e)/q has q lanes; along a lane the lifted step is e + P₃·(q·r + C(q, 2)); a column
  is {w + λ·i}: extent |λ|·(blocks), one residue class mod |λ|. It is *injective* iff columns of one class do not
  overlap, and *dense* iff moreover |step| ≈ (number of blocks) and gcd(step, λ) = 1; otherwise its density is
  blocks/|step|.
- A square segment is dense iff P₂ = ±1 (three lanes, by i mod 3, since 3·st ≡ m) or P₂ = ±3 (one lane, 3 ∤ m);
  P₂ = 0 collapses, other values are striped.

## 2. The two-breakpoint skeleton u = 1 − Xˢ in full

### 2.1 The family [derived; `br.py`; K1 = 0 against exact powers of A at k = 17 to 23]
m = 5·2ʲ, γ ∈ 3ℤ with 5 | p − γ·2^(k−j), F = (p − γ·2^(k−j))/5, s = ⌊F/m⌋ − t, E = sm, V = F − E, **Γ = −γ/3**.
Outer thirds: v₀ = (j₀·p + e₀)/q, v₂ = v₀ − V; middle: p − v₀ − v₂. Block slopes
**(λ₀, λ₁, λ₂) = (ℓ₀, Γ − 2ℓ₀, ℓ₀ − Γ)** for any integer ℓ₀ (C6A: γ = 9, ℓ₀ = −2: (−2, 1, 1)). Changes against C6A §1:
T_ι = (ℓ₀ − m·v₀ − β − J − 6h·D\* − 3(ι − 1)·D\*²)/3; T_s = (−κ₂ − m·v₂ − β − c − λ₂·(s − 1) + 3z²)/3; the anchor identity
is **a + c + d ≡ V²/3 + Γ·s − 1 (mod p)**. Everything else (h, z, T₀, the head, the square, the windows) is C6A's.

### 2.2 What binds
- **B1, the congruence.** Λ₀ + Λ₁ = Γ ≡ (m/3)·(v₀ − v₂ + E) (mod p), and gcd(m, p) = 1: for a given small Γ the
  difference v₀ − v₂ is *one residue*, V + t·m in the class of j above (t = blocks dropped). In the other classes it
  sits at a nonzero multiple of p/5 [mine], and lane counts with a factor 5 collide with the square's lanes (model:
  ≤ 0.76). **So the outer thirds have the same rotation number and the same lane count.** This removes every row of
  the agenda's table with unequal counts.
- **B2, parity of the lane steps.** For q even, e₀ is odd (v₀ integer, p odd), so the steps e₀ + q·r + C(q, 2) of
  thirds 0 and 2 are odd iff q ≡ 0 (mod 4); V is always odd (F odd, m even), so the middle third's steps are odd
  iff q ≡ 0 (mod 4). The three block slopes sum to 0, so one is even. Hence: **q ≡ 2 (mod 4): every step is even
  and a third with even λ has density ≤ ½** (this removes "6, 3, 6"); q ≡ 0 (mod 4): dense members exist (C6A's);
  **q odd:** steps alternate in parity (so thirds 0, 2 need odd λ, and |λ| = 3 needs 3 ∤ e, automatic for odd k),
  and injectivity needs |e₀|, |e₂|, |e₀ + e₂| ≥ s, so one of the three is ≥ 2s: **one third has density ≤ ½.**
- **B3, the class of j.** Γ even needs γ ∈ {6, 12}: two of every four values of j, so m is off its best value by
  up to a factor 4 and the finite-k numbers swing with k mod 4 (bad at k = 25, 27; good at 29, 31, 33).
- **B4, the digit lemma's margins** do not bind for three lanes (v₀ ≈ p/3: all margins larger than C6A's; §3.2).
- **B5, the anchor identity** costs nothing for three lanes: V²/3 ≡ small (mod p/3), so d ≡ −a − c (mod p/3)
  is exactly what the layout wants; and for opposite-sign steps V is large and V²/3 moves by about 16U per unit of
  t, which makes the third anchor adjustable (used in §3.4).

### 2.3 The ceiling of this skeleton is 0.90 [mine; model + argument, not a theorem]
- All thirds dense forces q ≡ 0 (mod 4). `lanepack.c` (anchor free): 0.717, 0.800, **0.8333**, 0.783, 0.760, 0.775,
  0.743, 0.735 at q = 4, 8, 12, 16, 20, 24, 28, 32. So C6A's geometry is the best dense one and 5/6 its ceiling.
- Otherwise one third has density δ ≤ ½. Its values outside the union D₄ of the four dense families number at most
  δ·(1 − D₄), so the union is ≤ (1 + D₄)/2 ≤ **0.90**, with equality iff the four dense families tile 4/5 exactly and
  the fifth covers the free fifth at density ½. (Two thirds of density ½ interlocking by parity would need
  (λ₀, λ₂) = (±2, ±2), which forces λ₁ = 0 or unequal rotation numbers; stripes of different thirds drift against
  each other by V per row. I did not find another way round; this is the weak step.)
- **Equality is attained with three lanes** (§3): the exterior families tile, and the middle third is striped.

## 3. The members found (q = 3, j₀ = 1, γ = 6; odd k)

### 3.1 Layout
v₀ ≈ v₂ ≈ p/3. Per period 60U: square half 1 on [20, 32), half 0 on [40, 52) (forced); third 0 on [a, a + 12),
third 2 on [c, c + 12); with (a, c) = (56U, 68U) the four exterior families tile [20, 32) ∪ [40, 52) ∪ [56, 80) and the
middle third, anchored at d ≡ −a − c ≡ 56U, runs down over [32, 56) at density ½: it fills the free 12U at half
density and wastes its other half on square half 0. Ideal count: 48 + 6 = 54 of 60 = **0.90**.
- **E-member** (A1): (λ₀, λ₁, λ₂) = (−1, 0, 1): middle third collapsed (it takes m values only).
- **S-member** (A2): (1, −4, 3) or (−3, 4, −1) (γ = 12 gives (−3, 2, 1), (−1, −2, 3)): middle third striped,
  steps ≥ 2s and odd.
- **O-member** (§3.4): opposite-sign steps e₀ = +s, e₂ ≈ −1.16·s: the middle third becomes a narrow band.

### 3.2 Side conditions (`br.py cond`; `step1_out_conditions.txt`): all hold at k = 27, 29, 31, 33
o ≥ 0; 10(s + 1 + 2c\*) < 4b; 6(v₀ + m + 1) ≤ 5p (ratio 0.40); v₂ + m < p; v₁ᶜ − 2(m − 1) ≥ 2; 6(v₀ + v₂) ≥ p (ratio 4.0);
h, z ≥ 1; steps of thirds 0, 2 ≥ s; steps of the middle third ≥ 2s and odd; 3 ∤ e₀, e₂. For the O-member:
step of third 2 ≤ −s on every row.

### 3.3 Numbers
"Used" = positions where the digit formula applies (outside the windows of 9 and 6 rows and the head).

| k | m, s | member, phases (a, c) | used/b | G/b | G/used | exterior families: distinct/used | exterior of conj. 3: distinct/(b − L) | kind |
|---|---|---|---|---|---|---|---|---|
| 23 | 320, 4,751 | S, (56U, 68U) | | G 0.7845; **D = 6,702,260 = 0.79897·b** | | | 0.8494 (true digits) | big-int |
| 25 | 160, 34,078 | S, (56U, 68U) | 0.7566 | 0.6807 | 0.8997 | 1.000000 | 0.6965 | formula set |
| 27 | 320, 76,021 | S, (56U, 68U) | 0.8655 | 0.7793 | 0.9005 | 1.000000 | 0.8361 | formula set |
| 29 | 2560, 41,451 | S, (215/720, 271/720)·p | 0.9827 | **0.8513** | 0.8662 | 0.9873 | 0.9659 | formula set |
| 29 | | S, (211/720, 268/720)·p | 0.9827 | 0.8458 | 0.8607 | **1.000000** | **0.9781** | formula set |
| 29 | | E, same phases | 0.9827 | 0.7864 | | 1.000000 | 0.9773 | formula set |
| 31 | 5120, 83,394 | S, (215/720, 271/720)·p | 0.9913 | **0.8536** | 0.8611 | 0.9827 | 0.9721 | formula set |
| 31 | | S, (211/720, 268/720)·p | 0.9913 | 0.8536 | 0.8610 | 0.99975 | **0.9888** | formula set |
| 33 | 2560, 663,224 | S, (56U, 68U) | 0.9827 | **0.885807** (G = 7,609,020,167) | **0.9014** | 1.000000 | 0.9787 | formula set |
| 33 | t = 187 | O, (52U, 79U) | 0.9824 | 0.8022 | | 1.000000 | **0.9798: all 6,733,372,549 used exterior positions distinct** | formula set |

For comparison, C6A's canonical member through the same programs: k = 29: G/b = 0.773508 (record: 0.773507; the
same 487,889,799 used positions), exterior of conjecture 3: 0.7348; k = 27: 128,040,751 used positions as recorded
(G differs by 0.45 % because my step rule is not C6A's). The record's exact G at k = 33 is 0.7744·b.
- At k = 25 and 27 (m small) and at 33 the member is in its clean regime (m/s ≤ 0.5 %): G/used = 0.900, 0.9005,
  0.9014, the ideal value. At 29 and 31, m/s = 6 % and the lanes overflow by 9 %: 0.866, 0.861.
- The phase search (`brset` with bitmap rotations, `step1_out_k29_local.txt`) is an aid; every number in the table
  is an exact recomputation at the stated phases.

### 3.4 The O-member and the second clause of conjecture 3 [formula set, k = 33; `step1_out_opp2.txt`]
With λ₁ = 0 every block of the middle third repeats the same m values, and the lowest o + 3 positions of that third
are *exterior* positions of conjecture 3 (its middle is [L, 2L), the third is [E, 2E)): the clause "no middle digit
is an exterior letter" then fails everywhere (97.6 % of middle positions, `step1_out_opp.txt`). With opposite-sign
steps and λ₁ = −4 the middle third is a band about 2U wide that can be put in the free arc [32, 40)U by the choice of
t; its exterior positions are then distinct from everything, and only the middle positions that repeat one of *them*
fail. At k = 33, t = 187: **exterior: all used positions distinct (98.0 % of b − L); middle: 85.8 % of the used middle
positions carry a digit outside the exterior set.** Not optimised (the failing share should fall like
(o/m)/|e₀ + e₂|); one member, one k.

### 3.5 Big-integer tests [big-int; `br.py test`; `step1_out_small_*.txt`, `step1_out_opp*.txt`]
K1: prefix residues against the exact A³ mod p³ and A² mod p². K2: the digit formula against the true digit at
every used position. All K1 = K2 = 0, every member in I_b:

| k | members | used positions compared (cube / square) |
|---|---|---|
| 17 | C6A canonical (regression, two j); E; S (1, −4, 3); (−3, 4, −1); (−3, 2, 1); (−1, −2, 3); E at j = 9 | 56,658 to 76,260 / 40,166 to 51,020 each |
| 19 | E; S; (−3, 2, 1); O with (−1, 0, 1) | 267,270 to 276,168 / 183,490 to 186,776 |
| 21 | E; S; O with (−1, 0, 1); O with (1, −4, 3) | 902,268 to 906,954 / 639,636 to 642,958 |
| 23 | S | 4,304,406 / 2,955,122 |

Not done: big integers at k ≥ 25 (Python needs more than ten minutes per product from k = 25; no GMP on eventeo).

## 4. Skeletons with three or four breakpoints: the table [`skeletons.py`, `step1_out_skeletons.txt`]

- 8,022 skeletons tried (coefficients |ε| ≤ 3, ε₀ = 1, 2 to 4 breakpoints on a grid of 14). **A dense square
  (every P₂ ∈ {±1, ±3}) occurs only for u = 1 − Xˢ and for u = 1 − 2X^(σ₁) + X^(σ₂)** (run digits 1 then −1), the latter
  in seven orderings of the sums. No four-breakpoint skeleton has one.
- u = 1 − 2X^(σ₁) + X^(σ₂), σ₂ > 3σ₁: square segments (P₂; length): (1; σ₁), (−3; σ₁), (1; σ₂ − 2σ₁), (3; σ₁),
  (−1; σ₂ − σ₁): three three-lane families and two one-lane families. Cube segments (P₃; π): (1; 1,0,0),
  (−5; −3,1,0), (7; 1,−3,0), (−1; 1,1,0), (2; 3,1,1), (−10; −1,3,−3), (2; −1,−1,1), (5; 0,−1,3), (−1; 0,0,−1): nine
  families. The other orderings are in the output file in the same format (P, length, vector), which is the form
  `lanepack` needs: family measure = length/(5σ₂), rotation number = x·π, block slope = Λ·π, phase = const + ω·π.
- Free: 3 row slopes, 3 block slopes with one congruence (Σ x_j ≡ i/5 − (Sg/deg u)/5 mod 1 in the ideal picture),
  3 phases. So the "fewer than two free phases" rule does not fire.
- First level only [mine]: for the ordering σ₂ > 3σ₁, rotation numbers (1, 0, 5)/6 with steps (1, 0, −1)·s make all
  nine cube segments dense in the step sense (lane counts 6, 2, 6, 6, 3, 3, 3, 2, 6). Parity
  rules, the square's anchors and the tiling were **not** examined, and `lanepack.c` was **not** extended to
  fourteen families. This is what remains for A3 (§8).

## 5. The kill criteria, each with its verdict

1. *"No geometry with ideal packing ≥ 0.90 and all side conditions satisfiable → stop A2 and A3."* **Not met:** the
   three-lane S-member has ideal packing exactly 0.90 (§3.1), all side conditions hold (§3.2), and the count is
   realised: G/used = 0.9014 at k = 33. A2 continues, at θ = 0.90 and not above: §2.3 says this skeleton cannot do
   better.
2. *"Fewer than two free phases in every skeleton with more than two breakpoints → stop at once."* **Not met** (three).
3. *A1: "no exterior-disjoint member passes the side conditions at k = 29 and 31 with its digit formulas equal to
   big-integer digits at every used position."* **Not met as far as run:** side conditions pass at 29 and 31; the
   big-integer comparison passes at k = 17, 19, 21, 23 and **was not run at 29 and 31**. A1 is alive; the test at
   27 and 29 is the first thing a prober should do (§8).
4. *Survival bar for A3 (0.97).* **Not reached.** Two breakpoints: closed at 0.90. Three: undetermined.

## 6. What is proved, what is computed, what is a model

- **Proved in the record:** C6A's Lemmas 3.2, 4.1 for its own member; nothing about the new members.
- **Derived and checked exactly:** the general calculus of §1 (toy sizes, all positions); the family of §2.1
  (prefix residues at k = 17 to 23); the digit formulas of the members of §3.5 at every used position (k ≤ 23).
- **Exact counts of formula sets:** every number of §3.3 marked so. They become lower bounds for D(n) and for the
  exterior count the moment Lemma 3.2 is re-proved for the member (its hypotheses are the conditions of §3.2).
- **True digits:** k = 23: D = 0.79897·b, exterior 0.8494·(b − L).
- **Model or argument only:** the ceiling 0.90 (§2.3); the claim that other residue classes of B1 are useless; the
  asymptotic statements D ≥ (0.9 − O(b^(−1/3)))·b and exterior ≥ (0.8 − O(b^(−1/3)))·b; everything in §4 beyond the table.

## 7. Blueprint for the provers (A1 and A2 share all but the last lemma)

Text to start from: `C6A/PROOF.md` §§1–5, 7 with q = 12 → 3 and the changes of §2.1. Tests first, lemmas after.

**Tests to run first** (`br.py`, `brset.c`): (i) `br.py test k j 6 3 1 ℓ₀ 0 224 720 272 720` at k = 17, 19, 21, 23
for ℓ₀ = −1, 1 (K1 = K2 = 0 expected; seconds to minutes); (ii) the same K2 with a big-integer library at k = 27
(j = 6) and k = 29 (j = 9): the kill test of A1, not yet run; (iii) `br.py export … | brset` at 29, 31, 33: the
numbers of §3.3.

**Lemmas** (k odd, γ = 6, q = 3, j₀ = 1; ℓ₀ = −1 for A1, ℓ₀ = 1 for A2):
1. *Parameters.* j with 5 | p − 6·2^(k−j) and m³ in a window like C6A's; F, s, E, V, D\*, J; e₀ = least integer ≥ s + 3V
   with e₀ ≡ −p (mod 3); v₀ = (p + e₀)/3, v₂ = v₀ − V, e₂ = e₀ − 3V ≥ s. Facts: V odd; 3 ∤ e₀, e₂; e₀ + e₂ odd;
   0 < v₂ < v₀ < p/3 + O(s + m); A_ι > 0 for every ι.
2. *n ∈ I_b:* C6A Lemma 1.2 verbatim (same head; o ≥ 0).
3. *Prefix residues.* W_i ≡ 1 + p·v₀ + p²(a + ℓ₀·i), W_(s+i) ≡ (p − 2) + p·v₁ᶜ + p²(d − (2 + 2ℓ₀)·i),
   W_(2s+i) ≡ 1 + p·v₂ + p²(c + (ℓ₀ + 2)·i) (mod p³), d ≡ V²/3 − 2s − 1 − a − c; the square as C6A Lemma 2.3.
   (§1 with J = 2; the proof is C6A's Lemma 2.2 with −2 replaced by ℓ₀ and mF ≡ −9 by mF ≡ −6.)
4. *Digit from the orbit.* C6A Lemma 3.2 with margins ≥ p²/2 (thirds 0, 2: X₁ ≤ v₀ + m; third 1: X₁ = v₁ᶜ − 2r ≥ 2,
   v₀ + v₂ ≥ p/2); tail condition 10(s + 1 + 2c\*) < 4b. Windows 9 and 6 unchanged.
5. *Columns.* digit = Y + [Y ≥ θ(r)] as in C6A Lemma 4.1; at most one merge per carry threshold.
6. *Lanes.* Lifted row values ℓ₀(r + 3) − ℓ₀(r) = e₀ + 3r + 3, ℓ₂(r + 3) − ℓ₂(r) = e₂ + 3r + 3, ℓ₁(r) − ℓ₁(r + 3) =
   e₀ + e₂ + 6r + 6. Injectivity: |λ| = 1: steps ≥ s; |λ| = 3: steps ≥ s and ≢ 0 (mod 3); λ₁ = −4: steps ≥ 2s and odd.
7. *Extents.* In units U with an error η = O(s + m²): third 0 ⊂ [a, a + 12U·(1 + 3m/(2s))], third 2 likewise from c,
   middle third ⊂ [d − 24U·(1 + 3m/(2s)), d], square halves as C6A §7(b) with 2v₀/3 ≈ 40U.
8. *Counts.* **A1:** with (a, c) in a window around (53U, 67U) the four exterior families are pairwise disjoint, so
   the exterior of conjecture 3 has at least 4E − C·(s + m² + o) distinct digits: (4/5)·b − O(b^(2/3)).
   **A2:** with (a, c) = (56U, 68U), the middle third meets the free arcs [32, 40)U and [52, 56)U in
   ≥ ½·E − C′·(s + m²) values that no other family takes: D ≥ (9/10)·b − O(b^(2/3)).

Estimated: lemmas 1–6 are transcriptions (2 legs), 7–8 are new but short (2 to 3 legs), two checkers; the window
for m and the constants as in C6A §7 (1 leg). Even k and Lean (on `F6A/`, `F6X/`) are separate, later.

## 8. What remains, and what should change in the agenda

- **A prober, one leg (¼ to ½):** big-integer K2, exact D and exact exterior count at k = 27 (j = 6) and k = 29 (j = 9)
  for the S-member and the E-member; needs GMP or the M4. This is A1's kill test.
- **Provers for A1 and A2 together:** 5 to 6 legs and two checkers (about 2 points), by §7.
- **A3:** no prover legs. One designer leg plus one probe would settle the three-breakpoint skeleton (extend
  `lanepack.c` to the fourteen families of §4 with the square anchors of §1 and the parity rules of §2.2). I do not
  recommend it this week: 0.90 → something below 1 is not worth it, and nothing suggests 0.97.
- *[Corrected 2026-12-23; the sentence on even k below is wrong as written, see the correction note after this item.]*
  **Not treated:** even k (the E-member should carry over with γ = 2, m = 15·2ʲ; the S-member does not, since
  |λ| = 3 needs 3 ∤ e); general bases; the optimisation of the O-member.
  *Correction note, 2026-12-23 (`W2/P9-EVEN.md` Theorem N; refereed in `W2/REFEREE-P9.md` §5):* **Not treated:** even k. For
  k ≡ 0 (mod 4), I_b is empty. For k ≡ 2 (mod 4), 3 ∣ p forces all three block slopes of a block-reset member of this skeleton
  to be congruent mod 3, so neither the E-member (−1, 0, 1) nor the S-member (1, −4, 3) exists, and γ ∉ 3ℤ (in particular
  γ = 2) is impossible.
- **Agenda:** in §2 A, the table's rows other than the canonical one are withdrawn; in §3, **P5 as written is
  wrong** ((i) and (ii) name 13/15). If the simple skeleton is posed to the contributor at all, the statement is:
  "for odd k ≥ k₀ the three-lane member of `AGENDA/LINE-A-STEP1.md` §3 has D ≥ (9/10 − o(1))·b and (4/5 − o(1))·b
  distinct exterior digits; no member of the two-breakpoint family exceeds 9/10 + o(1)". The first half is what our
  own provers would do by §7; posing it and proving it are alternatives, not both.

## Files and process

`LINE-A-STEP1.md` (this file). Code: `calc_check.py` (§1), `br.py` (the family: `test`, `export`, `cond`, `sscan`,
`js`), `brset.c` (formula sets from an exported parameter file; phase search; `lean` mode), `skeletons.py` (§4),
`lanepack.c` (unchanged from the agenda). Outputs: `step1_out_calc_check.txt`; `step1_out_small_q3.txt` (k = 17, 19),
`step1_out_small_k21.txt`, `step1_out_small_k23.txt`; `step1_out_k25.txt`, `step1_out_k27_g6.txt`, `step1_out_k29_g6.txt`,
`step1_out_k29_local.txt`, `step1_out_k29_exact.txt`, `step1_out_k31_exact.txt`, `step1_out_k33_exact.txt`;
`step1_out_conditions.txt`; `step1_out_opp.txt`, `step1_out_opp2.txt`; `step1_out_validation_c6a.txt`;
`step1_out_same_13_48.txt` (equal lane counts 13 to 34, cut by its time limit); `step1_out_skeletons.txt`.
Memory: the six runs at k = 33 held three or four bitmaps of 2³³ bits (3.2 to 4.3 GB) for about a minute each, on a
machine that was otherwise idle (15 GB free, load below 1); everything else stayed under 2 GB. Nothing is left running on eventeo or ivory. `CHECK-B.md` and
`check-B/` in this directory are a referee's and were not touched. No file outside `AGENDA/` was written.
