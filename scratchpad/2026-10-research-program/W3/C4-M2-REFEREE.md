# Referee report on W3/C4-M2.md (e = 0: Lemma K, Theorem NB1, Corollary NB1′, hard triples, (M0-hard))

Brief: `W3/BRIEF-C4M2-REF.md`. Files: `W3/c4m2-ref/` (programs and outputs; M4 folder `w3-c4m-ref/m2`). Started
2026-12-25 03:40 UTC (`date -u`). None of the author's code was used (I read `blk.c` lines 20–66 only, AFTER my own
recount disagreed with the report's text, to locate the cause; see defect 2).

## 0. What I read

`W3/C4-M2.md`: **read whole** (lines 1–158). `W3/BRIEF-C4M2-REF.md`: read whole. In `W3/c4m2/`: `summary.txt` read
in part (its first 30 lines and the b = 6, 30 rows), `runE.out` read whole, `runH.out` read in part (hard-shape lines),
`blk.c` read in part (lines 20–66); `runS.out`, `runT.out`, `runT2.out`, `summ.py`, the `.sh` files **not read**.

## 1. Verdicts

| Statement | Verdict | One line |
|---|---|---|
| Lemma K | proved as stated (with a remark on c) | the reduction y = (b^s/g)z holds for EVERY common suffix when g ≥ P (not only in blocks), y = 0 included; ν mod g² does not depend on (u, v) although c mod g may; |ν| < g²/(PB) strict; kub(c) is an upper bound, not an exact count |
| Theorem NB1, first sentence (a block triple has g ≥ P and g² > P·b^s·A) | proved as stated | — |
| Theorem NB1, "Equivalently … a triple with g < P … has \|Y\| ≤ 3^(2/3)h + 1" | not proved; false (defect 1) | counterexample at b^s = 256: prefixes 181, 228, 240 (h = 1, g = 4 < P = 59), Y = {0, 169, 170, 171}, 4 > 3.08; the true bound for g < P is \|Y\| ≤ 2(P − 1) + g < 6D |
| Theorem NB1 for g ≥ P, g² ≤ P·b^s·A (no carry, \|Y\| ≤ 3^(2/3)h + 1 < 6D) | proved as stated | the boundary g² = P·b^s·A is included correctly (strict \|ν\| < A) |
| Corollary NB1′ | proved as stated | 12·b^s + 2\|Y\| from S0 (c) with blocks of ≤ 2 prefixes; ≤ 14·b^s as \|Y\| ≤ b^s |
| Where hard triples can occur | proved after a wording repair | the proof gives g²/(b^s·A) ≤ h_b·(αβP)_b (h_b = the part of h made of primes of b), which is what the prime-power sentence needs; "≤ h·(αβP)_b" is true but too weak for it |
| [C] data | numbers confirmed where recounted; two attributions in the text wrong (defect 2) | — |
| Director's item 3 | right, with constant 2 + 2·max(C₀, 6) and one strictness fix | §4 |

## 2. The proofs, step by step

- **Lemma K.** g ≥ P: Lemma AF of C4-M applies to the rectangle triple × Y(triple), so at EVERY y ∈ Y(triple) the
  lifts are collinear and z′ = 0, hence 3Qy ≡ 0 (mod B) and y ∈ G₀ℤ, G₀ = B/g (y = 0 is z = 0). AB with X′ = the triple:
  content gcd(hα, hP) = h (gcd(α, P) = 1), R = P, t ∈ {0, α, P}. Λt ≡ 3hỹ²t + 3h²Bỹt² (mod B²) (the cubic term is
  ≡ 0); E = Λ − 3hỹ² satisfies Et ≡ 3h²Bỹt² at t = α, P, so E = uEα + vEP ≡ 3h²BỹK. With ỹ² ≡ 2x₁By + y² and
  3h²BỹK ≡ 3h²ByK (mod B²): Λ ≡ 3hy(y + (2x₁ + hK)B) ≡ 3hG₀²z(z + (2x₁ + hK)g) (mod G₀²g²). So G₀² | Λ and ν ≡
  3hz(z + cg) (mod g²); |ν| < B/(PG₀²) = g²/(PB). ✓ **On c:** another choice u′ = u + jP, v′ = v − jα changes hK by
  −jhαβP, which need not be 0 mod g; but it changes 3hz·cg by −jz·g·3Q ≡ 0 (mod g²) since g | 3Q. So ν mod g² and kub
  are independent of (u, v) (my test compared two choices on every triple: identical). The report's "c = (2x₁ + hK) mod
  g" should say "for a fixed choice of u, v". kub(c) is an upper bound for |Y(triple)| (windows must also align), as the
  report says. ✓
