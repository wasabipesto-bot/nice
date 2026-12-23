# Referee report on W2/P1-CONJECTURE-T.md (P1T: Conjecture T for b = 2q, 2q²)

*An agent of this program, working alone, as independent referee. 2026-12-23; `date -u` at the start of this work:
17:01:41 UTC. Folder `W2/p1t-ref/`; M4 directory `~/claude/w2-p1tref/`. I changed nothing in the report or in `W2/p1t/`.*

## Verdict per item

| # | Item | Verdict |
|---|---|---|
| 1 | Definitions, Conjecture T, product bound | **proved as stated** (same objects and range as TB.3 §3; one wording repair, R1) |
| 2a | Level 1, b = 2q (Theorem A) | **proved as stated** |
| 2b | Level 1, b = 2q² (Theorem A′), threshold q ≥ 29, seven small bases | **proved as stated**; the seven counts are in TB.3's referee file and I recounted them; repair R2 removes the threshold |
| 3 | Levels 2 and 4 (Lemma 3′, Corollary 4, Lemma 5, Theorem B), also for 2q² (§4a) | **proved as stated**; every translation claim verified on every node at 7 bases |
| 4a | Theorem C | **proved as stated**, as a one-direction reduction (R_i good ⇒ level i); not an equivalence (R1) |
| 4b | Proposition D | **proved as stated**; the gloss "any proof must compare nodes with different letters" is **my judgement / an overstatement**, not proved (R3) |
| 5a | Lemmas 6, 8, Corollary 7, Proposition 9 | **proved as stated** |
| 5b | Open statement "R_3(2q) good for every q ≥ 5" | **well posed and sufficient** for level 3 at every b = 2q; the description "an exact count mod q per family" is loose (R4) |
| 5c | Failures of Proposition 9's condition at b = 58, 62 | **reproduced exactly** (own program) |
| 6 | "Every other composite non-prime-power base has nodes whose coefficients share an odd prime with b" | **proved** for the reading "at least one of 2r₀, 3r₀²", at depth 1; that it blocks *this* method is **my judgement** (the report's own label); it is no obstruction to Conjecture T (R5) |
| 7 | Recomputation | **full agreement** with the report (T_k exact, every base, every level counted; class tallies) |
| 8 | Relation to TB.1–TB.3 | nothing restated as new, nothing contradicted |

## Repairs (exact)

- **R1 (wording, §0 item 2 and §5).** "Conjecture T for these bases reduces to one residual set R_i" should read
  "Conjecture T at level i *follows from* the goodness of R_i (a sufficient condition; Conjecture T at level i can hold
  with R_i not good)". The proof proves exactly this direction; nothing in the report claims the converse, but
  "reduces" invites it.
- **R2 (optional strengthening of Theorem A′).** The proof's inequality Σ L ≥ 2T_1 − 2p + 2N holds for every prime
  p ≥ 5, and the exact count of N (non-p-special even nodes with Π₂ = 0) gives N = 8, 19, 52, 71, 127, 165, 245 for
  p = 5, 7, …, 23, each ≥ p (`a2check.py`, `a2check_out.txt`; N ≥ p also for every prime p ≤ 199). So Theorem A′ holds
  for every p ≥ 5 by the report's own argument with one finite count, without TB.3's level counts. (The report's route,
  the seven exact T_2 counts, is also correct.)
- **R3 (Proposition D gloss, §0 item 3 and the paragraph after Proposition D).** Replace "no letter-preserving pairing
  … exists there, and any proof must compare nodes with different letters" by: "on R_i the parities (Π₂, Π₃), hence
  the sizes |S| = |U ∩ E_{Π₂}| and |K| = |U ∩ E_{Π₃}|, are functions of the letters; so no letter-preserving map
  flips a parity, and Theorem B's averaging gives nothing on R_i (proved). A proof that R_i is good must either compare
  nodes with different letters or use more than |S| and |K| (the overlaps S ∩ K and the collision set C, which are not
  functions of the letters)." What is proved is the first sentence; "any proof must" is a judgement.
