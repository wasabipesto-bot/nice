# Referee check of Lemma 2 (and Lemma 3) of `DAN12/C2/ASSESSMENT.md`

*One independent referee, 2026-12-20. Own code in `DAN12/C2/check/` (`recheck.py`, `lemma3.py`, outputs
`recheck.out`, `lemma3.out`), run on eventeo in `~/research/c2-check/` (runs 18:16:48–18:17:16 and 18:17:53–18:18:02
UTC by `date -u` there, one process at a time, `nice -n 15`). `check_lemma2.py` was read, not run.*

**Verdicts.** Lemma 2: **PROVED AS STATED** (every step checks; the class is precise). The conclusions drawn from it
in §2.1 item 2, §2.3 and the A1/A2 rows of §3 are **wider than what it proves**; the justified statement is given in §3
below. Lemma 3: **PROVED**, with two small wording repairs (0 ≤ r < b^k; the fibre clause needs 1 ≤ k ≤ p < f).

## 1. Statement, with every quantifier

Data: a finite abelian group G (the proof never uses G = ℤ/N₂ × ℤ/N₃; any G works), any map π from a finite
multiset P to G, any E ⊆ G, c_χ the Fourier coefficients of 1_E, S(χ) = Σ_{n∈P} χ(π(n)), Z_v = #{n ∈ P : π(n)+v ∈ E}.

Class of certificates: a set 𝔐 of characters (any set, need not be a subgroup or conjugation-closed), and for each
χ ∉ 𝔐 a number s_χ ≥ |S(χ)|. The certificate's value is U(𝔐) = Re Σ_{χ∈𝔐} c_χS(χ) + Σ_{χ∉𝔐} |c_χ|·s_χ. So "exact part"
= the exact complex values S(χ), χ ∈ 𝔐 (with c_χ known exactly); "sizes" = **one upper bound on the modulus of each
single character sum**, phases discarded; "certificate" = the pair (𝔐, s). This is precise, and for this class the
lemma is a theorem, not a model statement:

For all G, π, P, E, 𝔐, s as above: (i) T := Σ_χ |c_χS(χ)| ≥ max_v Z_v, and max_v Z_v ≥ 1 if P, E ≠ ∅;
(ii) U ≥ T − 2T_𝔐; (iii) for every v, U ≥ Z_v − η_𝔐(v)T_𝔐, so U ≥ max{Z_v : v ∈ 𝔐^⊥}; (iv) for every real M ≥ 1_E with
Fourier support in 𝔐, Σ_P M(π(n)) ≥ max{Z_v : v ∈ 𝔐^⊥}.

## 2. Proof, line by line

- Expansion Z_v = Σ c_χ χ(v) S(χ): correct (1_E(x+v) = Σ c_χ χ(x)χ(v)).
- (i): |Z_v| ≤ T by the triangle inequality; v = e − π(n₀) gives Z_v ≥ 1. Correct.
- (ii): U ≥ Re Σ_𝔐 cS + Σ_{∉𝔐} |cS| = T − Σ_𝔐(|cS| − Re cS) ≥ T − 2T_𝔐. Correct.
- (iii): Z_v real; split Σ_𝔐 cχ(v)S = Σ_𝔐 cS + Σ_𝔐 c(χ(v)−1)S; bound the second by η T_𝔐 and the rest by Σ_{∉𝔐}|c|s.
  Correct. ⟨𝔐⟩^⊥ = 𝔐^⊥, so η = 0 there. The consequence "U < 1 ⇒ for every n ∈ P, π(n) + 𝔐^⊥ misses E" is correct.
- (iv): Σ_P M(π(n)+v) = Σ_𝔐 M̂ χ(v) S ≥ Z_v and differs from the v = 0 value by ≤ η Σ_𝔐 |M̂||S|. Correct. (It
  extends, by the proof of (iii), to majorants whose coefficients outside 𝔐 are bounded by moduli; not stated, true.)

No gap. Counterexample search (none found, as the proof predicts):
- **Exhaustive** (Part B): G ∈ {ℤ/2, ℤ/3, ℤ/4, ℤ/2², ℤ/5, ℤ/6, ℤ/3×ℤ/2}, every non-empty E, every 𝔐 ⊆ Ĝ, every multiset
  P of size 1–3, sizes s = |S| (the smallest admissible, so the hardest case): 741,364 certificates, 78,474 with U < 1,
  0 violations of (i)–(iii), 0 cases of U < 1 with a member whose 𝔐^⊥-coset meets E.
- **Structured and random** (Part A, 66 cases): ℤ/25×ℤ/25 with the assessment's event (4 sets P from real n incl.
  an interval and two empty sets × 8 choices of 𝔐 incl. ∅, trivial, a level subgroup, a mixed subgroup, a generating
  pair, 40 random with inflated sizes, half the dual, the whole dual); the digit group (ℤ/5)⁴ with digital characters
  (10 cases); 24 cases on random groups ℤ/12, ℤ/6×ℤ/4, ℤ/2³×ℤ/3, ℤ/8×ℤ/3, ℤ/7², ℤ/9×ℤ/2 with random E, P, 𝔐; (iv)
  tested on each with a majorant M = coset-max of 1_E plus non-negative 𝔐^⊥-invariant noise. 0 violations.

## 3. What follows, and what does not

The lemma is about the **modulus-per-character** class. Three of the assessment's inferences go beyond it.

