# PR 138 (`contrib/lumen/mixed-list/`, issue 137): referee B

Working copy `d6fdf73`. My files: `contrib-checks/pr138/B/` (`FIRST.md`, written before I read the proof;
`digits.py`, `ends.py`, `reduce.c`, `bases.py` and the outputs copied back from the M4). The computations ran on the
M4 in `~/claude/contrib-check-pr138-b/`, `nice -n 19`, one process at a time. I did not compile Lean and did not run
any contributed script.

## Verdict

**PROVED AS STATED (conditional on the six fields), as far as B can judge without compiling.** The reduction from
the six fields to the listed digits is complete, and nothing beyond the six fields' statements is used: the other
inputs are lemmas that the package proves (`Next.c12_0_holds`, `endpoints`, `FiniteSquare.c12_65a`,
`Seven.short` with the C70 bridge). My own exact digits give a certified repeat at both ends for every candidate
digit at all 591 bases and in the sample of the upper row. I found no mismatch.

## The statements, in ordinary mathematics

Let m = 2^i·3^j and b = m + 1. Assume the six recorded statements C12.64, C12.65 (b), C12.67, C12.68, C12.69
(m < 10⁹) and C12.63 (i) (m ≥ 10⁹), in the exact types of `Remaining10` (I compared the text of the six types in
`Lumen/DigitInputs.lean` with `F12S/Remaining10.lean`: identical). Under that assumption:

- `c12_46`: for i, j ≥ 3 and 16,000,000 < m < 10¹⁶ (591 bases), base b has no nice two-run number.
- `c12_46r`: the same, with the extra hypothesis (i ≤ 10 or m < 10⁹). This is `c12_46` with the hypothesis
  dropped. Its type is word for word `Remaining10.c12_46r` (= `Remaining9.c12_46r`).
- `c12_45r`: the same conclusion for 3 ≤ i ≤ 10, j ≥ 3 and m ≥ 10¹⁶. Its type is word for word
  `Remaining10.c12_45r`.

**Against the record.** C12.46 (pull request 62) states more: at its 591 bases, *every* digit has both ends
< ⌈.0888·m⌉. C12.45 (pull request 60) also states a digit-level classification above 10¹⁶. This PR proves only the
NoTwoRun conclusions, on exactly the narrowed ranges of the two fields, by a different proof whose inputs are the
six fields, not the original ledgers. So the results are the recorded C12.45 and C12.46 restricted as the fields
say: conclusions only, conditional on the six fields.

## The reduction (complete)

I derived it myself before reading the proof (`B/FIRST.md`). With i, j ≥ 3, g = gcd(m, x²) = 2^min(i,2v₂x)·
3^min(j,2v₃x), so g ∉ {3, 7}, and g = 8 forces i = 3 and 4 | x. A long digit x with 1 ≤ x < m falls into one of
two cases:

- **x coprime to m.** It is excluded by C12.64 together with C12.65 (b), and by C12.65 (a), which the package
  proves, for the square alternative. This is `unit_not_long`.
- **Otherwise (g > 1).** Adm m holds because i ≥ 2 and 5 ∤ m. Below 10⁹, C12.67 → C12.68 → C12.69 give
  (g, Q, |τ|) ∈ ElevenT ∪ ResidT. From 10⁹ on, C12.63 (i) gives ElevenT. Each field is used inside its recorded
  range and at its recorded strength (`from_table`).

The classes that occur at 2^i·3^j, and the digits they give:

| class | digits |
|---|---|
| (4,1,8) | x ≡ ±2 (mod m/3) |
| (4,2,16) | x ≡ ±2 (mod m/6) |
| (8,1,64), i = 3 only | x ≡ ±4 (mod m/6) |
| (9,1,27) | x ≡ ±3 (mod m/3) |
| (9,2,54) | x ≡ ±3 (mod m/6) |

The other classes are empty at these bases:

- (4,1,16) and (4,1,24): the cube test mod 9.
- (9,1,54), (9,2,27) and (9,4,27): parity.
- (9,3,27): 81 ∤ 27.
- g = 3 and g = 7 cannot occur.

