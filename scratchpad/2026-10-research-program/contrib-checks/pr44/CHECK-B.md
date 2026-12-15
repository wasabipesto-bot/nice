# PR 44 (`contrib/lumen/eight-bridge/`), referee B

**Verdict: PROVED AS STATED, subject to the cited inputs (E8 §§1, 3.3–4.3, XII5 Lemmas 7–8, T24 §§1–2), whose
reuse I checked for matching hypotheses but did not re-derive.** No gap found; two cosmetic slips (below).

**Statement that may be recorded.** For every prime P ≥ 2,000,000 and b = 8P + 1 there is no nice two-run number
[a]^u[c]^v in base b. (Pairs only: the individual-digit bound (O8) is not claimed for 2·10⁶ ≤ P < 2·10⁸. No result of
the exact run b − 1 ≤ 16,000,000 is used: the only appearance of 16,000,000 is the numeric bound m/b ≥
16000000/16000001 in §1.1.)

**Binding inequalities.** The threshold is set by the end error of §2, 2b√P/T² + 8/b³ < .127 (T = ⌊(⌈.5994P⌉ − 5)/2⌋):
value .125961 at P = 2,000,003 (margin 9.5·10⁻⁴); it is the first of my checked items to fail when P decreases,
at about P = 1,969,554 (bisection over integers, `margins.py`). The tightest *ratio* is the perturbed row (2,2) of §5:
stated chain .03749·(.0747/2 − .0001)·1414/2 = .98733 (= 394930907/400000000) against 849/875 = .97029, ratio 1.0176;
with exact floors at P = 2,000,003 my left side is .99157 at d = .5994 (ratio 1.0219). Other small margins:
.357 + 7.508·.019 = .49965 < .5 (§1); odd-digit cost .35627 < .357; .196 + .501·.227 = .30973 < .3115 (§1.3);
Q = 8, |t| = 8: .49822 < .5 (§2.2); middle error .09441 < .095; second cleared identity 1,898,190 < 2,000,000 (§2.3).

## What I derived myself (before and while reading)

1. **Cited Theorem 2 of XII8 and P | Z.** Its hypotheses: m = G·M, M prime, G | a³, a²c, ac², c³ (here G = 8, a = 2A,
   c = 2C: yes), M ∤ X, T₁ ≤ M, m ∤ a² resp. c² (P ∤ a, c by E8 §1). With X₇ = 3a²c − 2a³ = 8Z₇, X₁ = 8Z₁:
   jX/(Gm) = jZ/(8P), d = gcd(8Z, 8P) = 8 so √(m/d) = √P, and Φ = 2ΣF(jP/b)D_{T₁} + (√P/T₁)(b/n₂ − ½) + 3π²/(4b³),
   which is (7) with b/n₂ ≤ 2b/T₂. Both X₇ and X₁ are designated in both splits (XII8 §0 table). **When P | Z the
   proof does not use Theorem 2**: it takes z = 0 as the representative, which is a true congruence, and §2.3 then
   runs unchanged (it would give σ = 2/3, σ³ = 8/27 = γ/α, impossible in the slope set). So P | Z is covered.
