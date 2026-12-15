# PR 40 (`four-bridge`, Lumen; strengthens PR 34): referee A (2026-12-15, 10:14–10:24 UTC)

## Verdict: PROVED AS STATED (expository slips only, no gap)

**Recordable statement.** Let P ≥ 4,000,000 be prime, m = 4P, b = 4P + 1. Every digit 1 ≤ x ≤ m − 1 has
J(x), K(x) < P/2 + 140 if x is even and J(x), K(x) < 3P/10 − 150 if x is odd. With XII-14 Corollary 4 (a nice two-run
number of base 4P + 1 has an odd digit) and [C12] (J(0) = 0, J(m) ≤ 1, K(m) = 2; even + odd ends < 4P/5 − 10 < ⌈b/5⌉),
**base 4P + 1 has no nice two-run number for every prime P ≥ 4,000,000.** This settles (O4) of XII-14 §6, parts (a)
and (b), for P ≥ 4,000,000 (was 36,000,000, PR 34). The exact run is not a premise. **Open for d = 4:** primes
250,000 ≤ P < 4,000,000 until the run to 1.6·10⁷ finishes (it covers exactly P ≤ 3,999,999); then nothing. No class
is left out. The proof rests on PR 34 (F) as checked in `pr34/CHECK-A.md`, `CHECK-B.md`.

## Where 36,000,000 came from and what the new text changes
In F the binding links were the odd median cost (.1187 < .12, used with `.12 + 7·.05 < .5`) and the smooth odd cost
(.089 < .09). All costs scale as P^{-1/2}, so 9× smaller P means 3× larger costs. The new text changes three things:
1. **Median step** (§2): `Σ_{j≤7} 2W(jP/b)·.04` (= 3.5·.04 = .14) replaces `7·.05` (= .35). The median cost may then
   be up to .36 instead of .15; true value .35565 at P = 4,000,037. On its own this explains the factor 9 for the
   step that sorts digits into classes I/II (τ ≤ 121 instead of 110 as a result).
