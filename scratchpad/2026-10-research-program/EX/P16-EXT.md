# P16: EXT′ from the paper's own method (prescribed doubled labels in the exterior)

*Refereed once on 2026-12-23 (`EX/REFEREE-P16.md`, files `EX/p16-ref/`); repairs R1 to R7 applied at 2026-12-23 18:00 UTC; second referee 2026-12-23 (`EX/REFEREE-P16-SECOND.md`, files
`EX/p16-ref2/`); repairs R8 to R11 applied at 2026-12-23 18:42 UTC.*

Written 2026-12-23 17:26–17:43 UTC (times from `date -u`) by an agent of this program, alone, as assignment P16. Labels: **[P]** proved here (proof given), **[V]** verified by computation (script, command, output), **[R]** read
(source and place), **[J]** my judgement. "Paper" = the read-only clone,
`paper/Conjecture_3.md` of a local clone of `github.com/zeolite311/Nice3-proof` (@ 389b0ab), cited by section, display and line. P15 =
`EX/P15-EXTERIOR.md` with repairs R1–R8 applied (its first line says so, 17:25 UTC); REF15 = `EX/REFEREE-P15.md`; H8, H10,
H27 = `EX/H3-SECTION8.md`, `EX/H3-SECTION10.md`, `EX/H3-CALLED.md`. Files: `EX/p16/`.

**What is proved, in two sentences.** EXT-a⁺ holds with C_X = 1 (so EXT′ holds with C₁ = C₂ = 1), **conditional on
H3^int′, a list of statements of the paper used within their stated scope** (§5; (5) with its family size as a parameter,
its proof being generic), by running the paper's proofs of §4 (1)–(2) and §8 (1) with a finite state space (the counts of
the prescribed labels) in place of "distinct so far": every step of the paper used as a hypothesis is test-agnostic; the
distinctness-specific steps are replaced by Proposition S, Lemma T and §3.4, with Lemmas F and Θ for the fixed-depth start
(Lemma F: the start costs o(1) because its posterior weight is O(1/b) at linear final depth). Consequently, under H1, H2,
H3⁺ and H3^int′, conjecture 1 holds for all sufficiently large b in ℬ = {2^k : k ≥ 3, 4 ∤ k}, with
Q₁ ≤ (676/625 + o(1))·M₁; this pattern argument has been checked once, and H1 is open, so **conjecture 1 is not proved**.

## 1. The statements, and which (C₁, C₂) suffice

**Objects [R, P15 §1, C1.3 §3].** b ∈ ℬ, L = ⌈b/5⌉, m = b/2, n_e = b − L exterior positions (all of n², cube indices < L
and ≥ 2L); n uniform on A_b. For R ⊆ [b], |R| = r ∈ {1, 2}, X^R = "each label of R occurs exactly twice in the exterior,
every other label at most once"; on X^R, D = the L + r absent labels. For W ⊆ [b] ∖ R, ν(R, W) = Pr_unif(X^R ∩ {W ⊆ D})
for n_e iid uniform digits = [n_e!/(2^r(n_e − 2r)!)]·(b − r − |W|)_(n_e−2r)/b^(n_e). Λ_b = e^(o(b)) is C1.3's
(log Λ_b = O(b log log b/log b)). 𝒫₂ = {({2a, 2c+1}, {2a+1, 2c}) : a ≠ c}, 𝒫₁ = {({2a}, {2a+1, 2c}), ({2c+1}, {2c, 2a+1}) : a ≠ c}.

**EXT′ (as repaired, R4/R5) [R, P15 §1].** There are constants C₁, C₂ ≥ 0 with C₁·64/125 + C₂·256/625 < 96/25 such that for
r = 1, 2

    limsup_(b→∞, b∈ℬ) LHS_r(b)/Σ_(𝒫_r) ν(R, A) ≤ C_r,
    LHS_r(b) = Σ_((R,A)∈𝒫_r) [Pr(X^R ∩ {A ⊆ D}) + Λ_b·Pr(X^R ∩ {A ⊆ D} ∩ {bias(D) > ε₁/8})],

with ε₁ = ε₀(10⁸, 1/40) H2's constant (the form "for every fixed ε > 0" is stronger and free of H2; §4 proves that form).

**EXT-a⁺ (as repaired, R6/R7) [R, P15 §4].** Uniformly in r ∈ {1, 2}, |R| = r and W ⊆ [b] ∖ R:
- (i) Pr(X^R ∩ {W ⊆ D}) ≤ e^(o(b))·ν(R, W) for |W| ≤ b/20 + 2, the e^(o(b)) uniform in R, W;
- (ii) Pr(X^R ∩ {W ⊆ D}) ≤ (C_X + o(1))·ν(R, W) for |W| ≤ 2.

EXT-a⁺ ⇒ EXT′ with C₁ = C₂ = C_X [P, P15 §4 Proposition, refereed in REF15 §6].

**The allowed region [P].** Multiply by 625/32: C₁·64/125 + C₂·256/625 < 96/25 ⇔ **10·C₁ + 8·C₂ < 75**. So C₁ = C₂ = 4
suffices (72 < 75); C₁ = C₂ = C suffices iff C < 75/18 = 25/6; C₂ = 1 allows C₁ < 6.7; C₁ = 1 allows C₂ < 8.125.

**The weakest form Theorem C uses [P, by inspection of C1.3 step 6′ and its assembly lines 258–264].** Only the sum of the
r = 1 and r = 2 contributions enters: Q₁ ≤ (4/25 + κ₁·R₁(b) + κ₂·R₂(b) + o(1))·M₁ with R_r(b) := LHS_r(b)/Σ_(𝒫_r)ν. So
the weakest sufficient statement is the single inequality **EXT″: limsup (κ₁R₁(b) + κ₂R₂(b)) < 96/25** (κ₁ → 64/125,
κ₂ → 256/625). EXT′ ⇒ EXT″ trivially; the converse is not claimed. Below
I prove the stronger EXT-a⁺ (conditionally), so the distinction does not matter for the outcome.

## 2. The cases the sum over 𝒫_r contains, and the paper's steps with a prescribed doubled exterior

**Where copies can sit [P].** The paper partitions the exterior (P15 §5; paper §4 table, line 194–199; §8 lines 622–640):
- the J-tested set 𝒯 (m = b − L − 2(g − v) − 2g positions): low square (depth c = L − g + v, including the lower guard),
  low cube (depth a = L − g), leading square (S₂ − L − g + v, including the upper guard), leading cube (S₃ − 2L − g);
- the central square word M (t_s = 2(g − v) positions, between the guards);
- the two cube windows 𝒞 (g positions below L, g from 2L).