- **R4 (§7, first open item).** "each family is an exact one-dimensional count mod q" should read: "within a family,
  the condition (Π₂, Π₃) = (1, 1) is a condition on the least residues mod 4 of s₂ and of k₂ = ψ(s₂) as integers in
  [0, b) (Lemma 8), i.e. on parities of the least residues of y and of an affine image of y mod q: a lattice-point count
  in y ∈ [0, q), not a congruence mod q; and a family's goodness depends further on its members' own losses (through
  their collision sets), which the parities do not determine". The open statement itself is fine (see item 5).
- **R5 (§0 item 5, §7 third open item).** "nodes whose coefficients 2r₀, 3r₀² share an odd prime with b" should read
  "depth-1 nodes at which at least one of the coefficients 2r₀, 3r₀² shares an odd prime with b" (for b = 18 = 2·3² no
  node has 3 | r₀; only 3r₀² carries the 3), and "the obstruction" should read "the obstruction to this method".

## What stands as proved after my reading

For b = 2q and b = 2q², q ≥ 5 prime:
- level 1: T_2(b) ≤ (b − 2)T_1(b) (b = 2q: Theorem A; b = 2q²: Theorem A′ for q ≥ 29 by the written proof, for
  5 ≤ q ≤ 23 by exact count — TB.3's referee's and mine — or by R2);
- level 2: T_3(b) ≤ (b − 4)T_2(b) for every such b;
- level 4: T_5(b) ≤ (b − 8)T_4(b) for every such b;
- hence T_k(b) ≤ T_1(b)(b − 2)⋯(b − 2(k − 1)) for k ≤ 3, with T_1(2q) = 2q − 4 and T_1(2q²) = 2q² − 2q − 2
  (TB.3 Proposition 2), strictly below P1's first factor b − 2;
- Theorem C (every level i ≥ 3: R_i good ⇒ level i) and Proposition D (on R_i the parities are functions of the
  letters, and every node with the letters of an R_i node is in R_i); for b = 2q also Lemma 6, Corollary 7, Lemma 8,
  Proposition 9.
Level 3 (and every level i = 3 or ≥ 5) is open for both families. Nothing is proved for any other composite non-prime-
power base.

## Open statement, as it should be worded

**[open] Level 3 for b = 2q.** For every prime q ≥ 5, with R_3(2q) the set of even residues r mod (2q)³ whose six
low digits (three of r², three of r³) are pairwise distinct: Σ_{r ∈ R_3} ch(r) ≤ (2q − 6)·|R_3|, where ch(r) is the
number of t mod 2q such that the eight low digits of (r + t(2q)³)², (r + t(2q)³)³ are pairwise distinct. With
Lemma 2 (unit nodes) it implies T_4(2q) ≤ (2q − 6)T_3(2q) (proved here, item 5). Verified for 5 ≤ q ≤ 61 (report;
recounted by me for every q ≤ 61, item 7). It is sufficient, not necessary, for level 3.

## Two sentences for the public record

For the bases b = 2q and b = 2q² with q ≥ 5 prime, Conjecture T (T_{i+1}(b) ≤ (b − 2i)·T_i(b)) is proved at the
levels i = 1, 2 and 4 (at level 1 for b = 2q², 5 ≤ q ≤ 23, with one finite exact count), so that
T_3(b) ≤ T_1(b)(b − 2)(b − 4) there, while level 3 and every level i ≥ 5 remain open for these bases. For every other
composite base that is not a prime power no level is proved; Conjecture T is verified by exact counts at i = 1, 2, 3
for every b ≤ 200 and at i = 1, 2 for every b ≤ 600, and remains open in general.

## D1. The statement (item 1; read and proved here)

