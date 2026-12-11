# C10D: a top-coefficient inverse theorem for every degree, and the digit-sum local limit theorem for every integer polynomial

Written 2026-12-10 (started 05:55 UTC, this text 06:06–06:10 UTC). Cites `../C10S3/PROOF.md` as **S3**,
`../C10S3/PROOF-PRIMES.md` as **SP**, `../C10S3/PROOF-NX.md` as **NX**, `../C10/PROOF.md` as **C10**, `../C10S/PROOF.md` as
**C10S**, by section and lemma number. Machine checks: `check.py` (`timeout 300 nice -n 19 python3 -I -u check.py`, output
`check_out.txt`, exit 0, about 5 s), sections cited as [§x]. Departures from the brief and doubtful points: `NOTES.md`.

**Result.** **Part I proved** (Proposition W_d for every d ≥ 1, explicit, every M ≥ 1). **Part II proved** (Theorem S_P
for an interval, Corollary S_P for all 0 ≤ n < m), for every d ≥ 2, every P ∈ ℤ[X] of degree d with leading coefficient
ℓ ≥ 1 and P ≥ 0 on ℕ, every prime power b ≥ B₀(d). The kill criterion passes: at d = 3, P = X³ the theorem is NX's
statement verbatim with D 1874 → 228 (A = 1), K₁ + 2: 471 → 63, B₀ = e^10812.16 → e^946.23 [§K]. No gap inside the
range of w that S3/SP/NX cover; S3 §10's gap (w < W_low) is inherited unchanged.

**Revision of 2026-12-10 06:23 UTC** (the director, after the outside referee and the independent checker; the first version is
`PROOF-v1.md`). Neither reader found an error in Part I or in the theorem. Repairs, none of which changes a
conclusion: (1) Input W now requires e + f ≥ 8, which is what gives D ≥ 60 in II.6 (ii) (both readers: the abstract
input admitted (e, f) = (3, 4), D = 54); (2) II.6 (ii): r from the exact bound 1/(3·10⁷), the power −0.3465999 kept;
(3) II.6 (iii): the two numerical facts of S3 §8.5 that depended on S3's base re-justified; (4) II.7: "decreasing for
x ≥ 4" was false (the derivative is positive at 4); it is decreasing for x > 5, and x ≥ 151 is all that is used; (5)
II.3: "degree at most d"; (6) II.0: the table's thresholds are rounded up, 1.14·10¹² corrected to 1.141·10¹², W_low at
the exact and at the rounded threshold distinguished; a remark on leading coefficients above b^⌊log₂ b⌋; (7) II.8:
"verbatim" replaced by the precise relation, and the grid ratios marked as observations.

**Notation clash avoided.** The brief uses a_d both for an exponent of W_d and for the leading coefficient of P. Here
**ℓ** is the leading coefficient of P, and (a_d, e_d, c_d, f_d) are the exponents of W_d. The proof parameter "m₀" of S3
keeps its name; the polynomial threshold is written **m₀(P)** (always with the argument).

---

## Part I. Proposition W_d

**Proposition W_d.** Let d ≥ 1 and (a_d, e_d, c_d, f_d) as in Table I. If P(m) = γ_d m^d + … + γ₀ has real coefficients
(γ_d = 0 allowed), M ≥ 1 is an integer, 0 < δ ≤ 1 and |Σ_{0≤m<M} e(P(m))| ≥ δM, then some integer 1 ≤ Q ≤ 2^{a_d}δ^{−e_d}
has ‖Qγ_d‖ ≤ 2^{c_d}δ^{−f_d}M^{−d}.

**Table I** (exact integer recursion, [§I]):

| d | a_d | e_d | c_d | f_d | g_d := 2e_d + f_d |
|---|---|---|---|---|---|
| 1 | 0 | 0 | 0 | 1 | 1 |
| 2 | 6 | 2 | 16 | 6 | 10 |
| 3 | 31 | 10 | 74 | 26 | 46 |
| 4 | 129 | 42 | 403 | 134 | 218 |
| 5 | 518 | 170 | 2087 | 690 | 1030 |
| 6 | 2064 | 682 | 10338 | 3422 | 4786 |

**The recursion** (W_{d−1} = (a, e, c, f) ↦ W_d), d ≥ 2:

  e_d = 4e + 2,  a_d = 2a + 6e + 5 + ⌈log₂ d⌉,
  f_d = max(2f + 4e + 4, d(4e + 4) − e_d, ⌈d(2f + 2e + 2)/(d − 1)⌉ − e_d),
  c_d = max(2a + 6e + 3f + c + 11, d(2a + 6e + 11) − a_d, ⌈d(a + 3e + c + 3f + 6)/(d − 1)⌉ − a_d).

The first entry of each max is the main case, the other two the two small-M branches. Closed forms: e_d =
(2/3)(4^{d−1} − 1) and **f_d = (d − 1)e_d + 2d** for d ≥ 2 (the second entry, the small-M branch from Lemma 4.1's
condition H ≥ 64/η², is the maximum for every d ≥ 3, tied at d = 2), so g_d = (d + 1)e_d + 2d. *Proof of the closed form
of f.* The second entry is d(4e_{d−1} + 4) − e_d = d(e_d + 2) − e_d = (d − 1)e_d + 2d. At d = 2 the three entries are
6, 6, 6. Let d ≥ 3, write e := e_{d−1} ≥ 2 and assume f_{d−1} = (d − 2)e + 2(d − 1) (true at d − 1 = 2: f₂ = 6). Main
entry: 2f_{d−1} + 4e + 4 = 2de + 4d; second: (d − 1)(4e + 2) + 2d = (4d − 4)e + 4d − 2; second − main = (2d − 4)e − 2 ≥ 2 > 0.
Third: d(2f_{d−1} + 2e + 2)/(d − 1) ≤ d(4e + 4) ⟺ 2f_{d−1} + 2e + 2 ≤ (d − 1)(4e + 4) ⟺ (2d − 2)e + 4d − 2 ≤
(4d − 4)e + 4d − 4 ⟺ (2d − 2)e ≥ 2, true; d(4e + 4) is an integer, so the ceiling is ≤ it too and the third entry is ≤
the second. Induction. ∎ ([§I] confirms for d ≤ 6.)
Values used in Part II: g_d ≥ 10, f_d ≥ e_d, f_d ≥ d for every d ≥ 2 (f_d ≥ d(e_d + 2) − e_d ≥ e_d + 2d).

### I.1 Tools

- **C10 Lemma 4.1** (Vinogradov-type): β ∈ ℝ, H ≥ 1 integer, 0 < η ≤ 1, 0 < ε ≤ η/16, H ≥ 64/η²; if at least ηH integers
  h ∈ [1, H] have ‖hβ‖ ≤ ε, some integer 1 ≤ q ≤ 8/η has ‖qβ‖ ≤ 64ε/(η²H). Used verbatim (its hypotheses are checked at
  the point of use).
- **C10 Lemma 4.2** (van der Corput): |S|² ≤ M + 2Σ_{h=1}^{M−1}|S_h|, S_h := Σ_{0≤m<M−h} e(P(m + h) − P(m)), any real P.
  [§I2: numerically at degrees 4, 5, 80 cases, max ratio 1.0000.]
