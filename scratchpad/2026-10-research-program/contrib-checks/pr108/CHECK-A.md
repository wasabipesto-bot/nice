# PR 108 (`contrib/lumen/o8/`, issue 107): referee A

Read at working copy `1157ebd`; run 2026-12-20 02:23–02:59 UTC (`date -u`). Working files: `contrib-checks/pr108/A/`;
computation on eventeo in `~/research/contrib-check-pr108-a/` (two processes at most, `nice -n 15`, 3 GB cap).

## Verdicts

- **Computed part (§5): VERIFIED IN FULL, by an independent program.** My own C program (`A/o8a.c`, 128-bit
  integers; `verify.cpp`, `counts.js`, `audit.py`, `controls.py` read, none run or copied) enumerated the families
  for every prime 1,890,000 ≤ P < 200,000,000 and found a square/cube collision inside the windows of §1 **at both
  ends of every digit instance**: 229,692,487 ordinary instances plus the 21,875,198 §4 digits x = 4P ± 2, i.e.
  251,567,685 instances × 2 ends = 503,135,370 certificates, each re-verified by a separate exact digit
  formula. **0 instances without a certificate.** Every count of the contributor's table is reproduced exactly.
  This is the clean full run that the contribution lacked.
- **Written reduction (§§1–4): PROVED, WITH THE REMARKS BELOW** (no gap found; the analytic inputs are the cited
  XII5 Lemmas 1–8 and the E8/B8 one-end machinery, used as checked before, C12.30/C12.34; every explicit margin
  recomputed exactly; §4 is moreover confirmed computationally for every prime, so the result does not depend on
  the §4 sweep).

**Recordable statement.** For every prime P with 1,890,000 ≤ P < 200,000,000, m = 8P, b = m + 1: every digit x
(0 ≤ x ≤ m) outside 𝒦₈ = {x : gcd(x², m) = 4, x³ ≡ ±8 or ±24 (mod 4m)} has J(x), K(x) < 0.5994·P (J only for
x = 0). Since 0.5994·P < L − P − 1029 (P ≥ 1.715·10⁶) and P₀(8) = 6216·8^(11/4) ≈ 1,892,381 > 1,890,000, this is
(O8) of `PUSH24/XII14/PROOF.md` §6 for P₀(8) ≤ P < 2·10⁸; with C12.30 as recorded (0.5999·P < L − P − 1029 for
P ≥ 2·10⁸, same 𝒦₈) **(O8) holds for every prime P ≥ P₀(8)**. Trust: written reduction resting on XII5 Lemmas 1–8,
[C12], E8 §1 and B8 §1.1 (all checked earlier here), plus one exhaustive computation (this report; a second
independent one by referee B is separate); Lean covers only the reflection criterion and the hit arithmetic.

## (1) The finite part, own implementation

Program `A/o8a.c` (outputs `A/combined.totals`, `A/full{0,1}.{totals,log}`, sample `A/sample.tgz`, 49,872 lines).

- **Primes:** odd-only sieve to 2·10⁸; 10,937,599 primes, first 1,890,019, last 199,999,991, 5,469,232 ≡ 2 (mod 3)
  (all equal to NOTES.md).