T_k(b), node, letters U(r), children, loss L(r) = b − ch(r), level i (the step i → i + 1), class m(r) =
min(v₂(r mod 2ⁱ), i), "good" (Σ_X L ≥ 2i|X|) are all defined in §1 and §5 of the report. T_k, node, letters, r₀ and the
child digits d₂(t) = c + 2Rt, d₃(t) = c′ + 3R²t (mod b) are TB.3's (`P1-COMPOSITE.md` §1, §4); "good", "loss",
"level", R_i and the parities Π₂, Π₃ are new here. The class m(r) is TB.3's valuation class v₂ capped at the current
depth i instead of the final depth k = i + 1; the two agree for m < i, which is the only range where the report applies
TB.3's Lemma 3 (Theorem C), so the citation is used correctly. Conjecture T is quoted verbatim from TB.3 §3, same
range (b ≥ 3, i ≥ 1, 2i < b). Equivalence "level i ⇔ Σ_r L(r) ≥ 2i·T_i": T_{i+1} = Σ_r ch(r) = b·T_i − Σ_r L(r)
(**proved here**, one line). Product bound: chaining levels 1..k − 1 gives T_k ≤ T_1·∏_{1≤i<k}(b − 2i) for
k ≤ ⌊b/2⌋ (each i < k has 2i ≤ b − 2). For b = 2q, T_1 = b − 4 (s_b = 2·2), for b = 2q², T_1 = b − 2q − 2
(s_b = 2(q + 1)); both are below P1's b − 2, so where levels 1..k − 1 hold the bound is strictly stronger than
(b − 2)·∏, as claimed. The report claims the product only for k ≤ 3, which is right: level 3 is open, so level 4
does not chain to k = 5.

## D2. Level 1 (item 2; every step re-done)

**Lemma 1, Lemma 2, Lemma 3′, Corollary 4 (proved here, re-derived).** Lemma 1: q | r₀²(r₀ − 1) iff q | r₀ or
q | r₀ − 1 (q prime), 2 always divides it. Lemma 2: gcd(3r₀², 2q) = 1 needs r₀ odd, q ∤ r₀, q ≠ 3. Lemma 3′(a):
2R ≡ 4s, 3R² ≡ 12s² (mod 2q) and 4s·q, 12s²·q ≡ 0, so d₂, d₃ depend on τ = t mod q; d₂ = c + 2y, y = 2sτ mod q, is a
bijection ℤ/q → E_{parity(c)} since q ∤ 2s; d₃ = c′ + 2(6s²τ), q ∤ 6s² (q ≥ 5). Representative change R → R + zbⁱ
changes c by 2Rz + z²bⁱ ≡ 2Rz and c′ by 3R²z (mod b), both even for R even. (b): each τ is the residue of two t, and
both have the same (d₂, d₃). (c): d₂ − d₃ = (c − c′) + 4s(1 − 3s)τ (mod 2q), c − c′ even under Π₂ = Π₃, halve to a
congruence mod q with coefficient 2s(1 − 3s), invertible iff 3s ≢ 1. Corollary 4: the two parity classes of U have 2i
elements together.
**Theorem A (proved as stated).** The even node r₀ = 2 has letters 4, 8 (distinct, b ≥ 10), c = ⌊4/b⌋ = 0, Π₂ = 0,
so L ≥ 4; it is not special. The special node (2s with 3s ≡ 1) is one residue mod 2q and a node (2·3⁻¹ ≢ 0, 1 mod q).
Every other node has L ≥ 2. Σ L ≥ 2(T_1 − 2) + 0 + 4 = 2T_1. Correct.
**Theorem A′ (proved as stated; R2).** Nodes of 2p²: p ∤ r₀ and r₀ ≢ 1 (mod p²) (so the even node set also omits
s = (p² + 1)/2; harmless). The p special classes s ≡ 3⁻¹ (mod p), s ∈ [1, p²), are nodes (p ∤ s; (p² + 1)/2 ≡ 2⁻¹ ≢ 3⁻¹).
For non-special even nodes with Π₂ = Π₃ = 1, |C| = 1 (2s(1 − 3s) a unit mod p²), L = 2; with Π₂ = 0 or Π₃ = 0,
L ≥ 4. So Σ L ≥ 2(T_1 − p) + 2N. The interval count: c = ⌊2s²/p²⌋ is even for s ∈ [p√m, p√(m + ½)); the six lengths
0.70711, 0.22474, 0.16693, 0.13878, 0.12132, 0.10914 (re-computed) sum to 1.46802; each half-open interval of length ℓ
holds at least ℓ − 1 integers; s ∈ {0, p, 2p} and at most 3 special s lie below 2.3452p. N ≥ 1.468p − 12 ≥ p iff
p ≥ 25.6, i.e. p ≥ 29. Correct. The threshold comes only from this crude count; the exact N is far larger
(N = 391 at p = 29; `a2check_out.txt`) and ≥ p for every prime 5 ≤ p ≤ 199, which gives R2.
**The seven small bases (read; verified by computation).** `W2/p1c-ref/t2_all.txt` (TB.3's referee, direct enumeration
mod b², program `t2scan.c`, read) has the lines b T_1 T_2 ratio: 50 38 1715 0.940241, 98 82 7622 0.968242,
242 218 51638 0.986965, 338 310 103182 0.990611, 578 542 310558 0.994766, 722 682 488996 0.995837,
1058 1010 1063487 0.997119 — exactly the seven bases and ratios the report cites, all < 1. My own `rcount` gives the
same T_1, T_2 at all seven (`level1_2p2.txt`) and level 1 at 2p² for p = 29, …, 59 (`level1_2p2_large.txt`, all
excesses negative). T_1 = 2p² − 2p − 2 in every case (Proposition 2).

