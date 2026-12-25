# Referee report on W3/C4-M9.md (e = 1: pairs across fibres; Lemma P, Corollary P1, Lemma X, Proposition R9; (NF) with c₀ = 4)

Brief: `W3/BRIEF-C4M9-REF.md`. Files: `W3/c4m9-ref/`. M4 folder: `w3-c4m-ref/m9`.

## 0. What I read

- `W3/BRIEF-C4M9-REF.md`: read whole.
- `W3/C4-M9.md` (218 lines): read whole.
- `W3/C4-M8.md`: the six dated notes read whole. The rest was compared by diff with the text I refereed (§2).
- Not reread in this job: `C4-M.md` Lemma 0, `C4-M5.md` Lemma Kc and `C4-M8.md` Theorem F1 and Lemma FS. I read them in
  my last two jobs.
- `W3/BRIEF-C4M-REF.md`: not reread.
- The author's files in `W3/c4m9/`: not read.

**Finding (reported first): a family of rectangles meeting two fibres, at composite bases, much larger than the report's
data. It is not above b^(s+1/3).**
- **The rectangle.** At b = 21, s = 2 my exact enumeration finds a 280 × 2 (W\*) rectangle meeting two fibres:
  - X = 442 + {0, 18} + 63ℤ, classes 1 and 19 mod 21, fibres κ = 1 and 13;
  - Y = {147, 294} = {B/3, 2B/3};
  - |X||Y| = 560 = **1.270·b^s** = 0.460·b^(s+1/3).
  - I checked it independently with `chk21.c`: |X| = 280, two fibres, |Y(X)| = 2.
- **The family.** With the same two columns B/3 and 2B/3, `fam.c` finds the same structure at:
  - s = 2: b = 39 (1.299·b^s), 42 (1.302), 57 (1.310), 63 (1.312), 93 (1.319) and 105 (1.321);
  - s = 3 and 4: the same ratio at fixed b (b = 21: 1.2698 at s = 2, 3, 4; b = 39: 1.2991 at s = 2, 3).
  - At every one of these bases 3 | b, and b has a prime factor ≡ 1 (mod 3).
  - It is absent at the other multiples of 3 tested: 6 … 18, 24, 27, 30, 33, 48, 51, 69, 75, 87.
- **The size.** It is ≈ 1.3·b^s, slowly increasing in b (perhaps towards 4/3). As a ratio to b^(s+1/3) it falls like
  b^(−1/3): 0.46, 0.38, 0.37, 0.34, 0.33, 0.29, 0.28. It is constant in s.
- **It refutes the report's [C] sentences:**
  - "rectangles meeting two fibres with |X| ≥ 3 stay ≤ 0.375·b^s at s ≥ 2 … ≤ 0.155·b^s for b ≥ 15";
  - "the largest ratio falls with b".
  - The author's range stopped at b = 20.
- **It does not refute:**
  - (MF), which allows C·b^(s+1/3);
  - (MFp), since it occurs only at composite bases;
  - any [P] statement.
- My own C4-M8 sentence "the ratio falls with b" was likewise based on b ≤ 14 at s = 2. With b = 21 it is false as a ratio
  to b^s. As a ratio to b^(s+1/3) it still falls along this family.

**At prime bases: no growing family and no failing step.**
- Rectangles meeting two fibres with |X| ≥ 3, |Y| ≥ 2 have |X||Y| ≤ 15 in every prime set (b ≤ 23 at s = 2, and smaller
  sets at s = 3 … 8).
- Triples meeting two fibres have at most 5 common columns at s = 2 (b = 19, 21) and at most 4 at s ≥ 3.
- Every [P] statement is proved, with 0 failures in up to 6.5·10⁷ tests per set.

## 1. Verdicts

