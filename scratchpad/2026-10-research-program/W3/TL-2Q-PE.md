# TL2Q-PE: the parity-equidistribution statement (PE) behind the tail law at b = 2q

*One prover of this program, working alone. Started 2026-12-24 07:05 UTC (`date -u`). Working files `W3/tl2q-pe/`.
Labels: [P] proved here, [C] computed (program and range), [J] judgement, [L] taken from elsewhere and not re-proved
here (source named). Notation of `W3/TL-2Q.md` ("TL2Q", refereed: `W3/TL-2Q-REFEREE.md` §§3, 12, 13) throughout;
"S3" is section 3 of the outside paper, steps as in `Z3/REFEREE-P2.md` §2.1.*

## State and next step

[Director's note, 2026-12-24 09:55 UTC: the label [L] in this report stands for the outside paper's
total-variation estimate, which that paper proves only in its prime-power section. It is now proved here for every
base b ≥ 3: Proposition TV, `W3/TL-2Q-PE-REFEREE.md` §3 (the referee's), read a second time line by line by an
independent reader, `W3/TL-2Q-TV-READER.md` ("proved as stated", no repair; the interface with Theorem R step (3),
Theorem R′ and both uses in Theorem A checked exact). So the statements labelled "[P given L]" below (Theorem R′,
Theorem A, Corollaries A1, A2, Theorem B, Corollary B′ given (B′)) hold without [L] for ln b ≥ 2,760 (the reader's
§4: 2,759.7 at d = 41). The labels in the text are left as the author wrote them.]

(Rewritten 09:40 UTC 2026-12-24, `date -u` in the same call.) **Complete as far as it goes:** §§0–6 are written. Proved
[P given L]: Lemma C (§2), Theorem A (§3: the weak tail law at b = 2q for every d ≤ b/16, hence (PE) there),
Theorem B and Corollary B′ (§4: the full range reduced to the count (B′) of unbalanced nodes). Not proved: (B′) for
b/16 − n_κ ≤ j ≤ b/5 (§5 says what was tried and what should close it); (B′) is the missing inequality of this
route, not shown to be necessary. Nothing of mine runs anywhere: two Python checks ran on ivory (seconds each, full
wrapper) and ended; the M4 and eventeo were not used; no hold file was created.
**Refereed** (`W3/TL-2Q-PE-REFEREE.md`): Lemma C, Theorem R′, Theorem A, Corollaries A1, A2, Theorem B, Corollary B′,
the Laplace identity and both leads "proved as stated", no mathematical error; three wording defects.
**Repaired 09:40 UTC 2026-12-24** (wording only, no claim changed): D1, §4 last paragraph (was "(B′) is strictly simpler than
(PE)": now labelled [J], with what is meant); D2, §0 bullet on Theorem A (the lower limit 42 ≤ j + n of Corollary A1
restored); D3, Corollary B′ (now in two parts: (ii) starts the induction from Theorem A at d₀ = ⌊b/16⌋, so that
(B′) is needed only for j ≥ b/16 − n_κ, with error O(q^(−1/6)); the proof of the join is written), and the
sentences in §0 and §4 that say (B′) is the missing inequality of THIS route and is not shown to be necessary.
**For the record, labels unchanged:** the referee re-derived the outside total-variation estimate for a general base
(its "Proposition TV", §3 of its report: TV ≤ 16·b^(−m/16) when τ(b^r) ≤ b^(m/16); at b = 2q for ln b ≥ 77) and counts
ln b₀ = 2,760 with its constants; a second reader is checking that proposition. Until that reading is in, every
theorem here stays "[P given L]" and Proposition TV is not cited as proved. Its constants would change no threshold
of this report (n, T₁, the range b/16, the bounds 3q^(−1/6), 7q^(−1/6) do not depend on C or on the o(m)); they would
only make b₀ explicit.
**Next for a successor:** (1) (B′) by the route of §5 item 3 (a supermartingale for the imbalance with the weighted
form of Lemma C); (2) the tail law with a forbidden list on 2d + |A| ≤ b/8 in writing (§5 item 1), which the
paper's section 4 needs.

## 0. Results in short

- **Leads 1 and 2 are correct** [P, C] (§1). Lead 2 is Theorem R of TL2Q read with a smaller k: the function G(U; κ)
  of the brief is g_{M+n}(U; κ). So it is not a new statement; what it does give is the freedom to choose n.
- **Lemma C (contraction) [P]** (§2). For EVERY letter set U and EVERY class c ∈ (ℤ/2^n)², the quotient
  g_n(U; c)/g_{n−1}(U; c mod 2^(n−1)) is the model's m/b up to a relative error that is a product of n − 1 factors,
  one for each level 2^h (2 ≤ h ≤ n), each of size (imbalance of the free letters between sibling classes mod
  2^h)/(number of free letters). The proof is a sign-reversing involution on the lower digits. This is the
  contraction estimate that TL2Q §3.4–3.5 stopped at. No line structure and no unit/even distinction is used.
- **Theorem A [P given L: S3 steps 2–5, the total-variation estimate]** (§3). For b = 2q ≥ b₀ and every 1 ≤ d ≤ b/16:
  |T_d(2q)/M_d(2q) − 1| ≤ 3·q^(−1/6): the weak tail law on a LINEAR range of depths (the record: d = o(√b), Lemma Z).
  Consequently (PE) holds, with |η_{j,n}| ≤ 7·q^(−1/6), for every pair (j, n) with 42 ≤ j + n ≤ b/16 that Theorem R′ admits.
  Also: for d ≤ b^(1−δ) the ratio T_d/M_d is frozen from depth 12·log₂ q on, up to b^(−A) for every A.
- **Theorem B [P given L]** (§4). For the full range d ≤ (1 − ε)q the same proof gives the weak tail law as soon as
  the nodes with a κ-unbalanced letter set are rare: the explicit inequality (B′) of §4, an UPPER bound for a count of
  nodes (a large-deviation statement; no cancellation is asked), needed only for j ≥ b/16 − n_κ (Corollary B′ (ii)).
  (B′) is not proved here. It is the missing inequality of THIS route; it is not shown to be necessary.
- **Not proved:** (PE) for depths between b/16 and b/5. The exact stopping point is §5.

## 1. Leads 1 and 2 [P, C]

**Lead 1 is correct [P].** Z := ⌊N²/b^(j−M)⌋ = V + b^M·c with V := Z mod b^M and c = ⌊N²/b^j⌋. Put κ := Z mod 2^(M+n),
κ₀ := κ mod 2^M. Then V ≡ κ₀ (mod 2^M), V = κ₀ + 2^M·w with 0 ≤ w < q^M, and 2^M q^M c = Z − κ₀ − 2^M w gives
q^M·c ≡ ⌊κ/2^M⌋ − w (mod 2^n), i.e. cl ≡ q^(−M)(⌊κ/2^M⌋ − w) (mod 2^n). The same for the cube. With N = x + b^(j−M)·ẑ:
Z = ⌊x²/b^(j−M)⌋ + 2xẑ + b^(j−M)ẑ², so κ depends on x and ẑ mod 2^(M+n) only. [C] `lemc.py`: 0 violations in 4,000
random cases (b = 22, 26, 34; 3 ≤ j ≤ 8; 1 ≤ M < j; 1 ≤ n ≤ 4; squares and cubes). The case M = 1 is the one-step
recursion Z^(j) = (Z^(j−1) − x_{j−1})/b: the class at depth j is q^(−1)(class at depth j − 1 with one more bit, minus
the LETTER x_{j−1})/2. In closed form, for a root N and its square letters x_0, …, x_{j−1}:

  cl₂ ≡ q^(−j)·(N² − Σ_{i<j} x_i b^i)/2^j (mod 2^n),  and the same for the cube.   (1.1)

**Lead 2 is correct, and it is Theorem R with another k [P].** The pairs (V, X) with V ∈ [0, b^M), V ≡ κ₀ (2^M),
X ∈ [0, b^n), X ≡ cl(κ, w) (2^n) are exactly the integers V + b^M X ∈ [0, b^(M+n)) that are ≡ κ (mod 2^(M+n))
(V + b^M X ≡ κ₀ + 2^M(w + q^M cl) ≡ κ). Hence G(U; κ) = g_{M+n}(U; κ), and the "two-block form" is
q_d ≈ q_{j−M}·Γ_{j−M, M+n}, which is Theorem R with k replaced by k − M. The proof of Theorem R uses of k only
1 ≤ k < m (step (1): the projection onto W mod 2^m q^k; step (2): β ≥ k + 1; step (4): n = m − k), so:

**Theorem R′ [P given L; TL2Q §3.3 and `TL-2Q-REFEREE.md` §3 (a)–(d), read with k free].** b = 2q, q ≥ 5 prime, d ≥ 12,
m = ⌊d/6⌋, 1 ≤ n ≤ m − 1, k := m − n, j := d − n. Then |q_d − q_j·Γ_{j,n}| ≤ 4^d·(C·b^(−m/16+o(m)) + 2q^(−(k+1)/2))^(1/2).

So the block length n is free. This is what §3 uses: n of order log₂ q, and Theorem R′ at (j, n) and at (j, n − 1).

## 2. Lemma C: the contraction [P]

**Setting.** b = 2q, q odd. S ⊂ [0, b) (the free letters), U := [0, b) ∖ S, E_π := the letters of parity π,
u_π := |U ∩ E_π|, f_π := |S ∩ E_π| = q − u_π, f_min ≤ f_max these two numbers. For h ≥ 2 and a set S′ ⊂ [0, b):

  imb_h(S′; π) := Σ_{a mod 2^(h−1), a ≡ π (2)} | #{s ∈ S′: s ≡ a (2^h)} − #{s ∈ S′: s ≡ a + 2^(h−1) (2^h)} |,
  I_h(S) := max_π imb_h(S; π)

(the imbalance of S between the two halves of each class mod 2^(h−1)). Always I_h(S) ≤ max_π u_π + 2^(h−2): for
S = [0, b) each of the 2^(h−2) differences is at most 1, and removing a letter changes the sum by at most 1.
For n ≥ 1 and c = (c₂, c₃) ∈ (ℤ/2^n)², G_n(S; c) := #{(X, Y) ∈ [0, b^n)²: X ≡ c₂, Y ≡ c₃ (mod 2^n), the 2n base-b
digits of X and Y distinct elements of S}; g_n(U; c) = q^(−2n)·G_n(S; c) (TL2Q §3.3); G_0 := 1.