## D3. Levels 2 and 4 (item 3; proved here line by line, verified by computation on every node)

**Lemma 5.** R′² − R² = h(2R + h), R′³ − R³ = h(3R² + 3Rh + h²). q^i | h makes the q-part ≥ i, the hypothesis the
2-part ≥ i, so bⁱ = 2ⁱqⁱ divides both: the low i digits of the square and of the cube are unchanged (every carry is
inside the exact integer identity R′² = R² + bⁱX, so there is nothing further to check), r′ is a node with the same
letters, r′₀ = r₀ (b | h). ⌊R′²/bⁱ⌋ = ⌊R²/bⁱ⌋ + X exactly, X = h(2R + h)/(2ⁱqⁱ); q odd, so X is odd iff
v₂(h(2R + h)) = i; parity mod b is well defined because b is even. Same for the cube. **Proved as stated.**
**Theorem B (i).** h = 2^{i/2}qⁱ; 2^{i/2} | R for every representative (2^{i/2} | bⁱ); v₂(2R) ≥ i/2 + 1 > v₂(h), so
v₂(h(2R + h)) = i exactly (Π₂ flips), and v₂ of h(3R² + 3Rh + h²) ≥ i/2 + i ≥ i (Π₃ does not flip, letters kept).
θ is a translation, maps Y_i into itself, hence a bijection; f(θr) = 2i − f(r); Σ f = i|Y_i|; L ≥ 2|S| = 2f.
**(ii).** h = 4q⁴, R = 2a, a odd: 2R + h = 4(a + q⁴), a + q⁴ even, v₂(h(2R + h)) ≥ 5 (Π₂ kept), 3R² + 3Rh + h² =
4(3a² + 6aq⁴ + 4q⁸) with the bracket odd, v₂ = 2 + 2 = 4 = i (Π₃ flips); θ preserves r ≡ 2 (mod 4).
**(iii).** Depth 2: even nodes = Y_2; depth 4: even nodes = Y_4 ∪ Z_4. **Proved as stated.**
*The exact identity* is Σ_{Y_i} 2|S(r)| = 2i·|Y_i| (resp. Σ_{Z_4} 2|K(r)| = 8|Z_4|): it is the lower bound 2|S| that
averages exactly 2i, not the loss itself (Σ L exceeds it; see the "sumL − 2i·n" column below). *Where the hypotheses
enter:* q prime and q ∤ r₀ (Lemma 1) make 2s a unit mod q, so d₂ runs bijectively over one parity class
(|S| = |U ∩ E_{Π₂}|); q ≠ 3 (q ≥ 5) is needed only for d₃ (Lemma 2 for unit nodes and part (ii)); 2 ∥ b is used twice:
bⁱ has 2-part exactly 2ⁱ (so "X odd ⇔ v₂ = i"), and the parity classes E₀, E₁ are the two cosets of an index-2
subgroup, so flipping the parity sends U ∩ E_Π to its complement in U (f ↦ 2i − f). *Why not level 3* (checked): at
i = 3 a letter-preserving translation would need v₂(h(2R + h)) = 3 or v₂(h(3R² + 3Rh + h²)) = 3 together with both
≥ 3; for m = 1 (R = 2a) v₂(h) = 1 gives square valuation 2 (letters change) and v₂(h) ≥ 2 gives square ≥ 5, cube ≥ 4
(and cube = 3 only with v₂(h) = 1); for m ≥ 2 the valuations are ≥ 4. Proposition D is the complete form of this, and
it is proved (D4). So the reason given is correct.
*For 2q² (§4a):* every use of q above needs only q odd, q ∤ 6, s a unit mod Q = q², Qⁱ | h; all hold. **Proved.**
**Verified by computation** (`rtrans.c`, my program: all r < bⁱ enumerated directly, letters, Π and every child's digits
read off r², r³ mod b^{i+1}; outputs `rtrans_0.txt`, `rtrans_a.txt`, `rtrans_b.txt`). At every even
node of depth i: Π representative-independent (R, R + bⁱ, R + 7bⁱ), d₂, d₃ depend on t mod Q only and run bijectively
over E_{Π₂}, E_{Π₃}, and L = 2|S ∪ K ∪ C|; every unit node has L ≥ 2i. For Y_i and Z_4: θ(r) is a node in the same set,
with the same letters, the target parity flipped and the other one not, Σ(2f − 2i) = 0, L ≥ 2f at every member. No
violation of any of these at: b = 10 (i = 2..5), 14 (2..6), 22 (2..5), 26 (2..5), 34 (2..4), 50 = 2·5² (2..4),
98 = 2·7² (2, 3). Example line, b = 50, i = 4, Z_4: 669,480 members, h = 1,562,500, letters-differ 0,
target-parity-not-flipped 0, other-parity-flipped 0, Σ(2g − 8) = 0, L < 2g: 0.

