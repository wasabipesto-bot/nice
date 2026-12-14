# CHECK-C: third independent reading of §3.1–§3.2 and their use in §4 (PR 4, `lumen/c12-effective`)

Referee C, 2026-12-14, 19:29–20:09 UTC. Sections 1–5 below were written before `CHECK-A.md` and `CHECK-B.md` were
opened; §6 ("Against the earlier readings") was added afterwards, and after that only two sentences of §2 were
reworded (the remark on the envelope at h = b/2 and the one on blocks with X ≡ 0), no finding. Scripts and outputs:
`contrib-checks/pr4/C/`.
Nothing of the contribution was run; its two Lean files and two scripts were read. No Lean was compiled.

## 0. Verdict

**No error found in §3.1, §3.2 or §4.** Every line of the shift bound, the binning, the isolation of one bin, the
drift estimate, estimate (3), the forcing step and the finite lemma of §4 was re-derived by hand; every constant
and exponent that §4 takes from §3 was recomputed and agrees with the text (several with room). The argument does
what the author says: it never needs an inverse theorem for quadratic sums in the classical sense (the dichotomy is
exact, on the order of a root of unity), it never needs the inverse step of a linear progression (linear blocks
enter only through the ℓ¹ norm W), and it never needs a common denominator (only four lifts at a time are compared).

What I have are **no ERROR**, **nine GAPs of the terse kind** (a true step whose one- or two-line justification is
not in the text; the arguments are supplied in §3 below; none needs a new idea) and **six SLIPs** (notation and
constants stated more generously than proved). The experiments (70 real two-run words at b ≈ 30–46, 10³, 10⁴, 10⁵
and one forced cube block each at b ≈ 2·10⁷ and 2·10⁸; about 10 CPU-minutes on eventeo) found **no violation of any
statement of §3 that can be tested at those sizes**, and show the predicted structure directly.

What this reading does **not** cover: §5 (read once, exponents not audited), the count of removed labels in §2 and
the mean of f (read only), the Lean files as compiled objects.

## 1. The statements, in my words

Setting: m = b − 1, M = m³, e(x) = exp(2πix). A *quadratic block* C is N ≤ m consecutive positions k on which the
label is d_k = ⌊b·{φ(k)}⌋ with φ = F₃/m, F₃(k) = P(k) + (U − (k+1)X)/m + X/m², P integer valued with second
difference X (so Mφ(k) ∈ ℤ and the second difference of νφ is νX/m for every integer ν). g = gcd(X, m) ≤ G,
n_* = m/g. Ĉ(h) = b⁻¹ Σ_k e(−h·d_k/b); only |Ĉ(h)| is used, so the sign of h is immaterial.

**(a) Shift bound.** Let u_k = e(Q(k)), Q a real quadratic polynomial whose second difference is t/m (t ∈ ℤ) of
exact order d = m/gcd(t, m). For integers 1 ≤ H ≤ d and N ≤ m, and any N consecutive k:
H·|Σ u_k| ≤ √(N·m·H) + 2H². (Used with H = A³: |Σ|/b ≤ A^(−3/2) + 2A³/m whenever d ≥ A³.)

**(b) Bins.** For h in (−b/2, b/2], h ≠ 0, and every integer x: e(h·⌊bx/M⌋/b) = Σ_{j mod M} c_j·e((h + jb)x/M), where
c_j = M⁻¹ Σ_{y<M} e(−(j + h/b)y/M) (j in (−M/2, M/2]), |c_j| ≤ 2/(1+|j|), Σ|c_j| ≤ 20L₀. Hence
Ĉ⁺(h) := b⁻¹Σ_k e(h·d_k/b) = Σ_j c_j·S_j, S_j = b⁻¹ Σ_k e(ν_j φ(k)), ν_j = h + jb. A **bin** is one index j, i.e. one
lifted frequency ν_j, i.e. one rational ν_j/m. d_j := order of e(ν_j X/m) = denominator of (h + j)/n_*.

**(c) One bin survives.** Let A ≥ T be an integer, m ≥ G²A¹⁶. (i) The bins with d_j ≥ A³ contribute < 1/(4A) in
total (shift bound × Σ|c_j|). (ii) The bins with d_j < A³ and |j| > A⁸ contribute < 1/(4A) in total (trivial bound
|S_j| ≤ 1; at most A⁶ residue classes of j mod n_*; harmonic tail). (iii) Among the j with |j| ≤ A⁸ **at most one**
has ν_j/m of reduced denominator ≤ GA³ (and d_j < A³ forces denominator ≤ g·d_j ≤ GA³). So if |Ĉ(h)| ≥ 1/A, there is
exactly one such j, and |c_j S_j| ≥ |Ĉ(h)|/2. "A single bin survives" means exactly this: all other bins together
are below half of the coefficient; it is a statement about h alone as far as *which* bin (iii is pure arithmetic in
h, m, A, G), and about the block only as far as the two tails.