**Lemma C.** Let n ≥ 2, |U| = 2j, F′ := b − 2j − 2(n − 1), f_min ≥ 2n, c ∈ (ℤ/2^n)², c̄ := c mod 2^(n−1). Then

  G_n(S; c) = (F′(F′ − 1)/4)·G_{n−1}(S; c̄)·(1 + θ),  i.e.  g_n(U; c) = g_{n−1}(U; c̄)·(F′(F′ − 1)/b²)·(1 + θ),

with −1 ≤ θ ≤ b²/(F′(F′ − 1)) − 1 and

  |θ| ≤ Λ·( 2D/F′ + max(D², F′)/(F′(F′ − 1)) ),
  Λ := ∏_{l=0}^{n−2} f_max·(I_{n−l}(S) + 2l + 1) / ((f_min − 2l)(f_min − 2l − 1)),
  D := max over the configurations below of |Δ′| ≤ |u_0 − u_1| + 2(n − 1) ≤ 2j + 2n − 2.

*Proof.* (a) *Lower configurations.* A lower configuration is ω = (x_0, …, x_{n−2}; y_0, …, y_{n−2}), 2(n − 1)
distinct elements of S with X_ω := Σ x_l b^l ≡ c₂ and Y_ω := Σ y_l b^l ≡ c₃ (mod 2^(n−1)); there are G_{n−1}(S; c̄) of
them. A pair (x_{n−1}, y_{n−1}) completes ω to a configuration counted by G_n(S; c) iff both are in S, not in ω,
distinct, and x_{n−1} ≡ ρ₂(ω) := ((c₂ − X_ω)/2^(n−1)) mod 2, y_{n−1} ≡ ρ₃(ω) := ((c₃ − Y_ω)/2^(n−1)) mod 2
(b^(n−1) = 2^(n−1)·odd). With f′_π(ω) := #(S ∩ E_π ∖ ω), F′ = f′_0 + f′_1, Δ′(ω) := f′_0 − f′_1, ε_i := (−1)^(ρ_i):

  G_n(S; c) = Σ_ω f′_{ρ₂}(f′_{ρ₃} − [ρ₂ = ρ₃]) = Σ_ω [ F′(F′ − 1) + (ε₂ + ε₃)(F′ − 1)Δ′ + ε₂ε₃(Δ′² − F′) ]/4   (2.1)

