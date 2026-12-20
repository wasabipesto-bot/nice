# Independent review of `c12x.c` version 1 (2026-12-20)

Reviewed: `PUSH24/XII6/run2/c12x.c`, sha256 `38a0c722b50be04e3f87db568172d69d202f816e7eed898be45a3d1f3a4d1d1f`
(checked on ivory and on the M4 before any work). Line numbers below refer to that file. **Note:** at 18:15 UTC
the author overwrote `c12x.c` with version 2 (sha256 1751981f…); version 1 is now `c12x_v1.c` (same hash
38a0c722…, checked 18:39 UTC), and an identical copy is `review/c12x.c`. Everything here is about version 1.
Working files: `review/` (here) and `~/claude/c12-review/` on the M4 (all computation there, `nice -n 19`).

**Verdict: fit to run after one named change — the word check `exact()` (defect D1, a cost defect, already
being replaced in version 2). No defect that can give a wrong answer was found:** every discard rule and every
closed form was proved here from the definition, the code implements each exactly, every intermediate fits its
type at b ≤ 16,000,000, and my own brute force agrees with `c12x run` on every base compared. The run-time
self-checks are strong for the closed forms and the inverses, but blind to the window/cut/word-loop logic
(§3): for those, the evidence is the proof in §1 plus comparisons, not anything the production run checks.

### Defects by severity

- **Wrong answer possible: none found.**
- **D1 — wasted run (certain if any word passes the digit sum at a large base).** `exact()` (lines 166–192) is
  schoolbook, measured on the M4 at **9.1·10⁻⁹·L² s per word** (3.6 s at b = 100,665, 58.5 s at b = 400,004,
  `review/xexact.c`), i.e. ≈ 6 min at b = 10⁶ and **≈ 26 h per word near b = 1.6·10⁷** (M4; slower on x86). The
  calibration never meets such a word (none in the 48 + 9 timed bases), so a block holding one would overrun its
  wall time. Being fixed in version 2.
- **D2 — test coverage (no wrong answer in v1, but the safety net has holes).** Mutants m02, m15, m18 pass
  `selftest`, every run-time check, `stest` and my brute force on 101–3,000 (m15 differs from the reference only in
  an S line); m03, m04, m16 pass `selftest` (caught only by `stest`/brute force/output diff). `selftest` alone is a
  weak detector: adding the checksum of `run 101 3000` (0.5 s, sha256 `4fb0a817…246dc6`) catches 18 of 22.
- **D3 — cosmetic.** Exit code 2 means both "range refused" and "impossible expansion"; `push` does not check
  `realloc`; signed overflow in `verify_base` line 341 (diagnostic mode, b ≳ 2·10⁶); the header comment's
  "(none when b = 1 mod 5)" etc. are right, nothing else misleading found.

## 0. The definition used

