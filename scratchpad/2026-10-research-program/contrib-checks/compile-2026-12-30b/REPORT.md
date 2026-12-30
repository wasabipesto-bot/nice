# Compile 2026-12-30b: pull requests 270, 272, 274, 276

*Recorded by the research coordinator at 2026-12-30 12:11 UTC from the text the compile agent returned (the harness declined the agent's own write of this file); nothing in it is changed. Checked against the files beside it before recording: 31 logs, each ending in `rc 0`, none with a warning, an error or `sorry`; the 27 source hashes of `eventeo/local-sha.txt` equal those of the working copy; the four check logs hold 114 axiom lines (107 with the three standard axioms, 5 with `propext` and `Quot.sound`, 2 with `propext`), as the report says. The assignment's count of 152 modules in the common folder was the coordinator's error (126 + 26): the report's counts stand.*

eventeo, `~/research/compile1228d/`, separate folder `sep264/`, 2026-12-30 11:57–12:02 UTC (times from `date -u`).
Lean 4.36.0 (611c117b), Mathlib fc4f59e5. One file per call under flock, `-DwarningAsError=true`, foreground, timeout 540 s.
The assignment names repository commit `a4fe4a59`. The working copy is at `3baa58a8`, and `git diff --stat a4fe4a59 3baa58a8 -- contrib/lumen/` is empty.

## Setup and the folder

- **Common folder:** 126 module oleans before and after this batch. `build/Growth.olean` (the `signed-sums` one) has sha256 d6c52a76…d4e1 both times, and `find build -newer <hold file>` lists 0 files.
- **Why the modules are built in `sep264/`:** 270 imports `InitialRecords` (C4.68), which is built only in `sep264/` (decision of 30a). Its chain reaches the 264 module `Growth`, which shadows the common folder's `Growth`. So the 27 modules were built in `sep264/`, with search path `sep264/build`, then the common `build/` (read only), then `leanpath.txt`.
- **`sep264/` contents:** 28 modules before (30a), 55 after. The assignment's "152" is probably 126 + 26; the actual totals are 126 + 28 = 154 before and 181 after.
- **Shadowing still safe:** the transitive import closure of the 27 sources reaches 143 modules, 27 of them in `sep264/`. No common source in it imports `Growth` (0 files).
- **Source hashes:**
  - the 126 common sources match the earlier lists;
  - the 28 `sep264/` sources match the 30a list;
  - the imported `RootPair` (64e7c9c0…3af41) and `InitialRecords` (0c8c8aba…14895) match the working copy;
  - no import had to be built first.
- **Name collisions:** none of the 27 names or the 4 check names occurs in `src/`, `build/`, `mine/`, `sep254/`, `sep264/` or `pinned248/`, or elsewhere in the working copy.
- **Rule-5 scan** over the 27 files: no hits. 15 uses of `decide`; no `set_option` and no `grind`.
- **Contributed scripts:** the four `reproduce.sh` were read, not run. Each has a `GET_CACHE` branch with `lake exe cache get`, which was not used. The `git archive` steps of 272 and 276 are not needed, because the folders are merged. The `check.py` files import only `fractions`, `math`, `cmath`, `itertools` and `collections`.
- The 27 sources were copied unmodified: `eventeo/local-sha.txt` = `eventeo/remote-sha.txt` (cmp).

## Per-file results

All files: exit 0, 0 warnings or errors, no `sorry` in any log.

| 270 | wall | 272 | wall | 274 | wall | 276 | wall |
|---|---|---|---|---|---|---|---|
| ModLifts | 12.9 s | UnitWeights | 2.3 s | KLStrip | 4.1 s | SDSpacing | 2.4 s |
| LiftDigits | 2.1 s | UnitResidues | 2.0 s | KLCoefficient | 2.2 s | SDBands | 2.5 s |
| DigitTests | 3.1 s | UnitClasses | 2.0 s | KLTelescope | 2.4 s | SDDiscrete | 2.2 s |
| BadChildren | 2.1 s | UnitDepth | 2.2 s | KLDiscrete | 2.2 s | SDMean | 6.5 s |
| RootFailures | 2.4 s | UnitUnbounded | 2.2 s | KLEquality | 2.7 s | SDVariation | 2.4 s |
| EarlyMass | 2.6 s | Check272 | 2.0 s | KLMean | 2.3 s | SDTest | 2.7 s |
| MassRange | 2.6 s | | | KLGrid | 2.4 s | SDGrid | 3.0 s |
| FirstEstimate | 2.1 s | | | Check274 | 2.2 s | Check276 | 2.2 s |
| Check270 | 2.0 s | | | | | | |

## Hashes (sha256)

Sources: `eventeo/local-sha.txt` (27 lines). Check files: Check270 84345ec5…8a15, Check272 6d74e743…68e6, Check274 74258abd…2cee, Check276 4bd1b5a8…ec6c.

| folder | NOTES | reproduce | check.py |
|---|---|---|---|
| initial-mass | cadbe20f…e6bd | 8f3da726…b24c | c887b4b3…13ea |
| unit-count | 11cdfea1…0004 | 50bf9765…785b | b80b40cc…0644 |
| first-derivative | 81e1194b…8cd8 | 5722d41e…6049 | ff9fe372…a9d |
| second-derivative | 995c9502…3049 | 695ce22f…0725 | 27b7de81…80ca |

The statements below drop `Lumen.` and the instance arguments `[NeZero p] [NeZero R]`, and some lines are joined. The verbatim text is in the logs named in each section.

## 270 initial-mass (namespace Lumen.Start; 33 theorems, as in the notes)

Axioms:
- 28 theorems use [propext, Classical.choice, Quot.sound];
- `reduces` uses [propext];
- `residue`, `square`, `cube` and `low_lift` use [propext, Quot.sound].

Verbatim: `logs/Check270.log`, lines 4–217. Notation: H = `Nat.Prime p → 3 < p → p.Coprime R → (∀ i, R^i*v i ≡ 1 [MOD p^i])`; T i = `Tail.total p R v 2 i`; d₀ = `Initial.firstDepth p`.

```
def failure p R v i := 𝔼 a : Fin (p^(i-1)), bad (atDepth p R v i (2 + p*a)) i
   -- bad x i := if ¬ Law.legal x (2*i) then 1 else 0;  atDepth p R v i y := Adjacent.rootPath p R i 0 (v i) y
def loss p i := (↑i - 1) * (2*↑i + 3) / ↑p
def inverse p R i := ((↑(R^i) : ZMod (p^i))⁻¹).val
compatible : p.Coprime R → ∀ i, R^i * inverse p R i ≡ 1 [MOD p^i]
failures : H → 1 ≤ i → failure p R v i ≤ loss p i
early : H → 1 ≤ i → 4*i ≤ p → 1 - loss p i ≤ T i ∧ T i ≤ Real.exp (8*↑i^2/↑p)
first_estimate : H → 160 ≤ log p → 1 ≤ i → i ≤ d₀ →
  1 - 3*↑i^2/↑p ≤ T i ∧ T i ≤ 1 + Real.exp 1 * (8*↑i^2/↑p)
uniform {s} : H → 160 ≤ log p → 1 ≤ s → (d₀ ≤ s → T d₀ - 1/(4*↑p) ≤ T s) → 1 - 3*↑d₀^2/↑p ≤ T s
bounds {s} : 160 ≤ log p → 1 - 3*↑d₀^2/↑p ≤ T s → 5/8 ≤ T s ∧ 1 - 12*Real.exp (-(log p/5)) ≤ T s
fixed {s} : Nat.Prime p → 3 < p → p.Coprime R → (∀ i, R^i*v i ≡ 1 [MOD p^i]) → R^2 ≤ p^15 →
  Taylor.coeff 800 4 ≤ log p/100 → 1 ≤ s → 8*s ≤ p*R → 5/8 ≤ T s ∧ 1 - 12*Real.exp (-(log p/5)) ≤ T s
growing {s a} : the same with R ≤ p^a and Taylor.coeff (Family.block a) 4 ≤ log p/100 in place of the row
```

In ordinary mathematics (b = pR, ν_i1 = T i, a₀ = 2):
- **failure_i:** the fraction, among the p^{i−1} roots y = 2 + pa (0 ≤ a < p^{i−1}), whose path at depth i (inverse v_i) has a zero or a repeat among its first 2i letters. The cap is not applied.
- **loss** = (i−1)(2i+3)/p.
- **failures:** failure_i ≤ (i−1)(2i+3)/p for i ≥ 1.
- **early:** for 1 ≤ i and 4i ≤ p, 1 − (i−1)(2i+3)/p ≤ ν_i1 ≤ e^{8i²/p}.
- **first_estimate:** for log p ≥ 160 and 1 ≤ i ≤ d₀ = ⌈e^{2 log p/5}⌉, 1 − 3i²/p ≤ ν_i1 ≤ 1 + 8e·i²/p.
- **uniform:** for s ≥ 1, if ν_s1 ≥ ν_{d₀}1 − 1/(4p) whenever d₀ ≤ s, then ν_s1 ≥ 1 − 3d₀²/p.
- **bounds:** log p ≥ 160 and ν_s1 ≥ 1 − 3d₀²/p give ν_s1 ≥ 5/8 and ν_s1 ≥ 1 − 12e^{−log p/5}.
- **fixed:** for every s ≥ 1 with 8s ≤ b, ν_s1 ≥ 5/8 and ν_s1 ≥ 1 − 12p^{−1/5}. The hypotheses, every one as printed:
  - p prime and 3 < p;
  - R > 0 (instance) and coprime to p;
  - R^i·v_i ≡ 1 mod p^i at every i;
  - R² ≤ p^15;
  - 100·coeff(800, 4) ≤ log p;
  - 1 ≤ s and 8s ≤ pR.
- **growing:** the same with R ≤ p^a and 100·coeff(block a, 4) ≤ log p.
- **inverse:** the least residue of (R^i)^{−1} mod p^i.
- **compatible:** gcd(p, R) = 1 gives R^i·inverse ≡ 1 mod p^i for every i.

Other declarations:
- Definitions: `liftRoot` (y + p^l·t), `child`, `lowPart`, `forbidden`.
- Lifts: `reduces`, `residue`, `slopes` (2, 4, 12, 8 are units for p > 3), `square` and `cube` (increments p^l·4t and p^l·12t mod p^{l+1}), `cancel`, `cross` (the cross equality forces t = u).
- Digits: `low_lift`, `prefix_lift` (all 2l old letters agree), `new_digit`, `first_pair` (depth 1 is legal), `injective_digit`, `diagonal` (at most one lift).
- Counting: `outside`, `extend`, `old_hit` (at most m+1 lifts), `rejected` (at most 4l+3 illegal lifts of a legal parent).
- Sums: `conditional`, `split_root`, `increment`.
- Weights: `uncapped`, `unit_weight` (mass at least 1 on legal paths when 4d ≤ p).
- Thresholds: `threshold` (the coefficient condition gives log p ≥ 160), `room` ((i−1)(2i+3)/p + 1/(4p) ≤ 3d²/p), `exp_upper` (e^x ≤ 1 + ex on [0, 1]).

Against the notes: no difference. The explicit hypothesis 3 < p is the notes' "p > 3"; given the coefficient condition it is redundant.

## 272 unit-count (namespace Lumen.UnitCount; 20 theorems, as in the notes)

Axioms:
- 18 theorems use [propext, Classical.choice, Quot.sound];
- `recover` uses [propext];
- `same_word` uses [propext, Quot.sound].

Verbatim: `logs/Check272.log`, lines 4–129.

```
def letter b z j := z^(if j%2 = 0 then 2 else 3) / b^(j/2) % b
def good p R s η := p.Coprime η ∧ ∀ j < 2*s, letter (p*R) (R^s*η) j ≠ 0 ∧
                    ∀ k < j, letter (p*R) (R^s*η) k ≠ letter (p*R) (R^s*η) j
def classes p R s := (range (p^s)).filter (good p R s)
def eta p s c a := c*(2 + p*a) % p^s                       -- a : Fin (p^(s-1))
def sample p R s c a := Adjacent.rootPath p R s 0 c (2 + p*a)
def clean p R s c := {a | Law.legal (sample p R s c a) (2*s)}
def depth b := (b+3)/5/2
clean_count (p R s v) : 5/8 ≤ Tail.total p R v 2 s → 5*p^(s-1) ≤ 8*(4^s * #(clean p R s (v s)))
actual : p.Coprime R → R^s*c ≡ 1 [MOD p^s] → ∀ a, j < 2*s →
  ↑(sample p R s c a j) = letter (p*R) (R^s * eta p s c a) j
extract : Nat.Prime p → 3 < p → p.Coprime R → 1 ≤ s → ∀ v, R^s*v s ≡ 1 [MOD p^s] →
  5/8 ≤ Tail.total p R v 2 s → 5*p^(s-1) ≤ 8*(4^s * #(classes p R s))
fixed_count : Nat.Prime p → p.Coprime R → R^2 ≤ p^15 → Taylor.coeff 800 4 ≤ log p/100 →
  1 ≤ s → 8*s ≤ p*R → 5*p^(s-1) ≤ 8*(4^s * #(classes p R s))
growing_count {a} : the same with R ≤ p^a and Taylor.coeff (Family.block a) 4 ≤ log p/100
y0 : Nat.Prime p → p.Coprime R → R^2 ≤ p^15 → Taylor.coeff 800 4 ≤ log p/100 →
  let s := depth (p*R); 5*p^(s-1) ≤ 8*(4^s * #(classes p R s)) ∧
  ↑p^(s-1)/(2*9^s) ≤ ↑#(classes p R s) ∧ ∃ η < p^s, good p R s η
original_range : Nat.Prime p → p.Coprime R → p^6 ≤ R → R ≤ p^7 → Taylor.coeff 800 4 ≤ log p/100 →
  let s := depth (p*R); p^6 < p*R ∧ ↑p^(s-1)/(2*9^s) ≤ ↑#(classes p R s)
unbounded (B) : ∃ p R, Nat.Prime p ∧ p.Coprime R ∧ B < p ∧ B < p*R ∧ p^6 ≤ R ∧ R ≤ p^7 ∧ p^6 < p*R ∧
  let s := depth (p*R); 5*p^(s-1) ≤ 8*(4^s * #(classes p R s)) ∧ ∃ η < p^s, good p R s η
```

In ordinary mathematics (b = pR, G_s = classes):
- **letter_j(z):** the digit of z^e in base b at position ⌊j/2⌋, with e = 2 for even j and e = 3 for odd j.
- **good(η):** p ∤ η, and the 2s letters of R^s·η (the s lowest digits of (R^sη)² and of (R^sη)³, interleaved square first) are nonzero and pairwise distinct across both words.
- **G_s:** the good η in [0, p^s).
- **eta(a):** c(2+pa) mod p^s.
- **sample:** the depth-s path of the root 2 + pa.
- **clean:** the indices a < p^{s−1} with a legal path through 2s letters.
- **depth(b):** ⌊⌊(b+3)/5⌋/2⌋.
- **clean_count:** ν_s1 ≥ 5/8 implies 5p^{s−1} ≤ 8·4^s·|clean|. The denominator is p^{s−1}; the weight is at most 4^s on every path.
- **actual:** each of the 2s letters of the path is the letter of R^s·eta(a).
- **extract:** with ν_s1 ≥ 5/8 and v_s an inverse: 5p^{s−1} ≤ 8·4^s·|G_s|.
- **fixed_count:** the same count for every 1 ≤ s with 8s ≤ b, given p prime, R > 0 coprime, R² ≤ p^15 and 100·coeff(800, 4) ≤ log p. No hypothesis 3 < p: it is derived.
- **growing_count:** the same with R ≤ p^a and n = block a.
- **y0:** at s = depth(b), under the fixed row's hypotheses only: the count, |G_s| ≥ p^{s−1}/(2·9^s), and a good η < p^s.
- **original_range:** for p^6 ≤ R ≤ p^7 under the same row: p^6 < b and |G_s| ≥ p^{s−1}/(2·9^s) at s = depth(b).
- **unbounded:** for every B there are a prime p and an R coprime to p with p > B, b > B, p^6 ≤ R ≤ p^7, and p^6 < b. At s = depth(b) the count holds and some good η < p^s exists.

Other declarations:
- `all_bins`: the bin counts sum to n.
- `bin_bound`: weight ≤ 2^j.
- `path_bound`: mass through 2s letters ≤ 4^s.
- `recover`: R^s·eta ≡ 2 + pa mod p^s.
- `unit`, `distinct` (eta is injective).
- `same_word`: the path word ≡ (R^s·eta)^k mod b^s.
- `valid`, `large` (log p ≥ 160 gives p ≥ 8), `floors` (b ≥ 8 gives s ≥ 1 and 8s ≤ b), `witness`, `written`.

Against the notes: no difference. `original_range` gives only p^6 < b and the real bound, as the notes say ("specialises the latter").

## 274 first-derivative (namespace Lumen.KL; 37 theorems, as in the notes)

Axioms: all 37 theorems use [propext, Classical.choice, Quot.sound].

Verbatim: `logs/Check274.log`, lines 4–187.

```
def Inside δ x := δ ≤ x ∧ x ≤ 1 - δ        def q x := cos (π*x) / sin (π*x)
def bound δ := 2*edge δ + q δ   -- edge δ := 1/(2*sin (π*δ))
def wave x := Complex.exp (↑(2*π*x) * I)      def step f a j := f (j+1) - f j - ↑a
first_difference {δ n f a} : 0 < δ → δ ≤ 1/2 →
  (∀ j, j+1 < n → ↑a + δ ≤ f (j+1) - f j ∧ f (j+1) - f j ≤ ↑a + 1 - δ) →
  ((∀ j, j+2 < n → f (j+1) - f j ≤ f (j+2) - f (j+1)) ∨ (∀ j, j+2 < n → f (j+2) - f (j+1) ≤ f (j+1) - f j)) →
  ‖∑ j ∈ range n, wave (f j)‖ ≤ q (δ/2) ∧ q (δ/2) ≤ 2/(π*δ)
def between r h n := Set.Ioo r (point r h (n-1))     -- point r h j := r + j*h
first_derivative {δ n r h F g a} : 0 < δ → δ ≤ 1/2 → 0 < h → ContinuousOn F (Icc r (point r h (n-1))) →
  (∀ t ∈ between r h n, HasDerivAt F (g t) t) → (∀ t ∈ between r h n, ↑a + δ ≤ h*g t ∧ h*g t ≤ ↑a + 1 - δ) →
  (MonotoneOn g (between r h n) ∨ AntitoneOn g (between r h n)) →
  ‖∑ j ∈ range n, wave (F (point r h j))‖ ≤ q (δ/2) ∧ q (δ/2) ≤ 2/(π*δ)
def spanGrid k ξ N n := Set.Ioo ((↑k+ξ)/N) ((↑k + ↑(n-1) + ξ)/N)
def phase R u v t := R*(↑u*t^2 + ↑v*t^3)        -- speed R u v t := R*(2u t+3v t²); bend u v t := 2u+6v t
shifted_grid {δ n R N ξ u v a k} : 0 < δ → δ ≤ 1/2 → 0 ≤ R → 0 < N →
  (∀ t ∈ spanGrid k ξ N n, ↑a + δ ≤ R/N*(2*↑u*t + 3*↑v*t^2) ∧ R/N*(2*↑u*t + 3*↑v*t^2) ≤ ↑a + 1 - δ) →
  ((∀ t ∈ spanGrid k ξ N n, 0 ≤ bend u v t) ∨ (∀ t ∈ spanGrid k ξ N n, bend u v t ≤ 0)) →
  ‖∑ j ∈ range n, wave (phase R u v ((↑k + ↑j + ξ)/N))‖ ≤ 2/(π*δ)
def turn m δ j := if j ≤ m then ↑j*δ else ↑m*δ + (↑j - ↑m)*(1 - δ)
sharp {δ m} : 1 ≤ m → 0 < δ → δ ≤ 1/2 → (2*↑m + 1)*δ = 1 →
  ‖∑ j ∈ range (2*m+1), wave (turn m δ j)‖ = q (δ/2)
```

In ordinary mathematics (e(t) = e^{2πit}, sums unnormalised):
- **Inside δ x:** δ ≤ x ≤ 1−δ.
- **q(x)** = cot(πx).
- **bound δ** = 1/sin(πδ) + cot(πδ), which equals q(δ/2) (`bound_half`).
- **wave** = e(x).
- **step:** the increment f_{j+1} − f_j − a.
- **first_difference:** suppose every difference f_{j+1} − f_j with j+1 < n lies in one strip [a+δ, a+1−δ], and the differences are monotone, compared for j+2 < n, in either direction. Then |Σ_{j<n} e(f_j)| ≤ cot(πδ/2) ≤ 2/(πδ), for 0 < δ ≤ 1/2.
- **between:** the open interval (r, r + (n−1)h).
- **first_derivative:** take samples F(r+jh) with h > 0, F continuous on [r, r+(n−1)h], F′ = g on the open span, g monotone there, and h·g in the strip. Then the same bound holds.
- **spanGrid:** the open interval ((k+ξ)/N, (k+n−1+ξ)/N). Here n−1 is natural subtraction, so the interval is empty for n ≤ 1.
- **phase:** F(t) = R(ut² + vt³).
- **shifted_grid:** for R ≥ 0, N > 0 and t_j = (k+j+ξ)/N, suppose (R/N)(2ut + 3vt²) is in the strip on the open span and 2u + 6vt has one sign there. Then |Σ e(F(t_j))| ≤ 2/(πδ).
- **turn:** m increments δ, then increments 1−δ.
- **sharp:** for m ≥ 1 and (2m+1)δ = 1 (so 0 < δ ≤ 1/2), the 2m+1 terms have |Σ| exactly cot(πδ/2).

Other declarations:
- Strip lemmas: `angles`, `sine_pos`, `reflected`, `anti` (q is decreasing on the strip), `q_range`, `sine_floor`, `endpoints`, `strip_self`, `at_least_one` (bound ≥ 1), `explicit` (bound ≤ 2/(πδ)).
- Coefficients: `coeff` (w = (1 + i·q)/2), `unit_wave`, `wave_add`, `wave_int`, `half_turn`, `lengths` (|w| = |w−1| = 1/(2 sin πx)), `chord`, `distance`.
- Summation by parts: `telescope` (exact, with n+2 points), `change_sum` (≤ q(δ)), `estimate`.
- `pair`.
- `discrete`: the same as `first_difference`, with `bound δ`.
- Equality family: `increments`, `admissible`, `wave_at_turn`, `combine`.
- Derivative form: `gap`, `sample_slope` (a mean-value point inside its own step and inside the open span).
- Grid: `phase_deriv`, `speed_diff`, `speed_order`, `on_grid`.

Against the notes: no difference. `admissible` is stated in Lean for every m and every δ ≤ 1/2, which is more general than the notes' "m ≥ 1, δ = 1/(2m+1)". `sharp` carries the notes' hypotheses exactly.

## 276 second-derivative (namespace Lumen.Second; 24 theorems, as in the notes)

Axioms: all 24 theorems use [propext, Classical.choice, Quot.sound].

Verbatim: `logs/Check276.log`, lines 4–164. KL = `Lumen.KL`; inc f j := f (j+1) − f j.

```
def Gaps n μ d := (∀ j, j+1 < n → μ ≤ d (j+1) - d j) ∨ (∀ j, j+1 < n → μ ≤ d j - d (j+1))
def Span n V d := ∀ i < n, ∀ j < n, d i - d j ≤ V
discrete {n μ V f} : 0 < μ → μ ≤ 1/4 → 0 ≤ V → Gaps (n-1) μ (inc f) → Span (n-1) V (inc f) →
  ‖∑ j ∈ range n, KL.wave (f j)‖ ≤ 1 + (V+2)*(4/√μ)
variation {n μ V r F g h} : 0 < μ → μ ≤ 1/4 → 0 ≤ V → ContinuousOn F (Icc r (KL.point r 1 (n-1))) →
  (∀ t ∈ KL.between r 1 n, HasDerivAt F (g t) t) → (∀ t ∈ KL.between r 1 n, HasDerivAt g (h t) t) →
  (∀ t ∈ KL.between r 1 n, μ ≤ |h t|) → (∀ x ∈ KL.between r 1 n, ∀ y ∈ KL.between r 1 n, g x - g y ≤ V) →
  ‖∑ j ∈ range n, KL.wave (F (KL.point r 1 j))‖ ≤ 1 + (V+2)*(4/√μ)
small_span : as variation with V := 1 and conclusion ≤ 13/√μ (no hypothesis 0 ≤ V)
second_derivative {n μ r F g h C M} : 0 < μ → 1 ≤ C → 1 ≤ M → ↑(n-1) ≤ M → ContinuousOn F (Icc r (KL.point r 1 (n-1))) →
  (∀ t ∈ KL.between r 1 n, HasDerivAt F (g t) t) → (∀ t ∈ KL.between r 1 n, HasDerivAt g (h t) t) →
  (∀ t ∈ KL.between r 1 n, μ ≤ |h t|) → (∀ t ∈ KL.between r 1 n, |h t| ≤ C*μ) →
  ‖∑ j ∈ range n, KL.wave (F (KL.point r 1 j))‖ ≤ 4*C*M*√μ + 9/√μ
grid_sum {n R N ξ B U w u v k} : 0 < R → 0 < N → 0 < B → R*B/N^2 ≤ 1/4 → ↑(n-1)/N ≤ w → R/N*w*U ≤ 1 →
  (∀ t ∈ KL.spanGrid k ξ N n, B ≤ |KL.bend u v t|) → (∀ t ∈ KL.spanGrid k ξ N n, |KL.bend u v t| ≤ U) →
  ‖∑ j ∈ range n, KL.wave (KL.phase R u v ((↑k + ↑j + ξ)/N))‖ ≤ 13*N/√(R*B)
```

In ordinary mathematics (m = max(n−1, 0), d_j = f_{j+1} − f_j):
- **Gaps(n, μ, d):** consecutive values of d differ by at least μ in one fixed direction, for j+1 < n.
- **Span(n, V, d):** d_i − d_j ≤ V for all i, j < n.
- **discrete:** for 0 < μ ≤ 1/4 and V ≥ 0, suppose the m increments satisfy Gaps (second differences at least μ in one direction, for j+1 < m) and Span V. Then |Σ_{j<n} e(f_j)| ≤ 1 + 4(V+2)/√μ.
- **variation:** the same bound for f_j = F(r+j), where F is continuous on [r, r+m], F′ = g and g′ = h on (r, r+m), |h| ≥ μ there, and g(x) − g(y) ≤ V there.
- **small_span:** with V = 1 the bound is 13/√μ.
- **second_derivative:** for any μ > 0, C ≥ 1, and M ≥ max(1, m), with μ ≤ |h| ≤ Cμ on the open span: |Σ| ≤ 4CM√μ + 9/√μ.
- **grid_sum:** for R, N, B > 0 and t_j = (k+j+ξ)/N, suppose B ≤ |2u + 6vt| ≤ U on the open span of the samples, RB/N² ≤ 1/4, m/N ≤ w and (R/N)wU ≤ 1. Then |Σ e(R(ut_j² + vt_j³))| ≤ 13N/√(RB).

Other declarations:
- Definitions: `inc`, `Rising`, `fibre` (indices j < n with ⌊d_j⌋ = a), `grid` ((x+ξ)/N).
- Spacing: `across`, `ordered`, `separated`, `hull`, `narrow` (≤ 1 + δ/μ terms in a window of width δ), `simple` (|Σ| ≤ #terms).
- Bands: `middle` (≤ 1/δ, through `KL.first_difference`), `band` (≤ 4/δ per fibre).
- Floors and charging: `floors` (at most V+2 floors attained), `charged`.
- Mean values: `fixed_sign` (Darboux), `secant`, `step_value` (the second difference equals h(t) at one interior t).
- Derivative hypotheses: `derivative_gaps`, `derivative_span` (via `KL.sample_slope`), `diameter` (g(x) − g(y) ≤ M·Cμ).
- Grid: `speed_deriv`, `grid_mem`, `speed_range` (speed difference ≤ 1).

Uses of 274: `KL.wave`, `unit_wave`, `first_difference` (in `middle`), `point`, `between`, `gap`, `sample_slope`, `phase`, `speed`, `bend`, `speed_diff`, `phase_deriv`, `spanGrid`.

Against the notes: no difference. The index ranges of `Gaps (n−1)` and `Span (n−1)` are the notes' "j+1 < m" and "i, j < m".

## Files

`logs/` holds 31 logs: the 27 modules and 4 check files. `eventeo/` holds Check270.lean, Check272.lean, Check274.lean, Check276.lean, local-sha.txt and remote-sha.txt (27 lines each).

eventeo: the hold file was removed and `off_if_idle.sh` ran at 12:02:33 UTC ("powering off").