(f′_ρ = (F′ + εΔ′)/2 and [ρ₂ = ρ₃] = (1 + ε₂ε₃)/2; expand). Δ′(ω) = −Σ_{removed letters}(−1)^letter, the alphabet
being balanced, so |Δ′| ≤ |u_0 − u_1| + 2(n − 1).

(b) *The involutions.* Fix 0 ≤ l ≤ n − 2, h := n − l ≥ 2. For ω put H_l := {x_i: i < l} ∪ {y_i: i ≤ l} and
S_l := S ∖ H_l. In S_l, for each a mod 2^(h−1), match the elements ≡ a (mod 2^h) with those ≡ a + 2^(h−1) (mod 2^h)
in increasing order as far as both lists go (a rule that depends on S and H_l only). If x_l is matched, to a′ say,
let τ_l(ω) be ω with the letters x_l and a′ exchanged at the square positions ≥ l and at the cube positions ≥ l + 1
(a′ may or may not occur there; neither occurs at the earlier positions). Then: τ_l(ω) consists of distinct
elements of S; it has the same H_l, hence the same matching, and its x_l is a′, matched to the old x_l: τ_l is an
involution on D_l := {ω: x_l is matched}. Since a′ − x_l ≡ 2^(h−1) (mod 2^h): the change of X is (a′ − x_l)·b^l
≡ 2^(n−1) (mod 2^n), plus, if a′ sat at a square position l′ > l, a multiple of 2^(h−1+l′), which is ≡ 0 (mod 2^n);
the change of Y is a multiple of 2^(h−1+l+1) = 2^n. So τ_l(ω) is again a lower configuration, and

  ρ₂(τ_l ω) = ρ₂(ω) + 1,  ρ₃(τ_l ω) = ρ₃(ω),  Δ′(τ_l ω) = Δ′(ω)