2. **§2.3 identities.** U = z + 2α ≡ 3A²C, V = w + 2γ ≡ 3AC², hence UV ≡ 9αγ and U² ≡ 3αV (mod P). With 3α, 3γ
   integers (|·| ≤ 21), d, f ≤ 7, |3dU|, |3fV| ≤ 51 + 294 = 345: 9df(UV − 9αγ) = (3dU)(3fV) − 9df(3α)(3γ), bounded
   by 119,025 + 194,481 = 313,506; 9d²f(U² − 3αV) = f(3dU)² − 3d²(3α)(3fV), bounded by 833,175 + 1,065,015 =
   1,898,190. Both < P, so both are equalities over ℚ, and U³ = 27α²γ. The single cubic (z + 2α)³ ≡ 27α²γ cleared
   by 27d³ would need |3dU|³ ≈ 4.1·10⁷ > P, which is why the two quadratics are used (NOTES' claim confirmed).
   Slope set {1/3, 1, 4/3, 5/3, 2, 7/3, 3, 4, 5, 7}: the 2-, 3-, 5-, 7-adic valuations have range ≤ 2, so a cube ratio
   forces |γ| = |α|. The end list of §2.2 I re-derived from QY ≡ t (mod 8) with gcd(Q, t) = gcd(Q, 8) (which follows
   from gcd(h, Q) = 1 and P > 15). The α ∈ {5, 7, 5/3, 7/3} elimination, the parity (v₂(n) = 1) step and the
   alternative-1 shortcut (C = 4P − A gives 3C³ ≡ −ε mod 8P against 4P − ε) I checked line by line.
3. **The perturbed weight (§3), derived independently.** A = A_H − A_{H/2}/2 ≥ 0 (3H/4 − |n|/2 > 0), mass
   H² − H²/8 = .875H². Â = F_D·(4cos²(πDξ/N) − ½) since F_{2D} = F_D|1 + e(Dξ/N)|². |4x − ½| ≤ 4x − ½ + (1 − x)⁸
   (Bernoulli; this is `envelope` in Pair.lean). Against F_D restricted to one parity of ξ, each harmonic e(jDξ/N),
   1 ≤ |j| ≤ 8, sums to (N/2)(A_D(jD) ± A_D(jD + P)) = 0 because 9D ≤ P; the parity mass of F_D is ND/2. Mean of the
   majorant: 3/2 + C(16,8)/4⁸ = 1.69638 < 1.698; so the parity mass of |Â| is ≤ .849·NH/2, against NH/2 for A_H.
   Hence the hit test (H/P)(S/P)M√P/2 > .849/.875. Confirmed.
4. **Exceptional frequency P (the negative control of #38).** The n-sum at h = P is Σ A(n)(−1)^{Q(n)} =
   ±Σ A(n)(−1)ⁿ, which is 0 for a triangle of even width; H ≡ 0 mod 4 makes **both** H and H/2 even, so it vanishes
   for each part of A separately. The polynomial of §4, Q(n) = Y k(k − 1) + hn + C₀ with k = k₀ + qn, has
   Q(n) ≡ n + C₀ (mod 2) because k(k − 1) is even and h is odd (gcd(h, Q) = 1, Q even), and leading coefficient Yq²
   prime to P. For P ∤ h the shift n → n + P multiplies the summand by (−1)^{h + ξ}, so only one parity of ξ survives
   and the complete sum has modulus 2√P (T24 §1). This proof does not complete blindly modulo 2P: it uses only the
   one-parity bound and the vanishing at h = P. The M₁ term of T24 (2) is absent because the h = P main term is
   multiplied by the vanishing n-sum; (9) is T24's bound for M₀ alone (factor 1, not 2, on the tail), which I
   re-derived (separation modulo P implies separation modulo N; tail coefficients ≤ N/(3.14²RJ²) for J ≤ .001N).
5. **§5 separations.** (3,1): 9s′³ ≡ 1, (2,6): s′³ ≡ 9, from y_s ≡ ±y and y³ ≡ ±α; |9ν³ − r³| ≤ 10·55³ = 1,663,750
   < P, impossible by 3-adic valuation. (2,2), s′ ≠ 1: ν² + νr + r² > 0 and ≤ 3·700² < P. s′ ≡ 1: y ≡ ε (mod P)
   and Y ≡ 2P + ε (mod 4P) give y = 2P + ε. All confirmed.
6. **Forced lengths.** XII14 Corollary 8 needs P ≥ P₀(8) ≈ 1.892·10⁶ (holds) and gives B ≤ P + 1029, so
   l ≥ L − P − 1029 > .6P − 1029 > .5994P for P > 1,715,000; T, T₁ > .29968P and T₂ > .3999P hold with integer floors
   (margins 37, 124, 198 at 2,000,003). §4's span bounds (.708, .582, 1 − d/2 + .15 + 6/P) and interval lengths
   (> 2R) recomputed from the drift formula; (S/P)(R/P) ≥ min over d ∈ {.5994, .8} = .07481 > .0747.

## Slips (cosmetic)

- §1.2 table: the t ranges are wider than needed (my largest odd t with C(q,t) ≥ .142 is 137, 121, 103, 85 for
  q = 1, 3, 5, 7 against 175, 173, 147, 157 in the table). Harmless: covering more t only strengthens the claim, and
  each row's q²V₁³ + J³t² < 2,000,000 holds at the table's endpoints (largest 1,999,304).
- §2.1's closing inequalities I recomputed: |t|(4Q(e + 8) − 8c₀)/P ≤ 17·360/P < 1/2 and 4Q(e + 8) − 8c₀ >
  c₀(e + 16) for Q ≥ 1, e ≤ 2; inset 162 ≥ Qe′ (Q ≤ 9, e′ ≤ 18); 2(E − 7) − 324 > P. No slip found there.

## Exact tests (mine, `contrib-checks/pr44/B/`; heavy runs on eventeo `~/research/contrib-check-pr44-b/`)

- `ends.py`: my own generators of the end digits of a two-run n (low end: b-adic expansion of c²/m² and −c³/m³;
  top: base-b fractional digits of a²/m², a³/m³), self-tested against big-integer n², n³ at P ∈ {3, 5, 7, 11, 13, 101,
  103}: 21,541 digits, 0 mismatches.
- `margins.py` (exact rationals, `margins.out`) and `sec1.py` (floats, `sec1.out`): every constant of §§1–5 at
  P = 2,000,003; all hold; w_j ≥ 2W(jP/b) and ≥ 2W(j/8) for j = 1..15; C(q,1) < .142 for q ≥ 9 (C(9,1) = .1335).
- `realbase.py` at P = 2,000,003 (≡ 2 mod 3, unique cube roots) and P = 2,000,029 (≡ 1 mod 3, nontrivial cube roots
  of unity): for each residual class of §§2.3–5 present at that prime ((3,1), (2,2) trivial and nontrivial, (2,6)),
  both signs ε, one cube digit 2y per class and sign, both partners y_s ≡ ±y (mod P), and all four orientations (cube
  run top/low × shorter/longer, square window always on the longer run, windows as in §4 with l = ⌈.6P⌉): count of
  repeated square digits and of square–cube collisions; plus the §5 direct sweep (squares p/P ∈ [.54, .59] or
  [.10, .14] as stated) for y = 2P + ε. **Result (`B/real.out`):** 9 class/sign
  combinations (5 at 2,000,003, where (3,1) exists only for ε = −1 and (2,2) only with y = 2P + ε; 4 at 2,000,029, where
  (3,1) and (2,6) are empty and (2,2) occurs with trivial and nontrivial roots), 72 window configurations: in every one
  the square window has no repeat and there are square–cube collisions, at least 4,999 (2,000,003) and 4,904
  (2,000,029); the §5 sweep ranges give 790 to 13,261 collisions.
- `endclasses.py` at the same two primes: single-end tests (run length ⌈.5994P⌉) for odd digits of cases I and II
  of §1 and even digits 2y with odd Q in Qy³ ≡ t (mod 8P) (§2.1). **Result (`B/cls.out`):** 68 digits
  (37 and 31), both ends each: no end survives (every end has repeated cube digits or square–cube collisions, mostly
  both; the two sharpest, 2y = 7,429,378 and 11,429,438 at 2,000,029 with y³ ≡ ±1 (mod 8P), have 0 collisions at the
  low end but 261,123 and 368,835 repeated cube digits there).

These are tests of the conclusion on sampled digits of the hard classes, not of every pair; they cannot prove the
theorem but could have refuted a step.

## Not checked

- The Fourier inputs E8 (1), (2), (6), XII5 Lemmas 7–8 (Gauss expansion with the half shift) and E8 §§3.3–4.3 (direct
  sweep, median interval, digits 1 and m − 1) were not re-derived; I checked only that the hypotheses quoted match
  their use here. §1.1's telescoping bounds 1.16 and 4/π and the scaled-sum constants D = 1.17 / 1.282 I did not
  re-derive (the downstream inequalities hold with them). §2.1's reflection construction I followed but did not
  re-derive in full; it is tested on real bases above. §4's "every hit is a digit collision" is the T24 §2 floor
  argument (formalised in `hit` of Pair.lean); I did not re-derive T24 §2's square coordinates.

## Lean file (`Pair.lean`, not compiled by me)

Read in full (121 lines). Scan: the only hits are four `#print axioms` lines (116–119); no `sorry`, `admit`,
`axiom` declarations, `native_decide`, `#eval`, `unsafe`, `extern`, `implemented_by`, `macro`, `syntax`, `elab`,
`opaque`, `IO`. It states: `lift_pair` (the two cleared congruences with the size bounds give both equalities and
u³ = 27d³i²j over ℤ, with i = 3α, j = 3γ, u = 3dU, v = 3fV, bounds 345·345 + 9·7·7·21·21 and 345²·7 + 3·21·345·7²,
matching §2.3), `envelope` (|4x − ½| ≤ 4x − ½ + (1 − x)⁸ for x ≤ 1), `phase` (the polynomial identity of §4 after
scaling by 8P²) and `hit` (the floor label equals 4z + ρ + [z ≥ σ] under the arc inequalities). These are
auxiliary lemmas only; the Fourier analysis and the theorem are on paper.

## Rule breaches

None. The first eventeo launch's ssh call hit its 60 s timeout while the detached job started (the job ran as
intended; PID recorded).
