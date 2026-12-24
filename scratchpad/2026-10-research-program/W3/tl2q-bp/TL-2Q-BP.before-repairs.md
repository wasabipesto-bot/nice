# TL-2Q-BP: the count (B′) of unbalanced nodes at b = 2q, or another route from depth b/16 to depth b/5

Agent id tl2q-bp. Started 2026-12-24 10:27 UTC. Brief: `W3/BRIEF-BP.md`. Labels [P]/[C]/[J]/[L] as in the brief.

## State and next step

(2026-12-24 10:58 UTC, `date -u` in the same call.) **Complete as far as it goes; nothing of mine runs anywhere** (M4 run1, PID 12278,
ended 10:49:51 UTC, marker read once; §7). Proved [P]: Proposition W (§2), Lemma C″, Proposition U, Corollary B″ and
"(B′) ⇒ (B″)" (§3), Theorem A′ (§4). Not proved: (B′) and the narrower (B″) of §0, §7; hence the weak tail law between
0.066·b and b/5 is still open. Lead verdicts in §1, the arithmetic against the list, grid and moment routes in §5,
small-tree data in §6. **Next, for a successor:** a restoring-drift statement for the class imbalances I_h (lead 4)
in the form Proposition U needs, i.e. a weighted Lemma C whose exchanges respect the weight; or a descendant bound for
unbalanced sets of nodes (the data of §6 show ratio ≈ 1 at small b). A referee should check §§2–4 first.

## 0. Results in short

Notation and every quoted statement as in `W3/TL-2Q-PE.md` ("PE") and `W3/TL-2Q.md` ("TL2Q"): b = 2q, q ≥ 5 prime,
N_j the nodes of depth j, T_j = |N_j|, p_j = (b)_(2j)/b^(2j), M_j = b^j·p_j, ρ_d = T_d/M_d, U(v) the 2j letters of v,
S(v) = [0, b) ∖ U(v), u_π, f_π, I_h, Λ, Lemma C, Theorem R′, Theorem A as there. "[P] (PE)" means proved in PE and
refereed "proved as stated" (`W3/TL-2Q-PE-REFEREE.md`); by the director's note at the head of PE those statements
hold without [L] for ln b ≥ 2,760.

- **(B′) is not proved, and no range beyond b/16 is reached by a route that needs it.** I stop at the inequality
  (B″) below; §5 shows, with explicit arithmetic, why the routes of leads 2, 3 and 5 cannot prove it.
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
  saves nothing without a descendant bound that the crude count misses by a factor > 19 in the exponent [J, arithmetic]; 3 is right
  and holds in a stronger form (Proposition U: no lower bound needed at all) [P], but the list budget fails by a
  factor > 10⁵ [J, arithmetic]; 4 not carried out (one obstruction named, [P]); 5: a positive-weight moment
  recursion exists (Proposition W) [P], but its top moment misses by a factor q^(1.6) [J, arithmetic].
- **Computed [C] (§6):** small exact trees (b = 22, 26, 34) against the hypergeometric model for the statistics of
  (B″). Small bases only guide; nothing there is near the theorem's range.

## 1. The director's leads, one by one

**Lead 1 (a long top block) is wrong, for two independent reasons.**
(i) [P] For h ≥ ⌈log₂ b⌉ + 1 every class a mod 2^h with a < 2^(h−1) meets [0, b) in at most {a}, and its sibling
a + 2^(h−1) ≥ b meets it in nothing; so imb_h(S; π) = f_π and I_h(S) = f_max. The l-th factor of Λ at such a level
is f_max(f_max + 2l + 1)/((f_min − 2l)(f_min − 2l − 1)) ≥ (f_max/f_min)² ≥ 1: the levels above log₂ b do not contract,
and the BOUND Λ of Lemma C is at least the product of these factors, which for a node with f_max/f_min = 1 + δ is
at least (1 + δ)^(2(n − log₂ b − 1)); for n ≈ q^(2κ) and a κ-balanced node with δ of order q^(−κ) (which κ-balance allows) this is exp(Ω(q^κ)). So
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
  along a chain is at most exp(t²/σ²) ≤ exp(0.0037·q) for every threshold Lemma C can use (§5): it fails by a factor
  above 19 in the exponent. The descendant bound the brief asks for ("model count times e^(o(gain))" for the
  descendants of a single node) would have to hold for UNBALANCED nodes, where Lemma C says nothing; I have no such
  bound.