Under ν (iid uniform digits, conditioned on X^R ∩ {W ⊆ D}) the 2r copy positions are a uniform choice among arrangements,
so a copy lies outside 𝒯 with probability (t_s + 2g)/n_e = O(G/log b) → 0, and each of the four blocks of 𝒯 has ≈ L
positions (n_e ≈ 4L). Hence for each doubled label: both copies in the same block of 𝒯 with weight → 1/4 (four cases),
in two different blocks → 3/4 (six cases, 1/8 each), at least one copy in M ∪ 𝒞 with weight O(1/log b) (cases TM, TC, MM,
MC, CC). For r = 2 the two labels are independent in the limit (36 + lower-order cases). **The proof below does not split
into these cases**: it carries the counts of the R-labels as a state through every step, so all placements are handled at
once, with the case weights appearing only as the model's posterior kernels. The two cases that needed attention are
(α) copies at fixed depth, where n² and n³ have arithmetic coincidences (the units digits of n² and n³ agree with
probability ≍ b^(−1/2) for b = 2^k, line 182; a prescribed units digit of n³ can have probability ≍ b^(−1/3), Lemma Θ),
handled by Lemmas F and Θ; (β) copies in the averaged windows M, 𝒞, handled by the
exact completion kernels of §4 (step 8.1/8.2 below).

**Line-by-line marks for a prescribed exterior pattern.** "Unchanged" = the paper's display is applied verbatim to a new
bounded test. Every step's original was read by H8 / H27 / H10 (one reader each, REF15 §1 table), except the units-digit
forbidden-label case of line 182, whose final union bound is false as written for a forbidden label at the units digit;
the paper itself states and proves the correct rate at line 751 (§9.1: O(b^(−1/r)) at the units, O(b^(−1/2)) above), read
by the second referee (Lemma Θ, §5).