| Statement | Verdict |
|---|---|
| Six dated notes in C4-M8 | Confirmed; the rest is unchanged (diff). |
| Lemma P | Proved. \|r\| < bB strict, from one half-open interval of length U. 0 failures in 38 sets. |
| Corollary P1 | Proved, as a necessary condition (B > 2b). "At most one column per q" holds for every admissible q. "One digit" means q mod b ≡ −Δ. |
| Lemma X | Proved (prime b, s ≥ 1). The bound ⌊s/2⌋ is attained in every prime set except b = 3 with s even (s = 2, 4, 6). |
| Proposition R9 | Proved; the implication is exact. Besides (NF) and (S2p) it needs only F1 (a) and FS; (S2p) is needed only for \|Y\| ≤ c₀. |
| [C] (NF) false with c₀ = 4 | Confirmed (b = 19: 4 triples with 5 columns; b = 21: 2 triples). Bounded by 5 in my reach. |
| [C] pair counts | Confirmed (b = 7, 12, 13, 19, (7, 3)). |
| [C] at prime bases, multi-fibre rectangles with \|X\| ≥ 3 are tiny | Confirmed: \|X\||Y\| ≤ 15, b ≤ 23 at s = 2, and s ≤ 8 at small b. |
| [C] "≤ 0.155·b^s for b ≥ 15", "falls with b" | **False at composite bases**: 1.27·b^s at b = 21, up to 1.32·b^s at b = 105 (s = 2 … 4). |
| (MF), (MFp), (S2p), (NF) | Open, as stated. The data support (NF) with c₀ = 5 and (MFp) with C₀ = 15. |

## 2. The notes in C4-M8

