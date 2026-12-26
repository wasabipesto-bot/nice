# CHECK-C: third reading of pull request 166 (contrib/lumen/column-fibres/NOTES.md), the uses of our chain M13–M17

Reader C (the referee of our legs 15–17). Read: `contrib-checks/ASSIGNMENTS-2026-12-26.md` lines 9–33, `ASSIGNMENTS-2026-12-26b.md`
(whole), `NOTES.md` (318 lines, whole). For the citations: `W3/C4-M13.md` lines 44–95 (Lemma 1, Identities 1–2, Lemmas Y3,
X3), `W3/C4-M14.md` lines 48–80 (Propositions A1, A2), `W3/C4-M15.md` §1 and §3–§5, `W3/C4-M16.md` §1, `W3/C4-M17.md` §1–§5 with
its dated notes of 2026-12-26 02:21 UTC; my own referee reports on legs 15–17. Not read: `CHECK-A.md`, `CHECK-B.md`, `A/`, `B/`,
`Fibres.lean`, `check.py` (items 2–6 belong to readers A and B). Files: `contrib-checks/pr166/C/`.

## Verdict

**I find no gap in the parts I checked.** Every citation of our reports is used either inside the hypotheses under
which the statement was proved, or for a statement whose proof is base-free and whose transfer to the new phase is
immediate (one sentence in the notes; I verified it, §1 below). The selector identity, the source of the slip in
M17's first version, is **right** here, because the notes define G with the capped (true) gcd and select only primes of q.
My own reading of §1–§3 (not a line-by-line replacement of readers A and B) found every constant I recomputed right and
safe, and the assembly's ranges complete. **Verdict on the theorem, from my reading: proved as stated, subject to readers
A and B on the cube-fibre count of §2 and the Lean statements.**