| paper step (line) | what it gives | mark with the R-state | reason |
|---|---|---|---|
| §2 "From mixing to survival", display at line 117 | \|E[A(F − T_kF)]\| ≤ b^(O(1))B^(−1/32) for ANY [0,1] tests A of the first r pairs, F of the next m pairs | **unchanged** | test-agnostic as stated |
| §2 sign step, line 121–123 | p_d − p_(r+k)P_d/P_(r+k) small | **replaced by Proposition S** [P] | sign identity with targets σ and list A (P15 §5, extended), exact projection = model kernel K; error ×3^r |
| §2 iteration and normalisation, line 125 | normalised ratio moves by b^(C₀−d/300) | **replaced by Lemma T** [P] | errors divided by P_d^σ ≥ b^(−4)P_d^∅; extra b⁴ absorbed by taking H larger |
| §2 fixed initial segment, lines 71–75 | any prescribed leading digit or coincidence at fixed depth has probability O_H(b^(−1/9)) | **unchanged**, used as θ_lead in Lemma F | |
| §3 offset comparison and line 164 | E_x\|E_z F(W_x(z))\|² ≤ b^(−m/16+o(m)) + √12 b^(−k/2) for each fixed [0,1] test | **unchanged** | test-agnostic as stated |
| §3 sign step, lines 170–174 | \|q_d − q_(r+k)p_d/p_(r+k)\| ≤ 4^d b^(−m/32+o(m)) | **replaced by Proposition S** [P] | as for §2 |
| §3 iteration, line 176 | q_d/p_d = q_T/p_T + O(b^(−2)) | **replaced by Lemma T** [P] | as for §2 |
| §3 fixed depth, lines 178–182 | failure for a forbidden label at fixed depth O_H(b^(−1/2)) | **final union bound false as written for a forbidden label at the units digit (REF-P16 §1); not used; replaced by Lemma Θ** [P], θ_low = O(b^(−1/3)); the paper itself states and proves the correct rate at line 751 (§9.1), read by the second referee | the coincidences are real (≍ b^(−1/2) ≫ 1/b) but get posterior weight O(1/b) at linear final depth |
| §4 (4), (5), lines 210–240 | grid estimate, low transfer with frozen leading words, step error e^(C₀b+o(b))b^(−j/16) | **explicit factor** [P] | family of previous inventories: multisets with R-counts, ≤ 3^r(1 + 2^b) instead of 1 + 2^b; enters (5) under a square root; projection = model kernel (Proposition S, form (b)) |
| §4.2 independence, line 244 | replace leading words / low root by independent laws, cost b^(c+i₀−L+O(1)) | **unchanged** | absolute, test-agnostic |
| §4.2 low ratio, line 246; continuous transfer with extra low list, line 248 | O(b^(−2)) accuracy, bounded normalised high success for linear lists | **Lemma T form** [P] | |
| §4.2 interchange, line 250 | ratio = joint start probability / model | **replaced by §3.4 below** [P] | identity in the product law; model kernels compose (Chapman–Kolmogorov) |
| §4 first assertion, line 254 | start ratio 1 + O(b^(−1/9)), stated for A = ∅ | **not used beyond scope**: for the bounded list A ∪ R the start ratio follows from lines 71–75 (high) and Lemma Θ (low), rate b^(−1/9) (repair R4) | |
| §5 (1), line 264 | Σ_θ\|E e(θS)\| ≤ b^(−A) for an injective sample, under an inclusion hypothesis | **unchanged**, applied to the longest copy-free run (§4 below) | hypothesis supplied by Theorem J^R |
| §6 (1), line 356 | central-square comparison for any \|F\| ≤ 1, \|ΠF\| ≤ 2 | **unchanged** | |
| §7 (1), line 437 | cube-window comparison, any \|F\| ≤ 1 | **unchanged** | |
| §8 (3), line 631 | Pr(X) = p_c Pr(X₁) + O(e^(−7b)) | **explicit sum over states** [P] | Π of the pattern test = Σ_σ' 1[rest ∈ state σ']K_c(σ' → σ) |
| §8 (4), line 646 | projection identity | **explicit** [P] | finite identity with M′ uniform over completions |
| §8 (5), (6), lines 652–662 | E[Λ \| J] ≤ b^(−2); Pr(X₁) = p_s Pr(J)(1 + O(b^(−2))) | **explicit** [P], given §5 (1) and Theorem J^R | run reduction (P15 §5 sketch, written out in §4.2 below) |
| §8.3 combine, line 668 | telescoping | **Chapman–Kolmogorov** [P] | |

Constants (REF15's R7): the paper's §4 (1) constant C and (1a)'s C_δ are bounded, not 1 + o(1), for linear lists. For
bounded lists, lines 71–75 and Lemma Θ give 1 + O(b^(−1/9)) (line 254 states it for A = ∅ only), and that is all
EXT-a⁺ (ii) needs. EXT-a⁺ (i) tolerates any e^(o(b)); the
proof gives a bounded constant on 𝒯 and e^(O(b/log b)) after the windows.

## 3. The new lemmas [P]

**Setting.** A "block" is an ordered set of letter positions revealed in stages (the paper's pairs of digits, possibly of
unequal lengths, possibly with untested positions, which are simply ignored). Fix R (|R| = r ≤ 2) and A ⊆ [b] ∖ R, |A| = u.
A target is σ ∈ {0, 1, 2}^R. For a word w let G^σ(A) = {w : count_w(x) = σ(x) ∀x ∈ R; the letters of w outside R are
distinct and not in A}. For n positions, P_n^σ = Pr_unif(w ∈ G^σ(A)) (iid uniform letters), p_n^σ = the actual probability,
ρ_n^σ = p_n^σ/P_n^σ. |σ| = Σσ(x).

**Model kernel [P].** For a word w ∈ G^(σ′)(A) on n positions and n′ further iid uniform letters, the probability that the
extended word lies in G^σ(A) depends only on (n, σ′, σ):

    K(σ′ → σ) = [n′!/((n′ − |σ − σ′|)!·∏_x (σ − σ′)(x)!)]·(F)_(n′−|σ−σ′|)/b^(n′),   F = b − r − u − (n − |σ′|),

(zero unless σ′ ≤ σ). Proof: choose the positions of the missing R-copies (multinomial), then fill the other places in
order with distinct letters from the F letters that are neither in R, nor in A, nor already used. Hence the model is a
Markov chain in the state, and K_(n→n″) = K_(n′→n″)∘K_(n→n′) (Chapman–Kolmogorov). The posterior kernel
W_(n,N)(σ′ | σ) := P_n^(σ′)K(σ′ → σ)/P_N^σ is the model's conditional law of the state after n positions given G^σ on N
positions; it is stochastic in σ′ and composes the same way. Under the model given G^σ(A), the positions of the |σ|
R-copies are a uniform arrangement (all words of G^σ(A) are equally likely).

**Proposition S (pattern step) [P, V].** Let a step of the paper relate an old part o (the first r pairs, or the previous
inventory) and a new part w (m pairs, of which the first k are retained). Suppose the paper's step estimate holds for every
[0,1]-valued product test A(o)·F(w) with error η (line 117: η = b^(O(1))B^(−1/32); line 164 with Cauchy as at line 171:
η = (b^(−m/16+o(m)) + √12 b^(−k/2))^(1/2)). Then for every target σ

    | p_d^σ − Σ_(σ′) p_(r+k)^(σ′)·K_(r+k→d)(σ′ → σ) | ≤ 3^r·η   (after the paper's sign normalisation, i.e. ≤ 3^r·4^d·η′
                                                                   where the paper has 4^d·η′).

*Proof.* (a) Sign identity. For ε ∈ {±1}^([b]∖R) and s ≤ σ let T_o^s(ε) = 1[count_o = s on R; non-R letters of o
distinct, not in A, all with ε = +1] and T_w^(σ−s)(ε) the same for w with targets σ − s and sign −1. Then
1[o⊎w ∈ G^σ(A)] = Σ_(s≤σ) 2^(N)·mean_ε T_o^s(ε)T_w^(σ−s)(ε), N = |o| + |w| − |σ| (the number of non-R letters, the same
for every s). For a pair (o, w) at most one s (s = count_o on R) gives a nonzero term; a non-R letter used in both needs
both signs, so the product vanishes; otherwise exactly N signs are fixed. This is P15's identity with A and general
targets added. (b) Each product T_o^s(ε)·T_w^(σ−s)(ε) is an admissible test; apply the paper's estimate to each, average
over ε, sum the ≤ 3^r values of s, weight 2^N ≤ 4^d: the error is ≤ 3^r·4^d·η′. (c) Exact projection: replace T_w by
T_kT_w (uniform iid completion of the w-letters above the first k pairs). Given the first k pairs w_k, the completion
probability is arr·(|F_−|)_(n_c)/b^(n′), with n_c the number of non-R completion letters and F_− the non-R, non-A letters
not used in o ⊎ w_k whose sign is −1. With f the number of such letters regardless of sign, |F_−| ~ Bin(f, 1/2) under ε,
and E(Bin(f, 1/2))_(n_c) = 2^(−n_c)(f)_(n_c). Multiplying by 2^N = 2^(N_o + N_k + n_c) cancels all sign factors, and the sum
over s leaves 1[o ⊎ w_k ∈ G^(σ′)(A)]·K_(r+k→d)(σ′ → σ) with σ′ = the R-counts of o ⊎ w_k (f = F of the kernel). Taking
expectations gives Σ_σ′ p_(r+k)^(σ′)K(σ′ → σ). □
Form (b), used in §4.1 of the paper (no signs): the test of the new pairs given the previous multiset (R-counts and the
set of used non-R letters) is a [0,1] test of the new pairs alone for each member of the family; its exact projection is
K(σ′ → σ) by the kernel formula; the paper's (5) bound is a maximum over the family, whose size is now ≤ 3^r(1 + 2^b).

[V] `EX/p16/verify16.py`, output `verify16.out`: exhaustive over all word pairs and sign vectors for six parameter sets
(b ≤ 5, |o| + |w| ≤ 5, |R| ∈ {1, 2}, A ∈ {∅, one or two labels}, targets including σ = 0, 1, (2,1), (2,2)), both (a) and
the projection (c) against the closed-form K: 3,411 word pairs, 0 mismatches in either.

**Lemma T (convex transfer) [P].** Let depths H = e₀ < e₁ < … < e_J = d be such that for each j and every σ,
|p_(e_j)^σ − Σ_σ′ p_(e_(j−1))^(σ′)K(σ′ → σ)| ≤ E_j. Then for every σ

    ρ_d^σ = Σ_σ′ W_(H,d)(σ′ | σ)·ρ_H^(σ′) + θ,     |θ| ≤ Σ_j max_σ E_j/P_(e_j)^σ.

*Proof.* Divide step j by P_(e_j)^σ: ρ_(e_j)^σ = Σ_σ′ W_(e_(j−1),e_j)(σ′|σ)ρ_(e_(j−1))^(σ′) + θ_j(σ), |θ_j| ≤ E_j/P_(e_j)^σ.
Substitute downwards; the W's are stochastic and compose to W_(H,d), so each θ_j is averaged with weights summing to one. □

*Normalisation (repair R2).* P_n^σ = [n!/((n − |σ|)!∏σ!)]·b^(−|σ|)(b − r − u)_(n−|σ|)/b^(n−|σ|) ≥ b^(−|σ|)P_n^∅(A ∪ R)
≥ b^(−4)P_n^∅(A ∪ R), valid whenever n ≥ |σ| (otherwise P_n^σ = 0 and the ratio is undefined); every chain depth used is
≥ min(H, T) ≥ 4, so this holds. So the normalised errors are the paper's step errors (b^(C₀−d/300) in §2, b^(−d/300) in §3,
e^(−5b)·10^b in §4.1) times b⁴: b^(4−d/300) summed over d ≥ T = 10⁴ is b^(−29), and in §2 H is chosen larger in terms of
A + 4 (the paper allows any large fixed H and T).

**Lemma F (the fixed-depth start costs o(1)) [P].** Let the final configuration have N_f ≥ εb positions, and the start
S consist of s₀ = O(1) positions with P_S^∅(A ∪ R) ≥ c₀ > 0. Let θ = max over x ∈ [b] and start positions of
Pr(letter = x) (actual law of the start). Then

    (1 − |σ|s₀/N_f)·ρ_S^∅(A ∪ R) ≤ Σ_σ′ W_(S,N_f)(σ′|σ)ρ_S^(σ′) ≤ ρ_S^∅(A ∪ R) + 4ε^(−4)(1 + o(1))·r s₀ θ/c₀.

*Proof.* The state 0 term: W(0|σ) = model probability that no R-copy lies in S given G^σ ≥ 1 − |σ|s₀/N_f (copies are a
uniform arrangement), and ρ_S^0 is the ratio for "start distinct and avoiding A ∪ R". For σ′ ≠ 0 with δ = |σ′|:
W(σ′|σ)ρ_S^(σ′) = p_S^(σ′)K(σ′ → σ)/P_(N_f)^σ ≤ p_S^(σ′)·K(σ′ → σ)/(P_S^0 K(0 → σ)). From the kernel formula,
K(σ′ → σ)/K(0 → σ) = [∏_x σ(x)!/∏_x(σ − σ′)(x)!]·(F₀ + δ)_δ/(N + δ)_δ with N = N_f − s₀ − |σ|, so it is
≤ 4(b/(N_f − s₀ − 4))^δ ≤ 4ε^(−4)(1 + o(1)). Finally Σ_(σ′≠0)p_S^(σ′) ≤ Pr(some R-label occurs in S) ≤ r s₀ θ. □

*Inputs for θ [R].* Leading start (continuous law, H pairs): every prescribed digit or coincidence at fixed depth lies in
{dist(P(X), ℤ) ≤ 1/b}, total O_H(b^(−1/9)) (§2 lines 71–75). Low start (root uniform modulo b^T): by Lemma Θ (§5,
repair R3; this replaces the first draft's citation of line 182, which is false as written), every prescribed digit has
probability ≤ 4b^(−1/3) + O(b^(−1/2)); total O_T(b^(−1/3)). So θ = O_(T,H)(b^(−1/9)) → 0 for the start of §4.2 (T low and
H leading pairs), which is the rate §3.4 step 6 uses; no conclusion changes. "Posterior weight O(1/b)" holds at linear
final depth only (it is O(s₀/n) at depth n), and Lemma F is used only there.

**Theorem L (one block) [P, conditional on the displays at lines 117 / 164 (with the Cauchy step of 170–172) and lines
71–75; the iteration bounds of lines 125 / 176 are replaced by Lemma T and the normalisation above].**
For the leading block (§2) and the low block (§3) separately, uniformly in R (r ≤ 2), σ and |A| = O(1), and for a final
depth with ≥ εb positions: ρ_d^σ = ρ_H^∅(A ∪ R) + O(θ + 1/b) + O(b^(−A)) = 1 + o(1). For linear |A| (with the paper's
free-fraction condition): ρ_d^σ ≤ C(ε, H) bounded. *Proof:* Proposition S at each of the paper's steps, Lemma T, Lemma F
(for linear A use Σ_σ′ Wρ^(σ′) ≤ (1 + 4ε^(−4))/P_S^∅ instead of θ). □

### 3.4 Theorem J^R: the pattern version of §4 (1)–(2) [P, conditional on H3^int′]

**Statement.** Let 𝒯 be the paper's tested set (m positions) and J^σ(A) the event "letters on 𝒯 in G^σ(A)". Uniformly in
r ≤ 2, R, σ ∈ {0, 1, 2}^R and A:
- (J1) Pr(J^σ(A)) = (1 + o(1))·P_m^σ(A) for |A| = O(1);
- (J2) Pr(J^σ(A)) ≤ C·P_m^σ(A) for |A| ≤ b/20 + 2, with C a fixed constant, independent of G (REF-P16 point (h));
  together with R the lists reach |A ∪ W ∪ R| ≤ b/20 + 4, beyond the paper's u ≤ b/20 (repair R5: the paper's uses of
  u ≤ b/20 — denominators ≥ 10^(−b), free fraction ≥ 1/10, §5's cutoff — all have the slack; alternatively cut §5's
  expansion at b/20 − 4);
- (J3) consequently, conditional on J^σ(A) with |A| = O(1), the available alphabet D_av (non-R, non-A letters unused on 𝒯,
  of deterministic size d_av = b − r − |A| − (m − |σ|)) satisfies Pr(W ⊆ D_av | J^σ(A)) ≤ C′(d_av)_w/(b − r − |A|)_w for
  w ≤ b/20, with C′ fixed (this uses (J2) for lists A ∪ W of size ≤ b/20 + 2, i.e. ≤ b/20 + 4 with R).

**Proof.** Follow the paper's proof of §4 (lines 222–254) with the state carried along.
1. *§4.1 (outer chain, depth c down to i₀).* Each step is the paper's, with the test "pattern G^σ(A) through the current
   tested positions" and its family of previous inventories (≤ 3^r(1 + 2^b) members). Proposition S, form (b), gives the
   step with the paper's error e^(C₀b+o(b))b^(−j/16)·3^(r/2); Lemma T with the normalisation P ≥ 10^(−b)b^(−4) (the paper's
   10^(−b), line 240) gives ρ_𝒯^σ = Σ_σ′ W(σ′|σ)ρ_(i₀)^(σ′) + e^(−4b), taking G larger than the paper needs (the paper's
   e^(−5b) absolute error over the denominator 10^(−b)b^(−4) gives only e^(−2.70b + o(b))), where ρ_(i₀)^(σ′) refers to the positions of the
   leading words plus the low positions below i₀. The freezing costs and the first projection that ignores the last v cube
   digits are absolute errors or untested positions, unchanged.