Six dated notes ("2026-12-25 12:24 UTC"), at lines 30 (§0 item 1), 35 (§0 item 2), 37 (§0 item 3), 104 (Corollary W0),
137 (Theorem F1's coverage) and 178 (§4). `c4m9-ref/C4-M8.notes.txt` holds them verbatim.
- W0 (two notes): the true statement as I gave it. **Right.**
- F1 coverage: pinned b = 24 only by (b), with c = 4. **Right.**
- "0.63·b^s" at §0 item 1 and §4: for one-fibre non-unit rectangles it is the |Y| = 2 maximum only; over all |Y| it is
  0.89·b^s and 0.75·b^s. **Right.**
- "0.63·b^s" at §0 item 2 (rectangles meeting ≥ 2 fibres): it stands, over all |Y|. **Right in the sets my `rect8`
  reached** (0.625·b^s at (4, 2) is my largest at s ≥ 2). My enumeration did not reach pinned 22–26 or (2, 1) at
  b ≥ 15.

**How I checked that nothing else changed.** As in my last two jobs: the text I refereed came from my session
transcript (`c4m8-asrefereed.txt`), and the current file with the six notes removed (matching nested brackets) is
`C4-M8.notes-stripped.txt`. Both steps were text extraction with `python3 -I -B` on ivory, a file operation. `diff`
shows no difference except a final newline (287 lines).

## 3. The proofs, step by step

**Lemma P.**
- Δ := (x′³ − x³) mod b = κ(x′) − κ(x) mod b, in [0, b).
- Both lifts lie in one half-open interval [λ, λ + U) (Lemma 0 of [M], equal windows). So r = H(x′) − H(x) satisfies
  |r| < U = bB, strictly (both inequalities).
- H ≡ T (mod N), and T(x′, y) − T(x, y) = (n′³ − n³)/B = d(n² + nn′ + n′²), since n′ − n = dB. With n = xB + y:
  n² + nn′ + n′² = B²(x² + xx′ + x′²) + 3Bmy + 3y². I recomputed this.
- d(x² + xx′ + x′²) = x′³ − x³ ≡ Δ (mod b), so B²·(…) ≡ B²Δ (mod bB²), and the rest is F(y) = 3dy(Bm + y).
- **Proved.**
- The equivalent form: dividing by bB, φ(x′, y) − φ(x, y) = F/(bB), and Δb^(s−1) + F/(bB) ∈ r/(bB) + Bℤ with
  |r/(bB)| < 1. With Lemma W this is ⌊φ⌋ − ⌊φ′⌋ ≡ Δb^(s−1) (mod B). **Right.**

**Corollary P1.**
- Hypothesis: bB < B²/2 ⇔ B > 2b. This holds for s ≥ 2 except (b, s) = (2, 2) (B = 4 = 2b). **Right.**
- Reducing Lemma P mod B² (B² | bB²): F ≡ r (mod B²). Since |r| < bB < B²/2, r is the centred residue ρ of F, so
  q = (F − ρ)/B² is the nearest integer to F/B².
- Then B²(Δ + q) ≡ r − ρ = 0 (mod bB²), i.e. q ≡ −Δ (mod b). **Proved.**
- It is a necessary condition only. A y that meets both conditions need not be a common column, because Lemma P needs r
  to be the difference of the lifts, not just some residue of size < bB. The report never claims the converse.
- **"The fibres enter through one base-b digit"** means exactly this:
  - the condition on y splits into a homogeneous part ("F(y) is within bB of B²ℤ", the same for pairs in one fibre or
    two);
  - and one digit condition on the quotient q mod b (the digit of F(y) at position B², up to the rounding by ρ) that
    must equal −Δ.
  - The pair's fibres enter only through Δ, i.e. only through that digit. It is a statement about the necessary
    condition, not an equivalence.
- **"At most one column per admissible q":**
  - F is increasing on y ≥ 0, with F′(y) = 3d(Bm + 2y) ≥ 3dBm.
  - The set of real y with |F(y) − qB²| < bB is an open interval of length L, and by the mean value theorem
    3dBm·L ≤ 2bB, so L ≤ 2b/(3dm) < 1, because m = x + x′ > 2B ≥ 2b. So it holds at most one integer y.
  - Distinct columns of a pair therefore have distinct q, so |Y(x, x′)| ≤ #{q ∈ [0, 3d(m + 1)] : q ≡ −Δ (mod b)}
    ≤ ⌊3d(m + 1)/b⌋ + 1.
  - This holds for every q, with B > 2b and s ≥ 2. **Right**, and weak, as the report says.
- (a) y = 0 gives F = 0, q = 0, so Δ = 0: the same fibre. **Right.**

**Lemma X.**
- At a prime base distinct fibres are distinct classes, so p ∤ d and Δ ≢ 0. y ≠ 0 by W0, and 0 < y < p^s gives v < s.
- With γ = s − v, g = p^γ and y = (B/g)z (p ∤ z):
  - F = (B/g)²·3dz(gm + z) and B²Δ = (B/g)²g²Δ. Both are divisible by (B/g)², and so is the modulus b(B/g)²g². Hence
    (B/g)² | r, r′ = r/(B/g)² with |r′| < bg²/B, and the congruence holds mod bg².
  - If v ≥ (s + 1)/2 then pg² = p^(1+2γ) ≤ p^s = B. So |r′| < 1, r′ = 0, and g² | 3dz(gm + z).
  - But p ∤ z, p | g ⇒ p ∤ gm + z, and p ∤ d, so v_p(3dz(gm + z)) = v_p(3) ≤ 1 < 2 ≤ 2γ. Contradiction.
- Hence v < (s + 1)/2, i.e. v ≤ ⌊s/2⌋, for even and odd s. **Proved** (any s ≥ 1; p = 3 included, since v_3(3) = 1 < 2).
- Whether the bound is attained is in §4 (data).
- The Consequence: Y ⊆ (B/g_c)ℤ gives v_p(y) ≥ s − v_p(g_c) for y ≠ 0. With v_p(y) ≤ ⌊s/2⌋ this gives
  v_p(g_c) ≥ ⌈s/2⌉. **Right.**

**Proposition R9.**
- |X| = 2: |X||Y| = 2|Y|. **Right.**
- |X| ≥ 3: two prefixes in different fibres and any third form a triple meeting two fibres, with Y ⊆ Y(triple), so
  |Y| ≤ c₀ by (NF). (S2p) applies, since |Y| ≥ 2, giving |X| ≤ Cb^(s+1/3). So |X||Y| ≤ c₀Cb^(s+1/3), which is (MF) with
  constant c₀C. **Right.**
- One fibre: Theorem F1 (a) of [M8] with c ≤ 3 (Lemma FS at a prime base; the 0-fibre is one class), needing b = p and
  s ≥ 2. **Right.**
- **The implication is exact.** Beyond (NF) and (S2p) it needs only F1 (a) and FS, both proved.
- (S2p) is used only for rectangles with 2 ≤ |Y| ≤ c₀, so a weaker (S2p) restricted to |Y| ≤ c₀ would do.
- (NF) is used only for |X| ≥ 3.

**[J] on parallelograms (§4).** Not checked; untested and not claimed.

## 4. Tests and data

`c4m9-ref/mf9.c` is my own program; I used none of the author's code. It computes the exact windows and lifts, then:
- for every pair x < x′: Y(x, x′) as a bitset;
- on every cross pair and common column: Lemma P (|r| < bB and the congruence), Corollary P1 (q ≡ −Δ, and at most one
  column per q) and Lemma X (prime b, and whether ⌊s/2⌋ is attained);
- every triple meeting two fibres with |Y| ≥ 2;
- the exact largest |X||Y| over rectangles with |X| ≥ 3, |Y| ≥ 2 meeting two fibres. Every such rectangle lies in
  X(Y) × Y with Y ⊆ Y(T) for a triple T ⊆ X meeting two fibres. So enumerating X(Y′) for every subset Y′ of every Y(T)
  gives the exact maximum.

**Smoke run (`smoke.out`, finished 12:45 UTC):**
- **The b = 19 triple:** x = 1802, 2092, 2185 have κ = 11, 8, 0, so **three fibres**. Their common columns are
  **{115, 116, 119, 120, 121}**: five columns, as the author says. **Confirmed.**
- **b = 19 (s = 2), every triple meeting two fibres:** |Y| = 2: 169,046 triples, 3: 301, 4: 9, **5: 4**, nothing above 5.
  One of the four with 5 is (1558, 1693, 1992) (κ = 0, 8, 11), Y = {118, …, 122}, five consecutive columns.
- **b = 19 pairs:** the largest cross pair has 25 common columns at (3310, 3320), d = 10 (**confirmed**). The largest
  same-fibre pair has 19.
- **Lemma P:** 0 failures in 17,853,041 (pair, column) cases at b = 19, 1,043,990 at b = 12 and 25,996 at b = 7. The
  mutant |r| < B fails in up to 16,114,964 cases.
- **Corollary P1:** 0 failures; no pair has two columns on one q. The mutant q ≡ +Δ fails in every case.
- **Lemma X** at b = 7 and 19: 0 failures. The bound ⌊s/2⌋ = 1 is attained (892,294 cases at b = 19). The mutant ⌊s/2⌋ − 1
  fails exactly there.
- **Rectangles meeting two fibres with |X| ≥ 3, |Y| ≥ 2:**
  - b = 19: 15 = 3 × 5 (the five-column triple, three fibres), 0.042·b^s, largest |X| = 5;
  - b = 7: 12 (6 × 2, three fibres; the author's 4 × 3 has the same product), 0.245·b^s;
  - b = 12: 40 = 10 × 4 (two fibres), 0.278·b^s, as the author says.

**Main runs** (`runA.out`: s = 2, b = 3 … 23; `runB.out`: s = 3 at b = 3 … 10, s = 4 at b = 3, 4, 5, s = 5 at b = 3, (2, 4),
(2, 5), (2, 6), (2, 8), (3, 6). All finished except **(29, 2), stopped by its 480-s alarm**, which is not reached.)

**Tests of the [P] statements, every cross pair and every common column:**
- Lemma P: 0 failures in all 38 sets (up to 64,650,020 cases, at b = 23). The mutant |r| < B fails in every set.
- Corollary P1: 0 failures, and no pair has two columns on one q, in every set with B > 2b. The mutant q ≡ +Δ fails in
  every set with b > 2. At b = 2, +Δ = −Δ, so it cannot fail.
- Lemma X, at every prime set: 0 failures. ⌊s/2⌋ is attained in every prime set except b = 3 at s = 2, 4, 6. The mutant
  ⌊s/2⌋ − 1 fails exactly where the bound is attained.

**Triples meeting two or more fibres: the largest number of common columns (exact, every triple):**

| s | b → largest \|Y(triple)\| |
|---|---|
| 2 | 3: 0; 4: 2; 5: 2; 6: 3; 7: 3; 8: 3; 9: 3; 10: 3; 11: 3; 12: 4; 13: 3; 14: 3; 15: 3; 16: 4; 17: 4; 18: 3; **19: 5**; 20: 4; **21: 5**; 22: 4; 23: 3 |
| 3 | 3: 2; 4: 2; 5: 3; 6: 3; 7: 4; 8: 4; 9: 3; 10: 3 |
| 4 | 3: 2; 4: 3; 5: 3 |
| 5, 6, 8 | (3, 5): 2; (2, 5), (2, 6), (2, 8): 2; (3, 6): 2 |

- No growth with b visible at s = 2: the values are 3 to 5, with 5 only at b = 19 and 21.
- None with s: at fixed b the maximum does not rise with s (b = 3: 0, 2, 2, 2, 2 for s = 2 … 6; b = 4: 2, 2, 3; b = 5:
  2, 3, 3; b = 2: 0, 2, 2, 2).
- So **(NF) with c₀ = 5 holds in everything I reached**, and c₀ = 4 is false. Whether the maximum stays bounded beyond
  b = 23 is open.
- The 5-column triples are clusters of consecutive columns: b = 19 gives {118, …, 122}. One b = 21 triple instead has the
  scattered columns {49, 94, 98, 247, 392}.

**Rectangles meeting two fibres with |X| ≥ 3, |Y| ≥ 2 (exact).** Largest |X||Y| (÷ b^s):

| | prime bases | prime powers | composite |
|---|---|---|---|
| s = 2 | 5: 8 (0.32); 7: 12 (0.245); 11: 12 (0.099); 13: 10 (0.059); 17: 12 (0.042); 19: 15 (0.042); 23: 14 (0.026) | 4: 6 (0.375); 8: 16 (0.25); 9: 12 (0.148); 16: 18 (0.070) | 6: 12; 10: 16; 12: 40 (0.278); 14: 48 (0.245); 15: 32; 18: 26; 20: 62 (0.155); **21: 560 (1.270)**; 22: 16 (0.033) |
| s = 3 | 3: 6; 5: 9; 7: 12 (0.035) | 4: 8; 8: 20; 9: 14 | 6: 12; 10: 18 |
| s ≥ 4 | (3, 4): 6; (5, 4): 9; (3, 5): 8; (2, 5): 6; (2, 6): 6; (2, 8): 6; (3, 6): 8 | (4, 4): 12 | — |

- **At prime bases |X||Y| ≤ 15 and |X| ≤ 5 everywhere** (b = 3: none at s = 2). This is bounded, not growing, in b and s.
- So the data support (MFp) with C₀ = 15.
- Composite bases have the family above. Prime powers stay small.
- The author's rows agree with mine where both exist (b ≤ 20). At b = 7 my 6 × 2 and his 4 × 3 have the same product, 12.

**The b = 21 family (`fam.c`, `fam.out`; `chk21.c`, `chk21.out`).**
- `fam.c` takes the columns {B/3, 2B/3}, groups all valid x by their two windows, and for the five largest classes
  meeting two fibres computes the full column set.
- Results, as |X| × |Y| (÷ b^s; ÷ b^(s+1/3)):
  - s = 2: b = 21: 280 × 2 (1.270; 0.460); 39: 988 × 2 (1.299; 0.383); 42: 1148 × 2 (1.302; 0.374); 57: 2128 × 2 (1.310;
    0.340); 63: 2604 × 2 (1.312; 0.330); 93: 5704 × 2 (1.319; 0.291); 105: 7280 × 2 (1.321; 0.280).
  - s = 3: b = 21: 5880 × 2 (1.270); 39: 38532 × 2 (1.299).
  - s = 4: b = 21: 123480 × 2 (1.270).
  - None at b = 6, 9, 12, 15, 18, 24, 27, 30, 33, 48, 51, 69, 75, 87 (s = 2), nor at 3, 6, 12, 15 (s = 3).
- Every member has two fibres, two classes mod b and |Y| = 2.
- [J] The pattern: 3 | b, and b has a prime factor p ≡ 1 (mod 3). I did not derive it.
- In the exact enumeration at b = 21 (s = 2) the same 280 × 2 is the largest multi-fibre rectangle. Beyond b = 23 only
  this family was computed, not an exhaustive search.

## 5. What the record may state

- Lemma P, Corollary P1 (B > 2b, a necessary condition, at most one column per q) and Lemma X (prime b: v_p(y) ≤ ⌊s/2⌋
  for a column shared across fibres) are proved.
- Proposition R9 is proved: at a prime base with s ≥ 2, (NF) and (S2p) give (MF) and the size bound. Besides them it uses
  only F1 (a) and FS.
- **(NF), corrected sentence:** "(NF) with c₀ = 4 is false: at b = 19, s = 2 the triple 1802, 2092, 2185 (three fibres)
  has five common columns {115, 116, 119, 120, 121}. In every exhaustive set reached (s = 2, b ≤ 23; s = 3, b ≤ 10;
  s ≤ 8 at small b) triples meeting two fibres have at most 5 common columns, with 5 only at b = 19 and 21. Whether an
  absolute c₀ exists is open."
- At prime bases, rectangles meeting two fibres with |X| ≥ 3, |Y| ≥ 2 have |X||Y| ≤ 15 in every set reached (data, (MFp)).
- At composite bases they do not stay small. For 3 | b with a prime factor ≡ 1 (mod 3) there is a two-fibre rectangle of
  size ≈ 1.3·b^s (|Y| = 2, columns B/3 and 2B/3; b = 21 … 105, s = 2 … 4). This is ≤ 0.46·b^(s+1/3), falling. The report's
  "≤ 0.155·b^s for b ≥ 15" and "falls with b" are false.

## 6. Not covered; slips; what runs

**Not covered.**
- Proofs of (NF), (S2p), (MFp) and (F0) (not my task).
- The [J] on parallelograms.
- Exact counts beyond the sets of §4.
- The author's `W3/c4m9/` files: not read.

**Slips.**
1. The text extraction for §2 ran `python3 -I -B` on ivory, a file operation.
2. The hash of candidate rectangles in `mf9` is 64-bit. A collision would skip a candidate, so the rectangle maxima of
   §4 are exact up to that (negligible) risk.

3. **Waiting and looks.**
   - At the interim hand-back I followed the director's rule (no blocking waits).
   - On resumption I looked once at each marker, at 13:11:47 UTC. The `ls` output corrupted the first tar stream, so I
     fetched the files again in the next call.
   - `fam` was a new short run (all 28 sets within 15 s), started detached with a marker. I looked at it once, after its
     PIDs showed it complete. One more slip: I read its PID file right after starting it, which also showed that it had
     finished.
4. `chk21` was compiled and run in one foreground call (a few seconds; the program's PID 54531 was recorded through
   `perl exec`). The two `cc` compiles of `chk21` and `fam` were not recorded.

**Not reached.**
- (29, 2): stopped by its 480-s alarm.
- Exhaustive counts beyond s = 2, b ≤ 23 and s = 3, b ≤ 10.
- The family beyond the 28 targeted sets.

**What runs.**
- smoke (driver 53999), runA (driver 54072), runB (driver 54073), fam (driver 54569) and chk21 (54531): program PIDs are
  in `smoke.pids`, `runA.pids`, `runB.pids`, `fam.pids` and `chk.pids`.
- **Nothing of mine runs.** At 13:14:08 UTC, `ps -p` over all 77 recorded PIDs found none.