**Lead 3 (only upper bounds with a list, up to q^K).** [P] Right, and more: the one-step relation can be written
additively (Proposition U, §3.2), |ρ_d − ρ_(d−1)| ≤ η*ρ_(d−1) + ε^(−2n)T_(d−n)^bad/M_(d−n) + (tiny), with no hypothesis
T_(d−1) ≥ M_(d−1)/2 at all; for a tree with forbidden lists the step is Proposition W (§2, remark (1)), while the
normalisation by the model weight is not written here [J: routine for lists nested by position]. So the
induction can indeed be stated for upper bounds with a polynomial factor, and the polynomial factor does not
degrade along the recursion (it enters only through the bad term, multiplied by a Chernoff gain). [J, §5] What does
not close is unchanged from PE §5 item 2: the list budget. Each tilt needs λ·t ≥ K·ln q, the tilts along one chain
must keep Σλ ≤ t/σ², and a chain has about (range)/n tilts; for every balance notion Lemma C can use at ε = 3/5 the
available number of tilts is below 10⁻² of the needed number (below 10⁻⁵ for the threshold of §3).

**Lead 4 (supermartingale).** Not carried out. One obstruction, [P]: a weight that depends on the class of a letter
mod 2^h is not invariant under the exchange τ_l of Lemma C at the levels n − l ≤ h (τ_l exchanges x_l with a letter
of the other class mod 2^(n−l), hence of another class mod 2^h); so a weighted Lemma C keeps only the factors of the
levels above h, and for a pair of classes at level h near n almost no contraction is left. [J] A second coupling: the
number of completions of a block given its bottom square digit x₀ is, by Lemma C iterated, proportional to
f_(π(x₁)) where the forced parity π(x₁) = ((c₂ − x₀)/2) mod 2 depends on x₀ mod 4; so the parity imbalance of the free
set biases the class mod 4 of the bottom letter. The drift of the class imbalances is therefore coupled to the parity
imbalance, which Lemma C″ shows is harmless for Lemma C but which is not itself controlled.

**Lead 5 (bounded moments).** [P] A positive-weight form exists: Proposition W admits any prefix weight in [0, 1],
for instance (Z(U_(<j₀)(v))/(2j₀))^(2p) for a linear statistic Z of the letters, at every d with d − ⌊d/6⌋ ≥ j₀; with
Lemma C and the algebra of Proposition U the weighted count satisfies the one-step relation with error
3q^(−2)·(weighted count) + ε^(−2n)·(weight of the wild nodes). No inclusion–exclusion and no
cancellation is needed. [J, §5] It does not close: the bad nodes may carry weight up to (2j)^(2p) each against a mean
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
indicator of a set of depth-r nodes, or a positive moment weight (§1, lead 5); a function of the letters at the
positions r, …, j − 1 is admitted only as a product of one-letter weights. (3) The size of A enters only through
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

(As in PE Corollary B′ (ii), (PE) then holds on the same range with |η_(j,n′)| ≤ 9q^(−1/6) for the pairs of Theorem R′
with j + n′ ≥ 42: 1 + η = (ρ_d − E/p_d)/ρ_j with both ratios within 4q^(−1/6) of 1 [P, the referee's two lines,
`W3/TL-2Q-PE-REFEREE.md` §9].)

**(B′) implies (B″) [P].** Let κ ∈ (0, 1/6) and ε ∈ (1/2, 1). For q large, q^(1−κ) ≤ ι_ε and
n″ ≤ n_κ = ⌊(1 − 3κ)log₂ q⌋ (since 1 − 3κ > 1/2 > 2/5); then a κ-balanced set satisfies I_h ≤ q^(1−κ) ≤ ι_ε for
2 ≤ h ≤ n″, i.e. it is ε-tame, so T_j^wild ≤ #{v ∈ N_j: U(v) not κ-balanced}; q^(−2−2log₂(1/ε)) ≤ q^(−2); and
(b/16 − n″, (1 − ε)q − n″] ⊂ [b/16 − n_κ, (1 − ε)q]. So (B′) on its range gives (B″_ε). The converse is not shown.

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

## 5. Why the routes of leads 2, 3 and 5 do not prove (B″): the arithmetic [J]

All three routes bound a count of wild nodes at depth j by a Chernoff-type argument over the tree, and they all
reduce to the same accounting. I state the necessary conditions I use, then the numbers. These are judgements about
proof schemes, not theorems; the numbers are exact consequences of the stated conditions.