2. *Independence (line 244).* Replace the leading words by the continuous legal-band law and the low root by an independent
   uniform residue modulo b^(i₀); absolute cost b^(c+i₀−L+O(1)) ≤ e^(−5b), relative cost e^(−5b)·10^b·b⁴.
3. *Low chain i₀ → T (line 246).* For each fixed leading word ℓ ∈ G^τ(A), the low words must lie in G^(σ′−τ)(A_ℓ) with
   A_ℓ = A ∪ (non-R letters of ℓ), a linear list with free fraction ≥ 1/10 (line 246). Theorem L's chain (§3 steps,
   Proposition S, Lemma T, multiplied back by P) gives
   p_low = Σ_τ′ K^low(τ′ → σ′ − τ)·Pr_low(low_T ∈ G^(τ′)(A_ℓ)) + O(b^(−2))·P^low,σ′−τ(|A_ℓ|),
   where K^low depends on A_ℓ only through |A_ℓ| = u + (len ℓ − |τ|), which is fixed given τ.
4. *Summing over ℓ.* The error term sums to O(b^(−2))·Σ_τ Pr(ℓ ∈ G^τ(A))·P^low(…) ≤ O(b^(−2))·C·P^(σ′), using the bounded
   normalised leading success (line 248, in Theorem L form) and the model identity Σ_τ P_lead^τ(A)·P^low,σ′−τ = P^(σ′).
5. *Interchange (line 250).* In the product law, Pr(ℓ ∈ G^τ(A), low_T ∈ G^(τ′)(A ∪ nonR(ℓ))) =
   E_(low_T)[1[low_T ∈ G^(τ′)(A)]·Pr_lead(ℓ ∈ G^τ(A ∪ nonR(low_T)))]: both sides are the probability that ℓ ⊎ low_T has
   R-split (τ, τ′), non-R letters distinct and avoiding A. For fixed low_T the list A ∪ nonR(low_T) has size ≤ u + 2T, and
   the leading chain (§2 steps with the line-248 modification "omit signs for the missing positions", Proposition S, Lemma T)
   gives Pr_lead(G^τ(·)) = Σ_τ″ K^lead(τ″ → τ)·Pr_lead(ℓ_H ∈ G^(τ″)(·)) + O(b^(−2))·P^lead.