## D4. Theorem C and Proposition D (item 4)

**Theorem C (proved as stated; one direction).** TB.3 Lemma 3 with k = i + 1, v = (m, 0): hypothesis i ≥ 2m + 3 at
p = 2 and a_q·i ≥ 1 at q; σ = 0 since v₂ = m ≥ 1. The class "v₂(n) = m, q ∤ n" (m < i) depends on n mod bⁱ and its
depth-i nodes are exactly X_{i,m}, because every even node has q ∤ r₀; #{n mod b^{i+1}: E_i, v} = b·|X_{i,m}|,
#{E_{i+1}, v} = Σ_{X_{i,m}} ch. The bookkeeping of the remaining classes is right: i odd, m ≤ (i − 3)/2 covered,
R_i = {m ≥ (i − 1)/2}; i even, m ≤ i/2 − 2 by Lemma 3, m ≥ i/2 by Theorem B(i), m = i/2 − 1 left (= Z_4 at i = 4).
The conclusion is "R_i good ⇒ level i" only (R1). The "2-adic selection" is exactly this: Lemma 3 needs
2-adic room i ≥ 2m + 3, Theorem B needs m ≥ i/2 with i even.
**Proposition D (proved as stated).** First step: if q ∤ R′ − R then q^i | R′ + R, so R′²+R′R+R² ≡ R² (mod q) must be
divisible by q, contradiction; hence qⁱ | R′ − R (R′ + R ≡ 2R is a unit). Case m ≠ m′: v₂(R′ ± R) = μ = min, square
valuation 2μ ≥ i (same letters), 2μ ≠ i for odd i, cube valuation 3μ > i. Case m = m′ < i: one of a′ ± a is 2 mod 4,
square ≥ 2m + 3, cube = 3m + v₂(a′ − a) ≥ 3m + 1; on R_i these exceed i (i odd ≥ 3: 2m + 3 ≥ i + 2,
3m + 1 ≥ (3i − 1)/2 ≥ i + 1; i even ≥ 6, m = i/2 − 1: i + 1 and 3i/2 − 2 ≥ i + 1). Case m = m′ = i: ≥ 2i. The closure
statement (a node with the letters of an R_i node is in R_i) follows from the first case. All correct.
What Proposition D proves is a statement about a precisely defined class: *letter-preserving maps* (any map with
r′² ≡ r², r′³ ≡ r³ mod bⁱ) cannot change (Π₂, Π₃) on R_i, hence cannot change |S| or |K|. The further claim "any
proof must compare nodes with different letters" is **a judgement, overstated**: the loss is L = 2|S ∪ K ∪ C|, and
the overlap S ∩ K and the collision set C depend on c, c′ themselves, not only on their parities, so a letter-
preserving pairing could in principle exploit them (R3).
**Verified by computation** (`rtrans.c`, part D): letter groups of R_i nodes at b = 10 (i = 3, 5), 14 (3, 5, 6),
22 (3, 5), 26 (3, 5), 34 (3), 50 (3), 98 (3): no group has two parities, no group mixes R_i with other nodes, and every
group has at least two nodes (so the test is not vacuous; e.g. b = 26, i = 5: 354,892 nodes in 88,723 groups).