- **Lemma D (Dirichlet).** For real γ and an integer N ≥ 1 some integer 1 ≤ Q ≤ N has ‖Qγ‖ ≤ 1/(N + 1). *Proof.* The
  N + 2 points {jγ} (0 ≤ j ≤ N) and 1 lie in [0, 1], cut into N + 1 closed intervals of length 1/(N + 1); two share an
  interval. Two points {jγ}, {j′γ} (j > j′) give Q = j − j′; the points 1 and {jγ} give ‖jγ‖ ≤ 1 − {jγ} ≤ 1/(N + 1), and
  j ≠ 0 because 0 and 1 lie in different intervals (N + 1 ≥ 2). ∎ (This is the first step of the proof of C10 Lemma
  4.1.) [§I2: 300 random rationals, exact.]
- **Differencing.** Δ_hP(m) := P(m + h) − P(m) = Σ_i γ_i((m + h)^i − m^i) has degree ≤ d − 1 in m and its coefficient
  of m^{d−1} is γ_d·C(d, d−1)h = dγ_d h (the term i = d gives C(d, d−1)h m^{d−1}; terms i < d have degree ≤ i − 1 ≤ d − 2).
  [§I2: exact, 60 random rational P of degree 4 and 5.]

### I.2 Proof

*d = 1.* If γ₁ ∈ ℤ, Q = 1 works. Otherwise |Σ_{m<M} e(γ₁m + γ₀)| = |sin πMγ₁|/|sin πγ₁| ≤ 1/(2‖γ₁‖) (|sin πx| ≥ 2‖x‖), so
δM ≤ 1/(2‖γ₁‖) and ‖γ₁‖ ≤ (1/2)δ^{−1}M^{−1} ≤ 2⁰δ^{−1}M^{−1}: W₁ = (0, 0, 0, 1) with Q = 1 ≤ 2⁰δ⁰.

*Induction step.* Let d ≥ 2, W_{d−1} = (a, e, c, f) with f ≥ d − 1 (true: f₁ = 1, and f_k ≥ k above). Put

  X₁ := 2^{2a+6e+11}δ^{−(4e+4)},  X₂ := (2^{a+3e+c+3f+6}δ^{−(2e+2f+2)})^{1/(d−1)}.

**Main case: M ≥ X₁ and M ≥ X₂.** Then M ≥ 2, δ²M ≥ 4 (X₁ ≥ 2¹¹δ^{−4}), and M − 1 ≥ M/2 ≥ 2^{2a+6e+10}δ^{−(4e+4)}.

*Step 1 (differencing).* Let 𝒢 := {1 ≤ h ≤ M − 1 : |S_h| ≥ δ²M/8}. Lemma 4.2 with |S_h| ≤ M:
δ²M² ≤ M + 2(M − 1)δ²M/8 + 2M#𝒢, so #𝒢 ≥ (3δ²M/4 − 1)/2 ≥ δ²M/4 (as δ²M ≥ 4). For h ∈ 𝒢 put M_h := M − h ≥ |S_h| > 0
and δ_h := |S_h|/M_h ∈ (0, 1]; δ_h ≥ (δ²M/8)/M = δ²/8. W_{d−1} for Δ_hP on [0, M_h) (top coefficient dγ_dh): some
integer q_h with

  1 ≤ q_h ≤ 2^aδ_h^{−e} ≤ 2^{a+3e}δ^{−2e} =: Q₀,
  ‖q_h·dγ_dh‖ ≤ 2^cδ_h^{−f}M_h^{−(d−1)} = 2^cM_h^{f−(d−1)}|S_h|^{−f} ≤ 2^cM^{f−(d−1)}(8/(δ²M))^f = 2^{c+3f}δ^{−2f}M^{−(d−1)} =: ε

(M_h ≤ M and f − (d − 1) ≥ 0 give the third inequality; |S_h| ≥ δ²M/8 the fourth).

*Step 2 (pigeonhole).* The q_h take at most ⌊Q₀⌋ ≤ Q₀ values (Q₀ ≥ 1), so one value q₀ is taken for at least
#𝒢/Q₀ ≥ δ²M/(4Q₀) = ηM ≥ ηH values h ∈ 𝒢, where η := 2^{−(a+3e+2)}δ^{2e+2} ∈ (0, 1] and H := M − 1 ≥ 1. Each such h
has ‖h·β‖ ≤ ε for β := dq₀γ_d.

*Step 3 (C10 Lemma 4.1).* Hypotheses: ε ≤ η/16 ⟺ 2^{c+3f}δ^{−2f}M^{−(d−1)} ≤ 2^{−(a+3e+6)}δ^{2e+2} ⟺
M^{d−1} ≥ 2^{a+3e+c+3f+6}δ^{−(2e+2f+2)} = X₂^{d−1} ✓; H ≥ 64/η² = 2^{2a+6e+10}δ^{−(4e+4)} ✓ (above). So some integer
1 ≤ q₁ ≤ 8/η = 2^{a+3e+5}δ^{−(2e+2)} has

  ‖q₁β‖ ≤ 64ε/(η²H) ≤ 2⁶·2^{c+3f}δ^{−2f}M^{−(d−1)}·2^{2a+6e+4}δ^{−(4e+4)}·2M^{−1} = 2^{2a+6e+3f+c+11}δ^{−(2f+4e+4)}M^{−d}

(1/H ≤ 2/M). Put Q := dq₀q₁: 1 ≤ Q ≤ d·2^{a+3e}δ^{−2e}·2^{a+3e+5}δ^{−(2e+2)} ≤ 2^{2a+6e+5+⌈log₂d⌉}δ^{−(4e+2)} = 2^{a_d}δ^{−e_d}
and ‖Qγ_d‖ = ‖q₁β‖ ≤ 2^{c_d}δ^{−f_d}M^{−d} because c_d ≥ 2a + 6e + 3f + c + 11, f_d ≥ 2f + 4e + 4 and δ ≤ 1.

**Small M: M < X₁ or M < X₂.** Lemma D with N := ⌊2^{a_d}δ^{−e_d}⌋ ≥ 1: some 1 ≤ Q ≤ N ≤ 2^{a_d}δ^{−e_d} has
‖Qγ_d‖ ≤ 1/(N + 1) < 2^{−a_d}δ^{e_d}. This is ≤ 2^{c_d}δ^{−f_d}M^{−d} whenever M^d ≤ 2^{a_d+c_d}δ^{−(e_d+f_d)}, and that holds:
if M < X₁, M^d < 2^{d(2a+6e+11)}δ^{−d(4e+4)} ≤ 2^{a_d+c_d}δ^{−(e_d+f_d)} because a_d + c_d ≥ d(2a + 6e + 11) and
e_d + f_d ≥ d(4e + 4) (second entries of the maxima; δ ≤ 1); if M < X₂, M^d < (2^{a+3e+c+3f+6}δ^{−(2e+2f+2)})^{d/(d−1)} ≤
2^{a_d+c_d}δ^{−(e_d+f_d)} by the third entries. ∎

[§I re-verifies every exponent identity and inequality of this step, d = 2…6, in exact integers/Fractions.]

**Extreme points.** The main case needs both thresholds; the bound at M = X₁ from the main case and from Lemma D agree in
the δ-exponent exactly when f_d = d(4e + 4) − e_d, which is the binding branch for d ≥ 3: the small-M case, not the
differencing, fixes f_d. At d = 2 all three f-entries equal 6.