6. *Assemble.* ρ_(i₀)^(σ′) = Σ_((τ′, τ″)) W_start(τ′, τ″ | σ′)·ρ_start^((τ′, τ″)) + O(b^(−2)), where the start S is the T
   low and H leading pairs in the product law and W_start is the model posterior (the model satisfies the same identities
   with no error, and its kernels compose). The configuration at i₀ has N_f ≥ 2L positions, so Lemma F applies with
   θ = O_(T,H)(b^(−1/9)), and ρ_start^∅(A ∪ R) = 1 + O_(T,H)(b^(−1/9)) for bounded A (repair R4: line 254 states this only
   for A = ∅; for the bounded nonempty list A ∪ R it follows from lines 71–75 (high: any forbidden label or coincidence,
   O(b^(−1/9))) and Lemma Θ (low: a forbidden label at fixed depth, O(b^(−1/3))) with the low coincidences of line 182's
   collision part (O(b^(−1/2)), read by H8), model denominator 1 + O(1/b)). The O(b^(−2)) error of step 5, summed against
   Pr(low_T ∈ G^(τ′)), is O(b^(−2)) times a posterior average that Lemma F bounds (REF-P16 §3). Hence ρ_(i₀)^(σ′) = 1 + o(1) uniformly in σ′, and by step 1, ρ_𝒯^σ = 1 + o(1): (J1). For linear A, Lemma F's
   linear form gives ρ_start-average ≤ (1 + 4ε^(−4))/P_S^∅ ≤ C, and steps 1–5 hold with the paper's linear-list accuracy
   (lines 246, 248): (J2).
7. *(J3).* Pr(W ⊆ D_av | J^σ(A)) = Pr(J^σ(A ∪ W))/Pr(J^σ(A)) ≤ C·P^σ(A ∪ W)/((1 − o(1))P^σ(A)), and
   P^σ(A ∪ W)/P^σ(A) = (F − n)_w/(F)_w = (d_av)_w/(F)_w with F = b − r − |A|, n = m − |σ|. □

## 4. EXT-a⁺ with C_X = 1 [P, conditional on H3^int′]