## D5. Level 3 (item 5)

**Lemma 6, Corollary 7 (proved as stated).** Re-done: the u = 2 argument (τ_c ∈ S forces τ′ ∈ C), the special case
(translation by w ≠ 0 on the q-cycle E_Π has no invariant 2-set). Corollary 7: digit-0 letters are two distinct even
digits, so |U ∩ E₀| ≥ 2.
**Lemma 8 (proved as stated).** X = C + 2Pt with C = ⌊P²/bⁱ⌋ as an integer; ⌊(bⁱX + ρ)/b^{i+1}⌋ = ⌊X/b⌋ since ρ < bⁱ;
t²b^{i−1} even for i ≥ 2; X ≡ C (mod 4) since 4 | 2P; b ≡ 2 (mod 4). Cube: 3Pt²b^{i−1} and t³b^{2i−1} even, 4 | 3P²t.
**Verified by computation** (`lemma8.py`, `lemma8_out.txt`): every (even node, t) pair, not only surviving children,
at b = 10, 14, 22, i = 2 and 3: no violation.
**Proposition 9 (proved as stated).** o_F is constant on a family (s₀, k₀ even; s₁, k₁ the parent's; parities of s₂, k₂
are Π₂(p), Π₃(p)); o_F ≤ 4. (a) and (b) follow from Corollary 4, Lemma 6 and the special-node analysis; the three
sufficient conditions are the deficit/surplus count 4n₁₁ ≤ 4n_other, 2n₁₁ ≤ 4n_other, 6n₁₁ ≤ 4n_other. Correct.
**The open statement** is well posed (see "Open statement" above) and, with Lemma 2, implies level 3 for b = 2q,
because R_3 is the set of all even depth-3 nodes (Theorem C at i = 3). It is a statement about all of R_3, not about
each family: family-wise goodness fails at b = 14 (one family of two members, Σ L = 4 < 12; reproduced, `famall_a.txt`).
"An exact count mod q" (R4): the two members t, t + q of a family (same τ) are a same-letter pair (translation by
qb² = 4q³; Lemma 5 with no flip) and had equal losses in every family I examined (`fam9_*.txt`), so a family is indexed
by τ ∈ ℤ/q; but the (1, 1) condition concerns least residues mod 4 (Lemma 8), and the members' losses depend on their
own digit-3 values through S ∩ K and C. So the count is a lattice-point count over τ, not a congruence count mod q.
**Failures of the crude condition, reproduced** (`fam9.py`, direct arithmetic, no Lemma 8; `fam9_a.txt`, `fam9_b.txt`):
b = 58: one family, parent p = 2010 (r₀ = 38, non-special, o_F = 1): 50 members, n₁₁ = 26 > n_other = 24; its actual
Σ L = 640 ≥ 6·50 = 300 (good, minimum member loss 6). b = 62: parent 1694 (r₀ = 20, non-special, o_F = 1), n₁₁ = 28 >
24, Σ L = 616 ≥ 312; parent 1034 (r₀ = 42, special, o_F = 0), 6·22 > 4·24, Σ L = 640 ≥ 276. Also b = 14 (3 families),
22 (1), 34 (1, special): the counts in the report, exactly. These are failures of a sufficient condition, not of
Conjecture T: every one of these families is good except the b = 14 one above.
**Family-wise goodness (verified by computation; `famall.py`, `famall_a.txt` on ivory for b = 10, 14, 22;
`m4out/famall_b.txt` on the M4 for b = 26, 34, 38, 46, 58, 62, 74, 82):** every family is good at all of these bases
except the one at b = 14, as the report says. The family sums of losses give R_3's excess Σ L − 6|R_3| = 164, 1224,
10292, 22528, 63392, 98576, 195496, 440560, 557192, 1013912, 1423992 for b = 10, …, 82, equal to the class excess of
`rcount` (a second, independent route to the same numbers).