**(d) Estimate (2).** With z = ν_j/m = p/r in lowest terms for that bin: r·h ≡ −p (mod b), r ≤ GA³, |z| ≤ 2A⁸,
0 < 2|p| ≤ GA¹², and 0 < |2pX|_m ≤ GA⁵ (the last from the drift bound and |Ĉ(h)| ≥ 1/A).

**(e) Drift.** On each class of k mod 2r the number (p/r)·P(k) is constant mod 1, and the rest of νφ = (p/r)F₃
advances by −2pX/m per step of 2r. So with e₀ the signed least remainder of 2pX mod m (non-zero because
2|p|g < m): |S_j| ≤ r/|e₀|, hence |Ĉ(h)| ≤ 2|c_j|·r/|e₀|.

**(f) Estimate (3).** If moreover qX ≡ τ (mod m) with 0 < q, |τ| ≤ K and 4KGA¹² < m, then q·e₀ = 2pτ in ℤ, so
|e₀| ≥ 2|p|/K, |Ĉ(h)| ≤ K|c_j|/|z| and, since |z|·|c_j| ≤ 4, **|z|²·|Ĉ(h)| ≤ 4K**. This is "the bound through the
linear term of the quadratic phase": binning gives one power of 1/|z| (|c_j|), the drift of the linear term
(U − (k+1)X)/m of F₃ gives the second.

**(g) Forcing.** If a linear block B (density β) and a quadratic block C (density γ) have disjoint label sets,
then max_{h≠0}|Ĉ(h)| ≥ βγ/W(B). If that is ≥ 1/A (and g ≤ G, m ≥ G²A¹⁶), (d) gives q·X ≡ τ (mod m) with
q = 2|p| ∈ [1, GA¹²], 1 ≤ |τ| = |e₀| ≤ GA⁵.

**(h) What §4 takes from §3.** Only the Frequency lemma, twice:
1. for **every non-zero h with |f̂(h)| ≥ H⁻⁴⁰**, applied to **one** block C_i with |Ĉ_i(h)| ≥ |f̂(h)|/20 ≥ H⁻⁴¹, with
   **G = H, A = H⁴¹, K = H¹³** (needs m ≥ G²A¹⁶ = H⁶⁵⁸ and m > 4KGA¹² = 4H⁵⁰⁶): a lift z_h = p_h/r_h with
   r_h h ≡ −p_h (b), r_h ≤ H¹²⁴, |z_h| ≤ 2H³²⁸ and |z_h|²|f̂(h)| ≤ 20·4K = 80H¹³;
2. for the **single mode h₀** with |f̂(h₀)| ≥ 1/(100H), with **G = H, A = H²** and only (2): a lift with r ≤ H⁷, which
   is the same rational as z_{h₀}; so |z_{h₀}| ≥ H⁻⁷.
The forcing step and (2) with other constants are used in §5 only, to produce hypothesis 3 of the lemma of §4.

## 2. Re-derivation, line by line (what is an identity, what an inequality, which range)

**§3.1, expansion (identity).** d = ⌊b{φ}⌋ = b{φ} − {bφ} because {b{φ}} = {bφ}; so e(hd/b) = e(hφ)·e(−(h/b){bφ}) for
integer h. φ = x/M mod 1 with x ∈ ℤ, y = bx mod M is a bijection of ℤ/M (gcd(b, m) = 1), {bφ} = y/M, and the
function y ↦ e(−(h/b)y/M) on {0,…,M−1} has the finite Fourier expansion Σ c_j e(jy/M) = Σ c_j e(jbφ). Exact for
every grid point, every rounding boundary included. c_j = e^{−πiθ(1−1/M)}·sin(πθ)/(M sin(πθ/M)), θ = j + h/b, so
|c_j| ≤ 1/(2‖θ/M‖M) = 1/(2|θ|) ≤ 1/(2|j| − 1) ≤ 2/(1+|j|) for j ≠ 0 and |c_0| ≤ 1 (needs |h/b| ≤ ½ and j in
(−M/2, M/2]; at h = b/2, j = −1 the bound 1/(2|θ|) equals the envelope, with no room). Σ|c_j| ≤ 2 + 4 ln(M/2 + 1) ≤ 2 + 12 ln b
≤ 20L₀.