- **Enumeration, wider than the ten rows:** for EVERY Q ∈ {2, 4, 6} and every even t with 2 ≤ |t| ≤ 14 (odd t is
  impossible for even Q: Qy³ − t is odd; |t| = 16 is §3.2's analytic case), both signs: roots of Qr³ ≡ t (mod P) by
  my own method (P ≡ 2 mod 3: r = c^((2P−1)/3); P ≡ 1 mod 3: Euler test c^((P−1)/3) = 1 for absence, otherwise a
  3-Sylow discrete log (Pohlig–Hellman) for one root and ω, ω² for the others; every root cubed and checked, the
  three distinct); the negative sign by r ↦ P − r; lifts y = r + jP, j = 0..3; exact test 8P | Qy³ − t (128-bit)
  and gcd(A, Q) = 1. 𝒦₈ membership is tested directly from its definition (skipped digits counted), and s = 4 is
  NOT skipped: those digits are certified like the others.
- **Result:** instances occur only in the ten rows of §3.2 and in (2, ±2), (2, ±6), and every instance of the
  latter two is in 𝒦₈ (32,812,658 skipped digits, none in any other row). The other nine (Q, |t|) give zero
  instances. So no family is lost among even Q ≤ 6, |t| ≤ 14.
- **Certificates:** for each instance and each end, a search over cube positions (consecutive runs of 192 positions
  from 4,096 starting points spread over the window; the cube phase stepped by multiplication by b or b⁻¹ modulo m³)
  proposes (p, j); the hit is then re-verified from scratch with direct formulas:
  square digit p ∈ [2, E − 3] (high: digit p after the point of x²/m²; low: digit p of the b-adic x²/m², p above the
  bottom carry, which is checked), cube position j ∈ [3, E − 4] after the point (high, i.e. k = j − 1 ∈ [2, E − 5])
  or j ∈ [0, E − 1] of −x³/m³ (low, k = −j − 1 ∈ [−E, −1]): exactly the windows of §1. Longest search: 32 runs.

| Q | t₀ | positive roots (mine = NOTES) | instances tested, both signs (mine = NOTES) | negative sign |
|---|---|---:|---:|---:|
| 2 | 8 | 10,937,959 | 43,751,836 | 21,875,918 |
| 2 | 10 | 10,936,159 | 10,936,159 | 5,471,094 |
| 2 | 14 | 10,936,552 | 10,936,552 | 5,466,115 |
| 4 | 4 | 21,874,333 | 21,873,468 (+21,875,198 §4 digits) | 21,874,333 |
| 4 | 8 | 10,937,959 | 43,751,836 | 21,875,918 |
| 4 | 12 | 10,938,325 | 21,876,650 | 10,938,325 |
| 6 | 2 | 10,938,325 | 10,938,325 | 5,469,983 |
| 6 | 8 | 10,938,643 | 43,754,572 | 21,877,286 |
| 6 | 10 | 10,936,255 | 10,936,255 | 5,469,427 |
| 6 | 14 | 10,936,834 | 10,936,834 | 5,468,691 |

Totals: 229,692,487 tested + 21,875,198 special = 251,567,685 certified at the low end and 251,567,685 at the high
end; **0 without a certificate**. Wall time 1,430 s per process (two processes).

**Validation of my own code** (scripts in `A/`): direct digit formulas against long division / b-adic iteration
in Python integers (`ref.py`; 92 (m, x) pairs × 40 positions × 4 kinds, including m = 8P at both ends of the range;
0 mismatches), at large positions against `pow(b, j−1, m^k)` and b-adic inverses (positions up to 1.2·10⁸; 0
mismatches); the stepping recurrence and the square-position inversion against the direct formulas over 2.3·10⁵
positions (0 mismatches); the enumeration against brute force over all y for every prime 5–700 and four primes
near 1.89·10⁶ (both residues mod 3): identical except P = 7, where P | t (impossible in range); the certificate logic
against exact ends J, K computed from the definitions of XII2 §0 at all primes 101–419 with three window sizes:
4,667 hits, every one with true end < E, 0 contradictions (`t_cert.py`).

## (2) §5.1 multiplicities (proved)

Write the instance condition as Qy³ ≡ t (mod 8P), y ∈ (0, 4P), gcd(A, Q) = 1. Roots of −c are the negatives of
the roots of c, so both signs have the same root count.
- **t₀ = 8:** 8 | Qy³ forces y even (Q ∈ {2, 4, 6} is not ≡ 0 mod 8); two of the four lifts are even. A is odd:
  (Qy³ ∓ 8)/8 ≡ ∓1 (mod 2) because 16 | Qy³ (y³ ≡ 0 mod 8, Q even); at Q = 6, 3 ∤ A since 6y³ ∓ 8 ≢ 0 (mod 3).
  Multiplicity 2 per sign, 4 per positive root.
- **Q = 4, t₀ = 4, 12:** 4y³ ≡ 4 (mod 8) forces y odd: two odd lifts y, y + 2P. A' − A = ((y+2P)³ − y³)/(2P) =
  3y² + 6Py + 4P², odd; so exactly one has A odd. 1 per sign, 2 per positive root.
- **Q = 2, 6, t₀ ≡ 2 (mod 4):** Qy³ ≡ ±t₀ (mod 8) forces y odd with y mod 4 fixed (odd cubes ≡ their bases
  mod 8): of the two odd lifts y, y + 2P exactly one per sign. For odd y, (4P − y)³ ≡ 4P − y³ (mod 8P) (the term
  12Py² ≡ 4P), so Q(4P − y)³ ≡ −Qy³ (Q even): the candidate of the other sign is 4P − y, and A + A' = (Q/2)(y² − y(4P − y) + (4P − y)²) is odd; 3 ∤ A at Q = 6
  since 3 ∤ t₀. **Exactly one across the two signs.**
The data agree: the mult-4 and mult-2 rows are sign-symmetric, the mult-1 rows are not (e.g. (2, 10): 5,471,094
negative of 10,936,159). The corrected aggregate check (row total = multiplicity × roots; sign symmetry only for
multiplicity > 1) is the right one. Completeness: cubing is a bijection mod P for P ≡ 2 (mod 3); for P ≡ 1 a
cubic has ≤ 3 roots, and c^((P−1)/3) ≠ 1 excludes roots; y ↔ x = 2y covers 0 < x < m.

## (3) What a hit certifies (§5.2, `reject`)

If J(x) ≥ E, the low E digits of x²/m² and −x³/m³ are 2E distinct values ([C12]); the windows (square 2..E − 3, cube
0..E − 1) are inside. If K(x) = u ≥ E, the forced digits z₂+1..u − 3 and z₃+1..u − 4 are distinct, z₂ ≤ 1, z₃ ≤ 2
(x²/m² > b⁻², x³/m³ > b⁻³), so square 2..E − 3 and cube 3..E − 4 (k ∈ [2, E − 5]) are inside; no monotonicity is
needed (the set at E is a subset of the set at u). One equal value across the two powers therefore gives end < E,
and an integer end < E = ⌈0.5994P⌉ means end < 0.5994P. The square label formulas are XII5 Lemma 1 (the low carry
never passes digit 1), which my direct digits confirm. `reject` states exactly this integer step: a hit
(`sq` = the closed form of the cube digit, `cube` linking it to `Wall.digit` = ⌊b{F(k)/m}⌋) refutes `forced`.
The link from `forced` to the ends is the written argument above, not Lean. My run does not use their search or
their arithmetic; it re-derives the digits.

## (4) §§1–3 as a proof

`A/rational.py` (exact fractions; π from Euler's atan(1/2) + atan(1/3), sine by alternating Taylor bounds,
square roots by integer roots; output `A/rational.out`): **126 inequalities, 0 failures**, both as written with
the generic constants (valid for all P ≥ 1.89·10⁶ by the monotonicity noted in each line) and at P₀ = 1,890,019
exactly (E₀ = 1,132,878, T₀ = 566,436). Tightest margins: median cost 0.36671 (< .367; exact at P₀: 0.36649);
even median 0.12971 (< .130); |t| ≥ 18 exclusion 0.49967; Q = 8 0.49968; w-table entries; C(9,69) = .1300,
C(7,89) = .13028 against .132; case II .629/2 vs .3112. The fifteen wⱼ ≥ 2W(jP/b) and Σ = 7.508 are exact. The
§2.1 coefficient formulas |c(u)| and the closed-form sums (≤ 1.16, ≤ 4/π) were checked numerically
(`A/coef.py`, double precision, not rigorous; max 1.061 and 1.2732).

Logic read: the case I separation (q²ν³ = i³τ² over ℤ, 2-adic order, ν ≡ i (mod 8) against s ≡ 1 (mod 8) forcing
8 | j, excluded since j ≠ 8; also i = 0) is correct. Even x: |U(jP)| = D_T(jY/(8P)) (r = 1, X = 8Y), some
D_T ≥ .049 gives (4) with 1 ≤ Q ≤ 15, 0 < |t| < 40, then |t| ≤ 17, Q ≤ 9; gcd(Q, t) = gcd(Q, 8) follows from
gcd(Q, A) = 1; odd Q by the reflection; Q = 8 forces |t| = 8 after |t| = 16 is removed for all even Q; Q ∈ {2,4,6}
remain, and the computation confirms that only the ten rows and (2, ±2/±6) ⊂ 𝒦₈ carry digits. **Reflection vs
`reflect`:** QX = m(8A) + 8t and 8t(S − 1) + 16A = mv are (4) and the progression times 8; S odd ⇒ v even, Q odd,
so `parity` holds; e ≡ S (mod 2); the two pairs (S ± Qj)/2, j = e, e + 16, lie in the window since
2(E − 7) − 324 > P (exact) and Qj/2 ≤ 81; `digit` = ⌊b{F(k)/m}⌋ for negative k too (Wall `digit_eq`). The
conclusion (equal cube digits at two distinct window positions) contradicts distinctness. Matches.

## (5) §4, x = 4P ± 2

Checked: these are the only s = 4 digits outside 𝒦₈ (x ≡ ±2 mod P, x ≡ 2 mod 4 gives x ∈ {2, 4P ± 2, m − 2},
and 2, m − 2 ∈ 𝒦₈ since x³ ≡ ±8 mod 4m), x³ ≡ 16P + 8ε (mod 32P) ∉ 𝒦₈, B = 2P + 2ε ≡ 0 (mod 4), the identities
for Y/(8P²) and Y/P = 2a + ε/P (a odd), and the numerical sweep conditions (in `rational.out`). The sweep's
covering argument was read but not re-derived line by line; it is not needed: **my run certifies both ends of
both §4 digits for every one of the 10,937,599 primes** (21,875,198 instances, 0 failures).

## (6) Consequence

L ≥ 1.6P + 0.4, so 0.5994P < L − P − 1029 once 0.0006P ≥ 1029, i.e. P ≥ 1,715,000 (exact check at both ends of the
range: E − 1 = 1,132,877 < 1,132,983 at P₀). With C12.30 (0.5999P from 2·10⁸, same 𝒦₈, recorded in EXPERIMENTS)
(O8) holds for every prime P ≥ P₀(8); the range here starts below P₀(8).

## Remarks (no gap)

1. NOTES.md §"Count cross-check": the table and the identities all reproduce; the run record's history (no clean
   full run, reconstructed files) is superseded by this run for the counts and the certificates.