**Theorem E.** Uniformly in r ≤ 2, R and W ⊆ [b] ∖ R: Pr(X^R ∩ {W ⊆ D}) = (1 + o(1))·ν(R, W) for |W| = O(1), and
Pr(X^R ∩ {W ⊆ D}) ≤ e^(O(b/log b))·ν(R, W) for |W| ≤ b/20 + 2 (the lists entering the proof, W ∪ R and in (J3) A ∪ W ∪ R,
reach b/20 + 4: R5). Hence EXT-a⁺ holds with C_X = 1, and EXT′ with C₁ = C₂ = 1
(in the stronger form "for every fixed ε > 0", via P15 §4's Proposition).

Write σ_R for the target "2 on R"; X^R ∩ {W ⊆ D} is the event that the whole exterior word lies in G^(σ_R)(W).

**4.1 Cube windows (§8 (3)) [P].** For a fixed pair of outside multisets (low letters below L − g₀ in both powers; high
letters as in line 627; each label of R with multiplicity ≤ 2, others ≤ 1: at most 9^r·4^b pairs), the test "the
remaining exterior positions complete the pattern with the outside multisets" is a function F of (S, C, H) with |F| ≤ 1,
and the outside tests are of the separated form A(x)Z(n) (class characters as at line 627). By §7 (1) (any F, no Fourier
condition), E[AZF] = E[AZ·ΠF] + O(e^(−10b)), and ΠF, the uniform average over the 2g window letters, equals
Σ_σ′ 1[the rest ∈ G^(σ′)(W)]·K_c(σ′ → σ_R) by the kernel formula (the rest = all exterior positions but the 2g window
positions, an event on the original roots). Summing over outside pairs:
Pr(X^R(W)) = Σ_σ′ K_c(σ′ → σ_R)·Pr(X₁^(σ′)(W)) + O(9^r 4^b b^(O(1)) e^(−10b)). (This is REF15's "sum of ≤ 3^r terms
p_c(s)Pr(X₁^(R,s))", each with its own rest event; those rest events are what 4.2 counts.)

**4.2 The square window (§8 (4)–(6)) [P, given §5 (1) and (J3)].** Fix σ′ and the outside multisets; on valid guards let
𝒞 be the set of words M′ of length t_s completing G^(σ′)(W) given the guards and the outside (needing κ ≤ 4 R-copies with
prescribed multiplicities and t_s − κ distinct letters from D_av). The test F(M) = 1[M ∈ 𝒞] has
ΠF = (|𝒞|/U)·[1 + Σ_(θ∈Θ, θ≠0) e(θM)·E_(M′∈𝒞) e(−θM′)], |𝒞|/U = K_s(σ″ → σ′) (σ″ = state on 𝒯): a finite identity as (4).
*The coefficient sum.* Under M′ uniform on 𝒞, the κ copy positions I are a uniform κ-set and, given I, the other letters
are an injective uniform sample from D_av. Let J₀ be the longest run of consecutive positions of [t_s] ∖ I (length
t′ ≥ (t_s − 4)/5 ∼ 2(G − 1000)b/(5 log b)), starting at j₀. Condition on I and on the letters outside J₀: the run is an
injective uniform sample of t′ letters from D″ = D_av minus those letters, and the other positions contribute a fixed
phase. Hence |E_(M′∈𝒞) e(−θM′)| ≤ E_(I, out)|E[e(−θb^(j₀)S_run) | D″]|. Multiplication by b^(j₀) permutes Θ ∖ {0}
(denominators coprime to b are preserved), so Λ^(σ″)(D_av) := Σ_(θ≠0)|E e(−θM′)| ≤ E_(I,out) Σ_(θ≠0)|E[e(θS_run)|D″]|.
Under the actual law conditional on J^(σ″)(W) (|W| = O(1)), D″ has deterministic size ≥ b/10 and, by (J3) and the
subsampling argument of §5 §3 (line 307: removing a uniform sample multiplies the inclusion bound by (N)_u/(d)_u),
Pr(W′ ⊆ D″) ≤ C′e^(0.3)(|D″|)_u/(b)_u for u ≤ b/20 (condition on I first, so that |D″| and t′ are deterministic, as §5
requires; the ratio (b)_u/(b − r − |W|)_u ≤ e^((r+|W|)/19 + o(1)) ≤ e^(0.3) for r + |W| ≤ 5, which covers EXT-a⁺ (ii);
for |W| ≤ w₀ the constant, and G, depend on w₀). §5 (1), which is "uniform
in its distribution given the displayed hypothesis" and allows any t = o(b) with t ≥ G′b/log b (line 266), gives
E[Λ^(σ″) | J^(σ″)(W)] ≤ b^(−2) once G is large (G − 1000 ≥ 5G′/2).
*Truncation and comparison.* Exactly as lines 656–662 with p_s replaced by K_s(σ″ → σ′): zero the test where
Λ^(σ″) > 1/K_s, so |F| ≤ 1, |ΠF| ≤ 2; the discarded mass is ≤ K_s b^(−2)Pr(J^(σ″)(W)) by Markov; apply §6 (1) and sum over
outside multisets (9^r 4^b). Result:
Pr(X₁^(σ′)(W)) = Σ_σ″ K_s(σ″ → σ′)·Pr(J^(σ″)(W))·(1 + O(b^(−2))) + O(e^(−7b)).

**4.3 Combine [P].** Pr(X^R(W)) = Σ_(σ′,σ″) K_c(σ′ → σ_R)K_s(σ″ → σ′)·Pr(J^(σ″)(W))(1 + O(b^(−2))) + O(e^(−7b)). By (J1),
Pr(J^(σ″)(W)) = (1 + o(1))P_m^(σ″)(W) uniformly, and by Chapman–Kolmogorov Σ K_cK_sP_m^(σ″)(W) = ν(R, W) ≥ e^(−b) for large
b. So Pr(X^R(W)) = (1 + o(1))ν(R, W) for |W| = O(1). For linear |W|: restrict to 𝒯,
Pr(X^R(W)) ≤ Σ_σ″ Pr(J^(σ″)(W)) ≤ C·Σ_σ″ P_m^(σ″)(W) by (J2), while ν(R, W) = Σ_σ″ P_m^(σ″)(W)·Σ_σ′ K_s(σ″ → σ′)K_c(σ′ → σ_R)
and for every σ″ the inner sum is ≥ b^(−8)·(0.14)^(t_s+2g) = e^(−O(b/log b)) (complete the missing R-copies first, then
distinct letters; w ≤ b/20 + 2 leaves ≥ 0.14b free letters). □

**Consequence: Theorem P16 [P, conditional; checked once, REF-P16 §7].** Assume:
- H1 (C1.3 §3, any fixed K > 1 + 2.2 ln 2): **open**;
- H2: a lemma of this program, checked once;
- H3⁺ = H3 (§8 (1), (3a), §10 (2e), (3e), §17 (3)–(6)) + §4 (1)–(2) + §10 (1), (1t): statements of the paper, each read line
  by line by one reader (H8, H10, H27; REF15 §1);
- H3^int′ (§5, completed by repair R9) = the paper's lines 117, 71–75, 164 (with the Cauchy step of 170–172), the collision
  part of 182, §2's continuous estimates through depth c with unequal word lengths (lines 50 and 248, H27 item 4), §4.1's
  set-up (lines 224–232: descent parameters, freezing cost, translation), (4) at 216, (5) at 236–240 (family size as a
  parameter), 244, §5 (1) with 266 and 307, §6 (1), §7 (1), and §8's separation of the outside tests (lines 627, 638, 640),
  each for lists of size ≤ b/20 + 4: statements of the paper, used within their stated scope ((5) with a generic proof),
  each read line by line by one reader (§7 (1) by three); the additions of R9 were read by H8 or H27 and are not new
  assumptions; nothing new is assumed.

Then for all sufficiently large b ∈ ℬ = {2^k : k ≥ 3, 4 ∤ k}, Q₁(b) ≤ (b/2)(b/2 − 1)·Q₀(b); more precisely
Q₁ ≤ (676/625 + o(1))·M₁ (676/625 = 4/25 + 64/125 + 256/625 = 1.0816) and Q₀ ≥ (1 − o(1))·M₀. The threshold is ineffective.
*Proof:* P15's Theorem with EXT′ (C₁ = C₂ = 1: 10 + 8 = 18 < 75) supplied by Theorem E, which rests on Proposition S and
Lemmas T, F, Θ (complete proofs) and on Theorem L, Theorem J^R and §4's window steps, written as a step-by-step
correspondence with the paper's §§2–4 and §8 and checked once, with repairs R1–R7. Conjecture 1 is not proved: H1 is open.

## 5. Hypotheses and reading depth

**H3^int′ (repair R1; replaces the first draft's H3^int).** The first draft's list H3^int was not "the paper as written":
of its 18 displays, 8 are used within their stated scope, (5) is used with a larger family (its proof is generic), 8
(lines 121–123, 125, 50, the sign part of 170–172, 176, 246/248, 250, and 254, stated for A = ∅) are specific to the
paper's distinctness test or list and are not used as written but replaced by this report's pattern arguments (Proposition
S, Lemma T, Theorem L, §3.4), and line 182 is false as written (REF-P16 §1). H3^int′ is what the proof uses (as completed by R9: the rows for lines 224–232 and 627/638/640 below and the §2 depth-c
row for lines 50 and 248), each for lists
of size ≤ b/20 + 4 (R5):

| display (line) | used for | in scope | reader |
|---|---|---|---|
| §2 line 117 | step estimate for any [0,1] tests A, F (Prop S) | yes | H27 item 1 (re-derived); H8 read |
| §2 lines 71–75 | fixed initial segment, any prescribed label (θ_lead, start ratio) | yes | H8 (re-derived) |
| §2 continuous estimates at depth c | line 117 and the survival step are depth-free in the continuous model | yes (H27 item 4, its R4) | H27 |
| §3 line 164, with the Cauchy step of 170–172 | low step estimate for each fixed test, any prefix weight | yes | H27 item 2; H8 (root count 166–168, Cauchy) |
| §3 line 182, collision part only (u² ≡ u³ at the units, multiplicities above the units) | low fixed-depth coincidences in the start ratio of §3.4 step 6 (added by me to the referee's list, for completeness; the forbidden-label part is replaced by Lemma Θ) | yes | H8 (re-derived that part) |
| §4 (4), line 216 | centred grid estimate, f_z may encode any leading word | yes | H8 (re-derived) |
| §4 (5), lines 236–240 | low transfer step error, family size as a parameter (3^r(1 + 2^b) here) | beyond stated family, proof generic (family enters only through the sum of squares, line 238) | H8 (re-derived); exponents also H27 |
| §4.2 line 244 | independence replacement, absolute | yes | H27 item 4 (re-derived) |
| §5 (1), line 264, with 266 and the identity at 307 | coefficient sum under an inclusion hypothesis | yes | H8 (all of §5, re-derived) |
| §6 (1), line 356 | central-square comparison | yes | H8; H27 item 5 |
| §7 (1), line 437 | cube-window comparison | yes | H8, H27 item 3, H10 (§7.4) |
| §4.1 set-up, lines 224–232 | descent parameters, freezing cost O(b^(c+ℓ−L)), translation and progression in z (§3.4 step 1, "unchanged") | yes (R9) | H8 |
| §8 separation, lines 627, 638, 640 | outside sets (≤ 4^b classes), low test a function of n mod b^(L−g₀), high test an interval function, class characters, "J = guards + outside" (§4.1, §4.2) | yes (R9) | H8 |

(Lines 50 and 248, §2's continuous estimates through depth c with unequal word lengths, are the row "§2 continuous
estimates at depth c" above; R9 names them in the hypothesis list.)

**Line 182 of the paper is false as written, and Lemma Θ replaces it.** For b = 2^k and the forbidden label 0, the units
digit of n³ is 0 iff 2^⌈k/3⌉ | n, so the failure probability is 2^(−⌈k/3⌉) ≥ b^(−1/3)/2, not O(b^(−1/2)) (REF-P16 §1,
`EX/p16-ref/theta.out` (1); confirmed by direct count for k = 3 to 20 by the second referee); the paper itself supplies the
right rate at line 751 (§9.1). The paper's own results are unaffected: line 254 uses the low failure only for A = ∅, and
where the paper uses the low start with A ≠ ∅ (line 749) it supplies the rate itself at line 751. [R, lines 749 and 751
re-read by me for this repair.]

**Lemma Θ [P, REF-P16 §1; the same statement and proof are in the paper at line 751].** Let b = p^e and n uniform modulo b^H, H fixed. For every label x and every index i < H,
Pr(digit_i(n^j) = x) ≤ 4b^(−1/3) + O(b^(−1/2)) for j ∈ {2, 3} (≤ 4b^(−1/2) + O(log b/b) for j = 2).
*Proof.* i = 0: the digit is u^j mod b, u = n mod b uniform. If x = 0 the probability is p^(−⌈e/j⌉) ≤ b^(−1/j). If x ≠ 0
with t = v_p(x) < e, a solution needs j | t and u = p^(t/j)w, p ∤ w, w^j ≡ x/p^t mod p^(e−t); a unit has at most 4 j-th
roots modulo a prime power for j ≤ 3, so the number of u mod p^e is ≤ 4p^((e−t/j)−(e−t)) = 4p^(t(1−1/j)), and the
probability is ≤ 4p^(t(1−1/j)−e) ≤ 4p^(−e/j)·p^(−(1−1/j)) ≤ 4b^(−1/j). i ≥ 1: writing n = n′ + t_i b^i with n′ = n mod b^i,
digit_i(n^j) = (⌊n′^j/b^i⌋ + j u^(j−1) t_i) mod b, with t_i uniform and independent of n′; so the conditional probability is
≤ gcd(j u^(j−1), b)/b. Averaging over u with Pr(v_p(u) = s) ≤ p^(−s): for j = 2, ≤ Σ_s 2/b = O(log b/b); for j = 3,
≤ Σ_(p^(2s)≤b) 3p^s/b + Σ_(p^(2s)>b) p^(−s) = O(b^(−1/2)). □ The bound is attained up to constants (x = 0, cube).

Reading depth [R, REF15 §1 and REF-P16 §1 tables]: one reader per display (§7 (1) three); a written outside proof, not
machine-checked. I re-read lines 42–254 and 610–726 for this report (only to check the test-agnostic wording and the line
numbers cited above).

**Status of each piece.**
- Proposition S, Lemmas T, F, Θ, the kernel formula, the identities of 4.1–4.3: [P], complete; S's algebra also [V] (mine:
  3,411 word pairs; the referee's own checker: 9,165 configurations, 0 mismatches, a mutated kernel caught).
- Theorem L, Theorem J^R, Theorem E: [P, conditional on H3^int′], written as a step-by-step correspondence to the paper's
  proof; checked once, step by step, by the referee (REF-P16 §3), no gap beyond R3–R5.
- **Not checked** (REF-P16 §8): the displays of H3^int′ themselves beyond the readers' re-derivations (the referee re-read
  lines 42–254, 256–310, 343–358, 418–440, 604–726 for scope and wording only); H1, H2, C1.3's Theorem C beyond the places
  P15 changes; my `verify16.py` and `lowpat.c` (the referee checked the quoted numbers 128, 512, 5.00, 9.00 by hand);
  whether the outside Lean development contains any of these displays.
- **Risk list I gave the referee [J]; all four judged correct (REF-P16 §3):** (a) whether the paper's §2 step at line 117 is really used with
  A = an arbitrary test of the first r pairs at every depth of the chain (I read it so; the paper's own application is the
  sign test, which is of that form); (b) whether the §4.1 family count enters (5) only under the square root (line 236
  says "bound the squared maximum by the sum of squares", so yes); (c) Lemma F needs N_f ≥ εb at the level where it is
  applied: I apply it to the whole configuration at depth i₀ (≥ 2L positions), not to the low chain alone (whose final
  depth i₀ = O(b/log b) is not linear; Lemma F there would give (log b)⁴θ, still o(1), but it is not needed); (d) the
  model identity of step 4 in §3.4 needs the low kernel to depend on A_ℓ only through |A_ℓ|, which holds because the
  number of non-R letters of ℓ is fixed given τ.

**Not claimed.** Nothing is unconditional. H1 is open; conjecture 1 is not proved. Theorem P16 adds H3^int′ to P15's
hypotheses (statements of the paper used within scope, nothing new); it does not remove any. It says nothing about bases outside ℬ, about any particular base, or about the value of the threshold.

## 6. Routes (b) and (c), and what they can and cannot give

**Route (b), deletion [P, observation].** On X^R with a copy pair (i, j) of label x: the exterior minus j is distinct,
contains x, and has the same absent set D. So 1[X^({x}) ∩ {W ⊆ D}] = ½ Σ_j 1[E ∖ j distinct, avoids W, contains x,
letter_j = x] exactly. Summing over the label (EXT′ is aggregated over R) removes the prescribed x, but the factor
"letter_j is a letter of E ∖ j whose partner is in D_j" remains a one-more-digit condition. Dropping it costs, in the
model, roughly the factor 1/(q(1 − q)) = 6.25 (q = 4/5) [J, heuristic model estimate, not computed exactly], above 25/6, so
a pure deletion bound does not suffice; keeping it needs the
joint law of (letter_j, D_j) on "E ∖ j distinct", i.e. a distinctness statement for the position set E ∖ j, which the paper
does not state (its statements are for its own fixed position sets). In the proof above the one-more-digit bound is exactly
the model kernel K, delivered by the paper's step estimates; route (b) is subsumed by route (a).

A related exact identity, recorded for later use [P]: Σ_j [Pr(J_(𝒯∖j)) − Pr(J_𝒯)] = 2·Pr(𝒯 has exactly one coincident pair,
all else distinct), so a two-sided §4 (1) for 𝒯 and for every 𝒯 ∖ {j}, with relative error o(1) uniform in j, would give
the one-double count with constant 1 + o(1) (the main terms are of the same order as the difference, ratio 4/5). The paper
gives the two-sided statement for 𝒯 only.

**Route (c), positivity from distinctness probabilities on supersets of one common set: fails [P, narrowed by repair R6].**
Let 𝒮 be a family of position sets that all contain one common set T₀ (for instance 𝒮 = {E} ∪ {𝒯_G : G ∈ [G₀, G₁]},
T₀ = 𝒯_(G₁); a family that also contains 𝒯 ∖ {j}, as route (b) uses, is **not** covered), and let 𝒦 be the collection of
all numbers Pr(word restricted to S is distinct and avoids W), S ∈ 𝒮, W ⊆ [b]. Every such event requires distinctness on
T₀. Take any law μ on exterior words and move mass between two words that both have a coincidence inside T₀ (from a word
with a triple to a word with exactly one doubled label x, both copies in T₀, A ⊆ D): every number in 𝒦 is unchanged,
while Pr(X^({x}) ∩ {A ⊆ D}) changes by the moved mass. Start from the uniform model: the mass of words with exactly one
tripled label (any label ≠ x), all else distinct and avoiding A ∪ {x}, with the triple inside T₀, is ≈ n_T³/(3n_e²)·ν({x}, A)
(≈ n_e/3 for T₀ ≈ E), hence ≍ b·ν (the first draft's n_e·b/(3(b − n_e)) was 5 times too large; REF-P16 §5 and
`EX/p16-ref/theta.out` (2): 10.0, 42.0, 170.0, 682.0 at b = 40, 160, 640, 2560 with T₀ = E). Moving all of it onto one word
of X^({x}) ∩ {A ⊆ D} with both copies in T₀ keeps 𝒦 and makes the doubled mass ≍ b·ν. **What this shows exactly:** over the
class of all probability laws on exterior words, no inequality "doubled mass ≤ C·f(𝒦)" with C bounded holds when 𝒦
consists of distinctness-and-avoidance probabilities on supersets of one fixed set. It does not show that the paper's
statements together with other properties of the law of n ↦ word (digit uniformity, the step estimates) cannot give it;
Theorem E uses exactly such properties.

## 7. Tests at small bases [V]

**What small bases can show.** ℬ ∩ [8, 64] = {8, 32, 64}. The full exterior count is out of reach at b = 64 (REF15 §7). The
asymptotic statements (o(1), b^(−1/9), H fixed large, G ≥ 10³) cannot be tested at any reachable b; the tests below show
only the mechanism of Lemma F and the size of the quantities.

**(1) The algebra of Proposition S:** §3 above (`verify16.out`, 0 mismatches).

**(2) The low block with one prescribed label** (`EX/p16/lowpat.c`; n uniform modulo b^D, which is the §3 setting; for
each label x and target s ∈ {0, 1, 2} the ratio ρ_d^(x,s) of the actual to the model probability that the low d digits of
n² and n³ contain x exactly s times and are otherwise distinct). Commands: on ivory under the wrapper
`nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 60 ./lowpat 8 6; timeout 60 ./lowpat 32 3'`
(`ivory_small.txt`); on the M4 `nice -n 19 ./lowpat 32 5` (1.9 s, `run32_5.txt`) and
`timeout 280 nice -n 19 ./lowpat 64 5` (91 s, `run64_5.txt`). Excerpt for the doubled target s = 2:

| b | depth d | max_x ρ | aggregate Σ_x p/Σ_x P | min_x ρ |
|---|---|---|---|---|
| 32 | 1 | 128.0 | 5.00 | 0 |
| 32 | 3 | 7.23 | 1.08 | 0.28 |
| 32 | 5 | 3.10 | 0.92 | 0.52 |
| 64 | 1 | 512.0 | 9.00 | 0 |
| 64 | 3 | 20.8 | 1.16 | 0.28 |
| 64 | 5 | 8.02 | 0.97 | 0.53 |

- The fixed-depth coincidence is real and large for a prescribed label: at depth 1, x = 0 has Pr(n² ≡ n³ ≡ 0 mod b) =
  Pr(8 | n) = 1/8 at b = 32 and b = 64 (in general 2^(−⌈k/2⌉) ≍ b^(−1/2) for b = 2^k) against 1/b² in the model: ratios
  1024/8 = 128 and 4096/8 = 512, as printed.
- It decays with depth like the posterior weight (≈ 1/C(2d, 2) for both copies at depth 1): the worst label falls
  128 → 15.6 → 7.2 → 4.4 → 3.1 at b = 32, d = 1…5, and the aggregate over labels is already ≈ 1 at d ≥ 3. At the actual
  final depth (≈ L per block, and the whole exterior for the posterior) the weight is O(b^(−2)) for two copies and
  O(b^(−1)) for one, which is Lemma F's mechanism.
- Reconciliation with Theorem E: these overweights (128 at b = 32, 512 at b = 64) are single-label ratios at depths d ≤ 5,
  where the posterior weight of a fixed-depth copy is O(s₀/d), not O(1/b); Theorem E uses Lemma F only at final depth
  N_f ≥ 2L (the configuration at i₀), where the excess is O(θ) = O(b^(−1/9)), so they are consistent with C_X = 1 + o(1)
  and none of it is visible at reachable b (REF-P16 §2).
- For targets s = 0, 1 the depth-1 posterior prediction Σ_s′ W(s′|s)ρ_1^(s′) matches ρ_d to within 0.08 (b = 32) and 0.014
  (b = 64) at d = 5; for s = 2 the prediction overshoots the worst label (pred 13.3 vs actual 8.0 at b = 64, d = 5). That is,
  Lemma T's error terms are not small at these depths (they are b^(−m/32) with m ≈ d/6 < 1), and the transfer from a
  bad start is better than the posterior average predicts. Lemma T is used only as an upper bound with the start ratio
  ρ^∅ ≈ 1; nothing here contradicts it, and nothing here verifies it.

**(3) Empirical C₁, C₂ [V, from P15's and the referee's agreeing counts, `EX/p15/ratios.out`].** At b = 32 (the only base
of ℬ where the counts are nonempty and the exterior count is feasible): S₁ = 0.753 (4,717 roots), S₂ = 0.778 (3,038), so
10·C₁ + 8·C₂ = 13.76 against the allowed 75 (recomputed by the referee with his own counter, `EX/p16-ref/ratios_ref.out`).
This is consistent with, and no evidence for, C₁ = C₂ = 1. At b = 8: one root (S₁ = 3.03, a count of 1; meaningless). The non-ℬ even bases
20–30 give 0.63–0.91 (not prime powers; REF15's R8).

## 8. Where each route stopped, and the weakest remaining statement

- Route (a) went through, conditionally: Theorem E (C_X = 1) from H3^int′. The decisive new points are that the paper's
  step estimates hold for any product test (so a finite state of R-counts can be carried), that the projections are exact
  model kernels after sign averaging (Proposition S), that ratios transfer as posterior averages (Lemma T, one-sided enough
  for the upper bound and two-sided for the inclusion hypothesis of §5), and that the arithmetic coincidences at fixed
  depth enter with posterior weight O(1/b) at linear final depth (Lemmas F and Θ).
- Route (b) is subsumed by (a) [J]; on its own it stops at the one-more-digit factor (6.25 > 25/6 if dropped, heuristic).
- Route (c) fails for distinctness data on supersets of one common set (§6, a non-identifiability argument).
- **Weakest remaining statement:** H3^int′, statements of the paper used within their stated scope ((5) with its family
  size as a parameter), each read by one reader; in trust it is not stronger than H3⁺ [J] (this judgement holds for
  H3^int′, not for the first draft's H3^int, which contained the false line 182). If a later reader rejects any step of
  §3.4 or §4, the weakest open statement is (J1) for |A| ≤ 2 together with (J2)–(J3), which is strictly weaker than
  EXT-a⁺ in content (it concerns 𝒯 only; EXT-a⁺ follows from it by §4.1–4.3).

## 9. Housekeeping

- ivory: one `cc -O2 lowpat.c`, `lowpat 8 6` and `lowpat 32 3` (sub-second), `verify16.py` (under a minute), all under
  `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout …'`; load 0.27, 0.15 before them.
- M4 (`~/claude/exq-p16/`): busy counts 1 and 1 before the two runs (separate calls, read before starting); one process
  at a time; `lowpat 32 5` (1.9 s), `lowpat 64 5` (91 s); compile at nice 19. Files left there: lowpat.c, lowpat, the
  two outputs (copied to `EX/p16/`).
- Nothing written under /tmp or /dev/shm; the clone was only read; no subagents; nothing pushed or sent.