2. **Parity saving** (§3 (2)), proved here: for odd x and P ∤ h, the reduced denominator is r = m (h odd), 2P
   (h ≡ 2 mod 4), P (4 | h), so XII-5 Lemma 8(i) gives |U(h)| ≤ γ(h)√m/T with γ = 1 or 1/√2. The aliases h = l + u + kb
   alternate in parity with k because b is odd, and Σ over one parity class of W(y + 2n) = W(y) + W(2 − y) = 1/2.
   So the factor is (1 + 1/√2)/2 = .85355 instead of 1. Parity of the digit: only odd digits use it (the even
   case keeps F's median bound, where r = P for every P ∤ h). Parity of q: irrelevant (it acts at P ∤ h only).
   Both ends: (1) does not depend on the end. Valid.
3. **Better Fourier masses**: exact unscaled sums (sin²: max 1.0610, bound 1.16; sin: 4/π), giving L = 1.17 and
   1.282 (F used 1.5). **Sine weight in Case II**: c(0) = 2/π against |c(−1)| = 2/(3π), so V(0) > .6236 and
   |V(m)| < .2245 (F: sin², .49 against .28).
Without (2) both odd endgames fail at 4,000,037 (Case I: .261 > .248; Case II: .340 > .312). So (2) and (3) are needed.

## Margins at P = 4,000,037 (the smallest prime above 4,000,000), least P at which each link closes
(`A/consts.out`, `A/closing.out`: true values, other constants as written)
- **Binding: Case I separation for q ∈ {3, 5, 7}: 49·35³ + 5³·121² = 3,931,000 < P**; closes at P = 3,931,001; margin
  69,037 (1.7 %).
- Odd median link .49565 < .5 (closes 3,903,921); Case II separation 180³ + 35³·15² = 15,478,875 < m (P ≥ 3,869,719);
  Case II sine endgame .30653 < .31218 (closes 3,777,574; margin .0057); Case II |τ| ≥ 17 step .4805 < .5 (3,594,514);
  Case I smooth endgame .2289 < .2482 (3,253,081); even §2.2 (|t| ≥ 4) .4876 < .5 (2,803,461; the written chain gives
  .49568); even §2.4 product 1.673 > 1.004 (1,447,836).
- Every written constant holds at 4,000,037, 36,000,007 and 10⁹ + 7 and is monotone in P: .06399 < .065,
  .35565 < .357, Σ2W = 3.50000025 < 3.51, τ ≤ 120.12 < 121, L = 1.16686 / 1.28010, costs .17711 < .179 and .19430 < .196,
  |V(jP)| ≤ .02438 / .08484, V(0) ≥ .4964, active weights 3.0000002 / .8284. (√m ≥ 4000 and √P ≥ 2000 as written
  tie the text's chain to P ≥ 4,000,000 exactly.)

## Re-derived (all on paper)
(1) of §3 for f = sin, sin² (continuous periodic extension, coefficients c(i − h/b)); both |c| formulas (and
quadrature, error 7·10⁻¹⁰); both closed-form unscaled sums (direct summation agrees); the dilation and tail bounds;
the change of variables h = l + u + kb, i − h/b = (m/b)(u − l/m); Σ_l D_T(ls/m) = m/T (gcd(s, m) = 1); the class
split I/II and the inactive harmonics (θ ≥ .0714); the Case I separation (q²ν³ ≡ i³τ² mod P, 2-adic and mod-4
argument, i = 0 included); the median subcase; the Case II cube argument (mod m; |τ| ≤ 15 odd cube ⇒ ±1 ⇒ s = 1 ⇒
x = ±1, since x³ ≡ x mod m when x² ≡ 1); V(m) = V(−1) and the 2π/b replacement; the even case's P-dependent constants
(all of F §2 re-checked at the new cutoff).

## Slips (none affects a conclusion)
1. §4 median subcase: "at most six intervals": T·100/m < 3.75 gives ≤ 5 runs. The +[N ≥ s] shift of the square digits
   can split each run once (also in F), so ≤ 10 geometric pieces. The bound .001 has a 10⁴ slack.
2. §2: |τ| ≤ 121 is stated for both classes. Case II (r = 1) has |τ| ≤ 42.5 (F's slip, carried over).
3. (1) for arbitrary nonnegative weights with V(0) ≤ 1 (here sin, sin²) is still not stated in XII-5. It is immediate
   (PR 34 B slip 4). Carried over, not repaired.
4. The "backwards" inequalities of F §§3.2–3.3: the new text writes ".245 < RHS, a contradiction" and ".623/2 < RHS,
   impossible". These read correctly as "(1) would give …, which is false". The true values are RHS = .2289 < .2482
   and .3065 < .3122.
5. Inherited from F, harmless: |d₀| ≤ .1 + 15/P (text .1 + 12/P).

## Exact tests (`A/ends40.py`, my code, digits by direct b-adic and long division, no formulas)
Validated at P = 10,007: K(m − 2) = 5,010 = (P + 13)/2, as in PR 34's data. At **P = 4,000,037** (eventeo, 13 s), 60
digits, both ends: x = m − 2 has J = 2,000,016 and K = 2,000,025 = P/2 + 6.5 (bar P/2 + 140; this is the record, true
margin 133.5). Class (5) 2P + 2 has J = 1,000,011, K = 1,000,014 (≈ P/4) and 2P − 2 has ends ≤ 4,072. Other even digits
(2, 4, 6, m − 4, 2P): ≤ 3,849. Odd digits: 1, m − 1, 3, m − 3, 2P ± 1, P, Case II τ = ±3…±17 (16), Case I q = 1 (10),
q = 3, 5, 7 (14): every end ≤ 8,867 (.0022P; bar .3P). The separations claimed in §§4–5 hold for every tested digit
outside the median subcase (min 50,099 > 100 and 67,611 > 180).

## Lean (`Bridge.lean`)
Scan: only `#print axioms` (4 lines). It has no sorry, axiom, native_decide, unsafe, IO, macro or elab. Compiled on
eventeo (`~/research/contrib-check-pr40-a/`, packages linked as in `pr9-11-review`): `lake env lean -o
build/Bridge.olean src/Bridge.lean` exits 0. My `AxBridge.lean` exits 0, and all four lemmas depend on [propext,
Classical.choice, Quot.sound]. What it proves: `aliases` is the reindexing algebra; `split_mass` is a ring identity
in free reals (it does not encode that the sine terms are ±sin(πx)/π); `parity_gain` gives (1 + c)/2 < .854 for
2c² = 1; `majorant` is the polynomial step of the 1.16 bound. These are auxiliary identities only. The Fourier
series, the masses and the theorem are on paper.

## Not checked
XII-5 Lemmas 3–8 and XII-7 Lemma R are cited (checked in their own reviews). F §2.3–2.4 is checked only for its
P-dependent constants, its logic was checked in PR 34. No base at this size was scanned on all digits. Trig values
are in double precision (error ~10⁻¹⁵, far below every margin).

## Rule breaches
None. No contributed script was run, no file of referee B was read, nothing was written under /tmp, and nothing of
mine is left running on ivory or eventeo.
