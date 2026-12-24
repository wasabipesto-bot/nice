# TL-2Q-BP: the count (B′) of unbalanced nodes at b = 2q, or another route from depth b/16 to depth b/5

Agent id tl2q-bp. Started 2026-12-24 10:27 UTC. Brief: `W3/BRIEF-BP.md`. Labels [P]/[C]/[J]/[L] as in the brief.

## State and next step

[Director's note, 2026-12-24 11:57 UTC: the referee's second round (`W3/TL-2Q-BP-REFEREE.md` §10) finds Theorem P
proved as stated and names two harmless numerical slips in §9, left in the text as written: D7: cosh 0.721 is
1.271377, not 1.271345, so F = 0.004195, not 0.004200 (the room condition 125·e^(−f₁q) ≤ q^(−2.538) still holds,
from q ≥ 6,458 by the referee's recomputation); D8: δ₃ = 0.015782 is written rounded up as 0.0158; the proof gives
(3 + C₁)·q^(−δ₁) with δ₁ = 0.031564 and C₁ = 388, which is at most 4·q^(−0.0158) once ln q ≥ 291, so the theorem as
stated holds on its range ln b ≥ 2,760.]

(2026-12-24 11:50 UTC, `date -u` in the same call.) **Legs 1, 2 and 3 done; nothing of mine runs anywhere** (M4 run2, PID 13196, ended
11:46:45 UTC, `ps` empty at 11:48:50 UTC). **Leg 3 (§9): Theorem P [P] — the weak tail law |T_d/M_d − 1| ≤ 4q^(−0.0158) for
every d ≤ 0.085·b (b ≥ b₀, ln b₀ = 2,760 with Theorem A′'s conditions)**, from Lemma P1 (the parity of the digits of N², N³
is a nearly fair chain given the 2-adic part; checked exactly by enumeration, §9.4), Proposition P2 (Chernoff with and
without the distinctness of the letters), Proposition P3 ((P_par) on y ≤ 0.17), Corollary B^par. The method reaches
every c < 0.0901 [C]. The director's claim (iv) is false (§9.4). For the referee: §9 first, then §8 and the repairs.

**Repairs for the referee (D1–D6), all made between 11:13 and 11:36 UTC:**
- D1: §0 first bullet and "Leads" bullet; §1 lead 2 (third bullet, "PARITY-FREE"), lead 3 (last sentence), lead 5
  ("For parity-free notions"); §5 heading, a new opening paragraph saying what was wrong, the premise sentence
  ("Any PARITY-FREE balance notion … only f_min ≥ βq is known"), (1) "best parity-free threshold", (2) "for
  parity-free notions", (3) and the closing paragraph; §7 "Where I stop". Parity-controlled notions are §8.
- D2: §3.3 "(B′) implies (B″)": PE's parameter is now ε′ ∈ (0, 1/2), distinct from ε ∈ (1/2, 1); the range inclusion
  uses (1 − ε′)q ≥ (1 − ε)q.
- D3: §1 lead 1 (i): the lower factors are each ≥ 1/q, so Λ ≥ exp(−O(log² b))·(1 + δ)^(2(n − log₂ b − 1)).
- D4: §3.3, new "Remark (D4)" after Corollary B″: with Theorem A′, (B″_ε) is needed only above ⌊0.066b⌋ − n″, result
  4q^(−1/30).
- D5: §1 lead 5 and §5 (3): the weighted one-step relation is marked [J, NOT WRITTEN], with the range condition
  (d − 1) − ⌊(d − 1)/6⌋ ≥ j₀.
- D6: §2 Remark (2): any [0, 1]-function of the letters r…j − 1, and any [0, 1]-function H of the top block (g_n^H).

**Leg 2 (§8):** proved [P] Lemma C♮ (free thresholds), Corollary C♮1 (parity alone suffices for Lemma C below
d < b/6), Corollary C♮2 (parity ≤ q/50 and I_2, I_3 ≤ q^(0.7) suffice up to b/5), Proposition U♮, Corollaries B^par and
B‴ (the weak tail law to y₁q, resp. b/5, from (P_par), resp. (B‴)), Lemma C^ω (parity weights). In leg 2 no range beyond
0.066·b was proved (leg 3, §9, then proved 0.085·b): §8.4 gives the budget for each kind of badness — classes for b/5 fall short (exact inequality),
parity by fixed-size lists fails identically (y_eff increases along every chain), parity by weights needs (W1) and
(W2); with them the continuum budget would reach d ≈ 0.107·b [C, heuristic]. **Next:** (W1), a parity-weighted
Lemma C without the factor r^(2(n−1)), is the single inequality whose proof would change the picture most.

## 0. Results in short

Notation and every quoted statement as in `W3/TL-2Q-PE.md` ("PE") and `W3/TL-2Q.md` ("TL2Q"): b = 2q, q ≥ 5 prime,
N_j the nodes of depth j, T_j = |N_j|, p_j = (b)_(2j)/b^(2j), M_j = b^j·p_j, ρ_d = T_d/M_d, U(v) the 2j letters of v,
S(v) = [0, b) ∖ U(v), u_π, f_π, I_h, Λ, Lemma C, Theorem R′, Theorem A as there. "[P] (PE)" means proved in PE and
refereed "proved as stated" (`W3/TL-2Q-PE-REFEREE.md`); by the director's note at the head of PE those statements
hold without [L] for ln b ≥ 2,760.

- **Leg 3, Theorem P [P] (§9): the weak tail law |T_d/M_d − 1| ≤ 4q^(−0.0158) for every d ≤ 0.085·b**, beyond the
  worst-case limit 0.067·b, by counting the parity-unbalanced nodes through the digit structure of N², N³ (Lemma P1)
  and Corollary B^par. Every c < 0.0901 is reachable by the method [C]. Not b/5.
- **(B′) is not proved, and no range beyond 0.085·b (0.066·b before leg 3) is reached by a route that needs it.** I stop at the inequality
  (B″) below, and (§8) at the inequalities (P_par) and (B‴) for parity-controlled notions (not comparable with (B″) by implication). §5 gives the
  arithmetic by which the routes of leads 2, 3 and 5 fail for notions WITHOUT a parity condition (such as ε-tame);
  for notions with one, §8 gives the arithmetic: it falls short for b/5, and for parity alone it is blocked at an
  explicit inequality; no proof that it cannot close is claimed.
- **Lemma C″, Proposition U and Corollary B″ [P] (§3): the balance Lemma C needs is much weaker than "κ-balanced".** Up to depth
  d ≤ (1 − ε)q with ε > 1/2 (in particular d ≤ b/5, ε = 3/5) the parity imbalance |u₀ − u₁| does not matter at all
  (it enters Lemma C only through f_min ≥ q − 2j ≥ (2ε − 1)q and through the bracket, which stays < 3), the threshold for the class imbalances can be LINEAR,
  ι = (2ε − 1)²q/64 (q/1600 at ε = 3/5), and only the levels 2 ≤ h ≤ n″ := ⌈(2/5)·log₂ q⌉ + 1 are needed. With an
  additive form of the one-step relation that needs no lower bound on T (Proposition U), the weak tail law
  |T_d/M_d − 1| ≤ 4q^(−1/6) for all d ≤ b/5 follows from
  **(B″) #{v ∈ N_j : I_h(S(v)) > q/1600 for some 2 ≤ h ≤ n″} ≤ q^(−2)·M_j for b/16 − n″ < j ≤ b/5 − n″.**
  (B′) implies (B″) for every κ ∈ (0, 1/6) and large b [P]; in the hypergeometric model the event of (B″) has
  probability ≤ exp(−q/(4.2·10⁶)) [P given Hoeffding's inequality for sampling without replacement, L], against
  q·exp(−c·q^κ) for (B′). (B″) is the narrowest open statement of this route.
- **Proposition W [P] (§2): Theorem R′ with product weights on the letters below the top block and a forbidden list
  on the top block.** This is the tool leads 2, 3 and 5 need (random forbidden lists, layered lists, positive moment
  weights all fit); its proof is Theorem R's with the weights carried through the sign identity.
- **Theorem A′ [P] (§4): |T_d/M_d − 1| ≤ 3·q^(−1/30) for every d ≤ 0.066·b** (b ≥ b₀). A strictly larger range than
  b/16 = 0.0625·b, but only by pushing PE's worst-case method to its limit (2 − √3)/4 = 0.0670 (PE §3 names that
  limit); it is not new in kind.
- **Leads (§1):** 1 is wrong (two independent reasons, [P] for the facts); 2 is right in its Lipschitz part [P] but
  saves nothing for parity-free notions without a descendant bound that the crude count misses by a factor > 19 in
  the exponent [J, arithmetic]; 3 is right and holds in a stronger form (Proposition U: no lower bound needed at all)
  [P], but for parity-free notions the list budget fails by a factor > 10² (> 10⁵ at ι = q/1600) [J, arithmetic];
  4 not carried out (one obstruction named, [P]; it does not apply to parity weights, §8); 5: Proposition W admits
  positive moment weights [P], the weighted one-step relation is not written, and for parity-free notions the top
  moment misses by a factor q^(1.6) [J, arithmetic]. For parity-controlled notions see §8.
- **Computed [C] (§6):** small exact trees (b = 22, 26, 34) against the hypergeometric model for the statistics of
  (B″). Small bases only guide; nothing there is near the theorem's range.

## 1. The director's leads, one by one

**Lead 1 (a long top block) is wrong, for two independent reasons.**
(i) [P] For h ≥ ⌈log₂ b⌉ + 1 every class a mod 2^h with a < 2^(h−1) meets [0, b) in at most {a}, and its sibling
a + 2^(h−1) ≥ b meets it in nothing; so imb_h(S; π) = f_π and I_h(S) = f_max. The l-th factor of Λ at such a level
is f_max(f_max + 2l + 1)/((f_min − 2l)(f_min − 2l − 1)) ≥ (f_max/f_min)² ≥ 1: the levels above log₂ b do not contract,
and these factors multiply to at least (1 + δ)^(2(n − log₂ b − 1)) for a node with f_max/f_min = 1 + δ. Every
other factor is ≥ f_max(2l + 1)/f_min² ≥ 1/q (I_h ≥ 0, f_min ≤ f_max ≤ q), and there are at most ⌈log₂ b⌉ of them, so
the BOUND Λ of Lemma C is at least q^(−log₂ b − 1)·(1 + δ)^(2(n − log₂ b − 1)) = exp(−O(log² b))·(1 + δ)^(2(n − log₂ b − 1));
for n ≈ q^(2κ) and a κ-balanced node with δ of order q^(−κ) (which κ-balance allows) this is exp(Ω(q^κ) − O(log² b)). So
Lemma C's bound says nothing for a top block of length q^(2κ) unless |u₀ − u₁| = O(q/n).
(ii) [P for the factor, J for its necessity] In Theorem B (and in Proposition U below) the bad nodes enter through
W_v ≤ 1 against the model's weight ≥ ε^(2(n−1)), i.e. with the factor ε^(−2(n−1)) (PE §4, "The inequality that is
missing"). For n ≈ q^(2κ) this factor is exp(2 ln(1/ε)·q^(2κ)), larger than the model's Chernoff gain exp(−c·q^κ)
that (B′) is meant to exploit. I know no better bound for the weight of an unbalanced node: its trivial bound
g_(n−1)(U; c) ≤ (f_max/q)^(2(n−1)) exceeds the model's ḡ_(n−1) by (f_max/f_avg)^(2(n−1)), again exponential in n.
Both effects are absent at n of order log q, which is why Theorems A and B (and B″ below) use such n.

**Lead 2 (balance on a grid of depths).**
- [P] The Lipschitz statement is right, and in a sharper form than the brief's: if v₀ is the ancestor of v at
  depth j₀ ≤ j, then |I_h(S(v)) − I_h(S(v₀))| ≤ 2(j − j₀) for every h ≥ 2 and ||u₀ − u₁|(v) − |u₀ − u₁|(v₀)| ≤ 2(j − j₀)
  (each new letter changes one class count by one, hence one term of imb_h(·; π) by at most one).
- [P] Proposition W applies to the count of the depth-d descendants of a set of depth-j₀ nodes whenever the set is
  given by a PRODUCT weight (a random or layered forbidden list) on the letters below j₀, for every d with d − n ≥ j₀. The indicator of an arbitrary set of nodes is not a product weight;
  as a prefix weight it is admitted only for d with d − ⌊d/6⌋ ≥ j₀, i.e. d ≥ 1.2·j₀, which is beyond the Lipschitz
  window j₀ + q^(1−κ)/8 (and beyond j₀ + ι/4 for the linear threshold of §3) for every j₀ ≥ b/16.
- [J, with the arithmetic of §5] So the grid can be used in two ways only. (a) The tilted counts inside a cell are
  carried by Proposition U with the list attached below the grid point; their own bad terms, at every n levels
  inside the cell, need further tilts, and along a chain the number of tilts is again (range)/n: the grid saves
  nothing. (b) The descendants of the bad grid nodes are bounded crudely, per level by a per-node bound on the
  number of children against m_i; with the record's bound ch ≤ b − 2i (P1T Lemma 2, unit nodes) the loss over the
  range b/16 ≤ j ≤ b/5 is Σ ln(b/(b − 2i − 1)) ≥ Σ 2i/b ≥ 0.072·q in the exponent, while the total Chernoff gain available
  along a chain is at most exp(t²/σ²) ≤ exp(0.0037·q) for every threshold a PARITY-FREE notion can use (§5): it fails
  by a factor above 19 in the exponent. (With a parity condition the thresholds can be larger; §8.) The descendant bound the brief asks for ("model count times e^(o(gain))" for the
  descendants of a single node) would have to hold for UNBALANCED nodes, where Lemma C says nothing; I have no such
  bound.

**Lead 3 (only upper bounds with a list, up to q^K).** [P] Right, and more: the one-step relation can be written
additively (Proposition U, §3.2), |ρ_d − ρ_(d−1)| ≤ η*ρ_(d−1) + ε^(−2n)T_(d−n)^bad/M_(d−n) + (tiny), with no hypothesis
T_(d−1) ≥ M_(d−1)/2 at all; for a tree with forbidden lists the step is Proposition W (§2, remark (1)), while the
normalisation by the model weight is not written here [J: routine for lists nested by position]. So the
induction can indeed be stated for upper bounds with a polynomial factor, and the polynomial factor does not
degrade along the recursion (it enters only through the bad term, multiplied by a Chernoff gain). [J, §5] What does
not close is unchanged from PE §5 item 2: the list budget. Each tilt needs λ·t ≥ K·ln q, the tilts along one chain
must keep Σλ ≤ t/σ², and a chain has about (range)/n tilts; for every parity-free balance notion Lemma C can use
at ε = 3/5 the available number of tilts is below 10⁻² of the needed number (below 10⁻⁵ for the threshold of §3).
For parity-controlled notions see §8.

**Lead 4 (supermartingale).** Not carried out. One obstruction, [P]: a weight that depends on the class of a letter
mod 2^h is not invariant under the exchange τ_l of Lemma C at the levels n − l ≤ h (τ_l exchanges x_l with a letter
of the other class mod 2^(n−l), hence of another class mod 2^h); so a weighted Lemma C keeps only the factors of the
levels above h, and for a pair of classes at level h near n almost no contraction is left. [J] A second coupling: the
number of completions of a block given its bottom square digit x₀ is, by Lemma C iterated, proportional to
f_(π(x₁)) where the forced parity π(x₁) = ((c₂ − x₀)/2) mod 2 depends on x₀ mod 4; so the parity imbalance of the free
set biases the class mod 4 of the bottom letter. The drift of the class imbalances is therefore coupled to the parity
imbalance, which Lemma C″ shows is harmless for Lemma C but which is not itself controlled.

**Lead 5 (bounded moments).** [P] A positive-weight form exists: Proposition W admits any prefix weight in [0, 1],
for instance (Z(U_(<j₀)(v))/(2j₀))^(2p) for a linear statistic Z of the letters, at every d with
(d − 1) − ⌊(d − 1)/6⌋ ≥ j₀ (both applications of Proposition W need it). [J, NOT WRITTEN: with Lemma C and the algebra
of Proposition U the weighted count should satisfy the one-step relation with error 3q^(−2)·(weighted count) +
ε^(−2n)·(weight of the wild nodes); the normalisation by the model's weighted count is not written either.] No
inclusion–exclusion and no cancellation would be needed. [J, §5] For parity-free notions it does not close: the bad nodes may carry weight up to (2j)^(2p) each against a mean
(cσ²)^p, so the error term needs the bad share below q^(−p−1.6), while the 2p-th moment itself only gives a share of
order q^(−p); the highest moment used is never controlled.

## 2. Proposition W: Theorem R′ with weights below the top block and a list on it [P]

**Proposition W.** Let b = 2q, q ≥ 5 prime, ln b ≥ 77, d ≥ 12, m := ⌊d/6⌋, 1 ≤ n ≤ m − 1, k := m − n, r := d − m,
j := d − n. Let A ⊂ [0, b) (the list of the top block), let G be any function of the 2r letters at the positions
0, …, r − 1 with values in [0, 1], and let w_i^(2), w_i^(3): [0, b) → [0, 1] for r ≤ i < j. For a residue N mod b^d
(letters x_i, y_i := digit i of N², N³) put

  Ω(N) := 1[the 2d letters are distinct, and those at the positions j, …, d − 1 lie outside A]·G(letters < r)·∏_{r≤i<j} w_i^(2)(x_i)·w_i^(3)(y_i),

and for v mod b^j let ω(v) be the same expression with "2d" replaced by "2j" and without the condition on A (the
letters at positions < j depend on N mod b^j only). Then

  | b^(−d)·Σ_{N mod b^d} Ω(N) − b^(−j)·Σ_{v mod b^j} ω(v)·2^(−n)·Σ_{s mod 2^n} g_n(U(v) ∪ A; cl_n(v, s)) |
    ≤ 4^d·(16·b^(−m/16) + 2·q^(−(k+1)/2))^(1/2).

(For G = 1, w ≡ 1, A = ∅ this is Theorem R′ with Proposition TV's constant; U(v) is the letter set of v when
ω(v) ≠ 0.)

*Proof.* The proof of Theorem R (TL2Q §3.3 (1)–(4), refereed `W3/TL-2Q-REFEREE.md` §3, read with k free as in
`W3/TL-2Q-PE-REFEREE.md` §2.1), with the weights carried along; I list every place where something changes.
(a) *Sign identity.* Write N = x + P·z (P = b^r, x < P, z < B = b^m); the letters at positions < r are functions
of x, those at positions r, …, d − 1 are the base-b digits of W = W_x(z) = C(x) + (2a, 3a²)z ∈ (ℤ/B)² (S3 step 1).
For σ: [0, b) → {+, −} uniform, put S⁺_σ(x) := 1[letters < r distinct, all of sign +]·G and
φ_σ(W) := 1[letters r…d−1 distinct, all of sign −, those at positions ≥ j outside A]·∏_{r≤i<j} w_i(·). Given the 2d
letters, if both groups are distinct within themselves, E_σ[1(old +)·1(new −)] = 4^(−d) when the groups are disjoint
and 0 otherwise. Multiplying by the weights, which are fixed once the letters are fixed: Ω(N) = 4^d·E_σ[S⁺_σ(x)φ_σ(W)],
with 0 ≤ S⁺_σ, φ_σ ≤ 1.
(b) *The error term.* Π* := conditional expectation given W mod 2^m q^k (componentwise), F* := φ_σ − Π*φ_σ. Then
|F*| ≤ 1 and F̂* vanishes on the range of Π*, which is all that steps (1)–(3) of Theorem R use about F*; and they use
about the prefix weight only 0 ≤ S⁺_σ ≤ 1 (Cauchy–Schwarz: |E_x S⁺_σ(x)·E_z F*(W_x(z))|² ≤ E_x|E_z F*(W_x(z))|²). The
replacement of the law of (a, C(x)) by the uniform law costs at most the total variation (the function
(a, C) ↦ |E_z F*(C + (2a, 3a²)z)|² takes values in [0, 1]), ≤ 16·b^(−m/16) by Proposition TV (5m ≤ r ≤ 5m + 5 holds, and
τ(b^r) ≤ b^(m/16) for ln b ≥ 77); the surviving Fourier mass is ≤ 2q^(−(k+1)/2)·Σ|F̂*|² ≤ 2q^(−(k+1)/2) (step (2)). So
|E_{x,z}[S⁺_σ F*]| ≤ (16·b^(−m/16) + 2q^(−(k+1)/2))^(1/2) for each σ; average over σ and multiply by 4^d.
(c) *The main term.* Given W mod 2^m q^k, the low part W mod b^k is fixed (b^k | 2^m q^k, k ≤ m), so the letters at
the positions r, …, j − 1 and their weights are fixed; and W′ ≡ W (mod 2^m q^k) runs over W + 2^m q^k·t, t mod q^(m−k),
so each coordinate of the upper block ⌊W′/b^k⌋ mod b^n is uniform on the integers of [0, b^n) in its residue class mod 2^n
(n = m − k), the two coordinates independently. Hence Π*φ_σ(W) = [1(letters r…j−1 distinct, of sign −)·∏_{r≤i<j} w_i]·
Pr_{U′}(the 2n upper letters are distinct, of sign −, outside A, distinct from the letters r…j−1), U′ uniform as said.
U′ does not depend on σ; applying the identity of (a) for each value of U′ and averaging:
4^d·E_σ[S⁺_σ(x)·Π*φ_σ(W)] = E_{U′}[G·∏w·1(all 2d letters distinct, the upper ones outside A)] = ω(v)·g_n(U(v) ∪ A; cl),
where v = N mod b^j and cl is the pair of residues mod 2^n of the upper block, i.e. of ⌊N²/b^j⌋ and ⌊N³/b^j⌋:
cl = cl_n(v, s) for N = v + b^j s (when ω(v) ≠ 0 the 2j lower letters are distinct and form U(v), and the event is that
the 2n upper digits of the pair are distinct and outside U(v) ∪ A; the probability of that under U′ is g_n by the
definition of g_n). Averaging over N mod b^d (s uniform mod b^n, hence mod 2^n) gives the main term. ∎

*Remarks [P].* (1) Taking G and w_i to be indicators of "outside A_i" gives the tree with position-dependent forbidden
lists A_i (positions < j) and the list A on the top block; averaging over random lists gives the Laplace weights of PE
§5 item 1 for the letters below j. (2) G may be any [0, 1]-valued function of the letters at positions < r, e.g. the
indicator of a set of depth-r nodes, or a positive moment weight (§1, lead 5); the product ∏_{r≤i<j} w_i may be
replaced by ANY [0, 1]-valued function of the letters at the positions r, …, j − 1 alone (the proof uses only that it is
a function of W mod b^k; the referee's D6), and likewise the list A on the top block by any [0, 1]-valued function H of
the 2n top letters, with g_n replaced by g_n^H := q^(−2n)·Σ H over the pairs counted by g_n (step (c) with H inside
φ_σ); what is not admitted is a weight joint in the letters below r and those at positions ≥ r. (3) The size of A enters only through
g_n and Lemma C (F′ = b − |U ∪ A| − 2(n − 1)) and through the normalisation by the model weight.

## 3. Theorem B″: what Lemma C needs below depth q/2, and the reduction to (B″)

### 3.1 Tame letter sets and the bound on θ

**Definition.** Fix ε ∈ (1/2, 1) and put β := 2ε − 1 ∈ (0, 1), ι_ε := β²q/64 and n″ := ⌈(2/5)·log₂ q⌉ + 1. A set
U ⊂ [0, b) is **ε-tame** if I_h([0, b) ∖ U) ≤ ι_ε for every 2 ≤ h ≤ n″. (No condition on u₀ − u₁.) For a depth j,
T_j^wild := #{v ∈ N_j : U(v) is not ε-tame}. At ε = 3/5: β = 1/5, ι = q/1600, and d ≤ (1 − ε)q is d ≤ b/5.

**Lemma C″ [P].** Let ε ∈ (1/2, 1), q ≥ q₁(ε) (defined by 2n″ ≤ β²q/64), 12n″ + 6 ≤ d ≤ (1 − ε)q, n := n″, j := d − n,
U ⊂ [0, b) with |U| = 2j, and c ∈ (ℤ/2^n)². Then Lemma C applies, and its θ satisfies |θ| < ε^(−2), and |θ| < 3·q^(−2) if
U is ε-tame.

*Proof.* u_π ≤ |U| = 2j, so f_π = q − u_π ≥ q − 2j; and 2j = 2d − 2n ≤ 2(1 − ε)q − 2n, so f_min ≥ βq + 2n ≥ 2n (the
hypothesis of Lemma C; n ≥ 2). *Any U:* Lemma C gives −1 ≤ θ ≤ b²/(F′(F′ − 1)) − 1 with F′ = b − 2(d − 1) ≥ 2εq + 2, so
b²/(F′(F′ − 1)) < (2q)²/(2εq)² = ε^(−2) and |θ| < max(1, ε^(−2) − 1) < ε^(−2). *Tame U:* for 0 ≤ l ≤ n − 2 the level is
h = n − l ∈ [2, n], so I_h(S) ≤ ι_ε; f_max ≤ q; f_min − 2l − 1 ≥ βq + 2n − 2l − 1 ≥ βq + 3. The l-th factor of Λ is at most
q·(ι_ε + 2l + 1)/(βq)² ≤ (ι_ε + 2n)/(β²q) ≤ 1/64 + 1/64 = 1/32, so Λ ≤ 2^(−5(n−1)) ≤ 2^(−5·(2/5)log₂ q) = q^(−2). The bracket:
D ≤ |u₀ − u₁| + 2(n − 1) ≤ 2j + 2n − 2 = 2d − 2 and F′ − 1 = 2q − 2d + 1, so D/(F′ − 1) < d/(q − d) ≤ (1 − ε)/ε < 1 and
2D/F′ < 2d/(q − d) < 2; max(D², F′)/(F′(F′ − 1)) ≤ max((D/(F′ − 1))², 1/(F′ − 1)) < 1. So the bracket is < 3 and
|θ| ≤ Λ·bracket < 3q^(−2). ∎

The point [P]: the parity imbalance enters Lemma C only through f_max ≤ q and f_min ≥ q − 2j, and below d ≤ (1 − ε)q
with ε > 1/2 the latter is ≥ βq whatever the parities are. The class imbalances may be a fixed fraction of q, and
n″ ≈ 0.4·log₂ q levels suffice because each factor is ≤ 1/32. (Theorem B's κ-balance asked |u₀ − u₁| ≤ q^(1−κ) and
I_h ≤ q^(1−κ) up to (1 − 3κ)log₂ q, because it covers d up to (1 − ε)q for every ε > 0, where f_min can vanish.)

### 3.2 Proposition U: the one-step relation in additive form, with no lower bound on T

**Proposition U [P].** Let ε ∈ (1/2, 1). For b = 2q with ln b ≥ 2,760 and q ≥ q₁(ε), and every d with
12n″ + 6 ≤ d ≤ (1 − ε)q, n := n″, j := d − n:

  |ρ_d − ρ_(d−1)| ≤ 3q^(−2)·ρ_(d−1) + ε^(−2n)·T_j^wild/M_j + 3·b^(−(d−1)/300).

*Proof.* Theorem R′ at (d, n) and at (d − 1, n − 1) (node depth j in both): q_d = q_jΓ_(j,n) + E₁ and
q_(d−1) = q_jΓ_(j,n−1) + E₂ with |E₁|/p_d, |E₂|/p_(d−1) ≤ b^(−(d−1)/300): this is PE §3 Step 1, whose proof uses of n only
d ≥ 12n + 6 (so that m ≥ 2n + 1, k ≥ (m + 1)/2, m′ ≥ 2n, k′ ≥ m′/2 + 1) and 2d ≤ b, with the referee's arithmetic
(`W3/TL-2Q-PE-REFEREE.md` §2.3: ln b ≥ 2,760 suffices for every d ≥ 41; and p_(d−1) ≥ p_d). Put
W_v := 2^(−n)Σ_{s mod 2^n} g_(n−1)(U(v); cl_(n−1)(v, s)) ≥ 0. Since cl_(n−1)(v, s) depends on s mod 2^(n−1) only,
q_jΓ_(j,n−1) = b^(−j)Σ_{v∈N_j} W_v. By Lemma C (as in PE §3 Step 2: cl_(n−1) = cl_n mod 2^(n−1), F′(F′ − 1)/b² = p_d/p_(d−1)),
g_n(U(v); cl_n(v, s)) = (p_d/p_(d−1))·g_(n−1)(U(v); cl_(n−1)(v, s))·(1 + θ(v, s)), hence

  q_jΓ_(j,n) = (p_d/p_(d−1))·b^(−j)·(Σ_v W_v + R),  R := Σ_{v∈N_j} 2^(−n)Σ_s g_(n−1)(U(v); cl_(n−1)(v, s))·θ(v, s).

Dividing q_d = E₁ + (p_d/p_(d−1))(q_(d−1) − E₂ + b^(−j)R) by p_d:

  ρ_d − ρ_(d−1) = E₁/p_d − E₂/p_(d−1) + R/(b^j·p_(d−1)).

By Lemma C″, |R| ≤ 3q^(−2)·Σ_v W_v + ε^(−2)·Σ_{v wild} W_v. First, Σ_v W_v = b^j(q_(d−1) − E₂), so the first part
contributes at most 3q^(−2)(ρ_(d−1) + |E₂|/p_(d−1)). Second, W_v ≤ 1 (g_(n−1) ≤ 1: there are q^(n−1)·q^(n−1) pairs in a
class), so Σ_{wild} W_v ≤ T_j^wild; and b^j p_(d−1) = M_j·p_(d−1)/p_j with p_(d−1)/p_j = ∏_{t=2j}^{2d−3}(1 − t/b), 2(n − 1)
factors each ≥ 1 − 2d/b ≥ ε (2d ≤ (1 − ε)b), so the second part contributes at most ε^(−2)·ε^(−2(n−1))·T_j^wild/M_j.
Collecting, with 1 + 3q^(−2) ≤ 2: |ρ_d − ρ_(d−1)| ≤ 3q^(−2)ρ_(d−1) + ε^(−2n)T_j^wild/M_j + 3b^(−(d−1)/300). ∎

No hypothesis T_(d−1) ≥ M_(d−1)/2 is used (compare PE Corollary B′, whose induction needed it), and both directions
are bounded: the relation gives upper and lower bounds for ρ_d at once.

### 3.3 Corollary B″ (the reduction), and its relation to (B′)

**Corollary B″ [P].** Let ε ∈ (1/2, 1). There is b₀(ε) such that for every prime q with b = 2q ≥ b₀(ε): if

  **(B″_ε)  T_j^wild ≤ q^(−2)·M_j for every integer j with b/16 − n″ < j ≤ (1 − ε)q − n″,**

then |T_d(2q)/M_d(2q) − 1| ≤ 4·q^(−1/6) for every 1 ≤ d ≤ (1 − ε)q. At ε = 3/5 this is the weak tail law for every
d ≤ b/5, from (B″) as stated in §0.

*Proof.* Let b₀(ε) be such that ln b₀ ≥ 2,760, q ≥ q₁(ε), ⌊b/16⌋ ≥ 12n″ + 6, and the last inequality below holds. Put
d₀ := ⌊b/16⌋. For d ≤ d₀, Theorem A [P (PE)] gives |ρ_d − 1| ≤ 3q^(−1/6). For d₀ < d ≤ (1 − ε)q, Proposition U applies,
and j = d − n″ satisfies b/16 − n″ < j ≤ (1 − ε)q − n″, so by (B″_ε) x_d := |ρ_d − 1| satisfies
x_d ≤ (1 + 3q^(−2))·x_(d−1) + 3q^(−2) + a_d with a_d := ε^(−2n″)q^(−2) + 3b^(−(d−1)/300). By induction on D,
x_D ≤ (1 + 3q^(−2))^(D−d₀)·(x_(d₀) + Σ_{d₀<d≤D}(3q^(−2) + a_d)). Here D − d₀ ≤ q, so (1 + 3q^(−2))^(D−d₀) ≤ e^(3/q) and
Σ 3q^(−2) ≤ 3/q; n″ ≤ (2/5)log₂ q + 2 and log₂(1/ε) < 1 give ε^(−2n″) ≤ ε^(−4)·q^((4/5)log₂(1/ε)) ≤ 16·q^(4/5), so
Σ ε^(−2n″)q^(−2) ≤ 16·q^(−1/5); and Σ_{d>d₀} 3b^(−(d−1)/300) ≤ 6·b^(−d₀/300) (ratio b^(−1/300) ≤ 1/2). Hence
x_D ≤ e^(3/q)·(3q^(−1/6) + 3/q + 16q^(−1/5) + 6b^(−d₀/300)) ≤ 4q^(−1/6) for b ≥ b₀(ε). ∎

**Remark (D4) [P].** With Theorem A′ in place of Theorem A, (B″_ε) is needed only for ⌊0.066·b⌋ − n″ < j ≤ (1 − ε)q − n″:
start the same induction at d₀′ := ⌊0.066·b⌋ with x_(d₀′) ≤ 3q^(−1/30); the same lines give |T_d/M_d − 1| ≤ 4q^(−1/30)
for all d ≤ (1 − ε)q (the sums 3/q + 16q^(−1/5) + 6b^(−d₀′/300) are again of smaller order than q^(−1/30)).

(As in PE Corollary B′ (ii), (PE) then holds on the same range with |η_(j,n′)| ≤ 9q^(−1/6) for the pairs of Theorem R′
with j + n′ ≥ 42: 1 + η = (ρ_d − E/p_d)/ρ_j with both ratios within 4q^(−1/6) of 1 [P, the referee's two lines,
`W3/TL-2Q-PE-REFEREE.md` §9].)

**(B′) implies (B″) [P].** Write ε′ ∈ (0, 1/2) for the parameter of PE's (B′) (PE §4) and ε ∈ (1/2, 1) for that of
(B″_ε); they are different parameters. Let κ ∈ (0, 1/6). For q large, q^(1−κ) ≤ ι_ε and n″ ≤ n_κ = ⌊(1 − 3κ)log₂ q⌋
(since 1 − 3κ > 1/2 > 2/5); then a κ-balanced set satisfies I_h ≤ q^(1−κ) ≤ ι_ε for 2 ≤ h ≤ n″, i.e. it is ε-tame, so
T_j^wild ≤ #{v ∈ N_j: U(v) not κ-balanced}; q^(−2−2log₂(1/ε′)) ≤ q^(−2); and (b/16 − n″, (1 − ε)q − n″] ⊂
[b/16 − n_κ, (1 − ε′)q] because (1 − ε′)q ≥ (1 − ε)q. So (B′) with any ε′ ∈ (0, 1/2) gives (B″_ε). The converse is not
shown.

**The model [P given L].** Let U be a uniform random 2j-subset of [0, b), j ≤ (1 − ε)q. For a level h and a parity π,
Σ_a |#(S ∩ C_a) − #(S ∩ C_(a+2^(h−1)))| (sum over the 2^(h−2) classes a mod 2^(h−1) of parity π, C_x the class of x mod 2^h)
is at most 2^(h−2) + max_s Z_s(U), where s runs over {±1}^(2^(h−2)) and Z_s(U) := Σ_{x∈U} c_s(x), c_s(x) := s_a on C_a,
−s_a on C_(a+2^(h−1)), 0 off E_π (the full alphabet's two classes differ by at most one element). |E Z_s| ≤ 2^(h−2), and
Hoeffding's inequality for sampling without replacement [L: Hoeffding 1963, §6, values in [−1, 1]] gives
P(Z_s − EZ_s ≥ t) ≤ exp(−t²/(4j)). A union bound over s, π and h ≤ n″ gives
P(U not ε-tame) ≤ 2n″·2^(2^(n″−2))·exp(−(ι_ε − 2^(n″−1))²/(4j)); with 2^(n″−2) ≤ q^(2/5) and, at ε = 3/5, 4j ≤ 1.6q,
this is ≤ exp(−q/(4.2·10⁶)) for q large. It says nothing proved about the tree.

## 4. Theorem A′: PE's worst-case method pushed to 0.066·b [P]

**Theorem A′ [P].** There is b₀ such that for every prime q with b = 2q ≥ b₀ and every 1 ≤ d ≤ 0.066·b:
|T_d(2q)/M_d(2q) − 1| ≤ 3·q^(−1/30).

*Proof.* PE's proof of Theorem A (§3, refereed `W3/TL-2Q-PE-REFEREE.md` §§2.1–2.6), with the same n := ⌊log₂ q⌋ − 1
(2^n ≤ q/2), T₁ := 12n + 6, Steps 1 and 3 unchanged (they use only d ≥ T₁ and 2d ≤ b), and Steps 2 and 4 redone.
*Step 2.* For T₁ ≤ d ≤ 0.066b, j = d − n and any U of size 2j: 2j ≤ 0.264q − 2n, u_π ≤ 2j, f_max ≤ q,
I_h(S) ≤ max_π u_π + 2^(h−2) (PE §2, valid for every U). For 0 ≤ l ≤ n − 2: I_(n−l) + 2l + 1 ≤ 0.264q + 2^(n−l−2) and
f_min − 2l − 1 ≥ q − 2j − 2n + 3 ≥ 0.736q, so the l-th factor of Λ is at most
q(0.264q + 2^(n−l−2))/(0.736q)² ≤ (0.264 + 2^(−l−3))/0.541696 ≤ 0.48737·(1 + 0.47349·2^(−l)). Hence
Λ ≤ 0.48737^(n−1)·exp(0.47349·2) ≤ 2.578·0.48737^(log₂ q − 3) = 2.578·8.638·q^(log₂ 0.48737) ≤ 22.27·q^(−1.0368)
(n − 1 ≥ log₂ q − 3; log₂ 0.48737 = −1.03689…). The bracket: D ≤ 2j + 2n − 2 < 0.264q, F′ = b − 2d + 2 > 1.736q, so
2D/F′ < 0.3042 and max(D², F′)/(F′(F′ − 1)) ≤ 0.0232 + 1/q; bracket < 0.33 for q ≥ 200. So |θ̄_d| ≤ 7.35·q^(−1.0368).
*Step 4.* σ := Σ_{T₁≤d≤0.066b}|θ̄_d| ≤ 0.132q·7.35q^(−1.0368) ≤ 0.971·q^(−0.0368) (≤ 1). Every partial product of the
(1 + θ̄_d) lies in [1 − σ, e^σ], and as in PE, |ρ_D − 1| ≤ |ρ_(T₁−1) − 1|·e^σ + (e^σ − 1) + e^σ·6b^(−(T₁−1)/300) with
|ρ_(T₁−1) − 1| = O(log² b/b) (Lemma Z). Since e^σ − 1 ≤ 1.72σ ≤ 1.67q^(−0.0368) ≤ 1.67q^(−1/30), the bound 3q^(−1/30) holds
for b ≥ b₀ (ln b₀ ≥ 2,760 and large enough for the O(log² b/b) and b^(−(T₁−1)/300) terms). For d < T₁, Lemma Z. ∎

This is the end of the method: with 0.264 replaced by z = 4c the leading factor is z/(1 − z)², which is < 1/2 iff
c < (2 − √3)/4 = 0.06699…, and with it below 1/2 by a margin Λ beats the ~q terms of the sum (PE §3, "Where the
constant 1/16 comes from"). [J] The extension is real but small; it is recorded because the brief counts any explicit
c > 1/16, not because it is a step towards b/5.

## 5. Why the routes of leads 2, 3 and 5 do not prove (B″) with a PARITY-FREE notion: the arithmetic [J]

(Repaired after the referee's D1. The first version claimed this for every balance notion; its premise
"t ≤ q/50 for every notion Lemma C can use" is false for notions that also bound |u₀ − u₁|, which keep f_min near
q − j instead of βq: the referee's example |u₀ − u₁| ≤ 0.2q, I_h ≤ 0.17q has every factor of Λ ≤ 0.476 for j ≤ 0.4q.
Everything below is restricted to parity-free notions; parity-controlled notions are §8.)

All three routes bound a count of wild nodes at depth j by a Chernoff-type argument over the tree, and they all
reduce to the same accounting. I state the necessary conditions I use, then the numbers. These are judgements about
proof schemes, not theorems; the numbers are exact consequences of the stated conditions.

*The statistic.* A wild node has, for some h ≤ n″ and parity π, Σ_a|diff_a| > ι; by §3.3 this forces Z_s(U) ≥ ι − 2^(h−1)
for some sign pattern s. In the model, Var Z_s = 2j·(1/2)·(1 − 2j/b)(1 + o(1)) =: σ², with 0.109q·(1 − o(1)) ≤ σ² ≤ 0.25q on
b/16 − n″ < j ≤ b/5 (minimum at j ≈ q/8: (q/8)(7/8)). Any PARITY-FREE balance notion that Lemma C can use at
ε = 3/5 has threshold t ≤ q/50: without a parity condition only f_min ≥ βq is known, the l-th factor of Λ is bounded
by (t + 2n)/(β²q), and only with t < β²q/2 = q/50 is that below 1/2. So
t²/σ² ≤ (q/50)²/(0.109q) = 0.0037q; for §3's ι = q/1600, t²/σ² ≤ 3.6·10⁻⁶·q.

*(1) Chernoff with forbidden lists, one tilt per n levels (PE §5 item 2; lead 3).* Each tilt by a list of density λ on
the deviating side must beat the polynomial losses of the step (at least q^K with K ≥ 2: the factor ε^(−2n) and the sum
over ~q depths), which needs λt ≥ K·ln q (the model's mgf gives exp(−λt + λ²σ²/2)). The tilts along one chain act on
the same statistic, and the tilted mean moves by about σ²·Σλ; once σ²Σλ ≥ t the event is no longer a deviation under
the tilt. So a chain can carry at most N_avail ≤ t²/(σ²K ln q) tilts. Proposition U needs a bad term every level, each
needing the induction at depth d − n with the larger list: a chain has N_need ≥ (b/5 − b/16)/n ≥ 0.275q/log₂ q tilts
(n ≤ log₂ q, since the levels above log₂ b do not contract, §1). Hence N_avail/N_need ≤ 0.0037·log₂ q/(0.275·K·ln q)
= 0.0194/K < 10⁻² for the best parity-free threshold, and ≤ 3.6·10⁻⁶·0.4·1.443/(0.275K) < 10⁻⁵ for ι = q/1600
with n″. The ratio does not depend on q: no choice of κ, ε or block length changes the order of magnitude.

*(2) The grid (lead 2).* Tilts only at grid depths, the descendants of the grid nodes bounded otherwise. Inside a cell
the descendants of bad grid nodes are the problem: either they are carried by Proposition U with the list (then their
own bad terms need tilts every n levels and (1) applies unchanged), or they are bounded per level by a per-node
child bound; with ch ≤ b − 2i (P1T Lemma 2) the loss is exp(Σ_i ln(b/(b − 2i − 1))) ≥ exp(Σ_{b/16≤i≤b/5} 2i/b) ≥ exp(0.072q),
while the whole Chernoff gain along a chain is at most exp(t²/σ²) ≤ exp(0.0037q) for parity-free notions. The cell
length does not enter.

*(3) Moments with a positive weight (lead 5).* With Proposition W and Lemma C″, for G = (Z_s(U_(<j₀))/(2j₀))^(2p) and
(d − 1) − ⌊(d − 1)/6⌋ ≥ j₀, the G-weighted count should satisfy (not written, §1 lead 5) the one-step relation with relative error 3q^(−2) + ε^(−2n″)·(Σ_{wild} G·W)/(Σ G·W). The wild
nodes can carry G = 1 each against a mean of order (σ/(2j₀))^(2p) ≈ (c/q)^p, so summed over ~q depths the error is
small only if the wild share is ≤ q^(−p−1)·ε^(2n″)·c^p ≈ q^(−p−1.6); the 2p-th moment itself bounds the wild share only
by (σ²/t²)^p·C_p ≤ C_p·(6.4·10⁵/q)^p at ι = q/1600, i.e. by q^(−p) up to constants. Using a higher moment for the error of a
lower one (Hölder) moves the problem to the highest moment used, which is never controlled.

For parity-free notions, what all three lack is the same [J]: a mechanism by which the tree RESTORES the class balance of U(v) step by step
(the drift of lead 4), or an upper bound for the descendants of unbalanced nodes that loses at most ~10⁻⁵·(levels)
in the exponent. Lemma C gives neither: it is a statement about the top digit of a block given balanced free letters.

## 6. Computation [C]

Program `W3/tl2q-bp/bal.c` (mine, written for this report; shares no code with `W3/tl2q/` or `W3/tl2q-pe/`): exact
depth-first enumeration of the tree at b = 2q with 128-bit residues; for every node of depth j it records |u₀ − u₁|,
I_2(S) and I_3(S) (definitions of PE §2), and the same three statistics for 200,000 uniform random 2j-subsets per depth
(Monte-Carlo model); for the nodes of one depth J0 it prints the number of their descendants at the last depth K.
Analysis `W3/tl2q-bp/ana.py` → `W3/tl2q-bp/ana_out_1.txt`; raw outputs `W3/tl2q-bp/m4/bal_22_11.txt`, `bal_26_7.txt`,
`bal_34_5.txt`. Run on the M4 (run1, §7). **Check:** the T_j reproduce TL2Q §1.2 at every depth (b = 22: 0.8571,
0.8326, 0.8267, 0.8237, …, 0.8256; b = 26: 0.8800, 0.8987, 0.9014, 0.9009, …; b = 34: T_5 = 9,662,240, the referee's recount).

Findings (b = 22 full depth 11, b = 26 to depth 7, b = 34 to depth 5; tree value / model value):
- **Class imbalances I_2, I_3 follow the model** at every depth from j = 3 on: means within 3 % (e.g. b = 26, j = 6:
  I_2 2.03/2.06, I_3 2.66/2.68; b = 34, j = 5: 2.20/2.21, 2.79/2.86), and the shares above the model's 99 % quantile
  within a factor 2 in either direction (b = 26, j = 6: 0.0040/0.0045 for I_2, 0.0089/0.0090 for I_3).
- **The parity imbalance is slightly heavier than the model**: mean 2.06/1.97 (b = 26, j = 6), share above the model's
  99.9 % quantile 0.00035/0.00018 (b = 26, j = 6), 0.00050/0.00034 (b = 34, j = 5). At j = 1 it is always 2 [P: digit 0 of
  N² and of N³ have the parity of N, so the two first letters have the same parity]. By Lemma C″ the parity imbalance
  does not matter for Lemma C below depth q/2.
- **Descendants do not depend on the imbalance of the ancestor**: for the nodes of depth 4 (b = 22, 26) and 3 (b = 34),
  the mean number of descendants at the last depth, by value of |u₀ − u₁|, of I_2 and of I_3, is within 0.98–1.03 of the
  overall mean in every bin with more than 400 nodes (bins of a few dozen nodes reach 0.94–1.20).

[J] These bases are far below the theorem's range (ι = q/1600 < 1 here, n″ ≤ 3); the data only say that nothing in
small trees contradicts (B″), and that the descendant bound which lead 2 needs looks true there with ratio ≈ 1. They
are not evidence about b ≥ e^(2760).

## 7. Where I stop, what is not covered, hygiene

**Where I stop.** The weak tail law |T_d/M_d − 1| ≤ 4q^(−1/6) on b/16 < d ≤ b/5 is proved here only conditionally, on

  (B″) #{v ∈ N_j : I_h([0, b) ∖ U(v)) > q/1600 for some 2 ≤ h ≤ ⌈(2/5)log₂ q⌉ + 1} ≤ q^(−2)·M_j  for b/16 − n″ < j ≤ b/5 − n″

(Corollary B″ at ε = 3/5). (B″) is implied by PE's (B′) and is weaker in four ways (no parity condition; linear
threshold; about 0.4·log₂ q levels instead of (1 − 3κ)log₂ q; q^(−2) instead of q^(−3.48)). It is not proved. Unconditionally
the range reached is d ≤ 0.066·b (Theorem A′), the limit of the worst-case method. §5 gives the arithmetic by which
tilting by forbidden lists (with or without a grid) and positive moments fail for PARITY-FREE notions such as
ε-tame. With a parity condition (§8) the reductions sharpen — (P_par), a single statistic, for d < b/6; (B‴), eleven
linear statistics, for d ≤ b/5 — but no counting route closes: for b/5 the class budget falls short (exact
inequality in §8.4 (i)), parity by fixed-size lists fails identically (§8.4 (ii)), and parity by weights needs the
two unproved inequalities (W1), (W2) of §8.4 (iii). Leg 3 (§9) then proves (P_par) directly on y ≤ 0.17 and
the weak tail law for d ≤ 0.085·b (Theorem P); beyond that, nothing.

**Proved here [P]:** Proposition W; Lemma C″; Proposition U; Corollary B″; "(B′) ⇒ (B″)"; Theorem A′; the facts in
the verdicts on leads 1, 2, 4, 5 marked [P]; and in §8: Lemma C♮, Corollaries C♮1, C♮2, Proposition U♮, Corollaries
B^par, B‴, Lemma C^ω, the top-letter formula of (d). **Proved given an outside inequality [P given L]:** the model bound for
(B″) (Hoeffding). **Judgement [J]:** §5, §8.4 and the parts of §1 marked [J]. **Computed [C]:** §6; `region.py`, `wchain.py` (§8.4).

**Not covered.** (B″) itself; a weighted Lemma C (lead 4) beyond the obstruction named; Proposition U for a tree
with forbidden lists written in full (the normalisation by the model weight is not written; Proposition W covers the
main step); an explicit b₀ for Corollary B″ and Theorem A′ beyond "ln b₀ ≥ 2,760 and large enough"; depths beyond q/2
(ε ≤ 1/2), where f_min can vanish and the parity condition returns; the (PE) form beyond the one-line remark; small
bases (nothing here is about b < b₀).

**Hygiene.** ivory: only editing and one analysis run (`ana.py` on the three outputs, about two seconds, under
`nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 120`, load 0.03 read in the same call before). Nothing under
/tmp or /dev/shm; nothing compiled on ivory. M4 (`~/claude/w3-tl2q-bp/`): one run, run1 (`run1.sh`: `cc -O2 bal.c`, then
`bal` at b = 22, 26, 34 one after the other), PID 12278, started 10:48:37 UTC 2026-12-24 (`date -u` in the starting
call), `nohup nice -n 19`, busy count 0 read in a call of its own before; end marker `run1.done` = 10:49:51 UTC, read
once at 10:56:40 UTC; `ps -p 12278` empty at 10:57:40 UTC. eventeo not used; no hold file. No subagent, nothing sent
or pushed. Leg 2 (from 11:13 UTC): on ivory two plain-Python budget calculations, `W3/tl2q-bp/region.py` (five
starting points, outputs `region_out.txt`; four of them first run once to the screen) and `wchain.py`
(`wchain_out.txt`), each under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout` ≤ 120 s, one at a time, load read
in the same call (0.11, 0.03). **Possible slip:** I did not time them; some may have taken more than "a few seconds"
(all ended within their timeouts). The M4 was not used in leg 2. A copy of the report before the repairs is
`W3/tl2q-bp/TL-2Q-BP.before-repairs.md`. Leg 3: M4 run2 (§9.4: PID 13196, 11:46:30–11:46:45 UTC, busy count 0
before, marker read once, measured 15 s in all); ivory: `p1.py 5 4` twice (0.1 s) and `range.py` once (under a
second), under the full wrapper, load 0.09/0.07/0.01. **The harness declined** one ivory command (an earlier, heavier
version of `range.py` with a 250 s timeout); I did not run that version anywhere; I replaced it by the light version
(a one-dimensional bisection, under a second), which is a different computation, not the declined one moved elsewhere.
Nothing of mine runs anywhere.

## 8. Leg 2: parity-controlled balance notions (after the referee's report)

*Written 2026-12-24 from 11:13 UTC on the director's second brief (the referee's §8 leads, the director's
observation (d)). Every statement is labelled; §§8.1–8.3 are proofs, §8.4 is budget arithmetic.*

### 8.1 Lemma C♮: the factor of Λ with free thresholds [P]

**Lemma C♮.** Let b = 2q, n ≥ 2 with 2^n ≤ q/8, U ⊂ [0, b) with |U| = 2j, S := [0, b) ∖ U, y := j/q, a ∈ [0, 1),
2 ≤ H ≤ n (H = 1: no class condition) and t_h ≥ 0 (2 ≤ h ≤ H). Assume |u₀ − u₁| ≤ aq, I_h(S) ≤ t_h·q for 2 ≤ h ≤ H, and
g := 1 − y − a/2 − 2n/q > 0. Then Lemma C applies to U and every class c, and its θ satisfies |θ| ≤ Λ♮·B♮ with

  Λ♮ := ∏_{h=2}^{n} φ_h,  φ_h := (1 − y + a/2)(J_h + 2n/q)/g²,  J_h := t_h (h ≤ H),  J_h := y + a/2 + 2^(h−2)/q (h > H),
  B♮ := 2D/F′ + max(D², F′)/(F′(F′ − 1)),  D := aq + 2n,  F′ := b − 2j − 2(n − 1).

*Proof.* u₀ + u₁ = 2j and |u₀ − u₁| ≤ aq give j − aq/2 ≤ u_π ≤ j + aq/2, so f_max ≤ (1 − y + a/2)q and
f_min ≥ q − j − aq/2 = gq + 2n ≥ 2n (Lemma C's hypothesis). For 0 ≤ l ≤ n − 2 and h := n − l: f_min − 2l − 1 ≥ gq and
f_min − 2l ≥ gq; I_h(S) + 2l + 1 ≤ (J_h q) + 2n, using I_h(S) ≤ t_h q for h ≤ H and, for h > H, I_h(S) ≤ max_π u_π + 2^(h−2)
(PE §2, valid for every U). So the l-th factor of Λ is ≤ (1 − y + a/2)q·(J_h q + 2n)/(gq)² = φ_h. Lemma C's D is
≤ |u₀ − u₁| + 2(n − 1) ≤ D. ∎

**Corollary C♮1 (parity alone, d < b/6) [P].** Let 0 < y₁ < 1/3 and a ∈ (0, 1) with
φ := (1 − y₁ + a/2)(y₁ + a/2)/(1 − y₁ − a/2)² < 1/2 (such a exist: φ → y₁/(1 − y₁) < 1/2 as a → 0), δ₁ := log₂(1/φ) − 1 > 0,
n := ⌊log₂ q⌋ − 3, H = 1. For q ≥ q₂(y₁, a) and every U with |U| = 2j, j ≤ y₁q and |u₀ − u₁| ≤ aq:
|θ| ≤ C₁·q^(−1−δ₁), C₁ := 6·e^(1/(8a))·φ^(−5).
*Proof.* (1 − y + a/2)(y + a/2 + e) has y-derivative 1 − 2y − e > 0 for y < 1/3 and small e, and g decreases in y, so φ_h
is largest at y = y₁: φ_h ≤ φ·(1 + (2^(h−2) + 2n)/(q(y₁ + a/2)))·(1 + O(n/q)). Since Σ_{h≤n} 2^(h−2) ≤ 2^(n−1) ≤ q/16,
∏_h(1 + 2^(h−2)/(q·a/2)) ≤ e^(1/(8a)), and the other corrections are 1 + o(1). With n − 1 ≥ log₂ q − 5:
Λ♮ ≤ 2e^(1/(8a))·φ^(log₂ q − 5) = 2e^(1/(8a))φ^(−5)·q^(−1−δ₁). B♮ ≤ 3: 2D/F′ ≤ (a + o(1))/(1 − y₁) ≤ 1.6, (D/(F′ − 1))² ≤ 0.6,
1/(F′ − 1) ≤ 1. ∎ Examples: y₁ = 0.3, a = 0.03: φ = 0.4800, δ₁ = 0.059; y₁ = 0.2, a = 0.15: φ = 0.4578, δ₁ = 0.127.

**Corollary C♮2 (d ≤ b/5: parity and the classes mod 4 and 8) [P].** Let n := ⌊log₂ q⌋ − 3, a = 1/50, H = 3,
t₂ = t₃ = q^(−0.3). For q large and every U with |U| = 2j, j ≤ 0.4q, |u₀ − u₁| ≤ q/50, I_2(S) ≤ q^(0.7), I_3(S) ≤ q^(0.7):
|θ| ≤ 37·q^(−1.077).
*Proof.* At y ≤ 0.4: for h = 2, 3, φ_h ≤ 0.61·(q^(−0.3) + 2n/q)/(0.59 − o(1))² ≤ 1.76q^(−0.3); for h ≥ 4 (monotone in y as
above, 1 − 2y − e > 0 at y = 0.4), φ_h ≤ 0.71847·(1 + (2^(h−2) + 2n)/(0.41q))(1 + o(1)) with
0.71847 = 0.61·0.41/0.59², and ∏_{h≥4}(1 + 2^(h−2)/(0.41q)) ≤ e^(1/(16·0.41)) ≤ 1.17. So
Λ♮ ≤ 3.1·1.17·0.71847^(n−3)(1 + o(1)) ≤ 3.7·0.71847^(log₂ q − 7)·q^(−0.6) ≤ 37.4·q^(−0.6−0.4770)·(1 + o(1))
(0.71847^(−7) = 10.12, log₂(1/0.71847) = 0.4770). B♮ ≤ 1. ∎

### 8.2 Proposition U♮ and the two reductions [P]

**Proposition U♮ [P].** Let 𝒩 be a property of letter sets, n ≥ 2, d₁ ≤ d₂ with 12n + 6 ≤ d₁, ε̂ := 1 − 2d₂/b > 0,
ln b ≥ 2,760, and suppose that for every d₁ ≤ d ≤ d₂ and every U with |U| = 2(d − n) Lemma C's θ (block length n) satisfies
|θ| ≤ η* when U has 𝒩. Then for d₁ ≤ d ≤ d₂, with j = d − n and T_j^(¬𝒩) := #{v ∈ N_j: U(v) lacks 𝒩}:
|ρ_d − ρ_(d−1)| ≤ η*ρ_(d−1) + ε̂^(−2n)·T_j^(¬𝒩)/M_j + 3b^(−(d−1)/300).
*Proof.* Proposition U's proof (§3.2) word for word, with "ε-tame" replaced by 𝒩, 3q^(−2) by η*, and ε by ε̂; it used
only: |θ| ≤ η* on 𝒩, |θ| < ε̂^(−2) always (Lemma C: F′ = b − 2d + 2 ≥ ε̂b + 2), and p_(d−1)/p_j ≥ ε̂^(2(n−1)) (2d ≤ (1 − ε̂)b). ∎

**Corollary B^par (parity alone) [P].** Let y₁ ∈ (0, 1/3), a, φ, δ₁ as in Corollary C♮1, n := ⌊log₂ q⌋ − 3. There is
b₀(y₁, a) such that for b = 2q ≥ b₀: if

  **(P_par)  #{v ∈ N_j : |u₀(v) − u₁(v)| > a·q} ≤ q^(−2−2log₂(1/(1−y₁)))·M_j  for ⌊0.066·b⌋ − n < j ≤ y₁q − n,**

then |T_d/M_d − 1| ≤ 4·q^(−δ₃) for every 1 ≤ d ≤ y₁q (that is, d ≤ (y₁/2)·b), δ₃ := min(1/30, δ₁)/2.
*Proof.* d₀′ := ⌊0.066b⌋; Theorem A′ gives |ρ_d − 1| ≤ 3q^(−1/30) for d ≤ d₀′. For d₀′ < d ≤ y₁q: j = d − n ≤ y₁q − n, so
Corollary C♮1 gives η* = C₁q^(−1−δ₁) on the nodes with |u₀ − u₁| ≤ aq, and Proposition U♮ applies with d₂ = y₁q,
ε̂ = 1 − y₁; ε̂^(−2n) ≤ (1 − y₁)^(−2log₂ q) = q^(2log₂(1/(1−y₁))), so the bad term is ≤ q^(−2). As in Corollary B″:
x_D ≤ (1 + η*)^q·(x_(d₀′) + qη* + q·q^(−2) + 6b^(−d₀′/300)) ≤ e^(C₁q^(−δ₁))(3q^(−1/30) + C₁q^(−δ₁) + 1/q + o(1/q)) ≤ 4q^(−δ₃) for large q. ∎

**Corollary B‴ (d ≤ b/5) [P].** For b = 2q ≥ b₀: if

  **(B‴)  #{v ∈ N_j : |u₀ − u₁| > q/50, or I_2(S(v)) > q^(0.7), or I_3(S(v)) > q^(0.7)} ≤ q^(−3)·M_j  for ⌊0.066·b⌋ − n < j ≤ 0.4q − n**

(n = ⌊log₂ q⌋ − 3), then |T_d/M_d − 1| ≤ 4q^(−1/30) for every d ≤ b/5.
*Proof.* As Corollary B^par with Corollary C♮2: η* = 37q^(−1.077), ε̂ = 3/5, ε̂^(−2n) ≤ q^(2log₂(5/3)) = q^(1.4739), bad term
≤ q^(−1.526) per step, Σ ≤ q^(−0.526); qη* = 37q^(−0.077) = o(q^(−1/30)). ∎

(B‴) involves at most eleven linear statistics of the letter set (the parity count; for I_2 one class difference per
parity; for I_3 two per parity, through their four sign patterns). It is not comparable with (B″) by implication (it
adds a parity condition and drops the classes above 8). **Model [P given L, Hoeffding as in §3.3]:** P(|u₀ − u₁| > aq)
≤ 2exp(−a²q/(4y)) exactly (E(u₀ − u₁) = 0); P(I_2 > q^(0.7)) and P(I_3 > q^(0.7)) are ≤ 8exp(−(q^(0.7) − 2)²/(4j)).

### 8.3 Lemma C^ω: Lemma C with weights on the parities [P]

The exchanges τ_l of Lemma C replace a letter by one of the same parity (h ≥ 2), so weights that depend on the parity of
each letter are invariant under them — unlike the class weights of lead 4.

**Lemma C^ω.** In the setting of Lemma C, let ω: {0, 1} → (0, ∞), r := max ω/min ω, and for a lower configuration ω̃
let H(ω̃) := ∏ ω(parity) over its 2(n − 1) letters. Then

  Σ_{(X,Y) counted by G_n(S; c)} ∏_{all 2n letters} ω(parity) = Σ_{ω̃} H(ω̃)·Ψ₀₀(Δ′(ω̃)) + R,
  Ψ₀₀(Δ′) := ¼Σ_{ρ₂,ρ₃∈{0,1}} ω(ρ₂)ω(ρ₃)·f′_(ρ₂)(f′_(ρ₃) − [ρ₂ = ρ₃]),  |R| ≤ 3·Λ·r^(2(n−1))·(max ω)²·((F′ + D)²/4)·Σ_{ω̃} H(ω̃),

with Λ, D, f′ as in Lemma C (f′_ρ = (F′ ± Δ′)/2).
*Proof.* Given ω̃ the weighted number of completions is Ψ(ε₂, ε₃) := ω(ρ₂)ω(ρ₃)f′_(ρ₂)(f′_(ρ₃) − [ρ₂ = ρ₃]); write it as
Ψ₀₀ + ε₂Ψ₁₀ + ε₃Ψ₀₁ + ε₂ε₃Ψ₁₁ (ε_i = ±1); each Ψ_ab is an average of ±Ψ, so |Ψ_ab| ≤ max ω²·(F′ + |Δ′|)²/4. The involution τ of
Lemma C (c) keeps H (the exchanged letters have equal parity), Δ′ and ε₃ and reverses ε₂; so Σ_ω̃ H·ε₂(Ψ₁₀ + ε₃Ψ₁₁) is the
same sum over Fix_x, and Σ_ω̃ H·ε₃Ψ₀₁ the same over Fix_y. In Lemma C (d), choose y₀, x₀, y₁, … in order: every choice
of a letter of forced parity π has weight ω(π); all lower configurations together weigh at least
∏_l min_π ω(π)(f_min − 2l)·min_π ω(π)(f_min − 2l − 1), and Fix_x at most ∏_l max_π ω(π) f_max·max_π ω(π)(I_(n−l) + 2l + 1); the
ratio is ≤ Λ·r^(2(n−1)), and the same for Fix_y. ∎

The factor r^(2(n−1)) multiplies every factor of Λ by r²; for the tilt ω(0)/ω(1) = e^(±τ) that is e^(2τ) per level.

**The director's observation (d) [P, as a statement about the top letter].** If a letter is uniform among the free
letters of its forced parity π (as the top letter of a block is, given the lower configuration, in Lemma C (a)), and
the weight is e^(τ) on a class C, e^(−τ) on its sibling C′ (both inside E_π) and 1 elsewhere, its mean weight is
exactly 1 + [(s_C + s_C′)(cosh τ − 1) + (s_C − s_C′)sinh τ]/f_π, with s_C,
s_C′ the free letters in C, C′; since s_C − s_C′ = −D + (|C| − |C′|), this is 1 + (s_C + s_C′)(cosh τ − 1)/f_π − (D/f_π)sinh τ +
O(sinh τ/f_π), and it is exactly 1 when the forced parity is not π. So the upper bound max(1, ·) holds whatever the
forced parity does. [J] This is the drift for the TOP letter only; the lower letters of the block carry the same
class weight, and their exchanges in Lemma C change it (lead 4), so it does not yet give a weighted one-step relation.

### 8.4 Counting the bad nodes: the budget [J, with exact arithmetic and C]

The two kinds of badness (§0 of the second brief): class imbalance (h ≥ 2, classes inside one parity: both letters'
classes are free given the parity) and parity imbalance (h = 1: the square digit's parity is forced by the node, the
cube digit's parity free for odd N). The tools: tilts by forbidden lists (Laplace, Proposition W), weights on the
positions below the top block, parity weights through the top block (Lemma C^ω), the grid. In every scheme the
one-step relation (Proposition U♮) has a bad term at every depth, bounded through a tilted count at depth d − n, whose
own one-step relation again has a bad term: a chain makes one tilt per n ≈ log₂ q levels, and each tilt must gain
K·ln q with K = 1 + 2log₂(1/ε̂) (the factor ε̂^(−2n) and the sum over ≤ q depths; the hypothesis constant cancels,
because it appears on both sides). Per unit of y = j/q a chain therefore spends K·ln 2 in units of gain/q
(q/n tilts of K ln q each). The constraints below are exact consequences of these conditions.

**(i) Class statistics, needed for b/5 — falls short.** For a class difference at level h with threshold t_h·q spread
over its 2^(h−2) pairs, a list tilt per pair has variance ≈ 4qy(1 − y)/2^h and threshold 4t_hq/2^h, so the total gain a
chain can draw from it is ≤ 2t_h²q/(2^h y(1 − y)) (beyond that the tilted mean passes the threshold); the chain needs
(0.4 − 0.132)·K·ln 2·q of it at d ≤ b/5. With y = 0.4 and K ≥ 2.47 the ratio is ≤ 44.7·t_h²/(2^h K) ≤ 4.5·t_h²; so each
level that is tilted needs t_h ≥ 0.47, i.e. φ_h ≥ 1.75·0.47 = 0.82 at y = 0.4, a = 1/50. But Λ♮ ≤ q^(−1) needs the class
levels to contribute q^(−0.523) beyond the parity-controlled levels' 0.71847^(log₂ q) = q^(−0.477), i.e. at least
0.523·log₂ q/log₂(1/0.82) = 1.83·log₂ q levels with φ_h ≤ 0.82 — more than the block has (n < log₂ q). **The inequality
that fails:** 44.7·t_h²/(2^h K) ≥ 1 on every tilted level is incompatible with ∏_{tilted h} 1.75·t_h ≤ q^(−0.523) at y = 0.4.
(For Corollary C♮2's thresholds q^(0.7), t_h = q^(−0.3), the ratio is ≤ 4.5·q^(−0.6): a shortfall by the factor 0.22·q^(0.6).) Weights on classes through the top block
are excluded by lead 4's obstruction; prefix weights do not change the budget.

**(ii) Parity by fixed-size random lists — never terminates.** Use lists A₀ ⊂ E_0, A₁ ⊂ E_1 of fixed sizes k_π = κ_π q,
uniform (so the model count M_d(k₀ + k₁) is deterministic and E_A T_d(A) = Σ_v C(q − u₀, k₀)C(q − u₁, k₁)/(C(q, k₀)C(q, k₁)),
an exact Laplace identity). Lemma C♮ must then be applied to U ∪ A, whose size is 2j + k: the effective depth is
y_eff := y + (κ₀ + κ₁)/2, and a tilt of k′ letters in E_π gains, per letter, g = ln(r_bad/r̄) where for the event
"too few letters of parity π" r_bad = (1 − κ_π − x_bad)/(1 − κ_π), r̄ = (1 − κ_π − x̄)/(1 − κ_π), x̄ the tilted mean of u_π/q.
Since x_bad ≥ 0, g ≤ L := −ln(1 − 2y/(2 − κ₀ − κ₁)) (the same bound for the other parity, since the tilted mean of
u_π′/q is 2y(1 − κ_π′)/(2 − κ₀ − κ₁)) ≤ L_e := −ln(1 − y_eff) (because y/(1 − κ/2) ≤ y + κ/2). A chain adds
dκ = K·ln 2/g per unit of −y, with K = 1 + (2/ln 2)·L_e, so

  d y_eff/d(−y) = −1 + (ln 2/2)·K/g ≥ −1 + (ln 2/2)(1 + (2/ln 2)L_e)/L_e = (ln 2)/(2L_e) > 0

along EVERY chain (both directions of tilt, any mixture). So y_eff never decreases below its start y₁: a chain
started above the worst-case zone (y_eff ≤ 0.132, where it could stop) never returns to it, and the zone with no bad
nodes (2y + |κ₀ − κ₁| ≤ a(y_eff)) is reached only if a(y_eff) stays large while y_eff grows. [C] `W3/tl2q-bp/region.py`
(continuum version of exactly these rules, usable a = largest a with φ(y_eff, a) ≤ 0.49, all mixtures of the two moves,
output `region_out.txt`): starting at y₁ = 0.135, 0.14, 0.16, 0.18, 0.2 every chain leaves the usable region after
Δy ≤ 0.011 (y₁ = 0.135: at y = 0.1245 with κ₀ = 0.13, κ₁ = 0.195; y₁ = 0.2: at y = 0.194). **The inequality that fails:**
(ln 2/2)·K < g along a chain; it fails identically, since g ≤ L_e and K ≥ 1 + (2/ln 2)L_e.

**(iii) Parity by weights through the top block (Lemma C^ω) — two missing inequalities.** Weights do not shrink the
alphabet, so y_eff = y; a tilt e^(−τu₀) moves the tilted mean of u₀/q by about τy(1 − y)/2 and gains (a − τy(1 − y))q/2 per
unit of τ against "Δ < −aq"; the chain grows τ by dτ/d(−y) = 2ln2·K/(a − τy(1 − y)), and ends (no bad nodes possible)
once 2y ≤ a. [C] `W3/tl2q-bp/wchain.py` → `wchain_out.txt`: with Lemma C^ω as proved (every factor of Λ times e^(2τ), so a
must satisfy φ(y, a)e^(2τ) ≤ 0.49) no chain started above y₁ = 0.132 ends (y₁ = 0.133 sticks at y = 0.088, τ = 0.64);
**without** the factor e^(2τ), chains started up to y₁ = 0.214 end (τ reaches 2.0), which would correspond to d ≤ 0.107·b.
So the weight route needs two inequalities that are not proved: (W1) Lemma C^ω with Λ^ω ≤ poly(q)·Λ, i.e. without
r^(2(n−1)), for |τ| ≤ 2.1; (W2) a weighted one-step relation: by Lemma C^ω the main term is Σ H·Ψ₀₀(Δ′), whose factor
Ψ₀₀ depends on the node's Δ′ (it is the model's restoring transition), so the tree's tilted count must be compared with
the model's through the whole distribution of Δ, not one number; bounding Ψ₀₀ by its maximum over |Δ′| ≤ aq loses
1 + O(τa) per level, i.e. exp(O(τaq)) in all. I have neither.

**(iv) The director's question (d).** In the single-tilt form (the bad nodes' share under e^(τΔ) bounded by the same
Chernoff), the share is ≤ e^(τ(2j − aq)) up to model factors, which is < 1 only when aq > 2j — where no node is bad. With
a parity condition the threshold is a constant fraction of the largest imbalance 2j (a/2y ≈ 0.8 at y = 0.15), but the
inequality aq > 2j is still never met in the range that matters; nesting the tilts replaces the max-weight bound by the
budgets (ii), (iii), which is where the obstacle now sits.

### 8.5 Result of leg 2

- **Proved [P]:** Lemma C♮, Corollaries C♮1, C♮2, Proposition U♮, Corollaries B^par and B‴, Lemma C^ω, the top-letter
  formula of (d). In words: below d < b/6 Lemma C needs ONLY the parity count of the letter set (any linear fraction a of
  q with φ(y₁, a) < 1/2), and up to b/5 it needs the parity count and the classes mod 4 and 8 — eleven linear statistics.
- **Not proved (in leg 2):** (P_par), (B‴), and any range beyond 0.066·b (leg 3, §9, proves (P_par) for y ≤ 0.17). No route of §8.4 closes: (i) falls short for b/5 (exact
  inequality stated); (ii) fails identically (y_eff increases along every chain); (iii) needs (W1) and (W2), and with
  them the continuum budget would reach d ≈ 0.107·b [C, heuristic accounting, not a proof].
- **The narrowest open statements of this route:** (P_par) for d < b/6, (B‴) for b/5; and, for the weight route, (W1).

## 9. Leg 3: the parity of the square (or cube) digits is a fair chain; (P_par) and the weak tail law to 0.085·b

*Written from 11:40 UTC 2026-12-24 on the director's third brief (leads P1, P2). Verdict on the leads: P1 is
correct for i ≥ 2 (not for i = 1: the first letter is not uniform in its parity class); its consequences (i)–(iii)
hold with that correction; (iv), "P(distinct | pattern) = (q)_(j₀)(q)_(j₁)/q^j exactly", is FALSE (§9.4); P2's rate
E₁ is not justified as written (it multiplies the pattern and distinctness probabilities as if independent), but a
proved substitute (Proposition P2) gives the same kind of range, y₁* = 0.1803.*

### 9.1 Lemma P1 [P]

**Lemma P1.** Let q ≥ 5 be prime, b = 2q, j ≥ 2, e ∈ {2, 3}, μ ∈ ℤ/2^j fixed. Let ρ be uniform on the units of ℤ/q^j,
N ∈ ℤ/b^j the residue with N ≡ μ (mod 2^j), N ≡ ρ (mod q^j), X ∈ [0, b^j) the representative of N^e mod b^j, d_0, …, d_(j−1)
its base-b digits, π_i := d_i mod 2, X_(<i) := Σ_(k<i) d_k b^k, 𝒢_i := σ(d_0, …, d_(i−1)), and write d_i = π_i + 2k_i with
k_i ∈ [0, q). Then:
(a) π_0 = μ^e mod 2, and for 1 ≤ i ≤ j − 1, π_i is a function of μ and d_0, …, d_(i−1) (𝒢_i-measurable);
(b) for 1 ≤ i ≤ j − 1, conditionally on 𝒢_i, d_i is uniform on the q letters of parity π_i, i.e. k_i is uniform on [0, q);
(c) for 2 ≤ i ≤ j − 1, π_i = β_i ⊕ (k_(i−1) mod 2) with β_i 𝒢_(i−1)-measurable; hence
P(π_i = 0 | 𝒢_(i−1)) ∈ {(q + 1)/(2q), (q − 1)/(2q)}.

*Proof.* Put t := μ^e mod 2^j; by the Chinese remainder theorem X ≡ t (mod 2^j) and Y := X mod q^j = ρ^e mod q^j.
(a) X − X_(<i) = Σ_(k≥i) d_k b^k ≡ d_i b^i (mod b^(i+1)); reducing mod 2^(i+1) (i + 1 ≤ j): t − X_(<i) ≡ d_i·2^i·q^i
(mod 2^(i+1)). So t − X_(<i) ≡ 0 (mod 2^i) and its bit i equals d_i·q^i mod 2 = π_i (q odd).
(b) Let R₁ := {r^e : r ∈ (ℤ/q)^×} and R := {x ∈ (ℤ/q^j)^× : x mod q ∈ R₁}. The map ρ ↦ ρ^e is a homomorphism of
(ℤ/q^j)^×, so Y is uniform on its image; the image is R, because for c ∈ R the polynomial x^e − c has a root mod q with
derivative e·x^(e−1) ≢ 0 (mod q) (q ∤ e, x a unit), which lifts to every q^k (Hensel). R is the full preimage of R₁
under reduction mod q, so for 1 ≤ i ≤ j − 1, given Y mod q^i, Y mod q^(i+1) is uniform on the q lifts (each lift carries
q^(j−i−1) elements of R). Now X mod b^i ↔ (t mod 2^i, Y mod q^i) by the Chinese remainder theorem, t is fixed, so
𝒢_i = σ(Y mod q^i). Given 𝒢_i, d_i mod 2 = π_i is fixed by (a), and d_i·b^i ≡ Y − X_(<i) (mod q^(i+1)), i.e.
d_i ≡ 2^(−i)·(Y − X_(<i))/q^i (mod q): a bijection from the q lifts of Y mod q^i onto ℤ/q. A letter of [0, 2q) is fixed
by its parity and its residue mod q, so d_i is uniform on the q letters of parity π_i. (i ≥ 1 is needed: for i = 0 the
residue d_0 mod q = Y mod q is uniform on R₁, which has (q − 1)/2 or (q − 1)/3 or q − 1 elements, not q.)
(c) By (a) at i − 1, C := (t − X_(<i−1) − π_(i−1)b^(i−1)) mod 2^(i+1) is 𝒢_(i−1)-measurable, and
t − X_(<i−1) − d_(i−1)b^(i−1) ≡ 0 (mod 2^i) with d_(i−1)b^(i−1) = π_(i−1)b^(i−1) + k_(i−1)·2^i·q^(i−1); hence C ≡ 0 (mod 2^i),
C = 2^i·β_i with β_i ∈ {0, 1}, and t − X_(<i) ≡ 2^i(β_i − k_(i−1)q^(i−1)) (mod 2^(i+1)). Its bit i is β_i ⊕ (k_(i−1) mod 2)
(q odd), which is π_i by (a). By (b) at i − 1 ≥ 1, k_(i−1) is uniform on [0, q) given 𝒢_(i−1), and (q + 1)/2 of its values
are even. ∎

**Consequences [P].** (i) For every μ and every pattern (π_2, …, π_(j−1)): P(pattern) ≤ ((q + 1)/(2q))^(j−2) ≤ e^(j/q)·2^(−(j−2))
(multiply the conditional probabilities of (c), each ≤ (q + 1)/(2q), averaged over 𝒢_(i−1) given the earlier parities).
(ii) The same for the cube digits (e = 3); nothing joint about square and cube letters is claimed. (iii) A node
N ∈ N_j (j ≥ 1) has q ∤ N: otherwise N² ≡ N³ ≡ 0 (mod q) and N² ≡ N³ (mod 2), so digit 0 of N² and of N³ coincide.

### 9.2 Proposition P2: the parity tail with or without the distinctness of the letters [P]

**Proposition P2.** In the setting of Lemma P1 with 3 ≤ j ≤ (q + 1)/2, put S := Σ_(i=0)^(j−1)(−1)^(π_i), let s > 2 and λ ≥ 0,
m(λ) := cosh λ + sinh λ/q and κ_q(λ) := 2/((1 + e^(2λ))(1 + 1/q)). Then
  (P2.1) P(S ≥ s) ≤ m(λ)^(j−2)·e^(−λ(s−2)),
  (P2.2) P(S ≥ s and the j letters d_0, …, d_(j−1) are distinct) ≤ m(λ)^(j−2)·exp(−λ(s − 2) − κ_q(λ)·[(j² + s²)/4 − 3j/2]/q),
and the same bounds hold for P(S ≤ −s …).
*Proof.* Z_i := (−1)^(π_i). For 1 ≤ i ≤ j − 2, given 𝒢_i, k_i is uniform on [0, q) (P1 (b)) and Z_(i+1) = ±(−1)^(k_i mod 2)
with a sign that is 𝒢_i-measurable (P1 (c) at i + 1 ≥ 2). Let n₊ ≤ (q + 1)/2 be the number of k ∈ [0, q) giving Z_(i+1) = +1.
(P2.1): E[e^(λZ_(i+1)) | 𝒢_i] = (n₊e^λ + (q − n₊)e^(−λ))/q ≤ ((q + 1)e^λ + (q − 1)e^(−λ))/(2q) = m(λ); so
exp(λΣ_(i=2)^(i′+1)Z_i)/m^(i′) is a supermartingale, and S ≥ s forces Σ_(i=2)^(j−1)Z_i ≥ s − 2 (|Z_0 + Z_1| ≤ 2): Markov.
(P2.2): let A_i := {d_i ∉ {d_0, …, d_(i−1)}} and c_i := #{i′ < i : π_(i′) = π_i} (𝒢_i-measurable). A_i fails iff k_i lies in a
set K of c_i values (the k's of the earlier letters of parity π_i). So E[e^(λZ_(i+1))1_(A_i) | 𝒢_i] = q^(−1)Σ_(k∉K) e^(±λ); the
sum is largest when K lies on the −λ side, which is possible since c_i ≤ j − 1 ≤ (q − 1)/2 ≤ q − n₊; so it is
≤ (n₊e^λ + (q − n₊ − c_i)e^(−λ))/q ≤ m(λ) − c_i e^(−λ)/q ≤ m(λ)(1 − κ_q c_i/q) (e^(−λ)/m ≥ e^(−λ)/(cosh λ(1 + 1/q))). Hence
W_i := exp(λΣ_(i′=2)^(i+1)Z_(i′))·∏_(i′=1)^(i) 1_(A_(i′))/(m(1 − κ_q c_(i′)/q)) is a supermartingale for (𝒢_(i+1)) with W_0 = 1. On the
event of (P2.2): Σ_(i≥2)Z_i ≥ s − 2; all A_i hold; and ∏(1 − κ_q c_i/q)^(−1) ≥ exp(κ_qΣ_(i=1)^(j−2)c_i/q), where
Σ_(i=0)^(j−1)c_i = C(j₀, 2) + C(j₁, 2) = (j² + S²)/4 − j/2 (j₀, j₁ the numbers of even and odd letters, j₀ − j₁ = S), c_0 = 0,
c_(j−1) ≤ j − 1, so Σ_(i=1)^(j−2)c_i ≥ (j² + s²)/4 − 3j/2. Markov on W_(j−2). The lower tail: replace λ by the sign-reversed
statistic (the same argument with n₋ ≤ (q + 1)/2). ∎

### 9.3 (P_par) on a range, and the weak tail law to 0.085·b [P]

For y ∈ (0, 1/2), a ∈ (0, 1), λ ≥ 0 put h(x) := (1 − x)ln(1 − x) + x and

  F(y, a, λ) := λa/2 − y·ln cosh λ − 2h(y),  F_κ(y, a, λ) := F(y, a, λ) + κ(λ)(y² + a²/4)/4,  κ(λ) := 2/(1 + e^(2λ)).

**Facts [P].** For fixed λ and a, F and F_κ decrease in y on (0, 1/2): the y-derivative of F_κ is
κ(λ)y/2 − ln cosh λ + 2ln(1 − y) < y/2 − 2y < 0 (h′(y) = −ln(1 − y) > y). Both increase in a. And
p_j = ∏_(t<2j)(1 − t/b) ≥ exp(b∫_0^(2j/b) ln(1 − x)dx) = e^(−2q·h(j/q)) (ln(1 − x) decreases).

**Proposition P3 [P].** Let 0 < y₁ < 1/2, a ∈ (0, 1), λ ∈ (0, 4] and suppose F(y₁, a, λ) =: f₁ > 0 (or F_κ(y₁, a, λ) =: f₁ > 0).
Then for q ≥ 5 and every j with 3 ≤ j ≤ y₁q:
  #{v ∈ N_j : |u₀(v) − u₁(v)| > aq} ≤ 4e^(2λ+2)·e^(−f₁q)·M_j.
*Proof.* For v ∈ N_j (j ≥ 1), q ∤ v (P1 (iii)); |u₀ − u₁| = |S₂ + S₃| with S_e the signed parity sum of the j letters of
v^e; so |u₀ − u₁| > aq forces |S₂| > aq/2 or |S₃| > aq/2, and (in the F_κ case) the j letters of v^e are distinct. By the
Chinese remainder theorem the residues v mod b^j with q ∤ v are the pairs (μ, ρ), μ mod 2^j, ρ a unit mod q^j; so for each e
the number of such v with |S_e| > aq/2 (and distinct letters) is ≤ 2^j·q^j·max_μ P_μ(…) ≤ b^j·2·m(λ)^(j−2)e^(−λ(aq/2 − 2))
(Proposition P2 with s = aq/2, both tails; with the extra factor exp(−κ_q[(j² + a²q²/4)/4 − 3j/2]/q) in the F_κ case;
if aq/2 ≥ j the event is empty). Here (j − 2)ln m(λ) ≤ j ln cosh λ + j·tanh λ/q ≤ q·y ln cosh λ + 1 (y := j/q); in the F_κ
case κ_q ≥ κ(1 − 1/q) costs at most e^(κ(y² + a²/4)/4) ≤ e and the term 3j/2 at most e^(3κj/(2q)) ≤ e, so the constant
below becomes 4e^(2λ+4) there.
Dividing by M_j = b^j p_j ≥ b^j e^(−2qh(y)): the ratio is ≤ 4e^(2λ+2)·exp(−q·F(y, a, λ)) (resp. F_κ), and F(y, a, λ) ≥ f₁ for
y ≤ y₁ by the monotonicity in y. ∎

**Theorem P [P].** There is b₀ (ln b₀ = 2,760 suffices together with the conditions of Theorem A′) such that for every prime
q with b = 2q ≥ b₀ and every 1 ≤ d ≤ 0.17·q = 0.085·b:

  |T_d(2q)/M_d(2q) − 1| ≤ 4·q^(−0.0158).

*Proof.* Take y₁ = 0.17, a = 0.21. (1) φ(0.17, 0.21) = (0.935)(0.275)/(0.725)² = 0.257125/0.525625 = 0.48918 < 1/2,
δ₁ = log₂(1/0.48918) − 1 = 0.03156 (Corollary C♮1 applies). (2) At λ = 0.721: λa/2 = 0.075705, cosh 0.721 = 1.271345,
0.17·ln 1.271345 = 0.040813, 2h(0.17) = 2(0.83·ln 0.83 + 0.17) = 0.030693; F(0.17, 0.21, 0.721) = 0.004200 > 0 (hand-checkable;
`W3/tl2q-bp/range.py` agrees, `range_out.txt`). (3) By Proposition P3, for 3 ≤ j ≤ 0.17q:
#{v ∈ N_j : |u₀ − u₁| > 0.21q} ≤ 4e^(3.45)e^(−0.0042q)M_j ≤ 126e^(−0.0042q)M_j, which is ≤ q^(−2−2log₂(1/0.83))M_j = q^(−2.538)M_j as
soon as 0.0042q ≥ 2.538 ln q + 5 (true for ln q ≥ 10). This is (P_par) on the whole range ⌊0.066b⌋ − n < j ≤ 0.17q − n.
(4) Corollary B^par (§8.2) with y₁ = 0.17, a = 0.21 gives |T_d/M_d − 1| ≤ 4q^(−δ₃), δ₃ = min(1/30, δ₁)/2 = 0.0158, for every
d ≤ 0.17q; its "q large" conditions (C₁ = 6e^(1/(8a))φ^(−5) ≤ 400, C₁q^(−δ₁) and 3q^(−1/30) far below q^(−0.0158), the o(1) terms of Corollary C♮1) all
hold for ln b ≥ 2,760 (q ≥ e^(2759): q^(−0.0158) ≤ e^(−43), C₁q^(−δ₁) ≤ e^(−81)). ∎

**What is used:** Theorem A′ (§4; the base at ⌊0.066b⌋, which rests on PE's Theorem A machinery: Theorem R′ with Proposition
TV, ln b ≥ 2,760, and Lemma Z), Proposition U♮ (§8.2), Lemma C♮ / Corollary C♮1 (§8.1), Lemma P1 and Propositions P2, P3
(this section). **What it is:** a PARTIAL range, d ≤ 0.085·b, not b/5. It is the first range beyond the worst-case
limit (2 − √3)/4·b = 0.067·b in this program, and the argument is new in kind: the bad nodes are counted through the
2-adic/q-adic structure of the digits of N² and N³ (Lemma P1), not by the worst case.

**The largest range of this method [C, `range.py`].** With a just below amax(y₁) (φ(y₁, a) < 1/2) and the best λ, F > 0 holds
for y₁ < 0.17566 (P2.1 alone) and F_κ > 0 for y₁ < 0.18033 (with the distinctness of the letters, P2.2): every
c < 0.0901 is reachable with constants depending on c (and δ₁ → 0 as c → 0.0901). The values: y₁ = 0.175, a = 0.2088:
F = 0.00071, F_κ = 0.00511; y₁ = 0.18, a = 0.2017: F = −0.0046, F_κ = 0.00031. A joint treatment of S₂ and S₃ does not help
with what Lemma P1 gives: the two letters of one level have q-adic parts coupled affinely (both are images of the same
q-adic digit of N), which can make S₂ and S₃ move together; the worst case is the split |S₂| > aq/2 used here. Using
the distinctness of the cube letters together with the square letters would need exactly that joint control.

### 9.4 Enumeration [C]

`W3/tl2q-bp/p1.py` (plain Python, mine), run2 on the M4 (`~/claude/w3-tl2q-bp/run2.sh`, PID 13196, started 11:46:30 UTC
2026-12-24, busy count 0 read in a call of its own before, `nohup nice -n 19`; marker `run2.done` = 11:46:45 UTC, read once
at 11:48:40 UTC; measured times 7.0, 3.8, 1.5, 2.9 s; output `W3/tl2q-bp/p1_out.txt`), for (q, j) = (5, 6), (7, 5), (11, 4),
(13, 4), e = 2 and 3, every μ mod 2^j and every unit ρ mod q^j:
- (a) given every prefix d_0, …, d_(i−2) (i − 1 ≥ 1), d_(i−1) takes each of the q letters of one parity equally often:
  0 failures in all eight cases;
- (b) P(π_i = 0 | d_0, …, d_(i−2)) for 2 ≤ i ≤ j − 1 takes exactly the two values (q ± 1)/(2q) (2/5, 3/5; 3/7, 4/7; 5/11, 6/11;
  6/13, 7/13): 0 exceptions;
- (c) the largest pattern probability of (π_2, …, π_(j−1)) is below ((q + 1)/(2q))^(j−2) in every case (e.g. 0.0760 ≤ 0.1296 at
  (5, 6), 0.2633 ≤ 0.2899 at (13, 4));
- (d) the director's (iv) is false: P(letters d_1, …, d_(j−1) distinct | μ, pattern) / ((q)_(j₀)(q)_(j₁)/q^(j−1)) ranges over
  [0.651, 1.488] at (5, 6) e = 2, [0.933, 1.173] at (7, 5), [0.994, 1.006] at (13, 4); with all j letters (d_0 included) the
  ratio reaches 1.276. The reason: the bit k_i mod 2 that drives π_(i+1) also selects which letters are still free.
Also on ivory: `p1.py 5 4` twice (0.1 s each) while writing it.

### 9.5 Classes (the director's item (4)) [J, leads only]

Lemma P1 (b) gives more than the parity: given 𝒢_i, k_i is uniform on [0, q), so for 2^h ≤ q the class of d_i mod 2^h inside
its parity class (determined by k_i mod 2^(h−1)) has conditional probability 2^(1−h)(1 + O(2^h/q)) for each value. So every
class statistic of the square letters alone (and of the cube letters alone) is a sum with nearly fair conditional
increments, and Proposition P2's argument gives its Chernoff bound relative to ALL residues N. That is exactly the
weakness: the bound must beat the node density M_j/b^j = e^(−2qh(y)), so only deviations of linear size that are
already rare at the exponential scale help. At b/5 (y = 0.4, 2h = 0.187) the parity needs a/(2y) with
0.4·KL((1 + a/0.8)/2 ‖ 1/2) > 0.187, i.e. a > 0.55, while Lemma C♮ at y = 0.4 allows only a ≲ 0.03 even with class control;
and the class thresholds q^(0.7) of Corollary C♮2 are sub-linear. So the class chain does not move b/5 by itself; what
would is a joint control of the square and cube letters (all 2j letters distinct), which would replace 2h(y) by the
full node rate and make the comparison one between two exponents of the same kind.
