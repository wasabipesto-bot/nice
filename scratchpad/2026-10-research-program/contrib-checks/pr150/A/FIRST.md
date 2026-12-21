# PR 150 (alphabet-entropy), referee A: statement before reading the proof

Notation: b ≥ 2 an integer (the notes give no restriction; conjecture 3 is about b = 2^k, 4 ∤ k), labels Z_b.
For S ⊆ Z_b, Ŝ(j) = (1/b)·Σ_{a∈S} e(−aj/b), A(S) = Σ_{j∈Z_b} |Ŝ(j)| (the Wiener / ℓ¹-Fourier norm of 1_S
with the normalisation 1_S(a) = Σ_j Ŝ(j)e(aj/b); so A(S) ≥ max|1_S| = 1 for S ≠ ∅, A(∅) = 0, and Parseval
Σ|Ŝ(j)|² = |S|/b).

**Statement 1 (deterministic).** Let 𝒮_b = {S ⊆ Z_b : A(S) ≤ √b/100} and
U_b = {T ⊆ Z_b : ∃S ∈ 𝒮_b, |T Δ S| ≤ b/200}. Claimed: |U_b| ≤ exp(0.213·b) — for which b? "for all b" or
"for all b ≥ b₀" must be read from the proof (I expect "for b large", or with a polynomial factor).
General form: for K(b) = o(√b) and r(b) = o(b), |{T : ∃S, A(S) ≤ K, |TΔS| ≤ r}| = exp(o(b)).

**Statement 2 (model).** X_1, …, X_b iid uniform on Z_b, L = ⌊(b+3)/5⌋, a fixed set of L "middle" positions,
the other b − L "exterior". E = event (exterior letters pairwise distinct) ∧ (∃T ∈ U_b: every middle letter ∈ T
and no exterior letter ∈ T). Claimed P(E) ≤ exp(−0.882b + o(b)); with U_b replaced by the o(√b)/o(b) family,
≤ exp(−1.095b + o(b)).

**What would refute it.** (1) More than e^(0.213b) sets in U_b: e.g. many S with small A(S). Candidates with small
A: ∅, Z_b, subgroups / cosets (A = 1), arithmetic progressions/intervals (A ≈ (4/π²)·ln|S| + O(1)), unions of
few such (A additive). Number of APs is poly(b); unions of k APs give b^{O(k)}; with A ≲ √b/100 one can take k
up to ≈ √b/(100·ln b) intervals: b^{2k} = exp(2k ln b) ≈ exp(√b/50) — subexponential, fine. Then the Hamming
ball of radius b/200 around each S: C(b, b/200) ≈ exp(b·H(1/200)) = exp(0.0315b) (H natural entropy). So
0.213 presumably = (code exponent for 𝒮_b) + H(1/200) + slack. (2) A model probability above e^(−0.882b).

**Small exact tests.** Exhaustive A(S) for b ≤ ~22 to see the count of 𝒮_b (but √b/100 < 1 for b < 10⁴, so
𝒮_b = {∅} for every small b: the threshold is vacuous in all computable ranges; only scaled thresholds are
testable). The model exponent: P(E) ≤ Σ_t N_t·P(E_t) with E_t for a fixed T of size t:
P = (t/b)^L·(b−t)_(b−L)/b^(b−L) (needs t ≤ L); recompute sup over t of (entropy of N_t) + log P_t.

**Where a proof of this shape is weakest.** (a) The covering of 𝒮_b: a Maurey/sampling approximation of 1_S by m
characters costs m·ln b, i.e. b·ln b/10⁴ — superlinear: a fixed K²-to-b ratio is not enough for exp(O(b)) without
an argument removing the ln b (e.g. a Parseval/L²-to-rounding argument with a grid count independent of b).
I expect the constants to hinge here. (b) The model: whether the union over T is bounded by |U_b|·max_t, or with
the size of T weighted properly (T must have |T| ≤ L since it avoids b − L distinct exterior letters).
(c) Uniformity of the little-oh claims.
