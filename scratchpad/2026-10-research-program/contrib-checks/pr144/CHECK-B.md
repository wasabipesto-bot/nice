# PR 144 (`contrib/lumen/shift-progressions/`, issue 143): referee B

Working copy `d6fdf73`. Own files: `contrib-checks/pr144/B/` (`FIRST.md`; `rows.py`, `cover.c`, `enum.py`,
`digits.py`, `adv.py`; outputs in `B/out/`). All computation on the M4 in `~/claude/contrib-check-pr144-b/`,
`nice -n 19`, one process at a time, every run under ten minutes in the foreground. Contributed `pilot.cpp`,
`controls.py`, `reproduce.sh` read, not run, not copied.

## Verdict

- **Written reduction (long end ⇒ failed covering for its key): PROVED AS STATED**, with notational slips only
  (below). I re-derived it from `unit-residuals/PROOF.md` §§2–3 and XII15 Lemmas A, B and get the same two arcs
  term for term; every inequality is in the safe direction.
- **Lean lemmas (`Orbit.lean`): what they state is correct and is what the notes use** (read in full; scan clean;
  not compiled by me: B does not compile). They prove the one-step integer identities and two integer circle
  lemmas only, not the reduction or the covering.
- **Computation: CONFIRMED IN KIND, by my own exact program, not by re-running theirs.** My complete
  (non-greedy) covering decision over the same arcs and the same band/start partition accepts **45,526 keys**
  (46,231,280 old rows, 2,624,627,280 bits) ⊇ in count the claimed 45,382 (46,105,184 rows). Their list
  `passed.txt` is not in the repository, so membership of each of their keys in mine was not checked; by the
  logic (a passing greedy pair at a band implies my exact test passes at that band) theirs should be a subset.
  The accounting totals reproduce exactly.
- **Recordable statement.** For 16,000,000 ≤ m < 10⁹, a unit digit x, Z ∈ {±1, ±2} with h = m/gcd(m, x − Z) in
  the ordinary caps (|Z| = 1: 10 ≤ h ≤ 100; |Z| = 2: 2 ≤ h ≤ 64) and h ∤ x + Z: if the key
  (h, |Z|, sA mod h, sB mod h, gcd(e, h)) (s = sign Z) passes the covering for both directions, then neither end
  of x is long; the collision is found at some k = ε(r + nh), n < 160, |k| ≤ 16001. Written + computed; partial;
  no Remaining field discharged (as the notes say).

## 1. Foundations re-derived

From XII15 §0–2 (g = 1 for units): with F(k) = X(C + k/m + 1/m²), A = F − εx²/m = t + j, z = {F/m + εx²/m},
Lemma A gives D(k) = the square digit at address Rj mod m whenever 0 ≤ z + t < 1 and 1/b ≤ z < 1 − 1/b; Lemma B(b)
forbids that for k in the cube window and address in 𝒜 when the end is long. Unit-residuals (1) (strict, address
in [7/m, 1/10 − 7/m] ⊂ 𝒜 since E ≥ m/10; εk ∈ [2, 39001] ⊂ window since E ≥ 1.6·10⁶) is therefore sufficient. ✓

Key derivation (mine). Along k → k + εh with i fixed: P gains εh²e, so τ is constant and ⌊P/h²⌋ gains εe exactly;
ΔV/h³ = ek + (eG + ψ)/h, so the cell phase moves by εA/h mod 1 **exactly**, A = ψ + Ge; ΔY/h² = D[(a + hLx)(hk + G)
+ Rψ + 3ua], so ΔY/(Dh³) ≡ (aG + Rψ + 3ua)/h and (Rψ + 3ua)x² ≡ −a²(2x + Z) (mod h) gives B. The phases are
**exactly linear in n modulo 1**, the slopes depend only on (h, Z, a, x mod h), and the starting phases (p, q) are
arbitrary reals mod 1; a cover of the whole torus for every λ in the band and every r in the start range is
therefore a proof for every row of the key, whatever N, i, r. The reflection for Z < 0: the reflected increments
are sε·A_row = ε·(sA_row), so a negative-Z row at end ε is the key (sA, sB) at direction sign ε; since the band
depends only on sign·A and sign·B, requiring both signs covers both ends of both signs of Z. ✓