2. §2.3 "|τ| is a cube by prime valuations" uses ν³ = i³τ² with |τ| ≤ 15, odd: fine.
3. The §2.1 sums were checked only in floating point here (they are E8/B8 material at a new endpoint); the
   margins built on them (1.17, 1.282, .184, .201) are exact.

## Lean

Scan of `O8.lean` and `two-pair/Wall.lean` (working copy, unmodified; sha256 65f47402… and 09eb0b99…): only
`#print axioms` lines; no `sorry`, `native_decide`, `axiom`, `IO`, `extern`, `implemented_by`, macros. Compiled on
eventeo in `~/research/contrib-check-pr108-a/lean/` (links as in pr106-a; systemd scope 7500M; `lake env lean -R
src`): **Wall exit 0, O8 exit 0, Ax (my `#print axioms`) exit 0**; `reflect`, `reject`, `cube`, `Wall.criterion`
depend on [propext, Classical.choice, Quot.sound] only. Logs `A/lean/`. They prove the reflection criterion for the
inputs of §3.1 and that a hit refutes `forced`; not the analytic part, not the link to the ends, not the
enumeration.

## Not checked

The E8/B8/XII5 analytic machinery itself (cited, checked earlier); a rigorous (interval) proof of the §2.1
closed-form sums; the §4 sweep line by line (replaced by computation); the contributor's programs (not run, by
rule).

## Rule breaches

None. Nothing written under `/tmp` or `/dev/shm` on ivory; all computation on eventeo, two processes, detached run
with PIDs 4506, 4507 recorded (`pid0`, `pid1`), both exited; nothing of mine left running on ivory or eventeo.