## D6. The remaining obstruction (item 6)

The §7 proof is correct case by case (**proved here**, re-done): 3 | b: 3 | 3r₀² at every node; two odd primes p, p′:
TB.3's node r₀ ≡ 0 (mod p^a), r₀ ≡ 2 (mod p′^{a′}) survives and p | r₀; b = 2^a p^c, p ≥ 5, c ≥ 3: r₀ ≡ p (mod p^c)
has v_p(r₀²(r₀ − 1)) = 2 < c; a ≥ 2, c ≤ 2: r₀ ≡ 0 (mod p^c), r₀ ≡ 3 (mod 4) has v₂(r₀²(r₀ − 1)) = 1 < a; what remains
with 3 ∤ b is a = 1, c ≤ 2, i.e. 2p, 2p². Two precisions (R5): for 3 | b the statement holds only for the cube
coefficient (b = 18: every node has 3 ∤ r₀, since 3 | r₀ forces 18 | r₀²(r₀ − 1)); and the nodes are produced at
depth 1 only. It is a proved description of where Lemma 3′'s parity-class picture breaks (a coefficient generates a
proper coset of odd index); that no other device works there is **my judgement** (the report labels its §5 paragraph
the same way). It is not an obstruction to Conjecture T: no count refutes it (item 7).

## D7. Recomputation (item 7; verified by computation, my own programs)

`rcount.c` (written from the definition; depth-first; each child's two new digits read off x² mod b^{i+1} and
x³ mod b^{i+1} computed directly in 64-bit integers, with a refusal if b^{2K} ≥ 2⁶³; no linear digit formula; does not
use `W2/p1t/*`, `W2/p1c/*` or `W2/p1c-ref/*`). Agreement with the record first: T_k(10) = 6, 36, 126, 147, 22;
T_k(20) = 14, 229, 2740, 25118; T_k(6) = 2, 4, 1. M4 run (`run_m4.sh`, one process, nice 19, PID 82592; outputs in
`W2/p1t-ref/m4out/`):
- `rcount 3 200 4` (T_1..T_4, every 3 ≤ b ≤ 200) and `rcount 201 600 3` (T_1..T_3, every 201 ≤ b ≤ 600): files
  `m4out/r_3_200_K4.txt`, `m4out/r_201_600_K3.txt`. `compare.py` (exact Fractions) against the report's
  `W2/p1t/m4out/tk_*.txt`: **all 598 bases agree in every T_k** (`compare_3_200.txt`, `compare_201_600.txt`).
  From my counts alone: no T_{i+1} > (b − 2i)T_i anywhere; i = 1 (598 bases): max ratio 0.996018 (b = 570), min margin
  b(1 − ratio) 1.7741 (b = 78); i = 2 (596 bases with T_2 > 0): max ratio 0.991656 (b = 599), min margin 4.1667
  (b = 10); i = 3 (194 bases 7 ≤ b ≤ 200): max ratio 0.964989 (b = 200), min margin 6.4528 (b = 9). These are the
  report's figures exactly.
