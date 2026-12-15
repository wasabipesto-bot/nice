# PR 52 (`contrib/lumen/mixed-bridge/`, issue 51): check by referee A

Read in the public working copy at `70e1f60` (`PROOF.md`, `NOTES.md`, `Local.lean` sha256 `d433371a…db65f0`,
`Reflection.lean` sha256 `a6edd090…1b26e4`; `finite.cpp` and `audit.py` read only to understand the format).
Working files: `contrib-checks/pr52/A/` (`FIRST.md`, `digits.py`, `centres.py` + `centres.out` (exact test of the even-modulus centre progressions and the pair identity, 1,952 cases, 0 failures), `ends52.c`, `local.py` + `local.out`,
`cmp_lean.py` + `cmp_lean.out`, `consts.py` + `consts.out`, `runs.txt`). Runs on eventeo in
`~/research/contrib-check-pr52-a/` (one niced process, `ulimit -v 2000000`; Lean in `lean/`). No contributed
script was run; my programs were written from XII5 Lemmas 1–2 and from the text, and `ends52.c` is adapted from our
own referee program `contrib-checks/pr48/A/ends.c`, not from `finite.cpp`. I did not read `pr52/B/` or `CHECK-B.md`.

## Verdict

- **Written part (j ≥ 19): PROVED AS STATED**, conditional on the cited inputs ([C12] reduction of XII2 §0;
  XII5 Lemmas 1–9; XII8 Lemmas 1–3), used with the hypotheses they state (this report re-checks the uses that differ
  from pull request 50: even centre moduli, Lemma 9 with divisor K/d, the second pass with a different square).
  No gap found; two minor slips (below), neither affecting a conclusion.