**Shift bound (inequality, proved in the text; the Lean statement `Lumen.Cancellation.interval` of the earlier PR,
read, is the same with D = m).** H·S = Σ_{i<H} Σ_{k∈I} u_{k+i} + E with |E| ≤ Σ_{i<H} 2i = H(H−1); by Cauchy–Schwarz
|Σ_{k∈I} Σ_i u_{k+i}|² ≤ N·Σ_{k∈I}|Σ_i u_{k+i}|² ≤ N·Σ_{k in a full period ⊇ I}|…|² = N·mH, because for i ≠ i′
u_{k+i}·conj(u_{k+i′}) is geometric in k with ratio e((i − i′)t/m), an m-th root of unity ≠ 1 as 0 < |i − i′| < H ≤ d.
Ranges: **N ≤ m** is used (the period must contain the block), **H ≤ d** is used; the extension of the phase
beyond the block is the polynomial itself, nothing about digits outside the block enters (failure mode (e): does
not occur). The bound is trivial for N ≤ m/H, which is harmless: a block shorter than b/A has |Ĉ| < 1/A anyway.
*This is the only "inverse" input, and it is not an inverse theorem*: because νX/m is exactly a fraction with
denominator d_j | m, "the leading coefficient is near a rational of denominator q" is replaced by the exact
alternative d_j ≥ A³ (sum small, by the shift bound) or d_j < A³ (then ν/m itself has denominator ≤ g·d_j). No
range of N against q beyond H ≤ d_j and N ≤ m is needed (failure mode (a): does not occur).

**Tail (i).** Σ_j|c_j|·(A^(−3/2) + 2A³/m) ≤ 20L₀(…) < 1/(4A) needs 160L₀ < √A (and m ≥ A¹⁶): from A ≥ T and
10⁶L₀² ≤ T^(1/3). This is the only place where A ≥ T (rather than A ≥ some absolute constant) is used.

**Tail (ii).** gcd(νX, m) = g·gcd(ν, n_*) and ν ≡ h + j (mod n_*), so d_j is the reduced denominator of (h + j)/n_*;
the residues of j mod n_* with denominator exactly d number φ(d) ≤ d; Σ_{d<A³} d < A⁶. In one class and on one side
the j with |j| > A⁸ are j₁ < j₁ + n_* < …: 2/(1 + j₁) < 2/A⁸ and Σ_{i≥1} 2/(i·n_*) ≤ (2/n_*)(1 + ln(M/2n_*)) ≤ 6L₀/n_*.
Total A⁶(4/A⁸ + 12L₀G/m) < 1/(4A) as A > 32 and m ≥ G²A¹⁶.

**Uniqueness (iii), exact.** r = m/gcd(ν, m) ≤ m/gcd(ν, n_*) = g·d_j. For j ≠ j′: ν/m − ν′/m − (j − j′) = (j − j′)/m,
a non-zero rational with denominator ≤ (GA³)², so ≥ 1/(G²A⁶), but ≤ 2A⁸/m < 1/(G²A⁶) since m ≥ G²A¹⁶ > 2G²A¹⁴. This
statement does not involve the block: the surviving rational is a function of h (and the size bounds) alone.
So **two blocks cannot force different rationals on one mode**, and the bin is unique, not one of boundedly many.

**§3.2.** p ≠ 0 since ν = h + jb ≠ 0 for 0 < |h| ≤ b/2. |z| ≤ (b/m)(A⁸ + ½) ≤ 2A⁸. r(h + jb) = p(b − 1) gives
rh ≡ −p (b) (`Lift.binFrequency`). 2pX ≡ 0 (m) would need n_* | 2p, but 2|p|·g ≤ 2·2A⁸·GA³·G = 4G²A¹¹ < m.
Periodicity: C(n − 2r, 2) − C(n, 2) = r(2r + 1 − 2n), so P(k + 2r) − P(k) ∈ rℤ for P = Σ Z_e C(e − k − 1, 2); the
remaining terms of (p/r)F₃ are (p/(rm))(U − (k+1)X) + const, step −2pX/m over 2r. Per class the geometric sum is
≤ 1/(2‖e₀/m‖) = m/(2|e₀|); 2r classes; divide by b: |S_j| ≤ (m/b)·r/|e₀|. No cancellation between classes is
assumed (triangle inequality) (failure mode (b): none), and the bound is on the block's own positions.
|Ĉ(h)| ≥ 1/A and |c_j| ≤ 1 give |e₀| ≤ 2Ar ≤ 2GA⁴. Alignment: q·e₀ ≡ 2pτ (m), |q e₀| + |2pτ| ≤ K·GA⁵ + GA¹²·K < m
(`Lift.align`). Last line: |z| = (b/m)|θ| and |c_j| ≤ min(1, 1/(2|θ|)), so in fact |z|·|c_j| ≤ b/(2m) for every j;
the text's 4 is generous.