(a′ ≡ x_l mod 2 because h ≥ 2). (c) *Gluing.* Let Fix_x := the ω in no D_l. For ω ∉ Fix_x let l* be the least l
with ω ∈ D_l and τ(ω) := τ_{l*}(ω). Membership in D_l for l < l* depends on (x_i)_{i ≤ l}, (y_i)_{i ≤ l} only, which
τ_{l*} does not touch; so l*(τω) = l*(ω) and τ is an involution of the complement of Fix_x that reverses ε₂ and
keeps ε₃ and Δ′. Therefore, for Φ ∈ {Δ′, ε₃(Δ′² − F′)}:  Σ_ω ε₂Φ = Σ_{ω ∈ Fix_x} ε₂Φ. Exchanging the roles of squares
and cubes (H^y_l := {y_i: i < l} ∪ {x_i: i ≤ l}) gives Fix_y with Σ_ω ε₃Δ′ = Σ_{ω ∈ Fix_y} ε₃Δ′.
(d) *Counting.* Choose y_0, x_0, y_1, x_1, … in this order. The parity of y_l is forced by (c₃; y_i, i < l) and
that of x_l by (c₂; x_i, i < l). Every ω: at least f_min − 2l choices of y_l and f_min − 2l − 1 of x_l, so
G_{n−1}(S; c̄) ≥ ∏_{l ≤ n−2}(f_min − 2l)(f_min − 2l − 1) > 0. ω ∈ Fix_x: at most f_max choices of y_l, and x_l must be
an unmatched element of S_l of its parity, at most imb_{n−l}(S_l; π) ≤ I_{n−l}(S) + 2l + 1 choices. So
|Fix_x|/G_{n−1} ≤ Λ, and the same for Fix_y. (e) Insert in (2.1): G_n = (F′(F′ − 1)/4)G_{n−1} + R with
|R| ≤ Λ·G_{n−1}·[2(F′ − 1)D + max(D², F′)]/4. The two-sided trivial bound: 0 ≤ f′_{ρ₂}(f′_{ρ₃} − [ρ₂ = ρ₃]) ≤ q². ∎

[C] `lemc.py`, `lemc2.py` (brute force over all lower configurations, plain Python): the identities of (c) for
Φ = Δ′ and Φ = ε₃(Δ′² − F′), formula (2.1) against a direct count of G_n, and the bound of (d), hold in all 54
cases run (b = 10, 14, 22, 26, 34; n = 2, 3, 4; U random, U inside the even letters, U = a class mod 4; random c;
both the fixed matching a ↔ a ± 2^(h−1) and the matching of (b)); 0 failures.

**What the lemma says.** Given the class and the q-adically uniform lower digits, the parity of the next digit is
unbiased up to Λ, whatever U is: each lower digit x_l, uniform among the free letters of its forced parity, decides
between the two halves of its class mod 2^(n−l−1), and that choice flips the final parity. An adversarial U can
bias each choice by at most (imbalance)/(free letters) < 1 as long as U is not too large; n − 1 choices multiply.

## 3. Theorem A: the weak tail law at b = 2q for every depth d ≤ b/16

**Theorem A [P given L].** There is b₀ such that for every prime q with b = 2q ≥ b₀ and every 1 ≤ d ≤ b/16:

  |T_d(2q)/M_d(2q) − 1| ≤ 3·q^(−1/6).

[L] is exactly what Theorem R of TL2Q rests on: the total-variation estimate of S3 steps 2–5 (refereed for prime
powers in `Z3/REFEREE-P2.md` §2.1; its use of b read at b = 2q in `TL-2Q-REFEREE.md` §3 (c); not re-derived there
or here), and the arithmetic "(4e²)^d·C·b^(−m/32+o(m)) ≤ b^(−d/300) for d ≥ 42 once ln b ≥ c₀" of
`Z3/REFEREE-P2.md` §3. b₀ is that of S3 (ln b₀ in the thousands), not computed.

*Proof.* Put n := ⌊log₂ q⌋ − 1 (so 2^n ≤ q/2 and n ≥ log₂ q − 2) and T₁ := 12n + 6.

*Step 1 (two applications of Theorem R′).* Let T₁ ≤ d ≤ b/16 and j := d − n. Theorem R′ at (d, n): m = ⌊d/6⌋ ≥ 2n + 1,
k = m − n ≥ (m + 1)/2. Theorem R′ at (d − 1, n − 1): m′ = ⌊(d − 1)/6⌋ ≥ 2n, k′ = m′ − n + 1 ≥ m′/2 + 1; the node
depth is (d − 1) − (n − 1) = j again. So

  q_d = q_j·Γ_{j,n} + E₁,  q_{d−1} = q_j·Γ_{j,n−1} + E₂,  |E_i| ≤ 4^d·(C b^(−m′/16+o(m′)) + 2q^(−m′/4))^(1/2),

and since q^(−m′/4) ≤ b^(−m′/16) for b ≥ 4, |E_i| ≤ 4^d·C′·b^(−m′/32+o(m′)); with p_d ≥ e^(−2d) (2d ≤ b) and
m′ ≥ (d − 1)/7: |E_i|/p_d ≤ b^(−(d−1)/300) for b ≥ b₀ [L].

*Step 2 (Lemma C inside Γ).* The class of a lift at level n − 1 is the class at level n reduced mod 2^(n−1)
(both are ⌊N²/b^j⌋, ⌊N³/b^j⌋ reduced), and s mod 2^n uniform gives s mod 2^(n−1) uniform. By Lemma C, for every
node v ∈ N_j and every s, with U = U(v), |U| = 2j, F′ = b − 2(d − 1):

  g_n(U(v); cl_n(v, s)) = (m_{d−1}/b)·g_{n−1}(U(v); cl_{n−1}(v, s))·(1 + θ(v, s)),  m_{d−1}/b = F′(F′ − 1)/b² = p_d/p_{d−1}.