From Dan's `Basic.lean` / `Statements.lean` (pinned clone `2026-11-external/dan-1130/`): `word b 2 3 n =
Nat.digits b (n^2) ++ Nat.digits b (n^3)`; `Nice b n` iff that list is a permutation of `[0, …, b − 1]`.
`conj12`: if `Nat.digits b n = replicate v c ++ replicate u a` with `u, v ≥ 1`, `a ≠ c`, `a ≠ 0`, `a, c < b`
(least significant first, so n = [a]^u[c]^v most significant first) and n is nice, then b = 10 and n = 69.
Notation: m = b − 1, L = u + v, n = c(b^v − 1)/m + a b^v (b^u − 1)/m, so m n = a b^L + (c − a) b^v − c.
"nice = 0 at base b" must mean: no such n with any u, v ≥ 1 and any a, c is nice.

## 1. The logical chain (proved here from the definition)

**(1) Length rule.** a ≥ 1 is the leading digit, so b^(L−1) ≤ n < b^L; hence ℓ(n²) ∈ {2L − 1, 2L},
ℓ(n³) ∈ {3L − 2, 3L − 1, 3L}, and the word has length in [5L − 3, 5L]. A permutation of [0, b) has length b, so
5L − 3 ≤ b ≤ 5L. For b = 5k + r: r = 0 gives L = k; r = 2, 3, 4 give L = k + 1; r = 1 gives none
(5L ≥ 5k + 1 forces L ≥ k + 1, then 5L − 3 ≥ 5k + 2 > b). In every case L = ⌊(b + 3)/5⌋ (line 248, 603), and
need := 5L − b = z₂ + z₃ where z₂ = 2L − ℓ(n²) ∈ {0, 1}, z₃ = 3L − ℓ(n³) ∈ {0, 1, 2}. u, v ≥ 1 forces
L ≥ 2 and 1 ≤ v ≤ L − 1. **Proved.**

**(2) Reduction to ends.** For the fixed L, every triple (a, c, v) (1 ≤ a ≤ m, 0 ≤ c ≤ m, c ≠ a, 1 ≤ v ≤ L − 1)
is either discarded by one of LOW, HIGH, AM below (each a proof that the word has a repeated letter or the wrong
length), or is a *survivor*; survivors go through the digit-sum test (3′) and the exact check (7). So "no
survivor is nice" ⇒ "nice = 0". **Proved** (it is a case split; the content is in (3)–(7)).

**(3) LOW.** Since n ≡ c(1 + b + … + b^(v−1)) (mod b^v) and, b-adically, −c/m = c/(1 − b) = c Σ b^j, we have
n ≡ −c/m (mod b^v), m being a unit mod b^v (m ≡ −1 mod b). So n² ≡ c²/m² and n³ ≡ −c³/m³ (mod b^v): the digits
at positions 0 … v − 1 of n² and n³ are the b-adic digits of c²/m² and −c³/m³. Both powers have more than v
digits (ℓ(n²) ≥ 2L − 1 > v), so these are 2v letters of the word at distinct (number, position) places. With
K_c := 1 + (first k such that the 2(k + 1) digits at positions 0 … k contain a repeat), every v ≥ K_c gives a
repeated letter. Discard: v ≥ K_c, i.e. survivors need v ≤ J_c := K_c − 1. Pigeonhole: 2(k + 1) ≤ b for
distinct letters, so K_c ≤ ⌊b/2⌋ + 1 ≤ cpu_cap. **Proved.**
*Code (`lowK`, lines 95–131):* the b-adic digit of p/q is p·q⁻¹ mod b and p ← (p − d q)/b. For q = m² ≡ 1
(mod b), d = p mod b and (p − d m²)/b = ⌊p/b⌋ − d(b − 2) since m² = (b − 2)b + 1 (line 112). For q = m³ ≡ −1,
the digit of p₃/m³ is −p₃ mod b = e and (p₃ − e m³)/b = −q₃ − e Q₃ − e with m³ = Q₃ b + (b − 1) (line 120):
checked by expanding. |p| ≤ q is invariant (p ∈ [−q, q] ⇒ (p − d q)/b ∈ [−q, q/b]), so |p₂| ≤ m² < 2⁴⁸ (int64)
and |p₃| ≤ m³ < 2⁷² (int128); the double estimate of the floor is corrected by exact loops. Correct.

**(4) HIGH (a < m), margin 5.** Write n = b^L y, y = a/m + ε, ε = ((c − a)b^v − c)/(m b^L). One checks
|(c − a)b^v − c| ≤ m b^v in both cases c ≥ a, c < a, so |ε| ≤ b^(v−L); 0 < y < 1. Then n²/b^(2L−P) = b^P y²
exactly and |b^P y² − b^P a²/m²| ≤ b^P (2|ε| + ε²) ≤ 3 b^(P+v−L); |b^P y³ − b^P a³/m³| ≤ 3 b^(P+v−L)
(|y³ − x³| ≤ 3|y − x| on [0, 1]). The fractional part of b^P a^k/m^k is a non-zero multiple of 1/m^k (gcd(b, m) =
1 and m ∤ a), so it lies in [1/m^k, 1 − 1/m^k]; the floors agree as soon as 3 b^(P+v−L) < 1/m³, i.e.
3 m³ < b^(L−P−v). With L − P − v ≥ 5: 3m³ < b⁵ for every b ≥ 2. **So margin 4 would already suffice
(3m³ < b⁴ for b ≥ 2); margin 5 is justified with room.** Consequence: for f ≤ P, the digit of n² at position 2L − f
is the f-th fractional digit of a²/m² (0 for positions ≥ ℓ(n²)), the same for n³ at 3L − f with a³/m³. If z₂
(z₃) is the number of leading zero fractional digits and z₂ < P, then ℓ(n²) = 2L − z₂ (likewise n³). P_a := first
depth f at which the significant fractional digits (depth > z) of the two expansions at depths ≤ f contain a
repeat, or both z₂, z₃ < f are known and z₂ + z₃ ≠ need. If v ≤ L − P_a − 5 the word has a repeated letter or
the wrong length. Survivors need v ≥ L − P_a − 4 (line 222 and line 641). **Proved.**
Bounds: a²/m² ≥ 1/m² and b²/m² > 1, so z₂ ≤ 1 and z₂ = 1 ⇔ a²b < m²; z₃ ≤ 2, z₃ ≥ 1 ⇔ a³b < m³,
z₃ = 2 ⇔ a³b² < m³. So both z are known by depth 3 and **z₂ + z₃ ≠ need ⇒ P_a ≤ 3** (used at line 573).
Pigeonhole for the cap: P_a ≤ ⌊b/2⌋ + 4 < cpu_cap + 3.
*Code (`highP`, lines 136–163):* long division r ← r b mod m^k, digit ⌊r b/m^k⌋ < b; `divstep` quotient < b ≤
2²⁴ (the x86 `divq` precondition hi < d holds); for m³ ≥ 2⁶⁴ (b > 2.64·10⁶) the 128-bit branch, r₃ b < 2⁹⁶.
Correct.

**(5) AM (a = m).** n = b^L − δ, δ = ((m − c)b^v + c)/m, 1 ≤ δ ≤ b^v (c ≤ m − 1 because c ≠ a). For
v ≤ L − 3: 2δb^L − δ² ≤ 2b^(L+v) ≤ b^(2L−2), so n² ≥ b^(2L) − b^(2L−2) = m b^(2L−1) + m b^(2L−2): digits 2L − 1
and 2L − 2 of n² are both m. Survivors need v ≥ L − 2 (line 642). **Proved.**

**(3′) Digit sum.** b ≡ 1 (mod m) ⇒ every number is ≡ its digit sum (mod m); n ≡ u a + v c; a nice word has
digit sum 0 + … + m = b m/2, so n² + n³ ≡ b m/2 (mod m) is necessary (`digsum_ok`, lines 194–201; products
< 2⁴⁸ in u128). **Proved.**

**(6) Completeness of the enumeration (cuts, lines 615–655).** Let E_H be the cut of a high pass: it lists every
a ∈ [1, m − 1] with P_a ≥ E_H (given (8) below). After the first pass (cut H_c), every a has P_a ≤ maxP :=
max(H_c − 1, listed P). A surviving triple with a < m needs J_c ≥ L − 4 − P_a ≥ L − 4 − maxP; with a = m it needs
J_c ≥ L − 2 ≥ L − 4 − maxP. So listing every c with J_c ≥ L_c := max(1, min(L − 4 − maxP, h)) loses nothing
(the cap at h and the floor at 1 only list more; v ≥ 1 needs J ≥ 1). If no listed c has J ≥ L − 3 − H_c, no a
with P_a ≤ H_c − 1 can survive with any c (it would need J_c ≥ L − 4 − P_a ≥ L − 3 − H_c), so the first list of
a is complete. Otherwise the second pass at H₂ = max(1, L − 4 − maxJ) < H_c lists every a with P_a ≥ H₂, which
contains every a of a surviving pair (P_a ≥ L − 4 − J_c ≥ H₂); its new members have P_a < H_c ≤ maxP + 1, so
L_c stays valid. The word loop then takes, for each listed a and a = m, each listed c ≠ a, every v from
lo_a = max(1, L − P_a − 4) (or L − 2) to min(J_c, L − 1): exactly the survivors. **Proved.**

**(7) Exact check (`exact`, `mul`, lines 166–192).** n's digits little-endian (c below v, a above), schoolbook
product with carry: t = r + x y + carry < b + b² + b < 2⁴⁹, carry < b; n² has ≤ 2L digits, n³ ≤ 3L (buffers 2L+6
and 3L+9 words). Leading zeros stripped; the word is a permutation of [0, b) iff total length = b and no letter
occurs twice (all letters are < b). **Proved; matches the definition.**

**(8) The sieve: closed forms (derived here, not taken from the comment block).**

*General lemma.* Let 0 < N < D, gcd(D, b) = 1, y = −N/D in ℤ_b, Y_k = y mod b^(k+1). Then D Y_k + N =
b^(k+1) R_k with R_k ≡ N b^(−(k+1)) (mod D) and 1 ≤ R_k ≤ D − 1, and digit_k(y) = ⌊Y_k/b^k⌋ =
⌊b R_k/D − N/(D b^k)⌋. Since b R_k ≡ R_(k−1) (mod D) and b^k R_(k−1) = D Y_(k−1) + N ≥ N (for k = 0, R_(−1) =
N), the fractional part of b R_k/D is ≥ N/(D b^k), so **digit_k(−N/D) = ⌊b R_k/D⌋ for every k ≥ 0**. The
fractional digit j ≥ 1 of N/D is ⌊b r_(j−1)/D⌋, r_(j−1) = N b^(j−1) mod D (long division). Both with b ≡ 1 (mod m):
b^(−(k+1)) ≡ 1 − (k + 1)m + C(k + 2, 2)m² and b^(j−1) ≡ 1 + (j − 1)m + C(j − 1, 2)m² (mod m³).

*Squares* (D = m², x² = q m + s, 0 ≤ s < m). High: R = s + m A, A = (q + (j − 1)s) mod m, and b R/m² =
A + (A m + s b)/m² with A m + s b ≤ 2m² − m − 1, so digit = A + [A m + s b ≥ m²]. Low: c²/m² = 1 + y with
y = −(m² − c²)/m²; R = A m + (m − s), A = ((k + 1)s − q − 1) mod m (needs s > 0; then m − s ∈ [1, m − 1]), digit
of y = A + [A m + (m − s) b ≥ m²]. Adding 1 changes only digit 0, and digit 1 only if digit 0 of y is m; it
changes digits ≥ 2 only if digits 0 and 1 of y are both m, in which case digits 0, 1 of c²/m² are both 0 — a
repeat the code tests first (line 493). So for k ≥ 2 the closed form is the digit of c²/m² whenever line 493 has
not returned. A ↦ digit is injective (A ↦ A below the threshold t, A ↦ A + 1 at or above it), its image misses t;
so a square digit d comes from A = d (d < t), A = d − 1 (d > t) or nothing (d = t) — `ap_hit` lines 447–449.
t = ⌈(m² − βb)/m⌉ ≤ m − 1 for β ≥ 1 (`sq_thr`).
If s = 0 (low): c²/m² = q/m, whose b-adic digits are constant from position 1 (one step of the recursion:
q → q − m → q − m), so positions 2, 3 repeat (line 494, valid for E ≥ 4). High s = 0: a²/m² = q/m = 0.qqq… —
repeat at depths 1, 2 (line 526).
*Cubes* (D = m³, x³ = X₀ + X₁m + X₂m² in base m, x³ < m³): R = X₀ + m T with
T = (X₁ − (k + 1)X₀) + m(X₂ − (k + 1)X₁ + C(k + 2, 2)X₀) mod m² (low, of −c³/m³) and
T = (X₁ + (j − 1)X₀) + m(X₂ + (j − 1)X₁ + C(j − 1, 2)X₀) mod m² (high). With T = α m + τ:
b R/m³ = α + (α m + τ(m + 1) + X₀)/m² + X₀/m³, and I := α m + τ(m + 1) + X₀ ≤ 2m² − 2, so the digit is
α + [I m + X₀ ≥ m³] = α + [I ≥ m²] (I integer, X₀ < m). This is `cub_digit`. The recurrences of `cub_t`
(lo += −X₀ resp. +X₀; hi += dh; dh += X₀, with dh₀ = 2X₀ − X₁ resp. X₁) are the first and second differences of
the two expressions: checked term by term. Base-m digits X₀, X₁, X₂ from x² = qm + s: x³ = m(qx + ⌊sx/m⌋) +
(sx mod m). **All closed forms proved.**

*AP and the window test.* The square A at position p is A₀ + (p − p₀)s (mod m), so it has period M = m/g,
g = gcd(s, m); in a window of more than M positions two positions share A, hence a digit: lines 499 (window
[2, E − 1], E − 2 > M) and 531 (window [z₂ + 1, E − 1]). "Does digit d occur at a window position": solve
(p − p₀)s ≡ A − A₀ (mod m): no solution unless g | r, else p − p₀ ≡ (r/g)(s/g)⁻¹ (mod M); the smallest such
p ≥ p_lo is p₀ + t, or lifted by multiples of M (p_lo ≥ p₀ on both sides); hit iff p ≤ p_hi. **Proved;** `ap_hit`
implements it (lines 446–457).

**(9) A sieve discard is safe.** `low_sieve(c, E) = 0` only after exhibiting two equal letters among positions
0 … E − 1 of the low expansions (definitional digits 0, 1; closed-form square digits 2 … E − 1; closed-form cube
digits 0 … E − 1), so K_c ≤ E, J_c ≤ E − 1 < E: c cannot be needed at cut E. `high_sieve(a, E) = 0` only after
two equal significant letters at depths ≤ E − 1, so P_a ≤ E − 1 < E. Missing a repeat only keeps a digit (exact
end computed by `lowK`/`highP` and the digit listed only if its exact end reaches the cut: lines 579, 591).
**Proved.** The skips at line 573 (z₂ + z₃ ≠ need ⇒ P_a ≤ 3 < E) and line 571 (need > 0 ⇒ z₃ ≥ 1 ⇒
a < A31: if z₃ = 0 then a³b ≥ m³ so a²b ≥ m² b^(1/3) > m², z₂ = 0, sum 0) are proved by (4); `zthr` computes the
three thresholds by monotone scans (lines 546–557).

**Margins.** The only rule that needs a margin is HIGH: 5 is used, 4 suffices (proof in (4)). The cut logic in
(6) uses the margin consistently (L − 4 − P, and L − 3 − H_c for "P ≤ H_c − 1").

## 2. The code against the chain

**Every discard, its justification, and whether the code implements it exactly**

| where (line) | what is discarded | justified by | exact? |
|---|---|---|---|
| 244, 602 | b ≡ 1 mod 5, L < 2 | (1) | yes |
| 259/646 (`v ≤ hi = min(J_c, L−1)`) | v ≥ K_c | (3) LOW | yes (J = K − 1) |
| 641 `lo = L − P − 4` | v ≤ L − P_a − 5 | (4) HIGH | yes |
| 642 `lo = L − 2` | a = m, v ≤ L − 3 | (5) AM | yes (L ≥ 3 in production) |
| 644 | c = a | definition | yes |
| 648 | digit sum | (3′) | yes |
| 571, 573 | a ≥ A31 when need > 0; z₂ + z₃ ≠ need | (4) bounds, (9) | yes; digits skipped here never meet a run-time check (a wrong `zthr` was still caught, m08; a skipped class was not, m07, §3) |
| 574, 586 | sieve discards | (8), (9) | yes |
| 579, 591 | exact end below the cut | (6) | yes |
| 621, 627–629 | cuts L_c, H₂ | (6) | yes, inequalities in the right direction, no off-by-one |
| 493 | repeat among definitional low positions 0, 1 | (3) | yes, all six pairs |
| 494, 526 | s = 0 | (8) | yes (E ≥ 4 resp. E ≥ 8) |
| 499, 531 | square period shorter than the window | (8) | yes: window [2, E − 1] has E − 2 positions, [z₂ + 1, E − 1] has E − 1 − z₂ |
| 500, 510 | cube or low square digit 0/1 hits the AP window | (8) | yes |
| 539 | only significant cube depths j ≥ z₃ + 1 probed | (4) | yes |
| 187–190 | exact | (7) | yes |

Edge cases: c = 0 (J = 0: positions 0 of n², n³ are both 0) and c = m (J = 1) are always taken exactly by
`lowK` (line 586); a = m never enters the high side; u = 0 or v = 0 never enumerated (v ∈ [1, L − 1]); a = 0
never (a from 1). Smallest production base 101 (L = 21, H_c ≥ 8, all windows non-empty); largest 16,000,000
(L = 3,200,000). b ≡ 0 mod 5: need = 0, no length rule, every a ≥ A31 goes through the high sieve at cut h.

**Integer ranges at b ≤ 16,000,000** (m < 2²⁴, m² < 2⁴⁸, m³ < 2⁷²):

| expression | largest value | type | fits |
|---|---|---|---|
| `lowK` p₂, q·B, d·Q₂ | m² ≈ 2.56·10¹⁴ | int64 | yes |
| `lowK` p₃, e·Q₃ | m³ ≈ 4.1·10²¹ | int128 | yes |
| `highP` r₂·B in `divstep` | 2⁷² (quotient < b) | u128 → u64 | yes; x86 `divq` precondition hi < d holds |
| `highP` r₃·B (m³ ≥ 2⁶⁴, b > 2,642,246) | < 2⁹⁶ | u128 | yes |
| `mul` t = r + x·y + carry | b² + 2b < 2⁴⁸ | u64 | yes |
| `digsum_ok` u·a + v·c, s² | < 2⁴⁷ | u128 | yes |
| `low_sieve` c²·3 + k₂; X_q·6 + …; X_m | < 2⁵⁰; < 2⁵¹; < 2m² | u64 | yes |
| `high_sieve` check: a³·b (r₃ before division) | < m³·b < 2⁹⁶ | u128 | yes; `qdiv` quotient < b |
| `sq_thr` β·b | < 2⁴⁸ | u128 | yes |
| `ap_hit` r·inv; (r/g)·inv | < m² < 2⁴⁸ | u64 | yes |
| `divm_` T·Rm, T < 2m² < 2⁴⁹ | Rm ≤ 2⁶³ + 1 | u128 | yes; exact for T ≤ 2⁶² (proved: error T·(Rm − 2^S/m)/2^S < T/2^S < 1/m when T < 2^S/m, 2^S/m ≥ 2⁶²) |
| `cub_digit` T, I | < 2m², < 2m² | u64 | yes |
| `zthr` a³·b at a ≤ A31 ≈ 6.4·10⁴; a³b² at a ≤ A32 ≈ 252 | ≈ 4.2·10²¹ | u128 | yes |
| `egcd_table` acc·x, ia·TI, sx·TI | < m² | u64 | yes; stored values < m in uint32 |
| `cpu_cap`, L, v, need, gen | ≤ 8,000,003 | int | yes |

No signed shift (all shifts are on unsigned values; `1 << 30` is a constant). No uninitialised read in the
production path (`apw_t`, `cub_t` fully set before use; `TG/TI[0]` and `[m]` are never read; `Res` is memset).
Every array index is a digit < b or a position < 3L + 9. One signed overflow outside production: `verify_base`
line 341, `(long)(L − 1) * M * M` overflows for b ≳ 2·10⁶ (diagnostic mode only).
Allocation at b = 16,000,000: `seen`, `XCNT`, `TG`, `TI` 64 MB each, `nonunit` 16 MB (freed), `XN/XS/XC`
25.6 + 51 + 77 MB (calloc'ed, touched only by `exact`), HL/LL small: ≈ 410 MB virtual, 146 MB resident measured (`/usr/bin/time -l c12x run 15999999 15999999`, M4).
`push` does not check `realloc` (a failure would crash with a signal: non-zero, not silent).

## 3. Self-checks and fault injection

**What the production run checks.** Low side, every digit sieved: definitional digits 0–2 of c²/m², −c³/m³ by
carries, compared with the closed form (square at position 2, cube at 0–2 — these three cube positions exercise
every parameter of the recurrence: lo, dlo, hi, dh, ddh). High side (every digit in `run`): fractional digits 1–3
by long division against the closed forms, and z₂, z₃ against the thresholds. Every modular inverse by one
multiplication. Every failure is `exit(3)` (non-zero), lowK/highP overflow of the cap `exit(2)`, allocation
`exit(5)`, write error `exit(4)`. **Not checked at run time:** `ap_hit` (threshold inversion, AP solving, window
bounds), the period tests, the skips at lines 571/573 for digits that never reach `high_sieve`, the cuts, the word
loop, the digit sum, `exact`.

**Fault injection** (`review/mutate.py`, `review/mtest.sh`, results `review/mtest.out`; on the M4). Detectors:
`selftest`; the run-time checks (exit 3 in `run 101 3000` or at 5 larger bases); `run 101 3000` output against the
reference; `stest 101 3000 1 10` (sieve vs exact ends); my brute force (`brute.py ends`) on the mutant's output of
101–3,000; 69 in base 10 (`fast 10 10`).

| mutant | change | selftest | run-time exit 3 | stest errors | brute-force bases differing | other |
|---|---|---|---|---|---|---|
| m00 | none | pass | – | 0 | 0 | 69 found |
| m01 | `ap_hit` window +1 | FAIL | no | 239 | 497 | |
| m02 | low period test `>=` | pass | no | 0 | 0 | **output identical: unreachable in all tested bases** (unsound only when M = E − 2) |
| m03 | high square window from a leading zero | pass | no | 2 | 85 | |
| m04 | high cube probes a leading zero | pass | no | 6 | 287 | |
| m05 | low A₀ residue off by one | — | **yes** | – | all | |
| m06 | inverse off by one in `ap_hit` | FAIL | no | 1,104 | 1,310 | |
| m07 | a digit class skipped (amax = A21) | FAIL | no | 0 | 579 | |
| m08 | `zthr` A31 one too small | — | **yes** | – | all | |
| m09 | cube second difference dropped | — | **yes** | – | all | |
| m10 | HIGH margin 4 in the word loop | FAIL | no | 0 | 80 | |
| m11 | digit-sum residue +1 | FAIL | no | 0 | 132 | 69 lost |
| m12 | low threshold +1 | — | **yes** | – | all | |
| m13 | high threshold +1 | — | **yes** | – | all | |
| m14 | low cut L − 3 − maxP | FAIL | no | 0 | 15 | |
| m15 | second-pass condition `>` | pass | no | 0 | 0 | **only an S-line diff against the reference** |
| m16 | `ap_hit` d = t not excluded | pass | no | 16 | 23 | |
| m17 | `lowK` cube step loses −e | FAIL | no | 981 | 460 | |
| m18 | `exact`: leading zeros of n² kept | pass | no | 0 | 0 | **silent everywhere** (a nice word with ℓ(n²) = 2L − 1 would be missed; my weakened-predicate control below would catch it) |
| m19 | `highP` length rule never fires | FAIL | no | 2,663,446 | 31 | |
| m20 | low cube window −1 (sound direction) | pass | no | 0 | 0 | survivor counts only; expected |
| m21 | low cube window +1 | FAIL | no | 130 | 31 | |
| m22 | AM lo = L − 1 | FAIL | no | 0 | 0 | |

Every unsound mutant except m02, m15, m18 is caught by at least two detectors; the run-time checks catch exactly
the closed-form and threshold mutants (5 of 22). m02 and m15 are boundary conditions that the proof in §1 (6), (8)
covers for the frozen code; m18 shows that no test exercised a *nice* verdict with a short n² until the control
below.

## 4. Positive controls

- **69 in base 10** through the production path (`fast_base`, `fast 2 100`): `W 10 6 9 1 1 NICE`, `nice=1`; the
  only nice word in 2–3,000. `exact()` directly (`review/xexact.c`): 69/base 10 nice, 68 not.
- **Weakened predicate** (`mut/wk.c`: `exact()` returns 1 for any word of total length b; nothing else changed):
  `run 101 3000` and the three bases 100,665, 101,625, 104,265 report NICE on 4,100 of 4,252 words and nice > 0 at
  111 bases; `review/weakcheck.py` recomputes ℓ(n²) + ℓ(n³) = b with big integers: **4,255 of 4,255 W lines agree,
  S-line nice counts consistent at 2,323 of 2,323 bases.** So the reporting path (W `NICE`, S `nice=`, checksum)
  and the length handling of `exact()` work with positive answers at production bases.
- **Long ends kept by the sieve** (the sieve's positive cases): every J ≥ h and every P ≥ cut found by my brute
  force is listed by `c12x` (§5), including the power rows 3¹⁰ + 1 (J = 6,562), 2¹⁶ + 1, 9·2¹³ + 1, 3¹¹ + 1 and the
  three bases near 10⁵ with long ends of b − 3.

## 5. Independent brute force (`review/brute.py`, Python big integers, written from the definition)

- **Every two-run word**: every base 2–150 with every root length L ≥ 2 (no length lemma), every base 151–300 with
  L = ⌊(b + 3)/5⌋: **299 bases, 611,953,325 words; exactly one nice word, 69 in base 10** (`bw_2_150.out`,
  `bw_151_300.out`). `c12x` (`fast 2 100`, `run 101 3000`): nice only at b = 10. Agreement.
- **Every digit's exact ends and the full survivor set**: J*(c) from the actual low digits of c…c (K digits, K
  grown to L), P_a by long division, then the survivors of LOW/HIGH/AM over all a and c, the digit sum, and each
  survivor's exact niceness; compared with `c12x run`'s J lines, A lines (at the S line's final cut), W lines and
  verdicts, S `nice=`. **Every base 101–10,000 (7,920 bases with a length class, 80.0 million digits) and 59,050,
  65,537, 73,729, 100,125, 100,665, 101,625, 104,265, 177,148, 196,609, 262,145 (2.5 million digits): 0 mismatching
  bases**; 2,123 J lines, 169,285 A lines, 4,262 W words, all identical (`be_101_9000.out`, `be_9001_10000.out`,
  `be_sel.out`). The W-set equality checks the cut logic of (6) end to end, not just the sieve.

## 6. Answers to the coordinator's note (cost of `exact()`)

(1) Yes: measured independently before the note (D1: 9.1·10⁻⁹ L² s/word on the M4, ≈ 26 h near 1.6·10⁷). Other
steps whose cost could explode on rare inputs, checked: the second high pass at a tiny cut H₂ (if some J ≥ L − 5)
and the low pass at L_c < 4 run `highP`/`lowK` on every digit — O(b^1.5), about the cost of `c12_128 search` (90 s
at 4·10⁶, so minutes at 1.6·10⁷): bounded, not explosive; the word loop is O(1) per triple before the digit sum
(447,115 triples at 14,821,685: fine). Only `exact()` explodes.
(2) For the replacement I would want: the identity proved in writing (and the remainder-zero check shown to fail on
a corrupted product); multi-limb carries and every product bounded at b = 16,000,000; the length computation of n²
and n³ (leading zeros: both z₂ ∈ {0, 1}, z₃ ∈ {0, 1, 2} reached in tests); agreement with the schoolbook `exact()`
on every W word of 101–3,000 and of the selftest bases, **under the weakened predicate as well** (length only, and
"first repeated letter position"), so that positive verdicts are compared, not just "not"; 69 in base 10; a
mutant set like §3's for the new routine; its worst-case time at b = 15,999,999.

## 7. Process

Forbidden files: none opened (`DESIGN.md` read: lines 1–25 preamble and §§2–4; not §1). Rule slips: the shell
wrapping my two words runs sat idle at `nice` 5 (not 19) for 37 min, and with it four processes of mine existed
(three computing); the five ~1 s `c12x run` calls making `run_sel5.ref` ran without `nice`. Nothing of mine is
running on the M4 or ivory (checked 18:38 UTC). No file changed except `REVIEW.md` and `review/`.