**Forcing (identity + inequality).** Parseval: b⁻¹Σ_d B(d)C(d) = Σ_h B̂(h)·conj Ĉ(h); the left side is 0, the h = 0
term is βγ, so βγ = |Σ_{h≠0}…| ≤ max_{h≠0}|Ĉ|·(W(B) − β).

**The linear estimate W(B) ≤ 100L₀² (§2; used by forcing and by hypothesis 1 of §4).** Re-derived: the label is
N_i + λ(N_i), e(hd/b) = e(hN_i/m)·w_h(N_i) exactly (1/b = 1/m − 1/(mb)); cyclic variation of w_h ≤ π + 4 (text:
2π + 4), |ŵ_h(j)| ≤ 6/(1+|j|); Σ_h b⁻¹·min(N, 1/(2‖(h+j)s/m‖)) ≤ 3 + ln m ≤ 2L₀ **uses N ≤ m/gcd(s, m)** (distinct
labels); Σ_j 6/(1+|j|) ≤ 12L₀. I get W ≤ 24L₀². The cut is inside w_h exactly, in every norm (failure mode (c):
none).

**§4.** S = {h: |f̂(h)| ≥ H⁻⁴⁰} contains 0 (mean ≥ 1/20). For h ∈ S∖{0}: Σ_i|Ĉ_i(h)| ≥ |f̂(h)| − H⁻⁴² ≥
(1 − H⁻²)|f̂(h)|, so one of ≤ 16 blocks has ≥ |f̂(h)|/20 ≥ H⁻⁴¹ = 1/A. Exponents: G²A¹⁶ = H⁶⁵⁸, 4KGA¹² = 4H⁵⁰⁶,
GA³ = H¹²⁴, 2A⁸ = 2H³²⁸, |p_h| ≤ 2H⁴⁵², four terms of size ≤ 2H^(452+372) give 8H⁸²⁴ < b. Additivity for
i + j + k ≡ h (b): the integer (Σ of the three cross products)·r_h − p_h r_i r_j r_k is ≡ 0 (b) and smaller than b
(`Rep.triple`). A relation that wraps (i + j + k = h + b in ℤ) is not an exception: it simply forces the bins to
differ (example: i = j = k = m/3, h = −1, z = ⅓ + ⅓ + ⅓ = 1 = (−1 + b)/m). h₀: Σ_{h≠0}|f̂|² = μ(1 − μ) ≥ 19/400 and
≤ max·W(f) ≤ max·H. Second cutoff: the block with |Ĉ_i(h₀)| ≥ 1/(2000H) ≥ H⁻² gives, with A′ = H², a bin j′ with
|j′| ≤ H¹⁶ and denominator ≤ H⁷; it lies in the set {|j| ≤ H³²⁸, denominator ≤ H¹²⁴} in which (iii) allows one
element, so j′ = j and z′ = z_{h₀} (also by `Rep.unique`: |p′r − pr′| ≤ 2H²³·H¹²⁴ + 2H⁴⁵²·H⁷ < b). The two cutoffs
(H⁻⁴¹ where the lift and (3) are produced, H⁻² where the height bound (5) is produced) are therefore applied to
one and the same rational (failure mode (d): none). Norms: ‖P − f‖₂² ≤ H⁻⁴⁰W(f), ‖P‖_∞ ≤ W(f) ≤ H, ‖D‖₂² =
Σ_S |z_h|²|f̂(h)|·|f̂(h)| ≤ 80H¹³·W(f); P − P² = (P − f)(1 − P − f); chain rule: L(P²) = Σ_{i+j≡h₀} f̂(i)f̂(j) and each
term carries z_i + z_j = z_{h₀} (pairs = triples with 0, z₀ = 0), same for triples, so z_{h₀}L(3P² − 2P³) =
6L(DP) − 6L(DP²). Scalar step: H⁻⁷(H⁻² − H⁻³) ≤ 6H⁻¹⁰ is false for H > 12. `Chain.chain` and `Chain.obstruction`
(read) state exactly this with the hypotheses the text supplies.

*Sanity of the lemma.* For an interval of ℤ/b (W ≈ log b, binary, mean ½) with lifts z_h = −h the chain rule
holds but |z_h|²|f̂(h)| ≈ |h|/π is unbounded on S: the argument correctly fails there, and what fails is exactly
(3). So (3) is the load-bearing statement, as the author says, and it is the one I checked hardest.