Averaging with the non-negative weights g_{n−1}: Γ_{j,n} = (p_d/p_{d−1})·Γ_{j,n−1}·(1 + θ̄_d), |θ̄_d| ≤ max_{v,s}|θ(v, s)|.
*The size of θ.* 2j ≤ q/4 − 2n, so for every U of size 2j: max_π u_π ≤ 2j, f_max ≤ q, I_h(S) ≤ 2j + 2^(h−2), and for
0 ≤ l ≤ n − 2: I_{n−l} + 2l + 1 < q/4 + 2^(n−l−2) and f_min − 2l − 1 ≥ q − 2j − 2n + 3 > 3q/4. The l-th factor of Λ
is at most q(q/4 + 2^(n−l−2))/(3q/4)² = (4/9)(1 + 2^(n−l)/q) ≤ (4/9)(1 + 2^(−l−1)), hence

  Λ ≤ e·(4/9)^(n−1) ≤ e·(9/4)³·q^(−log₂(9/4)) < 31·q^(−1.1699).

D ≤ 2j + 2n − 2 < b/8 and F′ > 7b/8, so the bracket of Lemma C is < 2/7 + 0.021 + 2/b < 0.31: |θ̄_d| ≤ 10·q^(−1.1699).

*Step 3 (the one-step relation).* q_d = (p_d/p_{d−1})(1 + θ̄_d)(q_{d−1} − E₂) + E₁. With ρ_d := q_d/p_d = T_d/M_d:

  ρ_d = ρ_{d−1}·(1 + θ̄_d) + Ẽ_d,  |Ẽ_d| ≤ 3·b^(−(d−1)/300)   (T₁ ≤ d ≤ b/16).

*Step 4 (summation).* Σ_{d ≤ b/16}|θ̄_d| ≤ (q/8)·10·q^(−1.1699) =: ε ≤ 1.25·q^(−0.1699). For T₁ ≤ D ≤ b/16:
ρ_D = ρ_{T₁−1}·∏_{T₁ ≤ d ≤ D}(1 + θ̄_d) + Σ_d Ẽ_d·∏_{d < l ≤ D}(1 + θ̄_l); every partial product lies in [1 − ε, e^ε], and
Σ_d|Ẽ_d| ≤ 6·b^(−(T₁−1)/300). By Lemma Z (TL2Q §3.6; proof re-read and checked here: the three gcd counts and the
union bound) 1 − 12k²/b ≤ ρ_k ≤ (1 − 2k²/b)^(−1) for 2k² < b; at k ≤ T₁ this is 1 + O(log² b/b). Hence |ρ_D − 1| ≤ 2ε + O(log² b/b) ≤ 3·q^(−1/6) for b ≥ b₀, and for D < T₁ Lemma Z alone gives it. ∎