The cube-root cancellation (CubeRoots: 2-part unique; the 3-part loses exactly one factor of 3) gives m/6 | x − d
with d ∈ {±2, ±3}, plus ±4 at i = 3. Then 0 ≤ r ≤ 6. The proof does not need gcd(Q, A) = 1; dropping it only
enlarges the set.

**Brute-force test of the reduction (`B/reduce.c`, `B/reduce.out`).** For all 1 ≤ x < m I listed the x with
g = gcd(m, x²) such that some class (g, Q, T) of ElevenT ∪ ResidT and some sign s give gm | Qx³ − sT with
gcd(Q, (Qx³ − sT)/(gm)) = 1. I compared this list with the candidates (m/6)·r + d.

- Bases tested: m = 216, 648, 432, 7776, 27648, 52488, 46656, 314928 and 497664 (the algebra does not depend on
  size), and 17,006,112 (the smallest of the 591), 17,915,904, 20,155,392 and 38,263,752 (i = 3).
- Result: **0 class members outside the candidate list** in every case. There are 24 members at i > 3 (36 at
  i = 3), which is exactly the candidate count. The classes that occur are those in the table above, six members
  each (twelve for (8,1,64)).

## Exact tests of the ends (own code)

**`B/digits.py`.** The digits come straight from the F12S definitions:

- high digit p of P/Q = ⌊b·(b^{p−1}P mod Q)/Q⌋;
- low b-adic digit j of −x³/m³ = ⌊b·s_{j+1}/m³⌋, with s_t = x³·b^{−t} mod m³.

`selftest()` checks both against `fracDig` and against z mod b^V computed directly (6 moduli × 40 random x,
24–25 positions each): pass.

**`B/ends.py`.** For every candidate (r ∈ 0…6, d ∈ offsets, 0 < x < m) I used two methods:

1. **Exact ends.** Direct recursions: long division for HighOK (square positions z₂+1…u−3, cube positions
   z₃+1…u−4, `lead0` as defined), and the b-adic recursion for LowOK (y = x²/m², z = −x³/m³). The scan runs to the
   first repeat within 20,000 positions; J and K are then exact.
2. **Otherwise, a certified pair.** Two equal cube digits at positions inside the window: high in [z₃+1, bar−4],
   low in [0, bar−1], with bar = ⌈m/10⌉. Such a pair makes HighOK (resp. LowOK) fail for every u (v) ≥ bar.

The pair search is my own, and generic. For gaps g (quotients m/H and their small multiples, and multiples of 6),
it solves the linear congruence that makes the cube-label difference ≡ ±(small) mod m³. It then tests digits on the
progression, recomputing each digit with `lab`. The search carries no logical weight: only the final digit
equality counts.

**All 591 bases, every candidate digit** (`B/certify591.out`, run 05:26–05:29 UTC by `date -u`): 14,400 digits.

- **Not certified: 0.**
- 2,565 digits have both ends exact from the scan (largest exact end 0.0009·m).
- 11,835 digits use at least one certified pair.

`B/summarize.py` re-checks that every pair lies inside its window.

The 194 bases that `Remaining10` needs are among the 591: all with i ≤ 10 or m < 10⁹. They include the smallest
base, m = 17,006,112, where all 24 digits have exact ends J ≤ 4,679 and K ≤ 118,578 against bar 1,700,612.

**Exact ends by full scan, smallest bases** (`B/exact591.partial.out`). The scan ran to 2,000,000 positions on the
43 smallest bases (1,056 digits) before I stopped it for time. Where the first repeat came before the limit, the
largest exact end was K = 1,048,582 at m = 28,311,552 = 2²⁰·3³, x = m − 3, which is 0.037·m against the bar 0.1·m.
In this run the K end of 6 digits had no repeat within 2,000,000 positions; each of those 6 got a certified pair
in the certify run.

**Upper row** (`B/upper.out`, 05:29–05:35 UTC): i = 3…10, each with the 31 first exponents j for which m ≥ 10¹⁶
(i = 3: j = 32…62; …; i = 10: j = 28…58), plus j = 72, 100, 137, 200, 300 and 500. That is 296 bases and 7,548
digits, including ±4 at i = 3. **Not certified: 0.** 6,919 of those digits use a certified pair.

