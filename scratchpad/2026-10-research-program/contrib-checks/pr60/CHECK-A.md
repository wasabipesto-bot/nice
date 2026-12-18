# PR 60 (`smooth-interior`, issue 59), referee A (written 2026-12-18 03:11 UTC)

Read at `3184abf`, `contrib/lumen/smooth-interior/` (PROOF.md, NOTES.md, Local.lean; bounds.py, sweep.py and tests.py read
only: not run, not copied). My files: `contrib-checks/pr60/A/` (`FIRST.md` before the proof; `src/` my programs; `out/`
their outputs). Computation on the M4 in `~/claude/contrib-check-pr60-a/`; the Lean compile on eventeo in
`~/research/contrib-check-pr60-a/lean/`.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW** (the gaps are small slips; no step fails).

## Recordable statement

Let b = m + 1, m = 2^i·3^j, i, j ≥ 3, m ≥ 10¹⁶, E = ⌈0.0888·m⌉. (1) If 1 ≤ x ≤ m − 1 and J(x) ≥ E or K(x) ≥ E (the ends
of [C12], XII2 §0), then x = 3y with gcd(y, m) = 1 and y³ ≡ ±1 (mod m/6) (at most 12 digits per base). (2) Base b has no
nice two-run number. Inputs: [C12]; XII5 Lemmas 1–9 (Lemma 9 used with the constant 2 in place of 3 for units, proved in
§2.1); XII15 Lemma B, Lemmas D–F, Propositions 1 and 2 at the bar 0.0888 (fixed trapezoids); XII16 Corollary 5(a) and
5(d) (never the false q·D = 2 form); the mixed-square period of XII8 §1 Lemma 2(c), re-derived here. Neither the exact
run nor pull request 58 is a premise (§4 says it adapts the method of `../three-dyadic` = PR 58, §7.1, but writes the
whole argument out; I re-derived every step of it).

## Gaps and slips (in order of seriousness; none changes the statement)

1. §2.1, "C(h) < .001 by monotonicity up to T": B_T(r) = (1 + r²/4T²)/√r is not monotone on [2²⁰, T) (it increases
   for r > 2T/√3). Filled: for r < T, B_T(r) ≤ 1/√r + r^{3/2}/(4T²) ≤ 2⁻¹⁰ + 1/(4√T) < 0.000977 + 10⁻⁷ < .001; for r ≥ T,
   A_T(r) = √r/T ≤ √m/T. The conclusion stands.
2. §2.1: "Q < 4r … Q ≤ 248" — r ≤ 61 gives Q ≤ 243; 248 is a harmless overestimate (the second pass covers up to 248).
3. §3: "q ≤ 1280" in the size test is not the bound that occurs (q = eQ ≤ 2·248 = 496, or ≤ 160 after the first pass);
   harmless (6·27·900·1280·27² = 1.36·10¹¹ ≤ 10¹⁶ either way).
4. §5 cites XII8 §1 Lemma 2(c) for the mixed square period. I re-derived it (below); the hypotheses actually needed are
   v + 3 ≤ k < min(2v, L) and m ∤ c(c − 2a), both as stated.

## What I derived and checked

**§1 (windows, case table).** Square digits in the windows are y ≡ A + l_p with l_p an AP of step s and period m/g
(XII5 Lemma 1, re-derived from b ≡ 1 + m mod m²): high end u ≤ m/g + 4 (forced square digits z₂+1…u−3, z₂ ≤ 1), low end
v ≤ m/g + 2. With E > m/12 + 4 this gives g ≤ 11. For m = 2^i3^j, g = 2^min(2v₂(x), i)·3^min(2v₃(x), j), so g ∈ {1, 4, 9}
always and g = 8 exactly when i = 3 and 4 | x; d = gcd(x³, m) = 1, 8, 8, 27 respectively. The table is exact.
Digit formulas: my all-digit program `src/ends.c` (modular long division, no contributed formula) agrees with Python
big-integer b-adic expansions at m = 120, 216, 432, 648, 864 on every digit, both ends, z₂, z₃ (`src/validate_ends.py`;
0 mismatches). `src/realm.py` additionally re-verifies every certificate below by direct `pow` digits.