**Corollary A1 ((PE) on the range) [P given L].** For b ≥ b₀ and every pair (j, n′) admitted by Theorem R′ with
42 ≤ j + n′ ≤ b/16 (in particular S3's pairs and the landing pairs of TL2Q §3.3 in that range):
|η_{j,n′}| ≤ 7·q^(−1/6). (1 + η = (ρ_d − E/p_d)/ρ_j with ρ_d, ρ_j ∈ [1 − 3q^(−1/6), 1 + 3q^(−1/6)], |E|/p_d ≤ b^(−d/300).)
This is (PE) with η = O(q^(−1/6)) = o(1/log b), on d ≤ b/16; the form of the tail law it belongs to is the WEAK one,
T_d/M_d = 1 + O(q^(−1/6)). It is not form (a) (error O(1/b)): see Corollary A2 for what is true there.

**Corollary A2 (the ratio is frozen after depth O(log b)) [P given L].** For every δ ∈ (0, 1) and A > 0 there is
b₀(δ, A): for b = 2q ≥ b₀(δ, A) and T₁ ≤ d ≤ b^(1−δ), |T_d/M_d − T_{T₁−1}/M_{T₁−1}| ≤ b^(−A), T₁ = 12⌊log₂ q⌋ − 6.
*Proof.* As above with 2j + 2n ≤ 3b^(1−δ): the l-th factor of Λ is ≤ (16/9)(2j + 2n + 2^(n−l−2))/q ≤ (16/9)(6b^(−δ) +
2^(−l−3)), which is < 1 for every l and ≤ 11·b^(−δ) for l ≥ δ·log₂ b; there are at least (1 − δ)log₂ b − 5 such l, so
Λ ≤ (11·b^(−δ))^((1−δ)log₂ b − 5), smaller than every power of b; sum over d ≤ b^(1−δ), and Σ|Ẽ_d| ≤ 6b^(−(T₁−1)/300) with
T₁ → ∞. ∎ So on d ≤ b^(1−δ) the whole deviation of T_d/M_d from 1 is made at depths below 12·log₂ q, where Lemma Z
bounds it by O(log² b/b): this is the flatness of TL2Q §1.2 as a theorem (for large b, on that range). The sharper
T_d/M_d = (b − 4)/(b − 1) + O(1/b) would follow from a fixed-depth estimate at depth 12·log₂ q with error O(1/b)
instead of Lemma Z's O(log² b/b); not done here.

**Where the constant 1/16 comes from, and its limit [P].** With the worst case u_max = 2j (all used letters of
one parity) the factor of Λ is z/(1 − z)², z = 4j/b; it is below 1/2 iff z < 2 − √3, j < 0.067·b; log₂ q factors
below 1/2 are needed to beat the b terms of the sum. No worst-case count can pass j ≈ b/15 this way. For a
BALANCED U (u_π ≈ j) the same factor is about (2j/b)/(1 − 2j/b), still not small; what is small for a typical U
is the imbalance I_h itself (about √(j·2^h)), which is §4.

**For the referee: the points to check.** (i) Lemma C (b): the exchange of x_l and a′ keeps the configuration valid
and changes X by 2^(n−1) mod 2^n and Y by 0 mod 2^n (this uses h ≥ 2 and that a′ can only sit at later positions);
(ii) Lemma C (c): l* is unchanged by τ; (iii) Lemma C (d): the order y_0, x_0, y_1, … and the two counts; (iv) Step
1: Theorem R′ for general k (TL2Q's proof, steps (1), (2), (4), with k free) and the two parameter sets with the
same j; (v) Step 2: the weights g_{n−1} ≥ 0 and cl_{n−1} = cl_n mod 2^(n−1); (vi) the arithmetic of Λ; (vii) [L]: the
TV estimate at b = 2q has still not been re-derived by anyone in this program.

## 4. Theorem B: the full range, reduced to a count of unbalanced nodes

Fix κ ∈ (0, 1/6) and ε ∈ (0, 1/2). Put n := n_κ := ⌊(1 − 3κ)·log₂ q⌋ and T₁ := 12n + 6. Call a letter set U
**κ-balanced** if |u_0 − u_1| ≤ q^(1−κ) and I_h([0, b) ∖ U) ≤ q^(1−κ) for every 2 ≤ h ≤ n_κ. For T₁ ≤ d ≤ (1 − ε)q and
j := d − n let ω_j be the share of the unbalanced nodes in Γ_{j,n−1}:

  ω_j := Σ_{v ∈ N_j, U(v) not κ-balanced} Σ_s g_{n−1}(U(v); cl_{n−1}(v, s)) / Σ_{v ∈ N_j} Σ_s g_{n−1}(U(v); cl_{n−1}(v, s)).

**Theorem B [P given L].** For b = 2q ≥ b₀(κ, ε) and T₁ ≤ d ≤ (1 − ε)q, with ρ_d = T_d/M_d:

  ρ_d = ρ_{d−1}·(1 + θ̄_d) + Ẽ_d,  |θ̄_d| ≤ q^(−(κ/5)·log₂ q) + ε^(−2)·ω_{d−n},  |Ẽ_d| ≤ (1 + ε^(−2))·b^(−(d−1)/300).

Hence, for T₁ ≤ D ≤ (1 − ε)q: if Ω_D := Σ_{T₁ ≤ d ≤ D} ω_{d−n} ≤ ε²/4, then |T_D/M_D − 1| ≤ 4ε^(−2)·Ω_D + O(log² b/b).

*Proof.* Steps 1 and 3 of §3 unchanged (2d ≤ b; F′ = b − 2(d − 1) ≥ εb + 2, so 0 ≤ 1 + θ ≤ b²/(F′(F′ − 1)) < ε^(−2) for
every node: this trivial bound needs no hypothesis, since each lower configuration has at most q² completions).
For a κ-balanced U(v): with φ := q − j ≥ εq, f_π ∈ [φ − q^(1−κ)/2, φ + q^(1−κ)/2]; for b ≥ b₀(κ, ε), q^(1−κ) + 4n ≤ φ/10,
so f_max ≤ 1.05φ, f_min − 2n ≥ 0.9φ, and every factor of Λ is at most 1.05φ(q^(1−κ) + 2n)/(0.9φ)² ≤ (1.5/ε)·q^(−κ) ≤
q^(−κ/2); n − 1 ≥ (2/5)log₂ q, so Λ ≤ q^(−(κ/5)log₂ q). D ≤ q^(1−κ) + 2n ≤ φ/10 and F′ ≥ φ: the bracket of Lemma C is
< 1. So |θ(v, s)| ≤ q^(−(κ/5)log₂ q) on balanced nodes, < ε^(−2) on the others; average with the weights g_{n−1}. The
last sentence: as Step 4 of §3 (partial products in [1/2, 2]; Lemma Z at depth T₁ − 1). ∎

**The inequality that is missing.** Since g_{n−1} ≤ 1 and Σ_{v,s} g_{n−1} = 2^n(T_{d−1}/b^(n−1) − b^j E₂), and
p_{d−1}/p_j ≥ ε^(2(n−1)) ≥ q^(−2log₂(1/ε)): if T_{d−1} ≥ M_{d−1}/2 then ω_j ≤ 3·q^(2log₂(1/ε))·T_j^unb/M_j, where T_j^unb is
the NUMBER of nodes of depth j with a letter set that is not κ-balanced. By induction on d (the hypothesis
T_{d′} ≥ M_{d′}/2 for d′ < d is supplied by the theorem itself):

**Corollary B′ [P given L].** Let κ ∈ (0, 1/6), ε ∈ (0, 1/2), and consider, for a range J of depths, the statement

  **(B′ on J)  #{v ∈ N_j(2q): U(v) is not κ-balanced} ≤ q^(−2−2log₂(1/ε))·M_j(2q)  for every j ∈ J and all b = 2q ≥ b₁.**

(i) If (B′) holds on J = [11n_κ, (1 − ε)q], then |T_d(2q)/M_d(2q) − 1| = O(log² b/b + ε^(−2)/q) uniformly in
1 ≤ d ≤ (1 − ε)q, and (PE) holds on that range with η = O(log² b/b + ε^(−2)/q) (pairs with j + n′ ≥ 42).
(ii) (Stitched to Theorem A.) If (B′) holds on J = [b/16 − n_κ, (1 − ε)q] only, then |T_d(2q)/M_d(2q) − 1| ≤ 4·q^(−1/6)
for every 1 ≤ d ≤ (1 − ε)q and b ≥ b₀(κ, ε), and (PE) holds there with |η_{j,n′}| ≤ 9·q^(−1/6) (pairs with j + n′ ≥ 42).
For the existence range d ≤ L ≈ b/5 take ε = 3/5: the exponent in (B′) is −2 − 2log₂(5/3) > −3.48.

*Proof.* (i) is the induction stated before the corollary, started from Lemma Z at depth T₁ − 1: ω_j ≤ 3q^(−2),
Ω_D ≤ 3/q, then Theorem B. (ii) Put d₀ := ⌊b/16⌋. For d ≤ d₀, Theorem A gives |ρ_d − 1| ≤ 3q^(−1/6) with no hypothesis.
For d₀ < d ≤ (1 − ε)q use the one-step relation of Theorem B (its n is n_κ, its two applications of Theorem R′ are
at (d, n_κ) and (d − 1, n_κ − 1), and d > d₀ ≥ T₁ = 12n_κ + 6 for large b; nothing of Theorem A's own n enters, only
the VALUE ρ_{d₀}). The depths j = d − n_κ that occur satisfy b/16 − n_κ < j ≤ (1 − ε)q − n_κ, so they lie in J. Induction
on d: if |ρ_{d′} − 1| ≤ 4q^(−1/6) for d₀ ≤ d′ < d, then T_{d′} ≥ M_{d′}/2 there, so ω_{d′+1−n_κ} ≤ 3q^(−2) for these d′ by
(B′), hence σ := Σ_{d₀ < l ≤ d}|θ̄_l| ≤ q·q^(−(κ/5)log₂ q) + 3ε^(−2)/q, and
ρ_d = ρ_{d₀}·∏_{d₀ < l ≤ d}(1 + θ̄_l) + Σ_l Ẽ_l·∏_{l < l′ ≤ d}(1 + θ̄_{l′}) with every partial product in [1 − σ, e^σ] and
Σ_l|Ẽ_l| ≤ 2(1 + ε^(−2))·b^(−d₀/300); so |ρ_d − 1| ≤ 3q^(−1/6)·e^σ + (e^σ − 1) + 4(1 + ε^(−2))·b^(−d₀/300) ≤ 4q^(−1/6) for
b ≥ b₀(κ, ε) (σ = O(ε^(−2)/q) is of smaller order than q^(−1/6)). The join costs nothing but the error term: the
result of (ii) has the error O(q^(−1/6)) of Theorem A instead of the O(log² b/b + ε^(−2)/q) of (i). (PE): as
Corollary A1, 1 + η = (ρ_d − E/p_d)/ρ_j with both ratios within 4q^(−1/6) of 1. ∎

**What kind of statement (B′) is [J].** (B′) is not shown here to follow from (PE) or from the tail law, nor to be
weaker than either; it is a statement of a different kind, and the comparison is a judgement, not a theorem. What
is meant: (B′) is an upper bound for a count of nodes; it asks for no cancellation and involves no class and no
lift; it allows a loss of any fixed power of q. In the model (U a uniform 2j-subset) the probability of the event
is at most q·exp(−c·q^κ) [L: Bernstein's inequality for the hypergeometric law; a class mod 2^h has variance ≤ 2j/2^h
and the threshold q^(1−κ)/2^h is at least q^(κ/2)/√2 standard deviations and at least q^(2κ) when 2^h ≤ q^(1−3κ)]; this
model bound says nothing proved about the tree. By (ii), what THIS route is missing is (B′) for
b/16 − n_κ ≤ j ≤ b/5 (ε = 3/5). Nothing here shows that (B′) is necessary for the tail law or for (PE).

## 5. Where this stops, and what was tried for (B′)

1. **A route that gives (B′) from upper bounds with a forbidden list [P for the identity, J for the rest].** For a
   class C and λ ∈ [0, 1], Σ_{v ∈ N_j}(1 − λ)^|U(v) ∩ C| = E_A[T_j(A)], A a random subset of C of density λ, T_j(A) the
   number of nodes whose letters avoid A [P: exact]. So an upper bound T_j(A) ≤ K·M_j(A) for the lists A inside one
   class (or inside the complement of one), with T_j ≥ M_j/K, gives the model's Chernoff bound for |U(v) ∩ C| over
   the nodes, up to K². Theorem R holds with a forbidden list [L: TL2Q §4, S3] and Lemma C applies to U ∪ A as it
   stands, so Theorem A holds with a list for 2d + |A| ≤ b/8 [J: not written out; Lemma Z with a list not checked].
2. **Why the induction on depth does not close as it stands [J, with the arithmetic].** To prove T_d(A) ≈ M_d(A)
   beyond b/16 one needs the balance of U(v) ∪ A for most nodes v AVOIDING A, i.e. under the measure tilted by
   (1 − λ)^|U ∩ C|; the Chernoff bound under the tilt needs the hypothesis at a larger parameter λ + λ″ (λ″ ≈
   (wanted exponent)/(threshold)), at depth d − n. Over the (D − T₁)/n look-back steps the parameter grows
   additively to about (D/n)·λ″ ≈ 8·2^h·q^κ·(D/q), which exceeds 1 for linear D: the budget of the tilt is used up.
   The cheap alternative (the unbalanced nodes avoiding A are among all unbalanced nodes, at a cost T_j/T_j(A) ≈
   e^(2j|A|/b)) loses e^(2j|A|/b) against a gain e^(|A|·q^(−κ)/2): it closes only for j ≤ b·q^(−κ)/8.
3. **What should close it [J].** A one-step supermartingale for the imbalance itself: for sibling classes C_a,
   C_a′ mod 2^h and D(v) := |U(v) ∩ C_a| − |U(v) ∩ C_a′|, the next letter, GIVEN its forced parity, falls in C_a or C_a′
   with probabilities proportional to their free letters (this is Theorem R′ with n = 1 and the bounded product
   weight e^(±λD); S3's Cauchy–Schwarz step allows any prefix weight in [−1, 1] and any bounded block weight), so the
   drift of D is restoring whatever the parity does, and Σ_v cosh(λD(v)) should grow by at most (1 + Cλ²2^(−h))
   per level relative to T_j. The obstacle I see: the comparison is with T_{j+1}/T_j, which carries the parity bias
   ±Δ/F of the same step; one needs the weighted form of Lemma C (the matching must pair letters of equal weight:
   the classes C_a, C_a′ are unmatched at the levels ≤ h, a loss of 8q/2^h per level, harmless for h ≥ 5; the
   levels h ≤ 4 need the tilt on a whole class mod 16, 8, 4 or 2 and a separate count). Not attempted in writing.
4. **Routes that fail, and why.** (i) Bounding the fixed configurations of Lemma C by the worst case: stops at
   j < 0.067b (§3, last paragraph). (ii) Averaging the number of fixed configurations over the nodes instead: it is
   the number of nodes one of whose top letters has its partner among the earlier letters, n − 1 times over; an
   upper bound K·(2j/b)^(n−1) for that count would give (PE) for all j < b/4, but the sign identity of S3 cannot
   express "a prescribed letter IS among the earlier ones" (it expresses avoidance only), and inclusion–exclusion
   over avoidance counts needs a relative precision (2j/b)^n that the tail law does not have. (iii) S3's chain with
   the plain projection: needs the 2-adic Fourier mass of each sign pattern below 16^(−d)e^(−4d); for a random half
   alphabet the relative deviation of g_n is at least of order n/√b, so that mass is not small [J; cf. TL2Q §3.2].
5. **Not covered.** The form (a) with error O(1/b) (needs the fixed depth at 12·log₂ q to O(1/b)); explicit b₀;
   the range b/16 < d ≤ b/5 without (B′); tail laws with a forbidden list in writing; η_{j,n} at n = 3, 4 on the
   exact trees (the brief's optional computation: not run, Lemma C made it unnecessary for the proof); the
   referee's corrected wording of TL2Q was used for every quoted statement.

## 6. Programs, runs, hygiene

| file | what | run |
|---|---|---|
| `W3/tl2q-pe/lemc.py` → `lemc_out_1.txt` | Lemma C (c) with the fixed matching a ↔ a ± 2^(h−1), formula (2.1) against a direct count of G_n (b ≤ 14, n = 2), 33 cases; lead 1, 4,000 random cases | ivory, 09:14 UTC, a few seconds |
| `W3/tl2q-pe/lemc2.py` → `lemc2_out_2.txt` | Lemma C (c) with the matching of the proof, and the bound (d) on \|Fix_x\|/G_{n−1}, 21 cases (b up to 34, n up to 4) | ivory, 09:16 UTC, a few seconds |

Both under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`, one at a time, load read in the call before
(0.24, 0.22). Nothing compiled. Nothing under /tmp or /dev/shm. The M4 and eventeo were not used; no hold file.
Programs of `W3/tl2q/` were read, not reused. **Slips against the rules:** (i) the first start of `lemc2.py`
(09:16:54 UTC) failed at once on an import (`-I` hides the script folder); the restart at 09:16:58 UTC read the load
in the same call, not in a call of its own before; (ii) a helper file `lemc_lib.py` existed for a few seconds in
`W3/tl2q-pe/` and was removed (its content is inside `lemc2.py`). No PID is recorded because nothing was detached.
(iii) The report file with its State section was created at 07:49 UTC, 44 minutes after the start (the rule says
within the first half hour). (iv) The brief's optional computations on the exact trees (η_{j,n} at n = 3, 4; G(U; κ)
for adversarial U beyond the Lemma C checks) were not run.