Arcs (mine, then compared): term n is safe if q ∈ [−dnB/h − l/D + H, −dnB/h − u′/D + 1/10 − H) and p avoids the
closed arc [−dnA/h − u′ − K, −dnA/h − l + K + g/(2h)], with l, u′ the bounds of z³Cλ over the band and start
range (C ∈ [aₙ(aₙ−1)/2, bₙ(bₙ+1)/2] holds at both ends since C(−K) = K(K+1)/2), H = (E+50)/(DM),
K = (E+F+2)/M. Checks: true address ∈ [H − (E+D+2z+2)/(DM), …] ⊂ [7/M, 1/10 − 7/M] because 50 − D − 2z − 2 ≥ 7D
(z = 2: 40 ≥ 28; z = 1: 45 ≥ 7); the cell segment from z to z + t is [pₙ + drift − |w|, pₙ + drift] with
|w| ≤ g/(2h), thickened by E/M + 1/M (cell margin, 1/M > 1/b) and (E+F)/M (offset), both ≤ K. Identical to
`pilot.cpp`'s integer endpoints after scaling by Q = 2hDMT (all endpoints integral, no rounding). The greedy
pair test and the advance are sound (Lean `apart`, `jump`); the vacuous cut (lo+1)/T ≤ 2/125 is exactly m ≥ 10⁹.
Error bounds re-derived: |δ − Z³Cλ| ≤ (3D|k| + 3z + D + 1)/M and |σ| ≤ (z³|k| + 4D + 1)/M, using
(8·39001 + 12)/m + 8/m² < 1 for the λ², λ³ terms. ✓

## 2. Tests (exact integers / fractions)

| test | instances | failures |
|---|---:|---:|
| T1: δ, σ and (7) as exact reals, the bounds E/M, F/M, and the address error ≤ (D+2z+2)/M when \|t\|<1, at real rows, k ∈ {2, random, 16001}·ε, i = 0, 1 | 480,000 | 0 |
| T2: phase law (P mod h², cell += dnA/h, address += dnB/h, mod 1) at every term of every progression | 13,060,480 | 0 |
| drift z³Cλ inside [l, u′] for a random band containing the row | 13,060,480 | 0 |
| T3: arc-safe term ⇒ condition (1) exactly (random band T ∈ {1…128}, full or random start subrange) | 677,961 safe terms | 0 |
| T4: rows (40,000; half random, half at the m-ends) × ends × every valid (r, i): direct collision in n < 160 | 81,628 progressions | 7,820 misses, **all on keys my cover rejects for that sign** |
| accepted-key progressions with a direct collision | 53,715 / 53,715 | 0 |
| adversarial: 30 hardest accepted keys (most band attempts), 1,000 real rows each, both ends, all (r, i), tightest band; min safe terms per progression | 60,000 progressions, 727,079 safe terms | 0 unsound, 0 with no safe term, 0 misses; minimum 2 safe terms |
| real digits from definitions (long division, b-adic iteration): the cube digit at the found k equals the square digit at ρ = Rj mod m | 300 rows (142 with i = 1, 109 with \|Z\| = 2) | 0 |
| exact ends J(x), K(x) of those 300 against ⌈m/10⌉ | 300 | 0 long (largest end 74,706) |
| own enumeration: rows 59,650,440, skipped 1,092,528, h = 1 at z = 2: 8, bits 3,301,034,936, keys 57,471 | — | equal to the notes |

Sample coverage among accepted-key progressions: 26,374 with i = 1, 13,441 with gcd(N, h) > 1, 26,673 with Z < 0,
17,956 with |Z| = 2 (6,067 with x even), m near 1.6·10⁷ and near 10⁹; 1,943 row-ends had two valid starts, both
tested. **Adversarial phases:** I could not break "the starting phases can be forgotten": the phase law is exact
(T2), the arcs are conservative (T3, the smallest true margin on a safe term was ≈ 17,000/m), and on the hardest
keys the rows nearest the worst torus point still had ≥ 2 safe terms. Every failure found was a failure of the
covering, correctly reported by the covering.