**§2.1 (units).** The two-residue count is correct: for fixed i the differences Δ = a_i − a_i′ lie in (a_i − m, a_i], an
interval of length m; Δ + vD = +1 needs Δ > m/2 and −1 needs Δ < −m/2, and the interval cannot contain both; so at most
two residues of i′ mod D (s a unit), giving c_g = 2 in XII5 Lemma 9 (same for the b_j). Recomputed (`src/ledger.py`,
`out/ledger_1e16.txt`): 2b/T = 45.06 < 45.1; mass at r | D, D = gcd(m, 2²⁰3¹²), ≤ 4(1 + D/T)b/m − 1/2 = 3.505 < 3.51;
3.51·.128 + 45.1·.001 + 8/b³ = .4944 < .5 (with my sharper far bound .4926); B_T(62) = .1270 < .128 so r ≤ 61; mθ ≤ 437.6
< 450; |QX − mA| ≤ 900; QX ≢ 0 (m ∤ Q). So (1) holds with Q ≤ 243, U ≤ 900 for units.

**§2.2–2.3 (passes).** I checked each adaptation of XII15 Propositions 1 and 2 to the bar .0888 against their proofs:
ι = .088799 < α − 5/M keeps U's support inside the address arc of Lemma B(d) at any E ≥ αm; the plateau of P is enlarged by 2g/M ≥ 2/b
(Corollary A needs half-plateau ≥ |t|/2 + 1/b); e₁ = m/(κT) ≤ 1/(κs₀) with T ≥ (αm − 6)/2 ≥ .04439m; in pass 2,
α₁ = α − 2ρ − 9/m is below the true (E − 7)/m − 2ρ, and v₀′ = (1 − α₁U₋)₊/(2Q₋) + U₊/(2M) dominates t̄ on each
rectangle (the "any t̄′ ≥ t̄" clause of Proposition 2); T₂ ≥ m·min(ν/U₊, ρ/Q₊) − 1; Err decreases and w − p is fixed as m
grows, so evaluation at M = 10¹⁶ with Q₊ suffices; m ≥ Q²max(d, g⁴/d) and m > dQ₁ trivially. τ = g·t since g | X.
Recomputed every line with my own code (double precision, 200,000-term sums plus XII15's integral tails, upward safety
factor; margins ≥ 10⁻³ absolute against rounding ≪ 10⁻¹²): **all 26 lines hold at 10¹⁶** and my values match the
contribution's (pass 1: g = 4: .003987 vs error .002220; g = 8: .007974 vs .001439; g = 9: .008970 vs .001762).
**Binding line** (relative): pass 2, g = 4, Q 3…5, U 6…11: left .017878, error ≤ .015804 (contribution: ≤ .016566),
margin .00207 (13 %); next: g = 1, Q 80…248 (26 %), g = 1, Q 16…39 (34 %). With the same parameters the ledger
**fails below about m ≈ 10^15.85 (≈ 7·10¹⁵)** (grid `out/ledger_grid.txt`, 40,000-term sums: fails at 10^15.80, holds at
10^15.85; below 10^15.6 the g = 1, Q 80…248 line binds). The box left after both passes is exactly the one encoded in
`admissible` (g = 1: Q ≤ 5, U ≤ 11 or Q 6…11, U ≤ 5; g = 4, 9: Q ≤ 2, U ≤ 11, Q 3…5, U ≤ 5, Q 6…11, U ≤ 2; g = 8:
Q ≤ 5, U ≤ 11, Q 6…11, U ≤ 2).
**What pays for 10¹⁶ at .0888 (vs XII15's 2·10¹⁷ for units at 1/10):** (i) c_g = 2 together with the fact that every
divisor of m is 2^a3^b, so one subgroup D = gcd(m, 2²⁰3¹²) carries all r < 2²⁰ (mass 3.5 instead of 5.5), which keeps
the unit box at Q ≤ 243, U ≤ 900; (ii) the arithmetic of 2^i3^j in §3 (gcd(t, 216) = gcd(q, 216) and the D = 27 / D = 3
/ D = 24 reflections) removes almost all small (Q, U) without XII15's two-dimensional step and 𝔈(m) reduction; (iii) the
finite interval certificates of §4 for the three surviving unit/g = 4 shapes.

**§3 (arithmetic, reflections).** (2) qy³ = mA + t from QX = g(mA + t) is right (X = e³y³, g = e²; g = 8: 8Qy³ = mA + t).
gcd(t, 216) = gcd(q, 216) since 216 | m and y is a unit; t ≡ ±3Q (mod 27) for e = 3 (unit cubes are ±1 mod 9). Every
reflection use, case by case:
- q odd (then e = 1, d = 1), 3 ∤ q: t is a unit; D = 27, half-integer centres from Corollary 5(d) (q·D = 27q odd ≥ 27),
  pairs (s ∓ qD)/2, (s ∓ 3qD)/2; centres z ≡ −A·t⁻¹ (mod m/27), step m/27.
- q ≡ 2 (mod 4), 3 ∤ q, A even: (q/2)y³ = m(A/2) + t/2 with q/2 odd and t/2 a unit; the relation in X is
  (q/2, d·t/2, d·A/2) and Corollary 5(d) with D = 27 again gives half-integer centres of step ≤ m/27.
- q ≡ 2 (mod 4), A odd: D = 3, integer centres, Corollary 5(a) (q·D = 3q ≥ 6 ≥ 3), pairs c ∓ qD, c ∓ 2qD;
  2tz ≡ t − 2A (mod m/3) with gcd(2t, m/3) = 4 and 4 | t − 2A (t ≡ 2, 2A ≡ 2 mod 4): step m/12. For e = 2 the
  relation is (q, 8t, 8A) and the same centres qualify.
- g = 8 (i = 3), 3 ∤ Q: D = 24, N = 3^(j−1), Corollary 5(a) (q·D = 24Q), unique centre class mod N, step m/24; hence 3 | Q,
  24 | t, impossible in the box.
The form with q·D = 2 is never used (every use has q·D ≥ 6); the size hypotheses 6|τ|qD² ≤ m (5(a)) and 2|τ|qD² ≤ m (5(d))
hold with room (≤ 1.4·10¹¹). Window: m/12 + 4qD ≤ E − 6 puts a whole centre with its pairs inside either cube window;
a cube–cube collision contradicts both end definitions. The residual list, by my own enumeration of the box under these
congruences (`src/s5.py` (a)): exactly (1, 3, 3), (1, 4, 4), (4, 2, 4), (9, 1, 3), (9, 2, 6). The last two give
y³ ≡ ±1 mod m/3 resp. m/6.

**§4 (the three shapes).** y³ ≡ ε (mod m/q) ⇒ y ≡ ε (mod m/(3q)) (cubing permutes units mod 2^k; v₃(y² + εy + 1) = 1);
the exclusions 3 ∤ h (q = 3) and h odd (q = 4) follow from gcd(Q, A) = 1 (checked: y ≡ ε mod m/3 forces y³ ≡ ε mod m,
so 3 | A; y ≡ ε mod m/6 forces A even). I re-derived §4.1–4.3: N_p = [off + ps]_m, N_p ≡ off + p₀s (mod gl) and steps
of exactly gl within a class mod l; F(k) = bracket(k) + δ(k), bracket(k + R) ≡ bracket(k) (mod gl) (R/2 = 4l² and ZR
are multiples of gl); the lift increment r³(h′(k − κm) + C(h′, 2)) + 3agh′ mod m (uses l | h′k + C(h′, 2), l² | h′,
h′κ ∈ ℤ); |step| ≤ 32R√m < .001m and total span > m at m ≥ 10¹⁶; digit = w + c₀ with margin .004. Periodicity: every
quantity used (r₀, off, s mod gl, ⌊z⌋ mod gl, {z}) is unchanged under m → m + gl⁴ (checked algebraically and,
below, numerically).
- **All 6,564 certificates recomputed with my own exact code** (`src/cert.py`, `out/cert.out`; Fractions; p₀ found by
  search over all residues mod l, k₀ over all residues mod R in increasing order): l = 6: 132/132 (8 with κ ≠ 0, largest
  k₀ 4), l = 9: 5,832/5,832 (κ = 0, largest k₀ 3), l = 12: 600/600 (largest k₀ 2) — the contribution's table exactly.
- The residue classes: the classes of 2^i3^j (i, j ≥ 3; i, j ≤ 200 enumerated directly) mod gl⁴ are exactly the closure of
  216 under ×2, ×3 (11, 243, 25 classes). 8, 233, 20 of them contain a member ≥ 10¹⁶; for each, the certificate data at
  the least such member equal those at the representative (6,168 cases, 0 differences).
- Coverage of every m: a finite table suffices because the test depends on m only through m mod gl⁴ (period exactly as
  above), while the §4.3 stepping needs only m ≥ 10¹⁶ (its bounds are monotone in m).

**§5.** Both runs: if u < E then v ≥ L − E + 1 > (1/5 − α)m > m/9 + 4 ≥ J(c) (1/5 − 1/9 − α = 8.9·10⁻⁵), so both ends are
long and a = 3A, c = 3C as in (1). Square segment: (mn)² = a²b^{2L} + 2a(c−a)b^{L+v} + (c−a)²b^{2v} − 2acb^L − 2c(c−a)b^v
+ c²; for v + 3 ≤ k < min(2v, L) the coefficients above k sum to c(c − 2a); with H′ = (high part)/b^{k+1},
H′ ≡ S + m(C₁ − (k + 1)S) (mod m²), S = c(c − 2a), and |low part|/b^k < 3m²/b³ < 1 changes no digit because b·H′ mod m²
is ≡ S ≢ 0 (mod m) (S odd, m even). So digit(k) = digit(k + P), P = m/gcd(m, S). Exact test at 3,000 random small
bases: 3,459 pairs (k, k + P) inside the segment, all equal (`out/s5.out` (b)). The segment has min(u, v) − 3 ≥ E − 3 > m/27
positions, so 27 ∤ S = 9C(C − 2A); opposite signs give C − 2A ≡ −3σ ≡ 0 (mod 3): excluded. Equal signs: D = 32 (i ≥ 6) or
243 (i ≤ 5 forces j ≥ 6 at m ≥ 10¹⁶), D | m/6 and D | m/2; A³ ≡ σ (mod D) ⇒ 3A ≡ 3σ (one root mod 32, three mod 243, all
checked); k = 5L − m ∈ {1, 2, 3, 4} (5 ∤ m; all four occur); n ≡ au + cv (mod m); n² + n³ ≡ m(m + 1)/2 ≡ m/2 ≡ 0 (mod D);
(3σk)²(3σk + 5) mod D ≠ 0 in all 16 cases (values in `out/s5.out` (c)). a = c is excluded by the definition of a two-run
number; c = 0 has J(0) = 0. The hypotheses of `obstruction` are exactly these (signs, cube residues mod D, A ≡ σ, C ≡ τ
mod 3, ¬27 | 3C(3C − 6A), 5(u + v) ≡ k, n ≡ 3Au + 3Cv, D | n²(n + 1)); those of `classify` are the box and the §3
congruences (my enumeration matches `admissible` → `survivor`).

## Tests against the claim

**Brute force below the range** (`src/brute.py` + `src/ends.c`, `out/brute_2e6.txt`): every digit, both ends, at all 62
members m = 2^i3^j ≤ 2·10⁶ (i, j ≥ 3). Long ends (≥ ⌈.0888m⌉) occur only at m = 216 (31 digits, 3 of the claimed form) and
m = 432 (7 digits, none of the form), with g ∈ {1, 4, 8, 9}; from m = 648 to 1,990,656 **no digit has a long end at all**
(the 12 digits of the claimed form included). Largest end of other digits: ≈ .052m, at g = 16 digits (outside g ≤ 11).
So the claim cannot be falsified below 10¹⁶ by its conclusion's failure; what needs m large is the analytic ledger
(fails below ≈ 7·10¹⁵ with these parameters) and §4.3 (32R√m < .001m, R/√m < .001, m/16 + 3√m ≤ E − 5).

**Real members ≥ 10¹⁶** (`src/realm.py`, `src/realm2.py`, `out/realm2.out`): 41 pairs (i, j): the 15 smallest members
above 10¹⁶, i = 3 (j = 32, 33, 40, 63, 70), j = 3 (i = 49, 50, 60, 100), i = 4, 5, 6 (mod-243 branch and its edge), and
nine above 10³⁰ (up to 3.4·10³¹ and 2.0·10³⁴). For each, both ends of: the 30 shape digits of §4, the 12 retained digits,
412 near-rational digits h·m/l + r (l ∈ {2, 3, 4, 6, 8, 9, 12, 16, 18, 24, 27, 36}, 0 < h < l, |r| ≤ 3; and r, m − r for r ≤ 8) and 10 random digits; a certificate
is two equal digits at positions inside the window of a length-E end (square–cube by random cube position and solved
square address; fallbacks square–square at the period m/g, and cube–cube at XII16 integer/half-integer centres), every
equality re-verified by direct modular long division. Result: **shape digits 2,460/2,460 ends certified**; near-rational
33,784/33,784; random 820/820; retained digits 926 of 984 ends certified, the 58 uncertified are all LOW ends of retained
digits x = 3y (consistent with the claim, which allows them; every retained HIGH end at these 41 bases was certified).
The 8 near-rational ends per base not reachable by square–cube matches (x = m/3 ± 2, m − 2, m − 4, m − 6, m − 8) were
certified by cube–cube collisions at XII16 integer centres or by the square period, as §3 predicts.

## Not checked

- The cited statements of XII5 (Lemmas 3–8), XII15 (Lemmas C–F, Propositions 1, 2, Corollary D) and XII16 (Corollary 5)
  are relied on as stated in their readings; I checked only that the uses here meet their hypotheses.
- The ledger numerics are double precision with a stated safety factor, not interval arithmetic; the smallest absolute
  margin is 9.99·10⁻⁴ (B_T(62) line) and the smallest relative one 13 %.
- The §4.3 stepping was checked as an argument (all inequalities recomputed), not executed at real m; instead the
  conclusion (a collision for every shape digit and end) was tested directly at 41 real members.

## Lean (`Local.lean`)

States: `classify` — for g ∈ {1, 4, 8, 9}, 1 ≤ q < 16, 1 ≤ t < 12, `admissible g q t → survivor g q t` (the finite §3
table: box + congruences ⇒ five survivors); `lift` — A³ ≡ s ⇒ 3A ≡ 3s mod 32 and 243; `obstruction` — the §5 contradiction
from the listed congruences. It does not prove the analytic passes, the reflections, the interval argument, or the
reduction from niceness. Scan: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`,
`macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom` declarations or `opaque`; only hit: the two `#print axioms`
lines; `decide +kernel` (kernel, not native). Compiled on eventeo (Lean 4.36.0, Mathlib fc4f59e5, byte-identical file,
sha256 0f5f409d…7d77), systemd scope MemoryMax=7500M, MemorySwapMax=0, available 14 GB: `lake env lean -o build/Local.olean
src/Local.lean` exit 0 (7.8 s); my `AxCheck.lean` exit 0: `classify`, `obstruction`, `lift` depend on
[propext, Classical.choice, Quot.sound].

## Rule breaches

One: the brute-force run below 2·10⁶ was started in the foreground with a 590 s limit and took ≈ 11.5 min; the ssh call
timed out and the process (PID 56514, nice 19) finished on its own on the M4 instead of being started detached. One
process at a time was kept throughout. Nothing of mine is running on ivory, eventeo or the M4.
