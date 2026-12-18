# PR 66 (`heavy-nine`, issue 65), referee A

Written 2026-12-18, 05:33–05:40 UTC (times read with `date -u`). Contribution read in
`~/projects/niceness-conjectures/contrib/lumen/heavy-nine/` (`NOTES.md`, `Nine.lean`; `check.py`, `reproduce.sh` read,
not run). Working files: `contrib-checks/pr66/A/` (`FIRST.md` written before the proof was read, `ctrl.py`,
`large.out`, `small.out`, `AxCheck.lean`, `lean/nine.log`, `lean/ax.log`).

## Verdict: PROVED AS STATED

(conditional only on [S](a) = XII15 Theorem S(a) and on XII16 §1 (E) / [X5.1], each used exactly in the form,
bar 1/10 and threshold 10¹⁶ in which they were checked.)

## Recordable statement

Let m = b − 1 ≥ 10¹⁶ and H = m/(2^{v₂(m)}·3^{v₃(m)}) with 7 ≤ H ≤ 31,886. For every digit x with gcd(x², m) = 9:
J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. Proof shape: a long end would put x in one of the five g = 9 classes of [S](a);
for those, Lean (`Lumen.HeavyNine.nine`, axioms propext, Classical.choice, Quot.sound only) gives, at every m = 9RH
with gcd(H, 6) = 1 (via 6z = 1 + Hw), 7 ≤ H, R ≥ 50,000·H, 2 | R or 3 | R, X = 27y³ odd when R is even, and EVERY
integer a, an l with a ≤ l and 20(l + 2R − a) < m and Z(l) = Z(l + 2R); so no ⌈m/20⌉ consecutive cube digits are
distinct, hence J ≤ ⌈m/20⌉ − 1 and K ≤ ⌈m/20⌉ + 5, both < ⌈m/10⌉. (The Lean part alone needs only m ≥ 450,000·H²;
the threshold 10¹⁶ enters only through [S](a).) It does not cover H = 1, H = 5 (excluded; 5 | m anyway), other g.

## Statement audit of `nine`

- `Z m X k = (raw m X k / (2m³)) % (m+1)`, `raw = (m+1)·X·(m²k(k−1) + 2mk + 2)` = 2m³·b·F(k)/m with F of XII16 §1;
  `/`, `%` on ℤ are Euclidean (checked in `AxCheck.lean`: (−7)/2 = −4, (−7)%2 = 1, (−7)%(−2) = 1 by `decide`); the
  divisor 2m³ > 0 and m + 1 > 0, so Z(k) = ⌊b·F(k)/m⌋ mod b = ⌊b{F(k)/m}⌋, for every integer k including k < 0.
  Independently checked: Z(j − 1) = high digit j of (x/m)³ and Z(−j − 1) = low digit j of −X/m³ (computed by
  modular powers of b and b⁻¹ mod m³) at every tested digit and position, up to |k| ≈ m/3 at m ≈ 1.8·10¹⁶.
- `classes` = Q·X = 9mA + e·T for (Q; T) the five g = 9 classes of [S](a), e = ±1 the sign of τ; matches XII16 §1
  word for word (A arbitrary; gcd(Q, A) = 1 not needed).
- Each local hypothesis, every case: 9 | m (from g = 9) so m = 9RH, R = 2^{v₂}3^{v₃−2} integer; gcd(H, 6) = 1
  gives z, w; R ≥ 10¹⁶/(9H) ≥ 50,000H since 450,000·31,886² = 4.575·10¹⁴ < 10¹⁶; R ≥ 350,000 > 1 is a product of
  2s and 3s, so 2 | R or 3 | R (covers 9 ∥ m with R = 2^{v₂}, v₂(m) = 0 with R = 3^{v₃−2}, and mixed); R even ⇒ m
  even ⇒ x odd (gcd(x², m) = 9 odd) ⇒ X odd; x = 3y since 9 | x². No case is missed: R = 1 would mean m = 9H < 3·10⁵.
- The conclusion holds for every a ∈ ℤ, so both end windows (low: positions −v … −1; high: the forced positions
  z₃ … u − 5 of (E)) are covered; l + 2R ≤ a + ⌈m/20⌉ − 1.
- Reduction (`reduce`) checked by hand: Q = 3 impossible (81 ∤ 27); 2 | R kills (1; 54), (2; 27) by parity;
  3 | R (27 | m) kills them mod 9 (y³ ≡ ±2, 2y³ ≡ ±1 impossible). Survivors (1; 27) (A = 2A₀), (2; 54) (A = A₀),
  with RA even. My class-digit search at 12 moduli found exactly these two classes and never the other three.
- Phase step by hand at H = 7: the per-step drift is 6e(m+1)/(Hm) in units of 1; < 7/8 iff 48(m+1) < 49m, m > 48.
  Second difference ≡ 108H²/m = C/D, 4096C ≤ D iff m ≥ 442,368H² (have 450,000H²). i ≤ n + 32 gives iC ≤ 2D,
  i.e. 6Hi ≤ R; window H − 1 + R/3 + 2R, and 20(H − 1 + 7R/3) < 63R ≤ m. All correct.

## Gaps / slips

None found. (NOTES "Measured only" claims about `check.py` were not checked; they play no role.)

## Computations (eventeo, `~/research/contrib-check-pr66-a/`, own code, one process, nice 15, 3 GB cap)

- `ctrl.py large`: 12 moduli m = 2^e·3^f·H (H = 7, 11, 13, 35, 49, 10,559, 31,883; 9 ∥ m, v₂ = 0, v₂ = 1, …; seven
  with m ≥ 10¹⁶), class digits by CRT lifting, my own phase search, six window starts each (−⌈m/20⌉, −1, 0, −m/3,
  m/2, random): **504/504 collisions Z(l) = Z(l + 2R) confirmed by independent digits, 20(l + 2R − a)/m ≤ 0.684.**
  Control outside the hypotheses, H = 5: the same construction gives Z(l + 2R) = Z(l) ± 1 in all 24 cases (drift
  6/5 > 1), as the text predicts.
- `ctrl.py small`: m = 2¹⁹·9·7 and 7·3¹⁴ (R ≥ 50,000·7), full windows of length ⌈m/20⌉ at three starts incl. the
  low-end window: 12,171–12,517 gap-2R collisions per window, first within 0–860 positions of a.
- Not checked: `check.py`, `reproduce.sh` (not run, by rule); XII16 O1 bookkeeping beyond reading its text.

## Lean

Scan of `Nine.lean`: only hits are the three `#print axioms` lines (harmless); no sorry/axiom/native_decide/IO etc.
Compiled on eventeo, Lean v4.36.0, Mathlib `fc4f59e5` (= the pin), systemd scope MemoryMax=7500M, MemorySwapMax=0,
13 GB available: `Nine.lean` exit 0 (22 s); `AxCheck.lean` exit 0. `#print axioms` for `nine`, `collision`, `hit`:
[propext, Classical.choice, Quot.sound]. The Lean file proves the local collision theorem only; the passage from
[S](a) and to J, K via (E) is in writing (checked above) and has no Lean counterpart.

## Rule breaches

None. Nothing of mine left running on ivory or eventeo.