- **Computed part: PROVED AS STATED for j = 14 and j = 15** (my own program, every window certified, counts equal to
  the contribution's); **j = 16, 17, 18 not confirmed here** (run still going at hand-back, see below).
- **Lean: compiled, exit 0** for both contributed files (standard axioms only); they prove the auxiliary statements
  the notes describe, not the theorem.

**Statement that may be recorded.** For m = b − 1 = 4·3^j with j ≥ 14 there is no nice number whose base-b digit
string is two runs [a]^u[c]^v (u, v ≥ 1, a ≠ c): written for j ≥ 19 (every base-dependent inequality evaluated at
m₀ = 4·3^19 and monotone in m), and for 14 ≤ j ≤ 18 by an exhaustive check that every digit x with gcd(x², m) ∈ {1, 4}
has both ends below E = ⌈.0888m⌉ and every odd x with 3 ‖ x has its high end below E (square periods bound the rest).
It uses neither the exact run nor pull request 50 (only its method; 4·3^14 = 19,131,876 > 1.6·10⁷ anyway).
Nothing for j ≤ 13, nothing for other rows.

## Binding inequality at j = 19 (what changed from pull request 50)

Pull request 50 needed j ≥ 29 because after the large displacement it re-entered the short test with
|t_new| ≤ 2BD²d|t| and the off-grid |t| < 1.1·10⁷ (7.1·36²·2592·B·1.1·10⁷ ≤ m). This contribution removes the large
displacement altogether: (i) on the first pass the square window is the tested one, so its gcd g with K = dD is known
and XII5 Lemma 9 bounds the mass of each nested 3-subgroup; with the telescoping sum the off-grid frequencies are
forced to |U| < .0642 (I, II) / .0214 (III) instead of ~.0014, so r < 243 / 2187 and the off-grid relation has
|t| < 971 … 23,200 rather than 10⁷; (ii) even centre moduli (M = 2·odd or 4·odd with t ≡ 2 mod 4, H odd) remove the
D² = 36² factor from the even-r rows (D = 9 or 1 instead); (iii) the grid relation (q ≤ 430, |t| < 2700) is then used
to suppress every off-grid frequency on a second pass, which can use the longer run's square.

All size conditions, recomputed exactly (`consts.out`, lhs/rhs):

| condition | j = 19 | j = 18 |
|---|---|---|
| §4, d = 4: 8·520000·292 < .3m (θ ≥ 1/(5q) off the subgroup) | **0.8709** | 2.613 |
| §4, d = 1: 2·354294·1630 < .3m | 0.8281 | 2.484 |
| §3 grid short test d = 27: 7.1·27·2700·430·4² ≤ m | 0.7660 | 2.298 |
| §4 III: 54·39366·340 < .25m | 0.6219 | 1.866 |
| §3 translation → short test, odd r: 7.1·27·8·(216B·6900) ≤ m | 0.4916 | 1.475 |
| §3 translation → short test, even r: 7.1·27·8·(54B·23200) ≤ m | 0.4133 | 1.240 |
| §3 off-grid short tests d = 1 (D = 36 / 9), d = 4 (D = 9) | 0.311 / 0.262 / 0.311 | 0.934 / 0.785 / 0.934 |
| §4 III inactive: 215·2700·4·430 ≤ m | 0.2148 | 0.644 |
| room for translation: m/108 + 2m/27 + 2qD ≤ .0888m − 6 (m-independent) | 0.9392 | 0.9407 |

The tightest m-dependent inequality as written is **8·520000·292 < .3·m₀** (d = 4, §4), ratio 0.8709 (margin 12.9 %),
which fails at j = 18 by a factor 2.61; it is loose as written (for d = 4, r | m/4 = 3^j and r < 520000 give
r ≤ 3^11, ratio 0.30), so the effectively binding one is d = 1, **2·354294·1630 < .3m₀**, ratio 0.8281 (margin
17 %). The contribution's notes name the translation step (0.49 at j = 19, 1.47 at j = 18) as the reason j = 18 is
computed; that is true but it is not the tightest: at j = 18 five of the written conditions fail. Either way j ≥ 19
is genuinely needed by this route and every condition holds at m₀ and for all larger m (each is lhs constant ≤ c·m,
or B = 1 + 1/m decreasing).

## Step-by-step reading

**§1.** Low and high square formulas = XII5 Lemma 1(a, b) (N_p for the low end is Lemma 1's N_k with k = p); the
cube form (1) with W = 0, η = 1 for ends and η = −1, d | W·d for the designated interior segments is the same as in
pull request 50 (checked there by three referees, including a real-base test of the segments); unchanged here.
T/m bounds: T = ⌊(⌈αm⌉ − 5)/2⌋ ≥ αm/2 − 3, so .06499, .03499, .04439 and S/m ≥ .04999 hold for m ≥ 3·10⁵. ✓

**§2.** The centre condition (2) and its progression: for M odd, 2t is a unit (3 ∤ t); for M = 2·odd and t even the
condition is automatic mod 2; for M = 4·odd, t ≡ 2 (mod 4), H odd: t(2z − 1) ≡ 2 and 2ηH ≡ 2 (mod 4), W·q·2 ≡ 0
(q even), so the sum is ≡ 0 (mod 4) for every z; the rest is a power of 3. ✓ The short test, its remainder
−(Dτ/m)(3qD/2 − ηB) (mod 1/2) and the bounds 2ε ≤ · ≤ 1/4 from qD ≥ 4 and 4(3/2 + B/4) = 7 + 1/m < 7.1 are word for
word pull request 50 §2 (re-derived there by all three referees) and are formalised in `Reflection.lean`
(`reflection`, below). Translation: F(k + J) − F(k) ≡ 2ηZ (mod m) for 27J = 2m (Lean `translated` proves the
resulting bound (3) exactly as stated, |s| < 2(m+1)D·27|t|/m = 2BdD|t|). P | J is in fact automatic (Lean's `hb`
derives the centre condition at c + J). Each row's choice of D, M, P re-derived: d = 1 odd r: D = 36, M = m/36 odd;
d = 1 even r: D = 9, M = m/9 = 4·odd, P = m/36; d = 4: D = 9, M = m/36 odd; d = 27 odd r: D = 4, M = m/108;
even r: D = 1, M = m/27 = 4·odd, P = m/108; the second short test q = D = 2, M = m/54 = 2·odd with t₀ even. ✓

**§3.** Recomputed (`consts.out`): off-grid inversions r < 243 (|U| ≥ .0642) and r < 2187 (|U| ≥ .0214); mθ, 2mθ
bounds 969.9 < 971, 3262.3 < 3264, 6880.6 < 6900, 23143.4 < 23200; q = N or 2N with N < 2dr ✓; 3 | r ⇒ 3 ∤ N
(v₃(e₀) = v₃(X) = v₃(d)) ✓; t ≡ 2 (mod 4) for even r (N, Z odd, d odd) ✓; e₀ | d and r odd for d = 4 (v₂(X) ≥ 2 =
v₂(m)) ✓. **Lemma 9 use**: divisor D = K/d with K = 4·3^k (I, II) or 108·3^k (III), D | m/d ✓; the square step s has
gcd(s, K) = gcd(g, K) = g because g | K, and the first-pass square is the tested end (I, II-end, III) or the even end
(II-interior), whose g is 4, 1, 4, 9 respectively, always with g | d as Lemma 9's proof needs (Δ ≡ ±1 excluded when
g > 1). The square need not be of the same digit as the cube: Lemma 9's proof uses only the step's gcd. The bound
min(c_g N_k bK/m, b)/n₂ − 1/2 with n₂ ≥ S/2 and N_k ≤ 1 + (S − 1)g/K gives 2c_g(g + K/S)B − .5. ✓ Masses recomputed:
5.5261, 7.5010, 7.5261, 8.2057, 17.5618 (table 5.527, 7.501, 7.527, 8.206, 17.562) ✓; bounds outside:
.001372, .004115, .000792, max(.000155, √(m₀/4)/T = .000210), .002376 ✓ (the √(m/d)/T term decreases in m). The
subgroup criterion "3-part of r ≤ 3^k ⇔ m/K | h" re-derived for d = 1, 4 (m/K = 3^(j−k)) and d = 27
(m/K = 3^(j−k−3), v₃(r) = max(0, v₃ℓ − 3)) ✓. Telescoping is correct (a frequency first met in subgroup i has
|U| ≤ u_{i−1}; masses include grid terms, which only enlarges the bound); totals .42573 < .427, .49250 < .493,
.44137 < .45 with 2b/S ≤ 57.159, 45.055 ✓ (d = 4 uses the smaller S of II-interior, conservative for I).
Grid: |U| ≥ .001 / .00023 forced (.4925 + 7·.001 < .5 needs the strict off-grid bound: fine), relations
2mθ ≤ 1628.2 < 1630 (q ≤ 14), mθ ≤ 287.8 < 292 (q ≤ 7), 2mθ ≤ 2676.1 < 2700 (q ≤ 430) ✓; 3 ∤ q excluded by the
short test (ratios 0.045, 0.001, 0.766) ✓; gcd(q, t) = gcd(q, m) after dividing by gcd(q, H) ✓; v₃(t) = v₃(q)
since v₃(q) < v₃(m) and 3 ∤ Z ✓.

**§4.** (7) ✓ (NH/q + {0, 1/2} has denominator dividing 2q and is not integral since 3 | q, 3 ∤ NH). |U| < .0014
for r ≥ 520000 ((1 + r²/4T²)/√r ≤ 1/721, and √(m/d)/T ≤ .00042) and for r < 520000 with 3 ∤ N via θ ≥ 1/(5q) ✓.
Second-square budgets .0014·30.77 = .0431 < .044, .0014·40.01 = .0561 < .057 ✓. 2f(3/4) = .737540 < .738,
2f(3/2) = .090845 < .091 ✓. Test III: activity criterion (8) and its invariance under N ↦ NH ✓; inactive cost
3·10⁻⁸ ✓; 7.18 > 1/(3.14·.04439) = 7.1744 ✓; C(2) = .7071 < .708 ✓; tail constant Σ_{k≤10}k⁻² + 1/10 = 1.6498 < 1.65 ✓;
|t| = 340 gives .49709 < .5 ✓; off-grid .0042·45.1 = .18942 < .20 ✓ (r ≥ 3^10 ⇒ |U| ≤ 1/243 = .004115) ✓.

**§5.** Test I: Z = 2y³ ≡ ±2 (mod 9), t′ ≡ ±6 (mod 27) ✓; costs .2581 (|t′| ≥ 12) and .49002 (|t′| = 6; sine
numerators .94088 ≤ .945, .63771 ≤ .65 on T/m ∈ [.06499, .065)) ✓, margin .010. Test II d = 1: .49043 ✓. Mixed:
Z = y²(3z − 4y) ≡ −4y³ ≡ ±4 (mod 9), t′ ≡ ±12 (mod 27) ✓, d = 4 also when y is even (v₂(m) = 2) ✓, cost .49466
(margin .0053, the smallest of the proof) ✓. Digit sum: n² + n³ ≡ m(m+1)/2 ≡ 2·3^j (mod 4·3^j), so n²(n+1) ≡ 2
(mod 4) ✓. The case analysis giving w > .07m and the exclusion of 0, m, even multiples of 3, odd multiples of 9 ✓.

**§6.** w ≥ .0888m: m/5 − .0888m − m/9 = .0000889m > 4 ✓. Every Y_f divisible by 27 and the four Z values odd and
prime to 3 ✓. A ≡ C (mod 3): 2(C − 2A) − (2C − A) = −3A, so not both sums 9C(C − 2A), 9A(2C − A) can be divisible by
m; the one of them with 27 | σ, m ∤ σ gives period ≤ m/27 < w − 3 on actual positions of n² ✓. A ≢ C (mod 9):
3^j | n²(n+1), 3 | n ⇒ 27 | n; A ≡ C (mod 9) ⇒ 27 | 3AL ⇒ 9 | L, but 5L − m ∈ {1, 2, 3, 4} (5 ∤ m) ✓.
**The finite table, recomputed by my own code** (`local.py`, from (9) and the §3/§4 restrictions, floating point with
the closest value |A − .30| = 8.3·10⁻⁴ at (78, 84), far above rounding): **110 pairs, 176 residues mod 6561, 54 roots
mod 2187, 956 ordered pairs, 32 after (3C − 2A)A², 0 after (3A − 2C)C²** — all equal to the text. Compared with
`Local.lean` (`cmp_lean.out`): the 110 rows (q, |t|) are the same set as mine, the `allowed` bit set is exactly my
176 residues, and `roots` is exactly my list of 54. The residues depend only on A, C mod 2187 ✓ (re-derived).

## Computed part (j = 14 … 18)

What must be enumerated for the conclusion: every x with g = gcd(x², m) ∈ {1, 4} (x prime to 3; both ends) and every
odd x with 3 ‖ x (g = 9; high end only); the other x have g ≥ 36 (both ends ≤ m/36 + 4 < E), 0 and m have ends ≤ 2.
An end is certified below E when, among the digits forced by an end of length E (low: square positions 2 … E − 1 of
the b-adic x²/m², cube positions 0 … E − 1 of −x³/m³; high: square positions 2 … E − 3 of (x/m)², cube positions
3 … E − 4 of (x/m)³ — XII5 Lemma 2), two are equal. Then u + v ≤ (E − 1) + (m/9 + 4) < L = ⌈b/5⌉ (checked exactly for
j = 14 … 19; margin 1,698 at j = 14). The contribution's own low-end square range 2 … E − 3 is a subset of mine (sound).

My program (`ends52.c`): cube digits by limb arithmetic on R = x³b^k mod m³ (digit = A + [A + B + [B + C ≥ m] ≥ m],
derived from bR/m³ = R/m² + R/m³ < A + 2), square digits by inverting the progression modulo m/g, plus a
generation-stamped hash for repeated cube digits. Validation: digit formulas against exact b-adic expansion / long
division (`digits.py`, j = 2 … 5, 31,445 digits, 0 mismatches); fast certificate versus a direct full-set search
(`slow` mode) for every x at j = 5 … 9: 0 disagreements (outside the claim, j = 5, 6 have 2 and 1 uncertified high
ends of g = 9 digits, as expected for tiny m).

Results (eventeo, `out14.txt`, `out15.txt`):

| j | m | windows (g1 low+high, g4 low+high, g9 high) | uncertified | longest search | by cube repeat |
|---|---|---|---|---|---|
| 14 | 19,131,876 | 27,634,932 | **0** | 1,595,201 | 2,211 |
| 15 | 57,395,628 | 82,904,796 | **0** | 4,784,807 | 3,704 |

Window counts and longest searches equal the contribution's table exactly (13m/9 windows). **j = 14 and j = 15
re-run in full: confirmed.** j = 16, 17, 18 were still running at hand-back (sequential driver `run.sh`, PID 1316309,
in `~/research/contrib-check-pr52-a/`; outputs `out16.txt` … `out18.txt`, timing in `times.txt`, `ALLDONE` when
finished). Success = the summary line shows `fails=0 capped=0` and windows = 13m/9 (248,714,388; 746,143,164;
2,238,429,492). For j = 18 the hash cap is 0.7·2^27 ≈ 94·10⁶ cube digits while the contribution reports searches up
to 129·10⁶, so some j = 18 windows will likely be reported `CAP` (undecided, not failed) and need a re-run with a
larger table. Until read, j = 16 … 18 are unconfirmed here.

## Lean files

Scan of both files for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`,
`macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: **no hits** (only the `#print axioms` lines;
finite decisions use `decide +kernel`; `set_option maxRecDepth/maxHeartbeats` only). **Compiled** on eventeo in
`~/research/contrib-check-pr52-a/lean/` (Lean 4.36.0, Mathlib `fc4f59e` = the revision the notes name, packages
linked as in the pull request 46 scratch package, no `lake update`/`cache get`/`lake build`), one file at a time under
`flock`, in a systemd user scope with MemoryMax=7500M, MemorySwapMax=0, available memory 10–13 GB at each start:
`Reflection.lean` exit 0 (31 s), `Local.lean` exit 0 (24 s), my `AxCheck.lean` exit 0. Files byte-identical to the
contribution (sha256 above). Axioms: `reflection`, `translated`, `short_test`, `incompatible`, `obstruction`:
[propext, Classical.choice, Quot.sound]; `root_table`, `test`, `valid_table`: [propext]; `no_pair`,
`reduce_middle`: [propext, Quot.sound].

What they prove. `Reflection.reflection`: for integers with q·X = mζ + τ, the centre equation
D(τ(2c − 1) + 2(ηζ + qY)) = mL, η = ±1, D > 0, qD ≥ 4, m ≥ 10 and 7.1|τ|qD² ≤ m, the labels
⌊raw/(2m³)⌋ mod (m + 1) collide at c ± qD or at c ± 2qD; with raw/(2m³) = B·F(k) (Y = dW, C = 2m²·constant, checked)
this is §2's short test with τ = dt, ζ = dH — the same statement as the text, including the factor 7.1 and either
sign of η and τ. `Reflection.translated`: with 27J = 2m, qZ = mH + t, the d = 27 centre equation, 2ηZ = mR + s and
|s| ≤ m/2, if the i = 1 pairs at c and at c + J both miss then |s| < 2(m + 1)·27D|t|/m — exactly (3). They do not
prove that the centres exist inside the windows, the room conditions, or that the labels are the actual cube digits.
`Local.obstruction`: for integers a, c (= A, C), n, u, v with 3^19 | m, 3 ∤ a, 3 ∤ c, 1 ≤ 5(u + v) − m ≤ 4,
n ≡ 3(au + cv) (mod 27), 729 | n²(n + 1), the two square-period implications (27 | σ ⇒ m | σ for
σ = 9c(c − 2a) and 9a(2c − a)), and each of a³, c³, (3c − 2a)a², (3a − 2c)c² ≡ ±t·q⁻¹-type "reachable" from the
110 rows — False. Its hypotheses are exactly the inputs §6 uses (I checked each against the text: the digit-sum and
length congruences, the square periods, the table); the deduction of the table from (4)–(9), the period lemma, and
everything about digits are outside Lean. Auxiliary results only, not the theorem.

## Slips

1. `NOTES.md` names the translation step as why j = 18 is computed; at j = 18 five written conditions fail, the
   largest being §4's 8·520000·292 < .3m (factor 2.61). Cosmetic.
2. §4 "For r smaller, if d = 1 then r ≤ 354294 … For d = 4 the same bound .3 follows from 8·520000·292/m₀": true
   (0.261 < .3) but for d = 4 the sharper r ≤ 3^11 is available. Cosmetic.

## Not checked

- The cited lemmas (XII2 §0 [C12], XII5 Lemmas 1–9, XII8 Lemmas 1–3) beyond the uses listed above; the interior
  segment forms and the divisibility d | linear coefficient are taken from the three checks of pull request 50
  (identical segments, X₇, X₁, η = −1).
- No independent real-base test of the §3 phase claims at this row (the claims are algebraic and were tested on
  real bases in the pull request 50 checks).

## Rule breaches

- My first read printed the whole PROOF.md, so `FIRST.md` was written after the proof had been seen once (said there).

- The one-line entry in PLAN-2026-12-13.md "State" was refused by the harness; not done by another route.