## 3. Slips (none affects the result)

1. Notation collisions with the cited proof: `b` is both the base and the bound on |k| ("|k| ≤ b ≤ 39001");
   E and F are error constants here but E = ⌈m/10⌉ and F(k) in the cited texts; A, B are increments here but
   A = F − εx²/m and B an error constant in `unit-residuals`; `a`, `b`, `u`, `v` reused in "Covering test" for
   bad-arc starts and widths. Read: E → E_δ, F → F_σ, the |k| bound → k̄.
2. "Bisect the band starting at T = 1 up to T = 128": `pilot.cpp` bisects the band only (no start splits) until
   T = 128, then the start range up to depth 3. Consistent; only sufficiency is claimed.
3. "Q ≤ 1.639·10¹²": the true maximum is 2·64·4·M·128 ≈ 1.05·10¹²; the stated bound holds.

## 4. Lean (`Orbit.lean`, with `Coordinates.lean` from `unit-residuals/`)

Scan for `#eval run_cmd IO unsafe initialize implemented_by extern elab macro syntax native_decide sorry admit
axiom opaque`: **no hits** in either file (only `#print axioms`). Statements: `identities` (ψ + ue)x² =
Z²(−a²(2x+Z) + hLe) and e + uX = Z²(a + hLx) from c + ux² = Z²hL; `forward`: P(k+h) ≡ P(k) mod h², V(k+h) ≡
V(k) + h²A mod h³ with A = a²(x+2Z) + Ga(x²+Zx+Z²) (unreduced), (Y(k+h) − Y(k))x² ≡ Z²h²·B′ mod Z²h³ with
B′ = −a²(2x+Z) + Gax² (B times x²), and 2(c − C) = (k+h)(k+h−1) − k(k−1) linking the free parameter C (c := C + hk + G);
`divide` gives ΔY = Z²h²w with wx² ≡ B′ (mod h); `unscale` inverts x² mod h; `apart`, `jump` are the integer
circle facts of the greedy cover. `/` is Int (Euclidean) division, equal to the floor for h² > 0. These are the
formulas of the notes; nothing about errors, arcs, bands or the enumeration is in Lean. Not compiled by me.

## 5. What is and is not established; what a discharge needs

Established (written + computed, my own code): for every row of an accepted key, both ends are excluded by an
explicit progression of 160 cube positions; the key test is a sound overcover of the old rows of those keys.
Not established: the ~12,000 failing keys (mine: 11,945 keys, 12,326,624 rows; theirs: 12,089 keys, 12,452,720
rows), the 8 rows at h = 1, |Z| = 2, the enlarged caps (#142), anything for m ≥ 10⁹ (C12.62), non-units. To turn it
into a discharge of the ordinary part of `c12_65b` (as stated in `F12S/Inputs.lean`, which also includes h ≤ 9
via Lemma T / C12.60, the rows h | x + Z via C12.65 (a), and m ≥ 10⁹): cover the remaining keys (longer
progressions, per-end acceptance, or the old interval refinement for them), and, for a Lean discharge, formalise
(7) with its real error bounds, the arc lemma (arc-safe ⇒ (1)), Lemmas A/B of XII15, and a Lean checker for the
chosen pairs per band; none of these exists. A finer per-end accounting would already accept 49,856,800 rows
(the claim requires both signs per key).

Not checked: membership of the contributed `passed.txt` keys (not in the repository; `pilot.cpp` not run);
the unit-residuals §1 and C12.62/C12.60/Lemma T inputs (cited, outside this check); Lean compilation.

Rule breaches of my own: none. Short text edits of my own files were done with `python3`/`sed` on ivory (no
computation). Nothing of mine is running on the M4 or ivory.
