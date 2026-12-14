# XII-9: conjecture 12 for the bases b = 9M + 1, M prime: sketch (written 2026-12-14 07:35 UTC, before any run)

Not a proof. The kill test and its rule come first and were fixed before the first run; the plan follows.
Notation: m = b − 1 = 9M, L = ⌈b/5⌉, X = x³, s = x² mod m, g = gcd(x², m); J, K the two ends
(`PUSH24/XII2/PROOF.md` §0). 𝒦₉(m) = {x : gcd(x², m) = 9, 2x³ ≡ ±27 (mod 9m)} (`PUSH24/XII8/PROOF.md` §0).

## 0. What has to be shown

After Theorem 3 of XII-8 (no nice word with both digits in 𝒦₉(m), m = 9M ≥ 949,000) and its Lemma 2(c) (a nice
word has u ≤ m/gcd(a², m) + 4, v ≤ m/gcd(c², m) + 3), the base b = 9M + 1 has no nice two-run number as soon as

  **(S) every digit x ∉ 𝒦₉(m) has J(x) < 0.0885·m and K(x) < 0.0885·m.**

(Two non-class digits: K + J < 0.177·m < L. One class digit, one not: < 0.0885·m + m/9 + 4 < (m + 1)/5 ≤ L for
m > 9,744. The digits 0 and m have ends ≤ 2. The digits jM, 1 ≤ j ≤ 8, have gcd(x², m) ≥ M and square period ≤ 9.)

## 1. Kill test (rule fixed in advance)