*Degenerate words (failure mode (f)) inside §3–§4.* §3 has g ≤ G as a hypothesis and K ≥ |τ| ≥ g automatically
(g | τ), so a coefficient with a large common factor with m either makes (3) weak in proportion (allowed: §4 has
g ≤ H, K = H¹³) or is not a quadratic block at all: when m | qX for small q the block is counted as ≤ q linear
blocks (§2, used in §5.2), and then it enters only W(f). c = 0, a = c and runs of length 1 or 2 change which
blocks exist (§5) but not §3–§4: a cube block with X ≡ 0 (m) is a single linear block (q = 1 in §2) and never
reaches §3; a square block with X ≡ 0 (m) has period 1 and is excluded by distinctness.

## 3. Findings

**ERROR: none.**

**GAP (true, justification not in the text; argument supplied in §2 above; all minor).**
- G1, §3.1 "Σ_j|c_j| ≤ 20L₀": the harmonic sum is not written; needs the representatives j ∈ (−M/2, M/2].
- G2, §3.1 shift bound: N ≤ m is what lets the Cauchy–Schwarz sum be enlarged to a full period; it is in the
  lead-in of §3 but not repeated where it is used.
- G3, §3.1 "at most A⁶ classes" and "4/A⁸ + 12L₀/n_*": both asserted in a clause each; correct.
- G4, §3.1 → §3.2: "r ≤ g·d_j": needs gcd(ν, m) ≥ gcd(ν, n_*); one line.
- G5, §3.2 "(p/r)P(k) is constant modulo one … by the integer binomial formula": the identity
  C(n − 2r, 2) − C(n, 2) = r(2r + 1 − 2n) is what is meant.
- G6, §3.2 "|e₀| ≤ 2Ar": uses |c_j| ≤ 1, which is true (c_j is an average of unit numbers) but is not the stated
  envelope (2 at j = 0); with the stated envelope one gets 4Ar ≤ GA⁵, so (2) is unaffected.