Two remarks, neither a gap: (R1) the transfer of [M16 §1 steps 1–3] to a phase that is a weighted sum of up to ω column
differences, with an arbitrary real linear coefficient and an arc of half-width b²/B, is asserted ("the estimates use
only the arc and the reduced denominator") rather than written out; it is true (§1). (R2) Γ is taken as
√2·Π(1 + p^(−1/2)) also for odd b (M17's γ\* has √2 only for even b): larger, so safe.

## 1. The citations, one by one

| # | Cited (notes line) | Statement and where proved | Hypotheses there | Use in the notes | Status |
|---|---|---|---|---|---|
| 1 | [M16 §1 steps 1–3] (l. 90–101) | trapezoid weight, Fejér count, Gauss-sum identity, per-h bound \|T_h\| ≤ √(g′/q′)(W + π²q′²/(4R)) | proved for the phase of TWO columns, prime base, arc 1/B, K = ⌊B/2⌋, ρ = 1/4 | weighted sum of ≤ ω column differences, any base, arc b²/B, J = ⌊B/(2b²)⌋, R = N (ρ = 1) | **transfer stated, true** (checked below) |
| 2 | [M17 §1 step 4] (l. 103–106) | Σ_{h≤j}√(g′_h·gcd(h, q)) ≤ γ\*_b·j for q \| bB | every base b ≥ 2 (Theorem S2″ is stated at every base; ω ≤ 2 enters only from Corollary I″ on) | q \| bB, Γ ≥ γ\*_b | **inside** |
| 3 | [M15 §§3–4] (l. 205) | the gap/cluster dichotomy of Theorems SX, MR | SX: every base, B ≥ 171b; MR: prime base | the structure only; re-proved with new cutoffs | **not used as a statement**; argument re-done in the notes |
| 4 | [Lemma X3 of M13] (l. 219–221) | \|X′\| ≤ (⌊((b − 1)B − 1 + w′)/Λ′⌋ + 1)·⌈2w′⌉ | every b ≥ 2, s ≥ 1, no fibre, no primality ([M13] l. 65) | three columns of Y, X′ = X | **inside** |
| 5 | [Corollaries PC, PC′ of M15], [PC″ of M17] (l. 254–260) | n ≤ 4.58(dB/(bM))^(1/3) + 262r/(M√d) + 131 for columns in one class mod M, dB ≥ 171b | PC: every base; PC′: stated for p^μ but its proof uses only an integer 1 ≤ p^μ ≤ B; PC″ ([M17] §5): any integer 2 ≤ M ≤ B, refereed base-free | M of (1), 1 ≤ M < B, dB ≥ 171b (B ≥ 171b checked, l. 234); 4.58 → 5 rounded up; M = 1 is PC (smaller constants) | **inside** |
| 6 | [Proposition A2 of M14] (l. 273–277) | n ≤ 4P + 3ΠP/b + (8/3)b/Π + 2 for P ≤ B/2 | any base (from Lemma Y3, base-free) | three prefixes of a cluster, P ≤ L ≤ B/2 | **inside** |
| 7 | "[M17 §4] examples" (l. 51) | real rectangles at (30, 2) | — | motivation only | not used |

**Citation 1 in detail** (the question of the brief). Steps 1–3 of [M16 §1] (I refereed them, C4-M16-REFEREE §2) use:
- the weight w on J ⊇ I = [B, bB): N = (b − 1)B, any R ≥ 1; W = N + R − 1 = 2N − 1 with R = N. Base-free.
- the Fejér step: F_J ≥ 4J/π² on ‖θ‖ ≤ 1/(2J), so it needs only ‖f(x) − θ₀‖ ≤ 1/(2J) on X. Here the weighted phase
  Σ c_p(P_{y_p} − P_{y₀}) has integer weights c_p, so it is within Σc_p·(1/B) ≤ b²/B of a constant mod 1 (each difference is
  within 1/B; an integer multiple scales the circular error at most by its size); b²/B ≤ 1/(2J) as 2J ≤ B/b². **True.**
- the identity T_h = (1/q′)Σ_k ŵ(β + k/q′)G(a, −k; q′): holds for any real β (the linear coefficient enters only through
  ŵ at shifted points); the grid sum holds for any shift. **The arbitrary linear coefficient is covered.**
- the Gauss sum: needs only gcd(a, q′) = 1 for the reduced quadratic coefficient a/q′ (no factorisation of q′). **True.**
So the combined phase is of the same form (quadratic with reduced denominator q, any linear coefficient, an arc), and
the steps apply verbatim with K → J. The notes say this in one sentence; I count it as a transfer that is true but not
written out (R1).

**Constants of (1)** (my recomputation, by hand; the brief asks reader A for exact arithmetic): (π²/4)W/J ≤ 2.4674·2N·3b²/B <
14.81b³ ≤ 15b³ (J ≥ B/(3b²) iff B ≥ 6b²); (π²/4)ΓW/√q ≤ 2.4674·4F·2r²/√q = 19.74Fr²/√q ≤ 20; (π²/4)·π²√2r³/(4R) with
R = N ≥ r²/2: π⁴√2r/8 = 17.22r ≤ 18r; 15b³ ≤ 6r for s ≥ 8 (b^1.5 ≥ 2.5); m ≥ 64r ⇒ m ≤ (8/5)·20Fr²/√q = 32Fr²/√q;
m² ≤ 1024F²r²G ≤ 3072F²r²M (G ≤ 3M); else m² < 4096r². **(1) is right.**

## 2. The new steps where I looked (item 2 of the brief belongs to A and B; what I saw)

- **The selector identity** (l. 67–73). With U := Σ_{p|q} c_p·u_{y_p}: G | U, and gcd(bB, U) = G·gcd(q, U/G) (bB = Gq). For a prime p | q
  (so p | b), every c_{p′} with p′ ≠ p contains p^(v_p(b)) ≥ p, c_p is prime to p, and p ∤ u_{y_p}/G: so p ∤ U/G. Hence
  gcd(bB, U) = G **exactly, at every base**. Caps: G = gcd(bB, (u_y)) is the capped (true) gcd, and a prime whose valuation
  has reached v_p(bB) is not a prime of q, so it imposes nothing. p = 3: u_y = 3(y − y₀) carries the 3, G includes it, and
  M = G/gcd(3, G) gives the class of Y (G | 3(y − y₀) ⇒ M | y − y₀). p = 2: nothing special. A prime of b not dividing q
  needs no selection. **This is exactly the point where M17's first version was false (θ_b·gcd_b(δ) for gcd(3δ, bB)); the
  notes use the true gcd throughout, and the identity is right.** Σc_p ≤ ω·b/2 ≤ b².
- **(2), the two-column rigidity.** I checked: Q | q and Q ≤ (32FbB/m)² < t⁴/2 under m > 48FtB; ab < 3Q; the linear step aσ/B,
  D | B, at most 3 grid points in an arc of length 2/B (2D/B ≤ 2); m/Q ≤ 3(1 + bB/(QD)) and D ≤ 6bB/m < t²/8; T | 6QaD,
  T ≤ (9/16)t⁷, bT³ ≤ (729/4096)t²⁴ ≤ t^(3s) = B (this is where s ≥ 8 is needed); at most one grid point of denominator bT³ in a
  half-open interval of length 1/B; the affine map x mod p^(E−l) → Tx + U mod p^E injective; the two cases of the local count
  (E − ⌈E/3⌉ ≤ 2j when E ≤ 3w ≤ 3j; ≤ 3 unit cube roots mod p^k at every p, including 2 (cube map bijective) and 3 (kernel of
  order 3)); the CRT modulus b·T²; m ≤ 3^ω(V − U)²·2B/T² = 2·3^ω·δ²/B < 2·3^ω·B ≤ 48FtB. One point for readers A and B: the
  column kept at a prime must be the same for all x ∈ X; it is, because both cubes are fixed mod p^E, so the capped
  valuations of the two arguments are constant on X. I found nothing wrong.
- **The assembly.** Many prefixes (m > 2H): M ≥ A²B/(1024t), M² ≥ 4bB/3 (A⁴B ≥ 32⁴S⁸t¹⁹ ≥ (4/3)·32⁴t⁵), so 2w′ ≤ 1; Lemma X3 gives
  m ≤ 3 + 3Q′/B, then m ≤ 4Q′/B ≤ 8B²/((n − 2)³M), [m(n − 2)]³ ≤ 12·4096F²bB³, m(n − 2) ≤ 36.7F^(2/3)tB ≤ 37H; 2m ≤ 96H by (2).
  Few prefixes (m ≤ 2H): the two exceptions (b = 2, s = 8: B < 171b, then mn ≤ 256² is trivial; r < 16FS²t⁴: only b ≤ 3, S < 2,
  mn ≤ r²B < 16000tB ≤ 1000AFtB as A > 16); M ≥ max(1, z²); mL^j ≤ 64FrS^(2j)t^(4j) (j = 1, 3); 2L ≤ U₀; PC″ terms 160H, 524H, 262H;
  clusters ≤ 1 + m/8, a cluster of three (m ≥ 12), Proposition A2 with 8b/(3Π) + 2 ≤ 4bL, total ≤ 576F·r·S⁶t⁹ ≤ 576H as
  r ≥ S⁶t¹¹. m < 12: mn < 12B. **The ranges cover every rectangle with n ≥ 2, and every constant I checked is right.**
- **What can be tested on data** (brief, item 1): the conclusion is empty wherever 1000AF·t ≥ (b − 1)n; (1) and (2) and the
  local counts can be tested at small sets; the theorem itself has no instance in reach (as for our M′, M″).

## 3. What it means inside the line, if it stands

- **C4.19 (prime bases) and C4.20 (ω ≤ 2, b ≤ 10⁸)** are superseded wherever s ≥ 8: at ω ≤ 2, F = 1, and with S = 32 the
  constant is 1000 already for B ≥ 2⁶⁰·b^(19/3) (2⁶⁰ = 1.15·10¹⁸, against our 8.9·10²¹ and 1.49·10²⁴), **with no ceiling on b**;
  with S = 1 the constant 32000 holds for every s ≥ 8. Not superseded: our statements at s = 7 (C4.19 reaches s = 7 only for
  primes p > e^83.5, C4.20 never at b ≤ 10⁸), i.e. essentially nothing.
- **Three or more prime factors (new):** constant 1000·F = 1000·(3/2)^(ω−2) (S = 32) or 32000·F. **F is not bounded as b
  grows** (ω(b) is unbounded), so the statement is uniform along any family of bounded ω — in particular along the
  primes and along ω ≤ 2 — but not along all bases. C4.5's conditional verdict, a statement as b grows, gets an absolute
  constant along every family of bounded ω, and constant 1000·(3/2)^(ω(b)−2) = b^(o(1)) in general (ω(b) = O(ln b/ln ln b)):
  a loss of b^(o(1)), not O(1).
- **At the program's parameters** (L = ⌊(b + 3)/5⌋ odd, s = ⌊L/2⌋, e = 1): s ≥ 8 needs L ≥ 17, so it applies **from b = 82**
  (L = 17, s = 8) with constant 1000·(32/S)·F; the best S at the pinned s gives (my program `C/pin.c`, run on the M4, output `C/pin.out`):
  b = 82–86 (s = 8): ≈ 17,300 (ω ≤ 2), 25,941 at 84 (ω = 3); s = 12 (b = 122–126): ≈ 3,300; s = 14 (b = 142–146): ≈ 1,340;
  **S = 32, constant 1000·F, from b = 152** (s = 15). Up to 3000: of 1,490 pinned bases with e = 1 and s ≥ 2, **1,460 are covered
  (all from 82)**; **807 with constant 1000** (every one with ω ≤ 2 from 152, against our 172 for composites and 193 for
  primes, by proof); 624 of the 626 with ω ≥ 3 (all but 42 and 66), 566 of them with constant 1500 (ω = 3, b ≥ 152).
- **What stays open:** the 30 pinned bases with e = 1 below 82 (s < 8); a constant independent of ω;
  (MF) in full; conjecture 4 itself (nothing about it follows: the line derives no statement about conjecture 4 from (M)).

## 4. The sentence the record may state (item 8), and what it must not

*If readers A and B find no failure:* "For every base b ≥ 2 and every block length s ≥ 8, with B = b^s,
F = (3/2)^max(0, ω(b) − 2) and any real 1 ≤ S ≤ 32 with B ≥ S¹²·b^(19/3), every rectangle at e = 1 on which the cube window
depends on the column alone ((W\*)) and which has at least two columns satisfies |X|·|Y| ≤ 1000·(32/S)·F·b^(1/3)·B, whatever
the fibres (contributed proof, three readings)." **Must not state:** anything for s < 8; a constant independent of the
number of prime factors; (MF) in full; anything about the actual lists or about conjecture 4; nor that the Lean file proves
the theorem (it proves auxiliary lemmas only, per the notes l. 293–299).

## 5. Slips; what runs

- **Slip:** in the one run (05:49:38 UTC, `pin.c`, a few seconds), I put the compile and the program into one background
  list, so the recorded PID (73030) is that list's, not the program's own. It was looked at once, at 05:50:35 UTC (due 05:50).
- Busy count 0 before the start, in a call of its own. Nothing copied to the M4 but my program. Nothing computed on ivory
  (python only for text replacement in this report).
- **Nothing runs:** PID 73030 was not alive at 05:50:51 UTC (`ps` in its own call).
- Readers A's and B's files not read.