- **NB1.** If |Y| ≥ 6D then hP ≤ 2D ≤ |Y|/3 and S0 (a) gives g ≥ P ✓. With g ≥ P and g² ≤ PBA: A | 3h and A | g² give
  A | ν; |ν| < g²/(PB) ≤ A forces ν = 0 ✓; LT with content h ✓; 3^(2/3)h + 1 < 6h ≤ 6D ✓. **Defect 1:** the sentence
  "Equivalently: a triple with g < P or g² ≤ P·B·gcd(3h, g²) has |Y(triple)| ≤ 3^(2/3)h + 1 < 6D" is not what the proof
  gives for g < P: there it gives only |Y| ≤ 2(P − 1) + g ≤ 3P − 3 < 6D (Corollary LY0 of C4-M; P ≤ 2·max(α, β)).
  Counterexample to the stronger bound, found by my program (first at e = 0 with B = 256, i.e. b = 2, s = 8 or b = 16,
  s = 2): prefixes 181, 228, 240 (gaps 47, 12, h = 1, P = 59, g = gcd(3·47·12·59, 256) = 4 < P),
  Y(triple) = {0, 169, 170, 171}: |Y| = 4 > 3^(2/3) + 1. Repair: "a triple with g < P has |Y(triple)| ≤ 2(P − 1) + g <
  6D; a triple with g ≥ P and g² ≤ P·B·A has no carry column and |Y(triple)| ≤ 3^(2/3)h + 1 < 6D". The conclusion "never
  a block triple" is unaffected. Carries do occur for g < P (e.g. 44 such triples at b = 2, s = 6).
- **NB1′.** A block of ≥ 3 prefixes in S0's sense contains a consecutive triple with gaps ≤ |Y|/6 and Y(triple) ⊇ Y, a
  block triple; NB1 says it is hard. Without such, all blocks have ≤ 2 prefixes: |X||Y| ≤ 2J|Y| < 2|Y| + 12B by S0 (c). ✓
- **Hard triples.** γ = min(n, t + 2m + q), a = min(t + m, 2γ), 2γ − n − a ≤ m + q in both cases ✓; summing over p | b
  gives g²/(BA) ≤ ∏_{p|b} p^(m_p+q_p) = h_b·(αβP)_b. For b = p^a only one of α, β, P is divisible by p, so (αβP)_b ≤ P,
  and hardness (g²/(BA) > P) needs h_b > 1, i.e. p | h ✓ — but only with h_b; the written "≤ h·(αβP)_b" does not give
  it (repair: write h_b). `hardwhere.py`: 611,114 shapes at 11 parameter sets, 47,413 hard: bound and "p | h" 0
  failures; mutant without h_b fails 33,461 times.

## 3. My tests (the M4 unless stated; `W3/c4m2-ref/`)

- **`ktest.c`, every triple, windows and lifts computed directly:** every valid x₁ and all gaps g₁, g₂ ≤ Gmax, at e = 0
  (b, s, Gmax) = (2, 6, 32), (2, 8, 64), (2, 10, 32), (3, 4, 40), (3, 5, 40), (3, 6, 40), (4, 4, 40), (4, 5, 32), (6, 3, 36),
  (6, 4, 30), (9, 3, 40), (12, 2, 24), (12, 3, 24), (10, 3, 30), (7, 3, 30), (7, 4, 20), (13, 3, 20), (30, 2, 40): up to
  1,326,400 triples per set, 371,000+ hard triples in all (at the p ≡ 1 (mod 3) bases 7 and 13: 490 at (7, 3), none at (7, 4), (13, 3)).
  **0 failures** of Lemma K (y ∈ G₀ℤ, Λ integral and collinear, G₀² | Λ, the residue form, |ν| < V, carry ⟺ ν ≠ 0,
  |Y| ≤ kub(c), independence of (u, v)) and of NB1 (|Y| < 6D whenever non-hard; no carry and |Y| ≤ 3^(2/3)h + 1 when
  g ≥ P and g² ≤ PBA). Mutants that fail: |ν| < V/2 (up to 3,216 per set); c without the term hK (up to 8,577); NB1
  with threshold 4PBA (carry columns in triples it would call non-hard, up to 4,273). The mutant "|Y| ≤ h" never
  failed (it tests nothing here, as the author says). Largest |Y(triple)|/D over ALL triples: 2.0 (b = 7, s = 3);
  over hard triples 1.0.