No mismatch anywhere: no candidate digit reaches the bar at either end.

## Reading of the Lean and the upper argument

Scan of the ten contributed `.lean` files and of `generate.py`: no `sorry`, `admit`, `axiom`, `opaque`,
`native_decide`, `#eval`, `IO`, `unsafe` or `extern`. `decide +kernel` appears only in the generated ledger
(`generate.py`: one per base, deciding `check` on a concrete certificate list). `decide` appears in the sources on
finite lists (`hcases`, `ElevenU`/`ResidT` conversions). `Sweep`/`SweepTable` are not imported by the proof
(imports checked).

**The finite part.** `MixedLedger.lean` (`finite`: `Good i j` for all 591 (i, j)) is **not in the PR**. It is
generated by `generate.py` at build time and pinned by SHA-256 in `reproduce.sh`. So the Lean check of the finite
part depends on running a contributed generator (referee A's matter). The script only finds witnesses; the kernel
decides them. `Good` quantifies over every d in `offsets i` and every r < 7. Out-of-range r are padded, and the
hypothesis 0 < x < m makes the padding harmless.

`span` and the `interval_cases` on i ≤ 48 cover all j. I confirmed that the generator's j range (3…34) contains
every j in range: the largest is j = 31 at i = 3 and 4. The counts 591 bases / 14,400 digits and 194 / 4,872 agree
with my enumeration (`B/bases.py`).

**The upper row, 3 ≤ i ≤ 10 (uniform in j; no period argument).** For x = (m/6)r + d, 216 | m gives
2x³ = mA + 2d³ with 6(A − rd²) ∈ mℤ. The label difference over a gap g = m/H with H | h = 2¹⁰·3⁴ is then
≡ (m+1)·2mlgv mod (m+1)T, of size ≤ (3/4)T because 4|v| ≤ 3H. Labels can differ only if the remainder lies in one
interval of width ≤ .76T.

Six starts k, k + h, …, k + 5h, placed at |v|hk ≈ m/5, advance the remainder by S with .19T ≤ sS ≤ .21T. Since
.76 + .21 < 1, every difference equals S exactly, and the total advance ≥ .95T cannot fit in .76T. So one pair
repeats, at both ends.

The choice of gap:

- **Even d:** H = 162. This needs j ≥ 4, which follows from i ≤ 10 and m ≥ 10¹⁶.
- **Odd d:** H = 9·2^i or 9·2^{i−1}, by the parity of A/9.

Both choices need H | 82944, which is exactly where i ≤ 10 enters. I checked the constants by hand:

- (3/4)(1 + 1/m) ≤ .76;
- 2 ≤ k, 100k ≤ m and 10(k + g + 5) ≤ m, since g ≤ m/18.

All of this is in Lean (`Rotation`, `SixPairs`, `Gaps`, `OddGap`, `UpperRow`). I read it and found it to be the
argument stated in NOTES.

**The hardest case** (i = 3, d odd, A/9 odd, gap 2D = m/36, jump ≈ .75T) is the one where my generic search first
failed. It needed the branch E = e₀ + m, which is exactly the contribution's gap and jump. I then found certified
pairs there at j = 31, 32 and 40, and in the upper sample below.

## Not checked

- Lean compilation, axioms, the field check and the cone search (referee A).
- The six fields themselves (inputs, outside this PR).
- The ledger file itself (not in the PR).
- My pairs are not compared one by one with the ledger's pairs: the ledger is generated, and I did not run the
  generator. I compared only the method: same gap at i = 3, d odd.
- Whether the written proofs of the six fields use C12.45/C12.46 (a circularity outside Lean). I did not trace it.

## Rule breaches

None that I know of. All computation ran on the M4 inside `~/claude/contrib-check-pr138-b/`, `nice -n 19`, one
process at a time. The detached runs had their PIDs recorded. I stopped one run (`exact591`, PID 64443) by that
PID, because a 2,000,000-position exact scan was too slow; its partial output is kept. On ivory I ran only
few-second checks (`digits.py` self-test, `bases.py`), niced, and nothing under /tmp.