### I.3 Against C10 and SKETCH

- **Provenance (added 2026-12-11 05:57 UTC, from the literature sweep `L7/2026-12-11.md`; the page was read again by the director).**
  The statement of Proposition W_d without explicit exponents is known: it is the one-dimensional case of Exercise 21
  of T. Tao, *254B Notes 1: Equidistribution of polynomial sequences in tori* (2010; §1.1 of *Higher order Fourier
  analysis*), with q ≪ δ^(−O(1)) and ‖qα_s‖ ≪ δ^(−O(1))/N^s, proved there by the same route (van der Corput, the
  Vinogradov lemma, which is Lemma 10 there, induction on the degree); Lemma 11 there and Green–Tao (2012),
  Proposition 4.3, control all coefficients. What is done here is the bookkeeping: every constant and exponent, for
  every M ≥ 1 and every 0 < δ ≤ 1, which Part II needs. The classical inverse theorems with explicit exponents
  (Baker 1982 and later) have exponent about d but carry N^ε losses and a restricted range of δ, so they cannot be
  used in Part II; no ε-free statement with explicit exponents for every degree was found.

- d = 2: (6, 2, 16, 6) against C10 Prop 4.4's top coefficient q ≤ 64δ^{−2}, 2²³δ^{−8}M^{−2} (its small-M case needs f = 8
  without Lemma D). d = 3: (31, 10, 74, 26) for every M, against C10 4.5 Steps 1–2 (2³¹δ^{−10}, 2⁸²δ^{−28}M^{−3} for
  M ≥ 2³⁵δ^{−12}, about 2¹⁰⁴δ^{−36}M^{−3} for every M) and Step 4 (2²⁴⁰δ^{−78}, 2⁷¹¹δ^{−232}).
- **SKETCH's recursion** (e same; f_d = max(2f + 4e + 4, d(4e + 4)), giving f = 8, 36, 176, g = 12, 56, 260) differs in two
  places: (1) the small-M case. SKETCH takes Q = 1 there, which costs δ^{−d(4e+4)}; Lemma D gives Q ≤ 2^{a_d}δ^{−e_d}
  instead and saves e_d in f_d: f = 6, 26, 134 and **g = 10, 46, 218** here. (2) SKETCH omits the branch from ε ≤ η/16
  (M^{d−1} ≥ X₂^{d−1}); it is never binding for d ≥ 3 ([§I]: 17 against 26 at d = 3) and ties at d = 2, so SKETCH's
  values are correct for its own small-M treatment. e_d agrees (2, 10, 42, 170).

---

## Part II. The theorem for a general polynomial

### II.0 Statements

Notation of S3 §0 and SP §0: digit_i, U_N, c_N := N(b − 1)/2, σ_N² := N(b² − 1)/12, ε_U*(N), and for an integer s with
N := w − 2D, X := D(b − 1): y₀ := s − c_w, u := y₀²/(2σ_N²), ν₊ := |y₀|X/σ_N², ν₋ := (2|y₀|X + X²)/(2σ_N²),
ε_U := ε_U*(N), ε(b, w, s) := (e^{ν₊} − e^{−ν₋} + 2ε_Ue^u)/(e^{−ν₋} − ε_Ue^u). L := log₂ b (real).

**Input W(d; a, e, c, f).** Integers a, e, c, f ≥ 0 such that Proposition W_d holds with (a, e, c, f) for (a_d, e_d, c_d,
f_d), and g := 2e + f ≥ 10, f ≥ e, f ≥ d, **e + f ≥ 8**. (Part I supplies it for every d ≥ 2: e₂ + f₂ = 8. The last
condition was added in the revision: it gives D ≥ (e + f)m₀ + 12 ≥ 60, which II.6 (ii) uses; without it (e, f) = (3, 4)
would be admitted, with D = 54.)

**Parameters** (functions of (d, a, e, c, f, A, a′, κ₀); A ≥ 1 real, a′ ≥ 0 and 1 ≤ κ₀ ≤ g integers):

  m₀ := ⌈1.8A + (2a′ + κ₀)/(2g)⌉ + 4,  K₁ := e·m₀ + a′ + 1,  K₂ := f·m₀ + κ₀ + 1,
  τ₁ := (2a′ + κ₀ + 2)/(3g),  Y := m₀/3 + 1.2A + 2 + τ₁,  c₁ := 17Y,
  D := K₁ + K₂ + a′ + ⌈2.2A + m₀/3⌉ + 4,  W_low := 2D + (K₁ + 2)·⌈c₁L⌉,
  x₀(g) := the zero of x − 3g ln(x + 4) on (3g − 4, ∞),  **B₀ := max(e^{x₀(g)}, 2^{2a+c+4}, e^{40})**.

(S3/SP/NX: K₁ = 78m₀ + 1, K₂ = 232m₀ + 1 (+κ₀ in NX), D = 311m₀ + 3⌈A⌉ + 5, c₁ = 17(m₀/3 + 1.2A + 2), x₀ = x₀(388).)
For b ≥ 2, b ≥ e^{x₀(g)} ⟺ 3g ln(ln b + 4) ≤ ln b (x ↦ x − 3g ln(x + 4) decreases on (−4, 3g − 4), increases after,
and is < 0 at ln 2 and at 3g − 4: as SP §0).

**Theorem S_P (interval form).** Assume W(d; a, e, c, f). Let b = pʲ ≥ B₀ (p prime, j ≥ 1), P ∈ ℤ[X] of degree d with
leading coefficient 1 ≤ ℓ ≤ b^{a′}, I = {m₁, …, m₁ + M − 1} (M ≥ 1 integers), w ≥ 1 an integer with
0 ≤ P(n) < b^w for every n ∈ I, κ₀ ∈ {1, …, g} with

  2ℓM^d ≥ b^{w−κ₀},                                                                                   (S)

A ≥ 1 with W_low ≤ w ≤ b^A. For n uniform on I let s_P(n) := Σ_{i<w} digit_i(P(n)) (= s_b(P(n))),
ν_I(s) := Pr_{n∈I}(P(n) ≡ s mod b − 1), R_P(s) := #{x mod b − 1 : P(x) ≡ s} (Pr: probability). Then:
(i) if e^{−ν₋} > ε_Ue^u, |Pr(s_P(n) = s) − (b − 1)ν_I(s)U_w(s)| ≤ ε(b, w, s)·(b − 1)ν_I(s)U_w(s) + 2b^{−1.2A−3/2};
(ii) if |s − c_w| ≤ C·b√w, 0 ≤ C ≤ 0.33√(ln w) and λ := (C + 1)D/√w ≤ 10^{−3}, the hypothesis of (i) holds and
ε(b, w, s) ≤ 25λ + 0.43w^{−1/3};
(iii) under (ii): if R_P(s) = 0 then Pr(s_P(n) = s) = 0 = ν_I(s); otherwise (b − 1)ν_I(s) ∈ R_P(s)[1 − η_I, 1 + η_I] with
η_I := (b − 1)/M < 2b^{1−(w−κ₀−a′)/d}, and

  Pr_{n∈I}(s_P(n) = s) = (b − 1)ν_I(s)U_w(s)(1 + ϑ),  |ϑ| ≤ 25λ + 0.43w^{−1/3} + 1.48b^{−1.2A−1/2}w^{1.1535} (≤ … + 1.48b^{−1/2}).