- **`kub.c`, independent recount of max_c kub by brute force over every c and z:** (2, 18) h = 64: 8; (2, 20) h = 256: 22;
  (3, 12) h = 243: 33; (6, 6) h = 12, (1, 2): 8 — all equal to `blk.c`'s numbers; (12, 4) h = 24, (1, 1): 8; (30, 3) h = 5, (4, 5): 8; (10, 5) h = 100: 14; (12, 5) h = 48: 14 — all equal to the
  numbers in `runE.out`/`runH.out`/`summary.txt` (once each hard-shape line is matched to the parameter line FOLLOWING it,
  see defect 2). Also (6, 6) h = 24, (1, 1): 6 and (30, 3) h = 12, (1, 2): 6 (not the 8 the report's text implies).

### Defect 2 ([C], text only)
In `runE.out` and `runH.out` each "hard shapes" line is printed BEFORE the parameter line it belongs to. The report's
text attributes them to the preceding line: "0.0556 ((6, 6): h = 24, α = β = 1, kub = 8; (6, 6) and (30, 3): h = 12,
α = 1, β = 2)". Correct: (6, 6) Pmax 40: h = 12, (1, 2), kub 8, 0.0556; (12, 4): h = 24, (1, 1), kub 8, 0.0556;
(30, 3): h = 5, (4, 5), kub 8, 0.0533 (`summary.txt` has the right attribution). The largest ratio 0.0556 itself is
right. My recount: (6, 6) h = 24 gives 6, (30, 3) h = 12, (1, 2) gives 6.

## 4. Item 3: is (M0-hard) stronger than needed?

**Yes; the director's claim is right, with one strictness fix and the constant 2 + 2·max(C₀, 6).** Suppose every
triple of valid prefixes (e = 0) has |Y(triple)| ≤ C₀·D. In a (W\*) rectangle with k = |Y|, split X between
consecutive prefixes whose gap is **≥ k/C₀** (blocks have all gaps < k/C₀; with "≤ k/C₀" the equality case |Y(triple)|
= k = C₀D is not excluded). A block of ≥ 3 prefixes would contain a consecutive triple with D < k/C₀ and Y(triple) ⊇ Y,
so |Y(triple)| ≥ k > C₀D: impossible. Hence every block has ≤ 2 prefixes; the J − 1 gaps between blocks are ≥ k/C₀
and sum to < U − U/b < B, so J < 1 + C₀B/k, and |X|k ≤ 2Jk < 2k + 2C₀B ≤ (2 + 2C₀)·b^s. The argument uses only the
definition of Y(triple) and (W\*); no affinity, Lemma K or S0 (a). The hypothesis needs only the HARD triples: the others
satisfy |Y(triple)| < 6D (NB1 as repaired: 2(P − 1) + g < 6D for g < P; 3^(2/3)h + 1 < 6D otherwise). So "|Y(triple)|
≤ C₀·D for every hard triple, C₀ absolute" gives (M) at e = 0 with constant 2 + 2·max(C₀, 6); (M0-hard) is its case
C₀ = 6 (constant 14) in the stronger form "max over c of kub(c) < 6D". The data (|Y(triple)| ≤ 2D on all triples tested,
≤ D on hard ones) would give constant 14 with C₀ = 6 and 6 if C₀ = 2 held for all triples. At e = 1 the same counting
gives only (2 + 2C₀)·b^(s+e) (the span bound is U, not B), which is not the size bound (M) needs.

## 5. What the record may state

- Lemma K (for a fixed choice of u, v; ν mod g² independent of it; kub an upper bound).
- NB1: a block triple at e = 0 has g ≥ P and g² > P·b^s·gcd(3h, g²); a triple with g ≥ P and g² ≤ P·b^s·gcd(3h, g²) has
  no carry column and |Y(triple)| ≤ 3^(2/3)h + 1; a triple with g < P has |Y(triple)| ≤ 2(P − 1) + g (not 3^(2/3)h + 1).
- NB1′ as stated. Hard triples need h_b·(αβP)_b > P; at prime-power bases p | h.
- (M) at e = 0 follows, with constant 2 + 2·max(C₀, 6), from "|Y(triple)| ≤ C₀·D for every hard triple" with any
  absolute C₀; (M0-hard) is the case C₀ = 6. Open.

## 6. Not covered; slips; what runs

**Not covered.** The author's mode-1 search ranges (s up to 20 at b = 2) were not rerun; my direct tests stop at
B ≤ 2197 and gaps ≤ Gmax (not every shape of large P); kub recounted for 11 shapes only; e = 1 (§4 of the report:
read, not checked); any proof of (M0-hard).

**Slips.** (1) I first created the M4 folder `w3-c4m2-ref` instead of the brief's `w3-c4m-ref` and moved its files
into `w3-c4m-ref/m2` a minute later (one job, runK 38061, was started after the move). (2) `hardwhere.py` ran on ivory
for about 25 s (nice 19, address cap, timeout, load 0.18): longer than "a few seconds". (3) One foreground series of
`ktest` (searching the g < P example, about 20 s) ran on the M4 without a recorded PID.

**What runs:** nothing of mine (runK 38061, runT 38270, runK2 38512 ended with their markers; checked 03:46 UTC).
The author's job in its own folder was not touched.