- G7, §4: 0 ∈ S and z₀ = 0 with denominator 1 is a legitimate member of the family of lifts (needed for "pairs
  follow using 0"); true because the mean is ≥ 1/20.
- G8, §4 "by uniqueness this gives the **same** z_{h₀}": the size check for the pair (first lift, second lift) is
  not written; it is 4H⁴⁵⁹ < b, or directly the uniqueness of the bin in §3.1.
- G9, §4 "a block contributing at least |f̂(h)|/20": needs H⁻⁴² ≤ H⁻²|f̂(h)| on S; one line.

**SLIP.**
- S1, notation: M is m/gcd(s, m) in §2 and m³ in §3; H is the number of shifts in §3.1 and the height in §4;
  K and r are reused in §5.2 for a remainder and a multiplier.
- S2, §2: the cyclic variation of w_h is ≤ π + 4, not 2π + 4 (over-estimate, harmless).
- S3, §3.1: the boundary error is H(H − 1), stated as 2H² (harmless).
- S4, (2): "2|p| ≤ GA¹²" is proved as 4GA¹¹; "|2pX|_m ≤ GA⁵" as 2GA⁴ (harmless).
- S5, (3): the hypothesis |Ĉ(h)| ≥ 1/A is in force but (3) is displayed as if it stood alone; for the bin j = 0
  (3) is empty (|z| < 1), its content is for |j| ≥ 1.
- S6, §3 lead-in: "Take integers A ≥ T and m ≥ G²A¹⁶" reads as if m were chosen; it is a hypothesis.

**Remark (not a finding).** The lemma proves more than is used: θ = j + h/b = z·m/b, so
|c_j| = |sin(πzm/b)|/(M·|sin(πzm/(bM))|), which is about 1/m when z is an integer (r = 1). For m prime and g = 1 the
denominator r divides m and is ≤ GA³ < m, so r = 1 and |Ĉ(h)| ≤ 2|c_j| ≈ 2/m < 1/A: no mode of a quadratic block
reaches 1/A at all, and the forcing step alone is already contradictory. This agrees with the experiments (no
standing mode for prime m) and is consistent with our own prime-case theorem.

## 4. Experiments (own code; `C/`; eventeo, one process at a time, ≈ 10 CPU-minutes in all)

Words: generic digits; a = c; c = 0 (balanced and long top run); one run of length 1, 2, 3, 5; quarter split;
slow classes x³ ≡ ±9 (mod 3m), m = 3p; 2x³ ≡ ±27 (mod 9m), m = 9p; x³ ≡ ±8, ±24 (mod 4m), m = 8p; digits with a
large common factor with m (m = 1008, 10080, 100800 and m = 2¹⁰, 2¹⁴, 2¹⁶ with 2-adic valuations 1, 2, 3, including
blocks with g = 512 and 1024 that are *not* split, and blocks that split into ≤ 32 linear blocks); m prime.
70 words: 5 at b = 28–46 (length m − 1, so that all m³ bins can be summed), 27 at b ≈ 10³, 27 at b ≈ 10⁴, 11 at
b ≈ 10⁵; 309 quadratic cube blocks, 795 linear blocks.

| claim | test | result |
|---|---|---|
| formula (1) and the zero-phase rule (§2) | true digits of n², n³ (big integers) against ⌊b·x_k/m^p⌋, 62 words | 611,979 non-zero-phase positions, 6,612 zero-phase positions (digit 0 or m): **0 mismatches** |
| expansion (b) | every grid point x < m³, every h ≠ 0, m = 3…9 | 15,316 points, max error 3·10⁻¹⁴ |
| expansion (b) on real blocks | Ĉ⁺(h) against Σ over **all** m³ bins, m = 31, 35, 45, 19 blocks, 190 modes | max residual 3.4·10⁻¹⁵ |
| envelope \|c_j\| ≤ 2/(1+\|j\|), Σ\|c_j\| ≤ 20L₀ | all of the above and every (h, j) below | no violation |
| shift bound (a) | every (block, mode, bin) computed, best H ≤ d_j of the form 2ⁱ or d_j; plus 3,979 random phases | 12,963,016 real cases: **0 violations**, largest lhs/rhs 0.59; random: 0.65 |
| drift bound (e), \|S_j\| ≤ r/\|e₀\| | every (block, mode, bin) with e₀ ≠ 0 | 12,856,180 cases: **0 violations**, largest ratio 0.71 |
| drift identities | exact rationals: 2r-periodicity of (p/r)P, step −2pX/m, second difference νX/m, m²F₃ ∈ ℤ | 19,999 random cases, all exact |
| alignment q·e₀ = 2pτ | random data under the size bound | 9,714 cases |
| uniqueness of the bin (c)(iii) | every h ≤ b/2, \|j\| ≤ J, denominator ≤ R with 2JR² < m (m = 999, 1008, 1011, 10007, 10080, 100800) | 0 modes with two lifts; with the size condition broken (m = 1008, J = 20, R = 9): 101 of 382 lifted modes have two |
| r ≤ g·d_j | every bin computed | no violation |
| single-bin inequality \|Ĉ(h)\| ≤ 2\|c_j\|r/\|e₀\| | the top 10–24 modes of every cube block (6,076 modes), dominant bin among \|j\| ≤ 60–200, premise "the rest ≤ half" measured | premise holds for 5,145 modes: **0 violations**, largest ratio 0.57 |
| estimate (3), z²\|Ĉ(h)\| ≤ 4K (K = least max(q, \|τ\|) for the block) | same modes, premise as above and q·e₀ = 2pτ without wrap | 1,126 modes: **0 violations**, largest z²\|Ĉ\|/(4K) = 0.0056 |
| (3) without checking any premise | every mode h ≤ b/2 that has a lift with \|j\| ≤ 5/8/12, r ≤ 9/24/60 | largest z²\|Ĉ\|/(4K): 0.125 (10³), 0.031 (10⁴), 0.034 (10⁵) |
| forcing (g) | anchor = longest square block against each cube block (309 pairs): Parseval and max_{h≠0}\|Ĉ\|·(W(B) − β) ≥ \|⟨B, C⟩ − βγ\| | identity to 2.4·10⁻¹⁶; inequality holds in all |
| W(B) ≤ 100L₀² (§2) | 715 linear blocks with distinct labels (squares and split cubes) | largest W = 11.6 at b ≈ 10⁵ (W/L₀² ≤ 0.0164) |
| chain rule (6) | 14 modes with additive lifts, random coefficients, b = 601; and the wrapped example b = 5 | defect 9·10⁻¹²; wrapped example: defect 6.15 (as it must be) |

**Structure seen.** Call a mode *standing* if it is ≥ 2.5 × the floor of its block (the lower quartile of the top
modes; the floor is ≈ 2–4·√N/b). (i) Generic digits (m prime, or m smooth with random digits coprime to m, any
split, a = c included): no standing mode in any block (largest mode ≤ 1.84 × floor; e.g. b = 100,004, m prime:
max_{h≠0}|Ĉ| = 0.0041 against √N/b = 0.0010). (ii) 117 standing modes in all, every one in a block with a small
relation or a large g; **each has one bin carrying it** (share of the dominant bin ≥ 0.87, second bin ≤ 0.16 of
the mode), **at a rational of small height**: r ≤ 72 except r = 128 (g = 8, twice), 144 (g = 144) and 2048
(g = 1024); r ≤ 16g always (the lemma has r ≤ g·d_j); |j| ≤ 1. Examples at b = 100,228 = 3·33,409 + 1, a = 7077
(a³ ≡ 9 mod 3m, K = 9), top cube block, N = 10,019: h = m/3 (z = ⅓, |Ĉ| = 0.0712), m/3 + 1 (z = −⅔, 0.0212),
m/3 + 2 (z = −5/3, 0.0035), m/3 − 1 (z = 4/3, 0.0034); at b = 10,073 = 8·1259 + 1 (x³ ≡ 8): h = m/8, m/4, 3m/8, m/2
and the next bin at 3m/8 + 1, m/4 + 1 with z²|Ĉ| = 0.0015, 0.0053, 0.0096, 0.0125, 0.0125, 0.0098.

**The decay in the distance from the rational, followed far** (`train.c`: the cube digits forced by the top run,
a³ ≡ 9 (mod 3m), N = b/10, modes h = m/3 − j by direct summation, against the single-bin term |c_j||S_j| in closed
form). b = 200,000,050, |j| ≤ 10 (|z| ≤ 10.3), leaving out j = −7 and 3 where the single-bin term has a zero: in
16 of the 19 bins the coefficient equals the single-bin term within 5 % (the other three: 11 %, 11 % and 48 %,
next to a zero), and z²·|Ĉ| ≤ 0.011 throughout while |Ĉ| falls from 0.0710 to 7.6·10⁻⁵, a factor 930: the 1/z² law
of (3), one power from the bin and one from the drift, is what the digits do. b = 20,000,050: agreement within
3 % for |j| ≤ 3 (j = 2: 10 %) and within 23 % up to |j| = 6. Beyond that the floor √N/b takes over (z²|Ĉ| ≤ 0.040
over all 61 modes at 2·10⁸, the maximum at j = −28), and there the single-bin inequality is exceeded (2 of 61
modes at 2·10⁸, 34 of 81 at 2·10⁷, 7 of 17 at 10⁵): this is not a counterexample, the lemma's hypothesis
|Ĉ(h)| ≥ 1/A with m ≥ G²A¹⁶ excludes those modes by a wide margin (at b = 2·10⁸, A¹⁶ ≤ m means 1/A ≥ 0.30).

**What cannot be tested at any computable size:** the lemma itself (A ≥ T ≥ 10¹⁰⁰ and m ≥ A¹⁶), i.e. that the
two tails are below 1/(4A); they are triangle inequalities over statements each of which was tested (the shift
bound, the envelope, the class count), and I re-derived them by hand.

## 5. Re-derived / only read

Re-derived from scratch: formula (1) for the cube (and checked on 618,591 positions); the linear estimate (my
constant 24L₀²); all of §3.1, §3.2, the forcing step; all of §4 including every exponent; the algebra of
`Chain.chain`, `Chain.obstruction`, `Lift.binFrequency`, `Rep.plus/unique/triple`, `Lift.align` (read, and the
hypotheses matched against the text; not compiled). Only read: §2's count of removed labels (53) and of intervals
(7 and 11), §5 (both cases, the constants T⁴³, T⁸⁷, T²⁷⁶⁷, T⁹⁹⁷⁴ not audited; `Lift.allFour` read), `audit.py`,
`check.py`, `NOTES.md`, and `Cancellation.lean` of the earlier PR (statement and proof outline of `interval`).

## 6. Against the earlier readings (written after §§0–5; `CHECK-A.md`, `CHECK-B.md` read at 20:08 UTC)

**Agreement.** All three readings: no ERROR in §3–§4; the same reconstruction of the Frequency lemma (complete
three-way partition of the bins, uniqueness by the spacing of fractions, drift on classes mod 2r, alignment);
the same exponents in §4 (658, 506, 124, 328, 824, 7; the pair check for the two cutoffs: B writes H¹³¹·4H³²⁸,
I write 4H⁴⁵⁹, the same number); the same slips (variation π + 4; |e₀| ≤ 2GA⁴; boundary H(H − 1)); the same reading
of what replaces an inverse theorem and a common denominator. B and I get the same constant 24L₀² for the linear
estimate; A gets it as 50L₀·2L₀. The numbers agree where the experiments overlap: at b ≈ 10⁶ B has |Ĉ| = 0.0709,
0.0206, 0.0036, 0.0014 at distance 0, 1, 2, 3 from m/3; I have 0.0710, 0.0209, 0.0035, 0.0013 at b = 2·10⁸ and
0.0712, 0.0212, 0.0035 at b ≈ 10⁵ (these are functions of N/b and z only, as the single-bin formula says).

**What I have that they do not.**
- Findings: G6 (|e₀| ≤ 2Ar rests on |c_j| ≤ 1, which is not the stated envelope), G7 (0 ∈ S), S5 ((3) is empty for
  the bin j = 0), S6; the remark that the uniqueness of the bin is a statement about h alone and so directly
  identifies the lifts of the two cutoffs without `Rep.unique`; the remark that a wrapped relation
  (i + j + k = h + b) is absorbed by the bins; the check that the argument of §4 correctly *fails* for an
  interval, and fails exactly at (3); the consequence for m prime (integer lifts have |c_j| ≈ 1/m, so forcing
  alone is contradictory).
- Experiments: the expansion summed over **all** m³ bins on real blocks (190 modes, residual 3·10⁻¹⁵; A and B
  truncate at |j| ≤ 8–10 and see 2·10⁻⁴–2·10⁻³); 12.9 million shift-bound and drift-bound cases (A: 9,929 and
  9,933); the classes mod 9p and 8p and unsplit blocks with g = 512, 1024 (A: x³ ≡ ±1; B: x³ ≡ ±9 mod 3m);
  the arithmetic uniqueness of the bin tested over every h, with the count of failures when the size condition is
  broken; estimate (3) tested only where its two premises were verified numerically (1,126 modes); the 1/z² decay
  followed to |z| ≈ 10 against the closed-form single-bin term at b = 2·10⁸ (B: to distance 3 at b ≈ 10⁶).

**What they have that I do not.**
- A compiled both Lean files (exit 0, standard axioms) and ran the contribution's scripts after reading them; I
  did neither (my brief forbade the second). A's GAP 3 (sign of the neglected tail in §2; I re-derived the step and
  agree, but did not list it), GAP 4 and SLIP 4 (§5.1, mean bound and "no cube block is split"), SLIP 1 (the real
  requirement of §4 is 8H⁸²⁴ < b), SLIP 2 (`audit.py`'s `le` is unsound as a tool, harmless here: I read the script
  and did not notice). A's observation that h = b/2 can never be in S (its lift would need |p| ≥ b/2) is correct
  and I had not singled it out; it is covered by "exactly one surviving bin, else |Ĉ(h)| < 1/A". A tested exact
  additivity of lifts on pairs of real significant modes (all additive at b ≈ 10⁴, 10⁵; 12–18 failures per word at
  b ≈ 10³ where no size condition holds); I tested additivity only on synthetic modes and by hand. A audited every
  constant of §1 and §5 (35 comparisons) and derived the threshold the argument really gives (≈ 10^(6.3·10⁸)).