**Corollary S_P (all 0 ≤ n < m, fixed base).** Let d ≥ 2 and (a, e, c, f) = (a_d, e_d, c_d, f_d) from Table I,
B₀(d) := B₀ for these (numbers below). Let b = pʲ ≥ B₀(d), P ∈ ℤ[X] of degree d with leading coefficient ℓ ≥ 1 and
P(n) ≥ 0 for all integers n ≥ 0, a′ ≥ 0 an integer with ℓ ≤ b^{a′} and a′ ≤ log₂ b, H := max(1, |coefficients of
X⁰, …, X^{d−1}|), **m₀(P) := (dH)²**, m ≥ m₀(P), **w := the number of base-b digits of P(m)**, A := max(1, log_b w),
D := D(A) with κ₀ = 1, 0 ≤ C ≤ 0.33√(ln w), |s − w(b − 1)/2| ≤ C·b√w. Assume (α) w ≥ b, or (β) W_low(1, b) ≤ w < b and
(C + 1)D(1)/√w ≤ 10^{−3}. Then #{0 ≤ n < m : s_b(P(n)) = s} = 0 if R_P(s) = 0, and otherwise

  #{0 ≤ n < m : s_b(P(n)) = s} = m·(b − 1)·ν_m(s)·U_w(s)·(1 + ϑ),  (b − 1)ν_m(s) = R_P(s)(1 + η),
  |ϑ| ≤ 25(C + 1)D/√w + 0.43·w^{−1/3} + 1.48·b^{−1/2}·w^{−0.0465},  |η| ≤ (b − 1)/m,

with ν_m := ν_{{0,…,m−1}}. The same holds with {1, …, m} for {0, …, m − 1} (ν taken over the interval actually used).
For fixed b and P, ϑ → 0 and η → 0 as m → ∞, uniformly in C in the range (w → ∞; for w ≥ b, D ≤ (1.9g + 6.7)·ln w,
see II.7).

*Remark on the cap a′ ≤ log₂ b (added in the revision).* If ℓ > b^{⌊log₂ b⌋} no admissible a′ exists and the
Corollary as stated does not apply, however large m is. For such P the conclusion still holds for all sufficiently
large m, effectively: use Theorem S_P with the fixed integer a′ := ⌈log_b ℓ⌉, I = {0, …, m − 1}, κ₀ = 1 and
A = max(1, log_b w). For fixed b and a′, D ≤ (e + f + 1/3)(1.8A + a′/g + 5.05) + 2a′ + 2.2A + 8 and
W_low ≤ 2D + (K₁ + 2)(c₁L + 1) grow at most like A and A² with A = log_b w, so W_low ≤ w and
(C + 1)D/√w ≤ 10^{−3} hold from some w on, throughout the window. What is lost is only the clean sufficient
condition "w ≥ b".

**Numbers** ([§B], [§C]; x₀ rounded up to 0.01, the safe direction for a threshold):

| d | g | B₀(d) | D(1) (a′ = 0, κ₀ = 1) | c₁(1) | K₁ + 2 | (ii) needs w ≥ |
|---|---|---|---|---|---|---|
| 2 | 10 | e^{151.38} = 2^{218.4} | 60 | 90.1 | 15 | 3.6·10⁹(C + 1)² |
| 3 | 46 | e^{946.23} = 2^{1365.1} | 228 | 88.4 + 17/46 = 88.7696 | 63 | 5.20·10¹⁰(C + 1)² |
| 4 | 218 | e^{5650.73} = 2^{8152.3} | 1068 | 88.478 | 255 | 1.141·10¹²(C + 1)² |

(d = 5, 6: e^{32060.29}, e^{173188.48}.) In every case B₀(d) = e^{x₀(g_d)}: the side condition 2a + c + 4 (32, 140, 665)
is far below log₂ e^{x₀}, and x₀ ≥ 151 > 40. *Reading the table (added in the revision).* The exact thresholds are
x₀ = 151.3753…, 946.2243…, 5650.7209…; the table gives them rounded up to 0.01, so "b ≥ e^{151.38}" etc. are sufficient
conditions, and the binary exponents are approximations of those rounded values, not thresholds. The last column is
10⁶D² (3.6·10⁹, 5.1984·10¹⁰, 1.140624·10¹²) rounded up.

**At d = 3, a′ = 0** (κ₀ = 1): D = 228 for A = 1 and D ≤ 67.6·A + 190.1 for every A ≥ 1; W_low(1, b) =
456 + 63·⌈(88.4 + 17/46)·log₂ b⌉ (= 7,634,922 at b = e^{946.23}, the rounded-up threshold; 7,634,859 at the exact one);
the Corollary's error is

  |ϑ| ≤ 5700(C + 1)/√w + 0.43w^{−1/3} + 1.48b^{−1/2}w^{−0.0465}  (w < b),
  |ϑ| ≤ 25(C + 1)(67.6·log_b w + 190.1)/√w + 0.43w^{−1/3} + 1.48b^{−1/2}w^{−0.0465}  (w ≥ b),

against NX's 46850(C + 1)/√w and 25(C + 1)(563 log_b w + 1563)/√w.

### II.1 What is used unchanged (the polynomial does not enter)

| Item | Where | Why P does not enter / why the hypotheses hold |
|---|---|---|
| DFT of a digit-product function | C10 Lemma 2.1 | arbitrary N < b^w, any base (SP §1); N = P(n) < b^w |
| χ, the model F_J, χ_J, (2.1) | S3 §2, NX §1 | the law of n is arbitrary; only N′ = P(n) < b^w, Lemma 2.0^P (II.2), (bⁱ − 1)x_J ∈ ℤ, 1-periodicity of μ, orthogonality of e(J·/(b − 1)) |
| exact inversion | S3 Lemma 2.2 | with 1[P(n) ≡ s]; same proof (the sum over J of e(J(P(n) − s)/(b − 1))) [§1] |
| envelope, ρ | SP Lemmas 3.1ᵖ, 3.2ᵖ | φ₁ only; G = ln b + 4, ρ = 0.96 |
| Lipschitz | S3 Lemma 3.3* | φ₁ only |
| arc mass | S3 Lemma 5.1* | digits of h, rationals of denominator ≤ Q |
| dichotomy at J/(b − 1), p-adic form | SP Lemma 6.3ᵖ | any rational r of denominator ≤ b^K; **no condition on ℓ** |
| Dirichlet kernel | S3 Lemma 6.4 | φ₁, any b |
| (τ) | C10S §7.2′ | b ≥ 128 and D ≥ K₂ + 4 |
| Lemma U*, edge average | S3 Lemma U*, 8.2, SP §2.4 | U_N only; any edge law ω (NX §4: padded values included) |
| §8.4 | S3 | w, D, C, λ, b only; **re-checked for D ≥ 60** (II.6) |
| §8.5 | S3, NX §4 | (b − 1)ν ≥ 0.999 when R ≥ 1, Lemma U* with N = w, w ≥ 6600, w ≤ b^A |

**Changed:** Lemma 2.0 (P for n³), Lemma 4.6 (transfer), the standing hypotheses (SP §2.5, NX §3), the numbers of §7
(E_small, E_big), the bracket for ν in §8.5, and the definition of w (II.7). Nothing else: I re-read S3 §§2–8, SP §§1–3 and
NX §§1–4 for n³ and for the constants 78, 232, 240, 711, 714, 388, 1164, 481, 716, 1197; they occur only in the places
replaced below.