1. **The view is not the obstacle; the mass is.** §2.1 item 2 and §5 class 2 say a Fourier certificate "is a view
   method whose view is the exactly evaluated part" and §2.3 that the view "then costs at least what the trees cost".
   The lemma proves the view is *necessary*, but two characters can give the complete view: for 𝔐 = {(1,0),(0,1)},
   𝔐^⊥ = {0} and the view of n is π(n) itself (Part A: on the empty subtree, view excludes every member, yet
   U = 301.8, T_𝔐 = 0.66 of T = 302.8). What blocks that certificate is (ii), the ℓ¹ mass, not the view. Neither the
   lemma nor anything cited proves that evaluating a set carrying (T − 1)/2 of the mass costs as much as the trees: the
   characters of ℤ/b^w need not be low-tree functions of small depth (a level-w character is a function of all of n),
   and single quadratic sums Σ e(An²/N) over an interval have fast exact algorithms (from memory, not verified here).
   "Costs at least what the trees cost" is therefore **[J]** resting on X4.3's measurements at bases 12–20, not [P].
2. **Aggregate error bounds are outside the class.** The proof needs the remainder bound to hold for every
   translate E − v, v ∈ 𝔐^⊥ (a per-character modulus bound does automatically). A bound on the *total* remainder,
   or on blocks of it, need not. Part C (ℤ/25×ℤ/25, two n with π(n) ∉ E, 𝔐 = trivial): term-by-term U = 9.65,
   conjugate-pair sizes 6.22, level-block sizes 1.34, **one aggregate error bound 0.768 < 1**: "main term + size of
   the error" certifies emptiness while the view (trivial) excludes nothing. In general Z = main + R with an
   aggregate bound |R| ≤ ρ certifies emptiness whenever main + ρ < 1, which at base 64 (main ≈ 1.2·10⁻⁴) asks for an
   upper bound within ×8,000 of the model, exactly what §2.3 says no "exact part + sizes" estimate gives "at any
   accuracy". That sentence is proved only for sizes in the per-character sense.
3. **Group.** The lemma holds for every group and map (Part A covers the digit group), which strengthens it: any
   argument that takes absolute values of individual Fourier modes in *some* abelian representation (ℤ/b^w, digit
   group, histogram torus for local limit laws: ∫|S(θ)|dθ ≥ max_v Z_v ≥ 1) is caught.

**Strongest justified conclusion.** For any finite abelian group G, map π and event E: a certificate whose
non-exact part is bounded by a quantity valid for every translate E − v, v ∈ H (in particular, per-character modulus
bounds, with H = 𝔐^⊥), is at least max_{v∈H} Z_v; so it certifies emptiness only if (a) every n ∈ P is excluded by
its H-coset and (b) the exact part carries more than (T − 1)/2 of the ℓ¹ mass T. Hence **A1 is closed by proof** for
"main term + per-mode size bounds" in any Fourier representation (U ≥ max_v Z_v ≥ 1, every base). **A2 is closed only
in the form "needs exact evaluation of ≥ half the ℓ¹ mass"**; that this is expensive is [M] at bases 12–20 (X4.3)
and [J] elsewhere. Certificates with aggregate or phase-sensitive remainder bounds (including any genuine upper
bound within a constant factor of the model's mean, by whatever method) are **not** closed; A3 is one instance of
this open class, not the whole of it. The A1/A2 rows should read "closed for per-mode size bounds (A1, proved);
needs half the ℓ¹ mass exactly (A2, proved; cost measured at 12–20)", and §2.3's "yes, at every base" should be
restricted the same way.

## 4. Lemma 3

Statement: for b ≥ 2, k ≥ 1, f ≥ k+1, 0 ≤ r < b^k (the text says "r an integer"; d is digit k of n only for this
range), b^f | N₀, P = {n ∈ [N₀, N₀+b^f) : n ≡ r mod b^k}, e ∈ {2,3}: digit k of n^e = (⌊r^e/b^k⌋ + e r₀^(e−1) d) mod b,
taking exactly b/gcd(e r₀^(e−1), b) values equally often. Proof correct: 2k ≥ k+1 kills the higher terms, and d runs
uniformly over ℤ/b on P. The "every position p < f on each fibre of n mod b^p" clause is true for k ≤ p < f (p ≥ 1),
false for 1 ≤ p < k (the digit is constant on P there). Checked exhaustively (`lemma3.py`): b = 2–12, k = 1–3,
f = k+1, k+2, e = 2, 3, every r, N₀ ∈ {0, b^f, 7b^f}: 2,972,232 evaluations, 0 failures of the main clause; the fibre
clause fails in 30,580 (case, fibre) pairs, all with 1 ≤ p < k, none with p ≥ k. What follows: it is a statement
about positions below f along one subtree, and by iterating it a block of positions k..f−1 takes a triangular set of
iterated cosets; it does not by itself speak about middle positions of n² ≥ f in a split n = xB + y, which angle B
also relies on X2 and `E3` for (as the text says).

## 5. Recomputation of what `check_lemma2.py` tests

`check_lemma2.py` tests (i), (ii), (iii) on 32 cases in ℤ/25×ℤ/25. My own code (independent, also expansion
identity, (iv), the view statement, other groups): 66 cases in Part A, 0 violations; 741,364 exhaustive cases in
Part B, 0 violations. No violation to report in full. Its reported pattern ("U < 1 only for the whole dual") is
reproduced; Part B shows U < 1 also for proper 𝔐 in tiny groups (78,474 cases), always with an excluding view.

Not checked: X4.3's measurements, the cited records (X2, X3, E3, BX.*), the sentence about fast exact quadratic
sums (memory), angle C.