- B's G3 (§5.1: "disjoint in order" needs 3v < L, resp. 2u < v), G4 (c = 0 in §5.2), S3, and the contrast
  measurement: the anchor's modes decay like 1/δ, the cube block's like 1/δ². I did not measure the anchor's
  decay. B's list of what "d_j is the denominator of (h + j)/n_*" silently uses (b ≡ 1 mod n_*, gcd(X/g, n_*) = 1)
  is the same as my derivation in §2.

**Disagreements.** None of substance. Two small ones.
- B's G1 says "h ≠ 0 mod b ⇒ p ≠ 0" needs r invertible mod b. It does not: ν = h + jb is a non-zero integer for
  0 < |h| ≤ b/2, and p = ν/gcd(ν, m). (B's route is also valid; there is no gap at this sentence.)
- A reports "largest W of a real linear block: 43 at b = 1001". Among the 715 linear blocks with distinct labels
  that I measured the largest W is 11.6 (b ≈ 10⁵) and 5.2 at b ≈ 10³; values above that occurred only for blocks
  with repeated labels (N > m/gcd(s, m); up to W ≈ 1000 for an all-equal block), to which the linear estimate does
  not apply. So A's 43 is, I expect, a block with repeated labels; it does not bear on the estimate either way.

**Net.** Three independent readings of §3.1–§3.2 and §4, by three different routes of re-derivation and three
disjoint sets of experiments, find the same thing: the part everything rests on is correct as written, and its
terseness hides only one-line steps.