**The second-coefficient conclusion of C10 Proposition 4.5 is not used anywhere in S3, SP or NX — confirmed.** S3 Lemma
4.6 and NX Lemma 4.6ˣ use only ‖Qγ₃‖ ≤ 2⁷¹¹δ^{−232}M^{−3} with γ₃ = α (S3 says "only γ₃ is used"); SP cites S3 Lemma 4.6
unchanged; no other line of the three files mentions γ₂ or ‖Qγ₂‖. What they did use is 4.5's *constants*, which are those
of Step 4 (Q includes q₂ ≤ 2¹⁷⁸δ^{−58}).

### II.2 Residue law

**Lemma 2.0^P.** For n with 0 ≤ P(n) < b^w, s_P(n) ≡ P(n) (mod b − 1). *Proof.* P(n) = Σ_{i<w} digit_i(P(n))bⁱ and
b ≡ 1 (mod b − 1); leading zero digits contribute 0. ∎ Hence Pr(s_P = s) = 0 if R_P(s) = 0 (no residue x with P(x) ≡ s;
P(n) mod b − 1 depends only on n mod b − 1 since P ∈ ℤ[X]).

**Lemma ν^P.** (b − 1)ν_I(s) ∈ R_P(s)[1 − (b − 1)/M, 1 + (b − 1)/M]. *Proof.* Each class c mod b − 1 has M/(b − 1) + ξ_c
members in I, |ξ_c| < 1 (M consecutive integers). The n ∈ I with P(n) ≡ s are those in the R_P(s) classes c with
P(c) ≡ s, so (b − 1)ν_I(s) = (b − 1)/M·Σ_c(M/(b − 1) + ξ_c) = R_P(s) + ((b − 1)/M)Σ_cξ_c. ∎ [§3: exact, 270 cases,
b ∈ {5, …, 125}, six P incl. non-monic and P = (b − 1)X² with R_P concentrated on one class.] By (S),
M^d ≥ b^{w−κ₀}/(2ℓ) ≥ b^{w−κ₀−a′}/2, so η_I = (b − 1)/M < b/M ≤ 2^{1/d}b^{1−(w−κ₀−a′)/d} ≤ 2b^{1−(w−κ₀−a′)/d}.

### II.3 Transfer

**Lemma 4.6^P.** Assume W(d; a, e, c, f). Let b ≥ 2, P, I, w, κ₀ as in Theorem S_P with (S); T ≥ 1, h ∈ [0, b^w),
α := h/b^w, Z(h) := E_{n∈I}e(αP(n)). If |Z(h)| ≥ 1/T, there is a rational r with denominator ≤ Q_T := 2^a b^{a′}T^e and
|α − r| ≤ V_T·b^{−w}, V_T := 2^{c+1}b^{κ₀}T^f. So h ∈ 𝒜(w, Q_T, V_T).

*Proof.* With n = m₁ + t, 0 ≤ t < M: αP(m₁ + t) is a real polynomial in t of degree at most d (degree d unless α = 0)
with coefficient αℓ at t^d (the
t^d coefficient of P(m₁ + t) is ℓ). |Σ_{t<M}e(αP(m₁ + t))| = M|Z(h)| ≥ M/T. W_d with δ = 1/T ∈ (0, 1] and γ_d = αℓ: some
integer 1 ≤ Q ≤ 2^aT^e has ‖Qℓα‖ ≤ 2^cT^fM^{−d}. Let z be the integer nearest Qℓα and r := z/(Qℓ); its reduced
denominator divides Qℓ ≤ 2^aT^e·b^{a′}. |α − r| = ‖Qℓα‖/(Qℓ) ≤ 2^cT^f/(ℓM^d) ≤ 2^cT^f·2b^{κ₀−w} by (S). ∎

*Against S3/NX.* S3 Lemma 4.6: Q_T = 2²⁴⁰T⁷⁸, V_T = 2⁷¹⁴T²³² (M_w³ ≥ b^w/8); NX 4.6ˣ: V = 2⁷¹¹T²³²b^{κ₀} (M³ ≥ b^{w−κ₀}).
Here the leading coefficient costs b^{a′} in Q only: (S) is stated with ℓM^d, so V does not see ℓ. Only γ_d of the
Weyl polynomial is used; the lower coefficients of P (and of its shift) never enter.

### II.4 Standing hypotheses (replacing SP §2.5 and NX §3)

Assume b ≥ B₀, so (K): G := ln b + 4 ≤ b^{1/(3g)}, L ≥ 2a + c + 4, ln b ≥ 40 (b ≥ 128, 2π ≤ b, 12 ≤ b^{1/2},
13.62 ≤ b^{1/15}). T₀ := b^{m₀}, p_T := ⌈log_b(2Q_T²)⌉, s_T := ⌈log_b(2V_T + 1)⌉. Each inequality in the form used:

1. Q_{T₀} = 2^a b^{a′+em₀} ≤ b^{K₁} ⟸ a ≤ L. V_{T₀} = 2^{c+1}b^{κ₀+fm₀} ≤ b^{K₂} ⟸ c + 1 ≤ L.
2. p₀ := p_{T₀} = ⌈(2a + 1)/L + 2a′ + 2em₀⌉ = 2em₀ + 2a′ + 1 = 2K₁ − 1 (0 < (2a + 1)/L ≤ 1);
   s₀ := s_{T₀} ≤ ⌈(c + 3)/L + κ₀ + fm₀⌉ = K₂ (2V + 1 ≤ 4V = 2^{c+3}b^{κ₀}T^f as V ≥ 1; 0 < (c + 3)/L ≤ 1).
   p₀ + s₀ ≤ g·m₀ + 2a′ + κ₀ + 2.