- Class tallies (`rcount … c`; unit class and even classes m) for all sixteen b = 2q, 5 ≤ q ≤ 61: depth 7 for b = 10,
  14, 22; 6 for 26, 34; 5 for 38, 46, 58, 62; 4 for 74–122; and b = 50 (depth 5), 98 (depth 4). `clsum.py`
  (`clsum_out.txt`): **no class with positive excess at any level counted**; every unit node has L ≥ 2i (Lemma 2);
  the residual sets are good: R_3 at all eighteen bases (margin b(1 − ratio) from 6.822 at b = 14 to 7.321 at b = 10;
  in [6.935, 7.030] for b ≥ 34), R_5 at b = 14, 22, 26, 34 (10.52–11.01), R_6 at b = 14, 22 (12.58, 13.01). N and
  margins equal the report's `resid_run1.txt` wherever both exist. The T_k at b = 22 to depth 7 equal the report's
  `m_22.txt` (18, 302, 4171, 45337, 375321, 2253272, 9218785).
- Level 1 at b = 2p², p ≤ 59 and Theorem A′'s N (ivory, seconds): item 2.
**First disagreement: none.**

## D8. Relation to TB.1–TB.3 (item 8)

Read: Lemma 1 is TB.3 Proposition 2's first line (cited as such); the two-odd-primes node of §7 is TB.3 §4's
construction (cited); Theorem C's middle item is TB.3 Lemma 3 applied (cited, used within its hypotheses); TB.3 §4's
judgement "no per-node argument supplies the slack" is consistent with the report (Theorems A and B are averaging
arguments, not per-node). TB.3 §6 named "level i = 1 at b = 2q" as the first open case; the report closes it, which
is new. Nothing of TB.1 or TB.2 is restated as new; nothing contradicts them. TB.3's referee's numbers that the report
cites (t2_all.txt lines; i = 1 minimum margin 1.7741 at b = 78) are quoted correctly.

## Not checked

The step from nice numbers to T_k (TB.1, TB.2; not in scope). Levels beyond those counted. Family-wise goodness for
q ≥ 43. Lemma 8 by computation at b ≥ 26 (the proof is complete). Proposition D by computation at i ≥ 7. The report's
own programs were not run or audited line by line; my numbers were compared with their outputs.

## Process

- ivory: load1 read before every run (≤ 0.31 each time); runs in the IVORY-RULES form
  `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout …'`, one process at a time; two single small C files
  compiled with `nice -n 19 cc -O2` (`rcount.c`, `rtrans.c`; the compile itself not wrapped in ionice/ulimit). Every
  process ran under 3 s; one call ran nine short `rtrans` processes in sequence for 6.4 s in total. Python with `-I`.
  Nothing under /tmp or /dev/shm; files only in `W2/p1t-ref/` and this report.
- M4 (`~/claude/w2-p1tref/`): busy-process count read in a separate call before each launch (2 both times).
  `run_m4.sh` (PID 82592, nice 19) launched 17:02:44 UTC, finished by 17:09:08 UTC (`run.done`); `famall.py` (PID
  83902, nice 19) launched 17:09:42 UTC, finished by 17:09:52 UTC. Several single status calls (`ls`/`ps`, no loop, no
  sleep). Deviation: `rcount.c` was compiled on the M4 with plain `cc` (not under nice; under a second).
- At the end (17:10 UTC): `ps -o pid,ni,etimes,cmd -u $USER` on ivory shows no process of mine (the listed processes
  belong to other sessions); on the M4 no `rcount`/`famall`/`run_m4` process. Nothing pushed or sent; nothing changed in
  `W2/P1-CONJECTURE-T.md` or `W2/p1t/`.