**Program.** `ends.c` = the unmodified `PUSH24/XII6/bridge.c` (included as a source file) plus one driver mode:
for one base b it lists every digit 1 ≤ x ≤ m − 1 with J(x) ≥ C or K(x) ≥ C, C = ⌈m/25⌉, with the exact end
(the bridge's probe sieve at cut C, then its definitional recurrences `J_exact`, `K_exact` for the survivors).
The sieve discards a digit only on an exhibited collision inside the window, so the list is exact.
**Validation before use (ten bases):** `bridge sievetest b b+1 1 25` (every digit of the base: sieve decision
against the exact end) on ten bases b = 9M + 1 between 10⁴ and 2·10⁵, and the E lines of `ends` at cut 3m/40
against `bridge enum` on the same bases.

**Bases.** (i) every b = 9M + 1, M prime, 100,000 < b ≤ 1,000,000 (the range of the finished run `run1e6`);
(ii) a sample above: the first prime M ≥ each of 150 equally spaced points of [111,112; 900,000] (m from 10⁶ to
8.1·10⁶), and the first two primes above M = 10⁶, 1.2·10⁶, 1.5·10⁶, 1.75·10⁶ (m up to 1.58·10⁷, the program's limit
is 1.6·10⁷).

**Recorded per base:** for every listed digit its class in the list of §2 (g; the least (q, |t|) with
q·x³ ≡ small modulo g·m), whether it is in 𝒦₉(m), and the largest end of a non-class digit as a fraction of m.

**Rule.**
- (S) is **declared false** if any non-class digit has an end ≥ 0.0885·m at some base with m ≥ 500,000. Then I
  stop the proof of (S), say so here at once, list the classes of those digits, and look for the true statement
  (which mixed or non-class pairs pass the ends, and what excludes them in the middle).
- If non-class digits with an end ≥ 0.0885·m occur only for m < 500,000, (S) stands as a statement for M ≥ M₀ with
  M₀ above the last such base.
- If the largest non-class end is ≥ 0.075·m at some m ≥ 10⁶, Theorem C of XII-5 at α = 3/40 leaves no room and the
  proof must work at α = 0.0885 directly; noted, not a kill.
- Whatever the outcome, the largest non-class end by class is recorded, and every class whose digits reach the cut
  m/25 is named: these are the classes a proof must treat by something sharper than the certificate.

**Result:** see §4 (added after the run).

## 2. Theorem C specialised to m = 9M (the list a proof has to go through)

Theorem C of `PUSH24/XII5/PROOF.md` at α = 3/40 (m ≥ B₁ = 7,940,196; R = 11,174; H = 87.32): a digit x < m with an
end ≥ 3m/40 has integers r | m/d (d = gcd(x³, m)), r < R; e₀ | d with gcd(e₀r, X) = e₀; 1 ≤ p < 2e₀r coprime to e₀r;
and (r odd) p·X ≡ τ′ (mod e₀m) with 0 < |τ′| ≤ H·e₀·r^{3/4}, e₀ | τ′.

For m = 9M, M prime, M > R, M ∤ x (the digits jM have ends ≤ 13 by the square period):
- **3 ∤ x** (g = d = 1): r ∈ {1, 3, 9}, e₀ = 1, p < 2r coprime to r:
  **p·x³ ≡ τ (mod m)**, with (r = 1) p = 1, |τ| ≤ 87; (r = 3) p ∈ {1, 2, 4, 5}, |τ| ≤ 199;
  (r = 9) p ∈ {1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17}, |τ| ≤ 453.
- **3 | x**, x = 3x′, 0 < x′ < 3M (g = d = 9): m/d = M, so r = 1; e₀ ∈ {1, 3, 9}:
  - e₀ = 9: p ∈ {1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17}, **p·x′³ ≡ t (mod 3M)**, 0 < |t| ≤ 29 (τ′ = 27t);
  - e₀ = 3: p ∈ {1, 2, 4, 5}, **p·x′³ ≡ t (mod M)**, 0 < |t| ≤ 9 (τ′ = 27t);
  - e₀ = 1: **3x′³ ≡ t (mod M)**, 0 < |t| ≤ 9 (τ′ = 9t).
  𝒦₉(m) is e₀ = 9, p = 2, t = ±1.

## 3. Plan for the proof of (S) (to be revised by the data)

- g = 9, x ∉ 𝒦₉: for these digits the cube phase seen by the resonant frequencies jM is exactly linear
  (|U(jM)| = D_T(j·x′³/(3M)), as in XII-8 Lemma 3(c)), so the certificate of XII-7 (Theorem 1) is an explicit
  function of ξ = x′³/(3M) mod 1. Expect: it closes every ξ except neighbourhoods of a/q with small q (the classes
  q·x′³ ≡ t mod 3M with small t); the lossy law of XII-7 §5 says which. The residual classes need:
  q = 1 (x′³ ≡ t mod 3M): reflection walls at spacing M/2 (analogue of Lemma W of XII-2: end ≤ m/18 + O(√M));
  q ≥ 3: exact counting (Lemma R of XII-7) or a sharper certificate.
- g = 1: no coset separation is possible (the square digits run through all residues modulo 9), but the
  certificate sees the 16 frequencies jM, 9 ∤ j, with total weight 3.15; they cancel only if the nine
  sub-progressions of the square progression are equidistributed. This is the hard part; a reduction to a
  prime-modulus problem modulo M (positions ≡ p₀, k₀ mod 9) loses a factor 9 in both windows.
- Finite range below M₀: the all-digit program on the bases b = 9M + 1 only (list, cost on 20 bases, script).

## 4. Result of the kill test (added 2026-12-14 08:21 UTC, after the runs; nothing above was changed)

Validation passed (`validate.out`). Runs: 158 bases above 10⁶ (m up to 1.575·10⁷) and all 9,199 bases
100,000 < b ≤ 1,000,000; every digit with an end ≥ m/25, exact ends (`kt_high.*.out`, `kt_low.*.out`,
`kt_all.summary`).

- **No digit outside 𝒦₉ has an end ≥ 0.0885·m in any of the 9,357 bases.** By the rule, (S) stands; no redirection.
- Largest end of a digit outside 𝒦₉: 0.0645·m below 10⁶ (b = 291,430), 0.0621·m above (b = 2,286,640); both are
  digits of the class (2; ±3) (2x′³ ≡ ±3 mod 3M), whose law is 5/81 = 0.0617.
- No non-class end reaches 0.075·m, so Theorem C at 3/40 would see no non-class digit at all; the room between the
  truth (0.0645) and the need (0.0885) is 0.024·m.
- Classes whose digits reach m/25 (these are the ones a proof must treat by something sharper than a crude
  bound): (2; ±3) (0.0645), (1; ±1 … ±4) (0.0556 = 1/18: reflection walls), (1; ±5) (0.053), (4; ±1) (0.052, only for
  b < 10⁶), (1; ±6), (3; ±3), (2; ±5) (≤ 0.044). **All of them have 3 | x; no digit with 3 ∤ x reaches m/25.**

What happened to the plan of §3: the certificate was evaluated at α = 0.0885 directly (no Theorem C); it leaves
17 + 78 classes; a wall lemma with step 9q closes the 62 with odd q⁰; the 5 + 27 with even q⁰ remain (the certificate
is too lossy for the five with 3 | x, and uses |V| ≤ 1 at the sixteen frequencies jM for the 27 with 3 ∤ x).
`PROOF.md`.