3. For every T ≥ 1: p_T + s_T ≤ 2 + (2a + c + 4)/L + 2a′ + κ₀ + g·log_b T ≤ 3 + 2a′ + κ₀ + g·log_b T.
4. p₀ ≤ D (D ≥ K₁ + K₂ + a′ ≥ 2K₁ − 1 ⟸ (f − e)m₀ + κ₀ + 1 ≥ 0, f ≥ e), s₀ ≤ K₂ ≤ D, p₀ + s₀ ≤ 2D ≤ w (W_low ≥ 2D).
5. **Kernel separation** D ≥ K₁ + K₂ + 2, **(τ)** D ≥ K₂ + 4, D ≥ K₁ + 1: D − K₁ − K₂ = a′ + ⌈2.2A + m₀/3⌉ + 4 ≥ 7.
   (κ₀ is inside K₂, so NX's restriction κ₀ ≤ 10 disappears; κ₀ ≤ g is used only in item 6.)
6. **(i)** D − K₂ ≥ A + Y + log_b 2π: D − K₂ = K₁ + a′ + ⌈2.2A + m₀/3⌉ + 4 ≥ 2.2A + m₀/3 + 4 + K₁ + a′ and A + Y +
   log_b 2π = 2.2A + m₀/3 + 2 + τ₁ + log_b 2π, so it suffices that K₁ + a′ + 2 ≥ τ₁ + log_b 2π; τ₁ ≤ (2a′ + g + 2)/(3g) ≤
   a′/15 + 0.4 (κ₀ ≤ g, g ≥ 10), log_b 2π ≤ 0.05, K₁ ≥ 1. ✓
7. m₀ ≥ 1.8A + (2a′ + κ₀)/(2g) + 4, hence 2m₀/3 ≥ 1.2A + (2a′ + κ₀)/(3g) + 8/3.

[§P: items 1–7 and the two exponents below at 9408 parameter sets: d = 2…6, L from log₂B₀(d) to 10⁹, A ∈ [1, 10⁹],
a′ ∈ {0, 1, 2, 10, 1000, ⌊L⌋}, κ₀ ∈ {1, 2, d + 1, g}; least margins: (K) 1.3·10^{−12} (at b = B₀, by construction),
E_small 0.049, E_big 0.48, (i) 15.6, kernel separation 7.]

### II.5 The comparison χ − χ_mod

S3 §7 with Lemma 4.6^P for Lemma 4.6, SP's Lemmas 3.1ᵖ, 3.2ᵖ, 6.3ᵖ, and II.4 for the standing hypotheses.

**7.1^P (small sums).** S3 §7.1 verbatim (𝓗_j ⊂ 𝒜(w, Q_{T_{j+1}}, V_{T_{j+1}}) by Lemma 4.6^P; b products of the form of
Lemma 5.1*(b), envelope sums G_* ≤ G), with item 3: G^{p+s} ≤ G^{3+2a′+κ₀}T_{j+1}^κ, κ := g ln G/ln b ≤ 1/3 by (K). So

  E_small := 13.62·b·G^{3+2a′+κ₀}·b^{−2m₀/3} ≤ 13.62·b^{1 + (3+2a′+κ₀)/(3g) − 2m₀/3} ≤ 13.62·b^{−1.2A − 5/3 + 1/g} ≤ b^{−1.2A−3/2}

(item 7; then log_b 13.62 ≤ 1/15 ≤ 1/6 − 1/g as ln b ≥ 40 > 15 ln 13.62 = 39.17 and g ≥ 10). Extreme: g = 10 (d = 2),
b = B₀(2): margin 0.049 [§P].

**7.2^P (large sums).** S3 §7.2 with (K₁, K₂) as here: h ∈ 𝓗_big := {|Z(h)| ≥ 1/T₀} gives r of denominator ≤ b^{K₁} and
|α − r| ≤ b^{K₂−w}, so |bⁱ(α − r)| ≤ b^{K₂−D−1} for i ∈ 𝓜 = [D, w − D).
- *Non-p-adic model terms:* ‖b^D(α − x_J)‖ ≥ b^{−K₁−1} − b^{D+K₂−w} ≥ b^{−K₁−1}/2 (w − D ≥ D ≥ K₁ + K₂ + 2, item 5), so by
  Lemma 6.4 the b − 1 such terms total ≤ b^{K₁+2−M′}.
- *J* case:* SP Lemma 6.3ᵖ(a), (b) at i ≥ D ≥ K₁ + 1 and Lemma 3.3*: ≤ 2πw·b^{K₂−D}.
- *No J*:* Lemma 6.3ᵖ(c) with τ = 0.84/b, (τ) (item 5), Lemma 3.2ᵖ: ≤ ρ^{N_ρ}, N_ρ = ⌊M′/(K₁ + 2)⌋.

Each term of η′ := 2πw·b^{K₂−D} + ρ^{N_ρ} + b^{K₁+2−M′} is ≤ b^{−Y}: (i) 2πw·b^{K₂−D} ≤ b^{A+log_b 2π+K₂−D} ≤ b^{−Y}
(w ≤ b^A, item 6); (ii) N_ρ ≥ ⌈c₁L⌉ (M′ = w − 2D ≥ (K₁ + 2)⌈c₁L⌉), so ρ^{N_ρ} ≤ exp(−0.04082·17Y·L) ≤ exp(−ln 2·Y·L) =
b^{−Y} (0.04082 ≤ ln(1/0.96) = 0.0408219…, rounded down; 17·0.04082 = 0.69394 ≥ ln 2); (iii) M′ ≥ (K₁ + 2)·17Y ≥ K₁ + 2 + Y
(Y ≥ 2). With item 2 and (K),

  E_big := 4G^{p₀+s₀}η′ ≤ 4·b^{(gm₀+2a′+κ₀+2)/(3g)}·3b^{−Y} = 12·b^{m₀/3+τ₁−Y} = 12·b^{−1.2A−2} ≤ b^{−1.2A−3/2}

(12 ≤ b^{1/2}). The edge envelope satisfies Lemma 5.1*(a) by item 4 (prefix positions 0..p₀ − 1 ⊂ [0, D), suffix positions
[w − s₀, w) ⊂ [w − D, w)). (τ₁ is put into Y so that the growth G^{2a′+κ₀} of the edge mass is cancelled for every a′;
S3 instead absorbed G² into the slack, which a′ → ∞ would exhaust.)

**Proposition 7.3^P.** Under the hypotheses of Theorem S_P, sup_θ|χ(θ) − χ_mod(θ)| ≤ E_small + E_big ≤ 2b^{−1.2A−3/2}
=: E_add (S3's value). ∎

### II.6 Inversion and the main term

*(i).* (2.1) of S3 with ω_s := the law of the edge digit sum Σ^edge(n) given P(n) ≡ s (mod b − 1), n ∈ I (any law on
[0, 2D(b − 1)], padded zeros included), and Proposition 7.3^P; then S3 Lemma 8.2 with E′ = 2D and U_w(s) =
Σ_vU_{2D}(v)U_N(s − v), exactly as in S3 "Proof of the Theorem". (U* needs N ≥ 64: N = M′ ≥ (K₁ + 2)c₁L ≥ 3·34·L.)
Pr denotes probability below (P is the polynomial).

*(ii) for D ≥ 60.* S3 §8.4 used D ≥ 1874 through "2D/w ≤ 2·10^{−9}" and "w ≥ 3.5·10¹²". Here D ≥ 60 (the least value,
d = 2, A = 1, a′ = 0, κ₀ = 1; in general D ≥ (e + f)m₀ + a′ + κ₀ + 2 + a′ + ⌈2.2A + m₀/3⌉ + 4 ≥ 8·6 + 12 by e + f ≥ 8,
m₀ ≥ 6). λ ≤ 10^{−3} gives w ≥ 10⁶D² ≥ 3.6·10⁹, 2D/w ≤ 2/(10⁶D) ≤ 1/(3·10⁷), r := w/N = 1/(1 − 2D/w) ≤ 1.0000000334;
b²/(b² − 1) ≤ 1 + 10^{−100}. Then u ≤ 6r·C²·b²/(b² − 1) ≤ 6.0000003·0.1089 ln w ≤ 0.6534001 ln w; ν₊ ≤ 12rλ ≤ 12.0000006λ
≤ 0.0121; X²/(2σ_N²) ≤ 6rD²/w ≤ 0.0061λ, ν₋ ≤ 12.0062λ; ε_Ue^u ≤ 0.2100001·w^{−0.3465999} ≤ 0.2100001·w^{−1/3} and
≤ 0.2100001·(3.6·10⁹)^{−0.3465999} ≤ 1.03·10^{−4} (it is 1.0234·10^{−4}). Numerator ≤ 12.0000006·e^{0.0121}λ + 12.0062λ + 0.4200002w^{−1/3} ≤
24.1523λ + 0.4200002w^{−1/3}; denominator ≥ 1 − 0.0121 − 1.03·10^{−4} ≥ 0.98779; quotient ≤ 24.451λ + 0.4252w^{−1/3} ≤
25λ + 0.43w^{−1/3}. [§8: exact ε at 93 extreme cases, D from 60 to 10¹², worst ratio 0.718.]

*(iii).* Lemma 2.0^P gives the zero case. Lemma ν^P gives the bracket. Under (ii), w ≥ 10⁶D² and D ≥ K₂ + a′ ≥
κ₀ + a′ + 6f ≥ κ₀ + a′ + 6d (m₀ ≥ 6, f ≥ d), so w − κ₀ − a′ ≥ w − D ≥ 10⁶D ≥ 6·10⁶d and η_I ≤ 2b^{1−6·10⁶} ≤ 10^{−3}:
(b − 1)ν_I(s) ≥ 0.999 when R_P(s) ≥ 1 (R_P is a positive integer), which is the only input of S3 §8.5 besides Lemma U*
with N = w, w ≥ 6600 and w ≤ b^A. (S3 §8.5 also uses two numerical facts that must be re-justified here, since S3 had
b ≥ 2^{15599}: 6C²b²/(b² − 1) ≤ 6.0000001C², true as b² ≥ e^{80}; and 0.21/w ≤ 0.01·w^{−0.6534001}, true for w ≥ 6600.)
So (b − 1)ν_I(s)U_w(s) ≥ 1.36b^{−1}w^{−1.1535} and E_add ≤
1.48b^{−1.2A−1/2}w^{1.1535}·(b − 1)ν_I(s)U_w(s) ≤ 1.48b^{−1/2}·(b − 1)ν_I(s)U_w(s) (S3 §8.5 verbatim). ∎ (Theorem S_P.)

### II.7 The Corollary: w, m₀(P), and the range of w

**Lemma (m₀(P)).** Let P ∈ ℤ[X], deg P = d ≥ 2, leading coefficient ℓ ≥ 1, H := max(1, |p₀|, …, |p_{d−1}|) (p_i the
coefficients), m ≥ (dH)². Then (a) P(n) ≤ P(m) for every integer 0 ≤ n ≤ m; (b) ℓm^d/2 ≤ P(m) < 2ℓm^d.

*Proof.* (b) |P(m) − ℓm^d| ≤ HΣ_{i<d}m^i < Hm^d/(m − 1) ≤ ℓm^d/2, since m − 1 ≥ 2H (m ≥ 4H² ≥ 2H + 1) and ℓ ≥ 1.
(a) For real x ≥ 1, P′(x) ≥ dℓx^{d−1} − HΣ_{i=1}^{d−1}i·x^{i−1} ≥ dℓx^{d−1} − H·(d(d − 1)/2)x^{d−2} > 0 when
x > H(d − 1)/2; so P is increasing on [x₁, ∞), x₁ := max(1, H(d − 1)/2) ≤ dH/2 (dH ≥ 2), and P(n) ≤ P(m) for
x₁ ≤ n ≤ m. For 0 ≤ n < x₁: P(n) ≤ ℓx₁^d + Hd·x₁^{d−1} ≤ ℓ(1 + dH)x₁^d ≤ ℓ(1 + dH)(dH)^d/2^d ≤ ℓ(dH)^{d+1}/2 (1 + dH ≤ 2dH,
2^{d−1} ≥ 2), while P(m) ≥ ℓm^d/2 ≥ ℓ(dH)^{2d}/2 ≥ ℓ(dH)^{d+1}/2. ∎ [§M: 10400 (P, m), d = 2…5, H ≤ 30, ℓ ≤ 6, exact.]

So for m ≥ m₀(P) and w := the number of base-b digits of P(m): every n ∈ {0, …, m − 1} (and {1, …, m}) has
0 ≤ P(n) ≤ P(m) < b^w (P ≥ 0 on ℕ by hypothesis), and 2ℓm^d > P(m) ≥ b^{w−1}: **(S) holds with M = m and κ₀ = 1**. If P
is not monotone near 0, nothing changes: the values P(n) are padded to w digits (NX §1), and w is the length of P(m),
which is the maximum of P on [0, m].

*Proof of the Corollary.* Theorem S_P with I = {0, …, m − 1} (or {1, …, m}), M = m, κ₀ = 1, A := max(1, log_b w),
multiplied by #I = m; |η| ≤ (b − 1)/m is Lemma ν^P. It remains to check W_low(A, b) ≤ w ≤ b^A and λ ≤ 10^{−3}.
w ≤ b^A by the choice of A. *Case (β):* A = 1, hypotheses as stated; the third term: 1.48b^{−1.7}w^{1.1535} =
1.48b^{−1/2}w^{−0.0465}(w/b)^{1.2} ≤ 1.48b^{−1/2}w^{−0.0465}. *Case (α):* A = log_b w, b^{−1.2A} = w^{−1.2}, giving the
third term 1.48b^{−1/2}w^{−0.0465}. Put x := ln w ≥ ln b ≥ x₀(g) ≥ 151. Bounds used: A ≤ x, a′ ≤ L ≤ 1.4427x, 1 ≤ x/151,
e ≤ g/2, e + f ≤ g, κ₀ = 1, and from (K) at b: g ≤ ln b/(3 ln(ln b + 4)) ≤ x/15 (ln 155 > 5.04).
- m₀ ≤ 1.8A + (2a′ + 1)/(2g) + 5 ≤ 1.8A + a′/g + 5.05.
- D ≤ (e + f + 1/3)m₀ + 2a′ + 2.2A + 8 ≤ 1.034g(1.8A + a′/g + 5.05) + 2a′ + 2.2A + 8 ≤ (1.8612g + 2.2)A + 3.034a′ + 5.2217g + 8
  ≤ (1.9g + 6.7)x ≤ 2.57g·x ≤ 0.172x².
- λ ≤ (0.33√x + 1)·0.172x²e^{−x/2}, decreasing for x > 5 (its logarithmic derivative is
  0.165/(√x(0.33√x + 1)) + 2/x − 1/2 ≤ 1/(2x) + 2/x − 1/2 = 5/(2x) − 1/2 < 0 for x > 5; it is positive at x = 4, and only
  x ≥ 151 is used) and < 10^{−28} at x = 151 (it is 3.2·10^{−29}): λ ≤ 10^{−3}.
- K₁ + 2 ≤ 0.9gA + 1.5a′ + 2.525g + 3 ≤ (0.92g + 2.2)x ≤ 1.14g·x; c₁ ≤ 17(1.8A + 0.1a′ + 3.784) ≤ 33.48x (τ₁ ≤ a′/15 + 0.1);
  c₁L + 1 ≤ 48.4x²; so W_low ≤ 2D + (K₁ + 2)(c₁L + 1) ≤ 0.35x² + 55.2g·x³ ≤ 4x⁴ ≤ e^x = w (x ≥ 151; x − 4 ln x increasing
  for x ≥ 4, and ln 4 + 4 ln 151 = 21.5).
[§C: the exact parameters on a grid (d = 2…6, ln b from x₀(d) to 10⁷, A to 10⁶, a′ ∈ {0, 1, 7, ⌊L⌋}): ln(W_low/w) ≤ −134,
ln(λ/10^{−3}) ≤ −60; and D ≤ (6.85g + 17)x, W_low ≤ 4x⁴.] *Limits.* For fixed b, P: P(m) → ∞, so w → ∞ and eventually
w ≥ b; then D ≤ (1.8612g + 2.2)log_b w + 3.034a′ + 5.2217g + 8 = O(log_b w) (second bullet with A = log_b w), so
25(C + 1)D/√w ≤ 25(0.33√(ln w) + 1)·O(log w)/√w → 0, the other two terms → 0, and |η| ≤ (b − 1)/m → 0. ∎

### II.8 The kill criterion: d = 3, P = X³ (and a′ = 0)

Take I = {1, …, m} (or any I of NX), P = X³, ℓ = 1, a′ = 0. **Theorem S_P is NX's Theorem S₃ˣ with the same statement** —
same s_P = s₃, ν_I, R_P = R, U_w, c_w, E_add = 2b^{−1.2A−3/2}, the same three conclusions with the same constants 25, 0.43,
1.48, 1.36 — with
(1) B₀(3) = e^{946.23} < e^{10812.16}; (2) (S) 2M³ ≥ b^{w−κ₀}, implied by NX's M³ ≥ b^{w−κ₀} (so the bracket for ν here is
weaker by the factor 2^{1/3}; NX's sharper one follows when NX's (S) is assumed); κ₀ ≤ 46 instead of ≤ 10;
(3) D and W_low no larger, proved in the next sentences: D_new < D_NX and W_low,new ≤ W_low,NX for every A ≥ 1 and
κ₀ ≤ 10. (On the grid of [§K], 324 values of A in [1, 10⁹] × κ₀ = 1…10 × five L ≥ log₂B₀(3), the ratios are at most
0.146 and 0.168; those two numbers are observations on that grid, not part of the proof.) Analytically: κ₀/92 < 1
gives m₀,new ≤ m₀,NX + 1;
D_new ≤ (109/3)(m₀,NX + 1) + κ₀ + 2.2A + 8 < 311m₀,NX + 3A + 5 ≤ D_NX (m₀,NX ≥ 6); K₁,new + 2 = 10m₀,new + 3 ≤ 10m₀,NX + 13 ≤
(73/471)(78m₀,NX + 3) and c₁,new ≤ c₁,NX + 17(1/3 + 13/138) ≤ 1.083c₁,NX. Hence wherever NX applies (b ≥ e^{10812.16},
W_low,NX ≤ w ≤ b^A, M³ ≥ b^{w−κ₀}, κ₀ ≤ 10) Theorem S_P applies, with the same main term and the same shape of error and a
smaller λ = (C + 1)D/√w. The Corollary reproduces Corollary Fˣ with D(1) = 228 for 1874 and 67.6log_b w + 190.1 for
563log_b w + 1563, for I = {1, …, m} (its w is the length of m³, as in NX) and also for {0, …, m − 1}. **No discrepancy.**
(c₁ itself grows by 17/46 = 0.37 at A = 1 because τ₁ is now kept explicitly; it enters only W_low, which still shrinks
by a factor > 5.)

### II.9 The points to settle

- **gcd(ℓ, b), gcd(ℓ, b − 1):** nothing is needed. ℓ enters only Q_T (denominators ≤ b^{a′}·2^aT^e) through K₁; SP Lemma
  6.3ᵖ is about every rational. If p | ℓ, low digits of P(n) may be constant (P = b^{a′}X^d: a′ zero digits); they are edge
  digits, because D ≥ K₁ + a′ ≥ 2a′ + 1, and the edge law ω_s is arbitrary. gcd(ℓ, b − 1) and every other arithmetic
  property of P mod b − 1 is carried by R_P(s) (e.g. P = (b − 1)X² + 1: R_P(1) = b − 1, R_P(s) = 0 otherwise [§3]).
- **Lower coefficients:** never used by the analytic part (only γ_d of the shifted Weyl polynomial enters). They enter
  only m₀(P) = (dH)² through the definition of w and (S).
- **Monotonicity:** not needed in Theorem S_P (any interval I with 0 ≤ P < b^w on I and (S)). In the Corollary, m ≥ m₀(P)
  makes P(m) the maximum of P on [0, m], which defines w; P ≥ 0 on ℕ is a hypothesis (digits of negative values are
  undefined).
- **Second coefficient of C10 4.5:** not used (II.1).
- **Integer-valued P ∈ ℚ[X] (optional; a remark, not claimed).** The analytic part goes through with ℓ := the leading
  coefficient u/v (reduced): W_d gives ‖Q(u/v)α‖ ≤ ε, i.e. α within vε/(Qu) of a rational of denominator dividing Qu, so
  Q_T = 2^a u T^e (u ≤ b^{a′}) and (S) reads 2(u/v)M^d ≥ b^{w−κ₀}, unchanged otherwise. The residue law changes: P(n) mod
  b − 1 has period Π | d!(b − 1) (d!P ∈ ℤ[X]), R_P must be replaced by R̃_P(s) := ((b − 1)/Π)#{x mod Π : P(x) ≡ s} ≥ 1/d!
  when non-zero, η by Π/M, and the lower bound of §8.5 loses a factor d! (E_add ≤ 1.48·d!·b^{−1/2}·main). Not free; not
  checked; not part of the statement.

### II.10 What is cited

C10 Lemmas 2.1, 4.1, 4.2 (Part I proved here otherwise); S3 Lemmas 2.2, 3.3*, 5.1*, 6.4, U*, 8.2, §§7–8 (as modified);
SP §0 (the form of B₀), Lemmas 3.1ᵖ, 3.2ᵖ, 6.3ᵖ, §4's deduction scheme; NX §1 (padding), §4; C10S (τ) of §7.2′ and Lemma U
(through S3). Standard: Dirichlet's pigeonhole (proved), residue counts in an interval, the mean value theorem.

### II.11 The checks [check.py, exit 0]

[§I] recursion and every inequality of the induction step, exact, d ≤ 6, and SKETCH's recursion beside it; [§I2]
differencing identity (exact, degrees 4, 5), Lemma 4.2 (degrees 4, 5), Lemma D; [§B] B₀(d), d = 2…6, x₀ rounded up and
verified in 60-digit Decimal (φ(x̄₀) > 0 > φ(x̄₀ − 0.01)), side conditions; PROOF-PRIMES' x₀ = 10812.1591 reproduced;
[§P] II.4 items 1–7, E_small, E_big, (i)–(iii) at 9408 extreme parameter sets; [§K] the kill criterion; [§C] the Corollary's
range conditions and the d = 2, 3, 4 numbers; [§8] §8.4 for D ≥ 60; [§1] χ = Σ_hF̂_θZ, χ_J = Σ_hF̂_{θ,J}Z (every J) and Lemma
2.2 (every s) for b = 5 (n² + n + 1), 7 (2n³ − n + 3), 8 (n⁴ + 3; n⁴ − n² + 7n), 9 (3n² + 2), 7 (n⁴, D = 2), I = {0, …, m − 1},
w from P(m), 5–25 padded values each: errors ≤ 6.3·10^{−13}; [§3] residue law; [§M] m₀(P). The constants of W_d cannot be
tested at reachable M (as in C10); the exponent arithmetic is what is checked.