*The statistic.* A wild node has, for some h ≤ n″ and parity π, Σ_a|diff_a| > ι; by §3.3 this forces Z_s(U) ≥ ι − 2^(h−1)
for some sign pattern s. In the model, Var Z_s = 2j·(1/2)·(1 − 2j/b)(1 + o(1)) =: σ², with 0.109q·(1 − o(1)) ≤ σ² ≤ 0.25q on
b/16 − n″ < j ≤ b/5 (minimum at j ≈ q/8: (q/8)(7/8)). Any balance notion that Lemma C can use at ε = 3/5 has
threshold t ≤ q/50: the l-th factor of Λ is ≤ (t + 2n)/(β²q) only with t < β²q/2 = q/50 can it be below 1/2. So
t²/σ² ≤ (q/50)²/(0.109q) = 0.0037q; for §3's ι = q/1600, t²/σ² ≤ 3.6·10⁻⁶·q.

*(1) Chernoff with forbidden lists, one tilt per n levels (PE §5 item 2; lead 3).* Each tilt by a list of density λ on
the deviating side must beat the polynomial losses of the step (at least q^K with K ≥ 2: the factor ε^(−2n) and the sum
over ~q depths), which needs λt ≥ K·ln q (the model's mgf gives exp(−λt + λ²σ²/2)). The tilts along one chain act on
the same statistic, and the tilted mean moves by about σ²·Σλ; once σ²Σλ ≥ t the event is no longer a deviation under
the tilt. So a chain can carry at most N_avail ≤ t²/(σ²K ln q) tilts. Proposition U needs a bad term every level, each
needing the induction at depth d − n with the larger list: a chain has N_need ≥ (b/5 − b/16)/n ≥ 0.275q/log₂ q tilts
(n ≤ log₂ q, since the levels above log₂ b do not contract, §1). Hence N_avail/N_need ≤ 0.0037·log₂ q/(0.275·K·ln q)
= 0.0194/K < 10⁻² for the best threshold Lemma C can use, and ≤ 3.6·10⁻⁶·0.4·1.443/(0.275K) < 10⁻⁵ for ι = q/1600
with n″. The ratio does not depend on q: no choice of κ, ε or block length changes the order of magnitude.

*(2) The grid (lead 2).* Tilts only at grid depths, the descendants of the grid nodes bounded otherwise. Inside a cell
the descendants of bad grid nodes are the problem: either they are carried by Proposition U with the list (then their
own bad terms need tilts every n levels and (1) applies unchanged), or they are bounded per level by a per-node
child bound; with ch ≤ b − 2i (P1T Lemma 2) the loss is exp(Σ_i ln(b/(b − 2i − 1))) ≥ exp(Σ_{b/16≤i≤b/5} 2i/b) ≥ exp(0.072q),
while the whole Chernoff gain along a chain is at most exp(t²/σ²) ≤ exp(0.0037q). The cell length does not enter.

*(3) Moments with a positive weight (lead 5).* With Proposition W and Lemma C″, for G = (Z_s(U_(<j₀))/(2j₀))^(2p) and
d − ⌊d/6⌋ ≥ j₀, the G-weighted count satisfies the one-step relation with relative error 3q^(−2) + ε^(−2n″)·(Σ_{wild} G·W)/(Σ G·W). The wild
nodes can carry G = 1 each against a mean of order (σ/(2j₀))^(2p) ≈ (c/q)^p, so summed over ~q depths the error is
small only if the wild share is ≤ q^(−p−1)·ε^(2n″)·c^p ≈ q^(−p−1.6); the 2p-th moment itself bounds the wild share only
by (σ²/t²)^p·C_p ≤ C_p·(6.4·10⁵/q)^p at ι = q/1600, i.e. by q^(−p) up to constants. Using a higher moment for the error of a
lower one (Hölder) moves the problem to the highest moment used, which is never controlled.

What all three lack is the same [J]: a mechanism by which the tree RESTORES the class balance of U(v) step by step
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
the range reached is d ≤ 0.066·b (Theorem A′), the limit of the worst-case method. §5 explains, with explicit
numbers, why tilting by forbidden lists (with or without a grid) and positive moments cannot prove (B″): what is
missing is a restoring drift of the class imbalances along the tree, or a descendant bound for unbalanced sets of
nodes losing at most ~10⁻⁵ per level in the exponent.

**Proved here [P]:** Proposition W; Lemma C″; Proposition U; Corollary B″; "(B′) ⇒ (B″)"; Theorem A′; the facts in
the verdicts on leads 1, 2, 4, 5 marked [P]. **Proved given an outside inequality [P given L]:** the model bound for
(B″) (Hoeffding). **Judgement [J]:** §5 and the parts of §1 marked [J]. **Computed [C]:** §6.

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
or pushed. Nothing of mine runs anywhere.
