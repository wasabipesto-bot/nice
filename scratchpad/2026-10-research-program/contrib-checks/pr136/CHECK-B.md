# PR 136 (`seven-row`, issue 135): referee B

Contribution read in `~/projects/niceness-conjectures/contrib/lumen/seven-row/` (working copy at `2a800da`) with the
three modules `Pairs`, `Roots`, `DigitInputs` of `contrib/lumen/dyadic-row/`. My files: `pr136/B/` (`FIRST.md`
written before reading the proof; programs in `B/src/`; outputs in `B/out/`). All computation on the M4 in
`~/claude/contrib-check-pr136-b/`, one process at a time under `nice -n 19`. I did not compile Lean (referee B) and
did not run `generate.py` or `reproduce.sh` (read only). Report written 2026-12-20 18:07 UTC (`date -u`).

## Verdict

**PROVED AS STATED** (as mathematics; the Lean compile and the formal field check are referee A's). Given the six
field statements, the only digits of m = 7·2^i (22 ≤ i ≤ 43) that can have a long end are 14 per exponent, 308 in
all: my own derivation, made before reading the proof, gives exactly these, and a literal application of the six
statements to every x in [1, m) at i = 22 … 26 and 28 gives exactly these again. They are exactly the 308 digits
of the ledger: **no digit of mine is uncertified, and no certified digit is outside my list.** Every one of the 616
certified repeats holds when recomputed with my own digit code from the definitions of `Defs.lean`, at a position
that makes the end < ⌈m/10⌉. I found no gap and no slip.

## The statement that may be recorded

For each i with 22 ≤ i ≤ 43 and m = 7·2^i: if the six recorded results C12.64, C12.65 (b), C12.67, C12.68, C12.69
(below 10⁹) and C12.63 (i) (from 10⁹) hold as stated in `Remaining9`, then no digit x, 0 ≤ x ≤ m, of base m + 1 has
an end ≥ ⌈m/10⌉, and base 7·2^i + 1 has no nice two-run number (`Lumen.Seven.c12_58`, the type of the field
`c12_58`). The proof also uses proved Lean of the package (C12.0, the endpoints, C12.65 (a), the label lemmas) and
308 kernel-checked repeat certificates. **It is weaker than the recorded C12.58** (conditional on six fields; bar
m/10 instead of .092m; only the 14 class digits per exponent), and gives **exactly the field**, which does not need
the .092 bound.

## 1. The six statements and the digit list, as mathematics

"The six" are `c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`, `c12_63i`; the structure `Lumen.Dyadic.Given`
(`dyadic-row/DigitInputs.lean`) states them with the same text as the fields of `F12S.Remaining9` (compared by a
whitespace-normalised text diff of the six statements: identical except that `Given` writes `F12S.Rel` where
`Remaining9` writes `Rel`; that the names resolve to the same constants is referee A's formal field check). Everything else the proof uses is
proved Lean of the package: `endpoints` (x = 0, m), `Next.c12_0_holds` (a two-run nice number gives a digit with a
long end), `FiniteSquare.c12_65a` (the unit branch x² ≡ ±N), `Address.long` (a long digit has gcd(m, x²) ≤ 10),
the label/collision lemmas `low`, `high`, `cube_eq`, `C70.lowOK_inj`, `C70.highOK_inj`.

My derivation, made before reading the proof (`B/FIRST.md`), for m = 7·2^i, i ≥ 22 (Adm m holds; m ≥ 16,000,000;
m < 10⁹ iff i ≤ 27):

- **Units** (x odd, 7 ∤ x): `c12_64` gives either t₀ ≤ 20 and a Z ∈ {±1, ±2} with m | x³ − Z³ and the H_Z bound,
  which is exactly a hypothesis of `c12_65b` (so not long), or t₀ ≥ 21 and one of: x² ≡ ±N (mod m), N ≤ 5; H_{±1} ≤
  100; H_{±2} ≤ 64; the last two are hypotheses of `c12_65b`. For x odd, x² ≡ 1 (mod 8), so only x² ≡ 1 (mod m) is
  possible, and then one of x ∓ 1 is divisible by 2^(i−1), so H_Z ≤ 14 for Z = 1 or −1: `c12_65b` again. So no unit
  is long from `c12_64` and `c12_65b` alone; the contribution uses the proved `c12_65a` for the x² ≡ ±N branch
  instead, which is also sound. **No unit digit.**
- **Non-units**: g = gcd(m, x²) = 2^min(i, 2·v₂(x)) · 7^[7 | x]. `c12_67` gives (Q, A, τ), and with u = τ/g,
  `c12_68` gives InTable(g, d, Q, |u|), which needs (g, d) among the rows (3,3), (4,4), (4,8), (7,7), (8,8), (9,9),
  (9,27). Here only g = 4 (x = 2w, w odd, 7 ∤ w, d = 8) and g = 7 (x odd, 7 | x, d = 7) can occur. Then `c12_69`
  (i ≤ 27) or `c12_63i` (i ≥ 28) restricts (g, Q, |τ|) to ElevenT ∪ ResidT:
  - (4; 1; 8): w³ ≡ ±1 (mod 7·2^(i−1)): w ≡ ±1 (mod 2^(i−1)) and three cube roots mod 7: 3 digits per sign;
  - (4; 2; 16) with A odd: w³ ∓ 1 = 7·2^(i−2)·A, A odd: w ≡ ±1 + 2^(i−2) (mod 2^(i−1)), three roots mod 7: 3 per sign;
  - (4; 1; 16): w³ ≡ ±2 (mod 2^(i−1)) with w odd: none;
  - (4; 1; 24) (residual, i ≤ 27): w³ ≡ ±3 (mod 7): none (cubes mod 7 are 0, ±1);
  - (7; 1; 49): x = 7y, 7y³ ≡ ±1 (mod 2^i): one digit per sign.

  **14 digits per exponent, 308 in all**: 12 with g = 4 (x = 2s + j·2^(i−1), s = ±1, j the six values per sign
  with w³ ≡ s mod 7) and 2 with g = 7.

The contribution's cover (`SevenRow.by_list`, `CoverSeven.fours`, `sevens`, `no_three`) is the same argument in a
slightly weaker form that is still complete: for g = 4 it uses only 2m | x³ − 8s (implied by both (4;1;8) and
(4;2;16)), so it tests all 15 lifts x = j·2^(i−1) + 2s, 0 ≤ j ≤ 14, of y ≡ s (mod 2^(i−2)), and the kernel checks
for each lift either that the premise fails (0 < x < m and 2m | x³ − 8s) or that the certificate hits; a dummy
record (0,0,0,0) can never satisfy `hit` (both `highHit` disjuncts need a ≥ 1 or −a ≥ 2), so a missing certificate
for a lift that satisfies the premise would make `decide` fail. For g = 7 it proves x equals the ledger's root w
by odd-cube cancellation modulo 2^i and 7 | x. The case split `hcases` (by `decide`) lists exactly the entries of
ElevenT ++ ResidT with 3 ∤ g, 8 ∤ g: (7,1,49), (4,1,8), (4,2,16), (4,1,16), (4,1,24). I found no step that uses a
field beyond its statement. **The list is complete at every one of the 22 exponents** (section 2 checks it
mechanically at i = 22 … 26 and 28).

## 2. Mechanical test of the list (my own code, `B/src/scan.c`)

For each i tested, the program runs over **every** x in [1, m) and applies the six statements literally as they
are written in `Remaining9` (no algebra of mine): units through `c12_64` then `c12_65b` (a unit left only by the
x² ≡ ±N branch would be printed separately); non-units with m < 10⁹ through `c12_67` (every Q ≤ 64, τ the residue of
Q·x³ mod g·m with g | τ, g ≤ |τ| ≤ 300g, gcd(A, Q) = 1), `c12_68` (InTable with the row table of `Defs.lean`) and
`c12_69` (ElevenU ++ ResidU); with m ≥ 10⁹ through `c12_63i` (ElevenT). It prints every x not excluded.

Results (`B/out/scan2*.out`):

| i | m | units | excluded by c12_64 | by c12_65b | units left (x² ≡ ±N only) | non-units left |
|---|---:|---:|---:|---:|---:|---:|
| 22 | 29,360,128 | 12,582,912 | 12,582,692 | 220 | 0 | 14 |
| 23 | 58,720,256 | 25,165,824 | 25,165,604 | 220 | 0 | 14 |
| 24 | 117,440,512 | 50,331,648 | 50,331,428 | 220 | 0 | 14 |
| 25 | 234,881,024 | 100,663,296 | 100,663,076 | 220 | 0 | 14 |
| 26 | 469,762,048 | 201,326,592 | 201,326,372 | 220 | 0 | 14 |
| 28 | 1,879,048,192 | 805,306,368 | 805,306,148 | 220 | 0 | 14 (via `c12_63i`) |

At each tested exponent the 14 non-units left are exactly the 14 certified digits (each appears with exactly one
Q: six with (4; 1; ±8), six with (4; 2; ±16), two with (7; 1; ±49)). No unit survives `c12_64` + `c12_65b`, so the
contribution's use of the proved `c12_65a` is not even needed here. i = 27 was not scanned (I stopped the loop to
save time; it is the same `c12_69` path as 22–26); i ≥ 29 are beyond a full scan and rest on the derivation of
section 1 and on `lists.py`, which builds my list by CRT at every exponent and checks each member against the class
conditions directly.

`lists.py` (`B/out/lists.out`): at every i = 22 … 43, my list has 14 digits, the ledger's (roots w and the non-dummy
lift rows, x = j·2^(i−1) + 2s) has 14, and they are equal: **0 digits of mine not certified, 0 certified digits not
mine; 308 = 308.**

## 3. The ends of the 308 digits (my own code, `B/src/ends.c`, `valid.py`, `lists.py`)

**Digits from the definitions.** With b = m + 1, q = m^p and D_p(a, k) = ⌊b·(a·b^k mod q)/q⌋:
- high (`fracDig`): square index j ≥ 1 is D₂(x², j − 1), cube index j is D₃(x³, j − 1) (⌊b^j p/q⌋ mod b =
  ⌊b·(b^(j−1)p mod q)/q⌋);
- low (`LowOK`): the b-adic digits of y = x²/m² and z = −x³/m³ satisfy c_{t+1} = (c_t − q·d_t)/b with c₀ = x²
  (resp. −x³) and d_t ≡ c_t·q⁻¹ (mod b); c_t ≡ c₀·b^(−t) (mod q) and c_t ∈ (−q, 0] once negative, and m ≡ −1
  (mod b) gives y_t = D₂(m² − x², −t − 1) for t ≥ 1 (y₀ = x² mod b exactly; the formula is off by one there,
  because x²/m² = 1 + (x² − m²)/m²) and z_t = D₃(x³, −t − 1) for t ≥ 0;
- b^k mod m³ = 1 + k·m + C(k,2)·m² (k of either sign), evaluated in base-m limbs in 128-bit arithmetic.

`valid.py` checks these against the definitions with Python big integers (y, z as the residues mod b^400 with
b^400 | y·m² − x², b^400 | z·m³ + x³; fracDig by ⌊b^j·x^p/m^p⌋ mod b; `lead0` by its definition) on the first 400
indices of all four sequences for all 308 digits: **0 mismatches** (`B/out/valid.out`). (My first version reduced k
mod m in the m-coefficient, which is wrong for k < 0; the check caught it in every digit (`valid_badZ.out`), I
fixed it (k mod m²) and re-ran everything after the fix.) `certpy.py` is a second implementation of the same
formulas by modular powers, used at the deep certificate positions: it agrees with the C program on all 616
certificate verdicts and positions.

**Exact ends.** `ends.c` computes J and K from the definitions (K: at u the square index u − 3 ≥ z₂ + 1 and the
cube index u − 4 ≥ z₃ + 1 enter; J: at v the digits y_(v−1), z_(v−1) enter; the end is the last u or v before the
first repeat, capped at ⌈b/5⌉ − 1), exhaustively up to 3,000,000 positions per sequence (≥ ⌈m/10⌉ at i = 22, so
every end at i = 22 is exact; beyond, an end is exact when the first repeat is inside the cap). Results in
`B/out/ends.out` (one line per digit: exact J, K and their first repeat, or "no repeat up to cap", and the
certificate check).

i = 22, every end exact (⌈m/10⌉ = 2,936,013):

| x | K (first repeat) | J (first repeat) |
|---:|---|---|
| 2 | 6 (cube 3 = square 3) | 1 (y₁ = z₀) |
| 2,097,150 | 3,966 | 1,469 |
| 4,194,306 | 2,162 | 1,169 |
| 10,485,758 | 2,452 | 4,544 |
| 12,095,727 (g = 7) | 1,726,751 | 973,689 |
| 12,582,914 | 1,037 | 2,358 |
| 14,680,062 | 5,338 | 667,691 |
| 14,680,066 | 614,306 | 3,453 |
| 16,777,214 | 299,602 | 224,696 |
| 17,264,401 (g = 7) | **2,634,572 = 0.089733·m** | 2,208 |
| 18,874,370 | 165,008 | 7,710 |
| 25,165,822 | 449,399 | 2,382 |
| 27,262,978 | 10,926 | 3,341 |
| 29,360,126 | 2,822 | 2,813 |

The longest, K(17,264,401) = 0.089733·m, is the value referee B of pull request 82 found by an independent label
computation (`pr82/CHECK-B.md`, row i = 22): a control.

All exponents (`B/out/summary_table.txt`): exact ends found, the largest exact end over m, and, for the ends whose
first repeat lies beyond the cap, the bound (position − 1)/m from the certified repeat (re-checked with my digits):

| i | K exact | J exact | max exact K/m | max exact J/m | largest K bound /m (no exact K) | largest J bound /m (no exact J) |
|---|---|---|---|---|---|---|
| 22 | 14/14 | 14/14 | 0.089733 | 0.033164 | - | - |
| 23 | 14/14 | 13/14 | 0.026933 | 0.015306 | - | 0.093750 (x = 29360126) |
| 24 | 13/14 | 13/14 | 0.020869 | 0.019245 | 0.064955 (x = 46624529) | 0.093750 (x = 58720254) |
| 25 | 11/14 | 12/14 | 0.000099 | 0.009201 | 0.086407 (x = 164065041) | 0.093750 (x = 117440510) |
| 26 | 11/14 | 12/14 | 0.000060 | 0.006150 | 0.086615 (x = 234881026) | 0.093750 (x = 234881022) |
| 27 | 8/14 | 11/14 | 0.000037 | 0.001538 | 0.097643 (x = 868708113) | 0.093750 (x = 469762046) |
| 28 | 9/14 | 11/14 | 0.000029 | 0.001332 | 0.084163 (x = 939524098) | 0.086336 (x = 671088638) |
| 29 | 12/14 | 9/14 | 0.000044 | 0.000010 | 0.091488 (x = 1808232209) | 0.093750 (x = 1879048190) |
| 30 | 10/14 | 10/14 | 0.000020 | 0.000018 | 0.065575 (x = 1808232209) | 0.093750 (x = 3758096382) |
| 31 | 8/14 | 10/14 | 0.000006 | 0.000011 | 0.087822 (x = 1808232209) | 0.093750 (x = 7516192766) |
| 32 | 10/14 | 9/14 | 0.000007 | 0.000011 | 0.072496 (x = 15032385538) | 0.093750 (x = 15032385534) |
| 33 | 11/14 | 9/14 | 0.000005 | 0.000003 | 0.067200 (x = 30064771074) | 0.093750 (x = 30064771070) |
| 34 | 11/14 | 10/14 | 0.000003 | 0.000003 | 0.082678 (x = 60129542146) | 0.093750 (x = 60129542142) |
| 35 | 8/14 | 12/14 | 0.000002 | 0.000003 | 0.084413 (x = 120259084290) | 0.093750 (x = 120259084286) |
| 36 | 9/14 | 11/14 | 0.000003 | 0.000002 | 0.088259 (x = 240518168578) | 0.093750 (x = 240518168574) |
| 37 | 8/14 | 11/14 | 0.000001 | 0.000001 | 0.081400 (x = 840005357807) | 0.093750 (x = 481036337150) |
| 38 | 8/14 | 11/14 | 0.000001 | 0.000001 | 0.094672 (x = 137438953474) | 0.093750 (x = 962072674302) |
| 39 | 9/14 | 9/14 | 0.000001 | 0.000000 | 0.090930 (x = 1924145348610) | 0.093750 (x = 1924145348606) |
| 40 | 9/14 | 8/14 | 0.000000 | 0.000000 | 0.092065 (x = 7146825580546) | 0.096761 (x = 7146825580546) |
| 41 | 7/14 | 6/14 | 0.000000 | 0.000000 | 0.096911 (x = 7696581394434) | 0.093750 (x = 7696581394430) |
| 42 | 6/14 | 4/14 | 0.000000 | 0.000000 | 0.072793 (x = 15393162788866) | 0.093750 (x = 15393162788862) |
| 43 | 3/14 | 3/14 | 0.000000 | 0.000000 | 0.089633 (x = 21990232555518) | 0.093750 (x = 30786325577726) |

So: 209 of the 308 high ends and 218 of the 308 low ends are exact, all < ⌈m/10⌉ (the largest is the i = 22 one
above); the other 99 high and 90 low ends are bounded by their certified repeat, which my code confirms at the
stated positions: **all 616 certified repeats hold, each at a position ≤ ⌈m/10⌉** (`fails_at ≤ bar` in every line
of `ends.out`; `certpy.out`: 308 of 308 `both_le_bar=1`). The thinnest certified margin is a high repeat at
u = 0.99905·⌈m/10⌉ (i = 38, x = 1,786,706,395,134), but that digit's exact K is 1,305,029, tiny; among the ends
known only through the certificate, the closest to the bar is K(868,708,113) at i = 27 (≤ 0.097643·m) and
J(7,146,825,580,546) at i = 40 (≤ 0.096761·m). These margins do not matter for soundness: the kernel checks the
digit equalities and the position bounds exactly. The low bound 3/32 = 0.09375 recurring along the row is the
generator's m/32 cube pair for x = m − 2 and its relatives (`generate.py`), not the true end.

**What one certificate certifies.** A row (a, k, c, j) certifies one digit: a high repeat (square index a + 1 =
cube index k + 1, or cube indices −a + 1 and k + 1) inside the window that `Long` inspects, so K < ⌈m/10⌉, and a
low repeat (y index c − 1 = z index −j − 1, or z indices −c − 1 and −j − 1), so J < ⌈m/10⌉: 2 end checks per
digit, 616 in all, 14 digits per exponent (12 lift rows + 2 roots, the latter in the two theorems P and N).

## 4. The statement against the record (attack point 2)

The recorded C12.58 (EXPERIMENTS, pull request 82) is unconditional and stronger in content: every digit x of each
of the 22 bases has J(x), K(x) < ⌈.092m⌉, hence no nice two-run number. The field `c12_58` of `Remaining9` states
only the consequence `∀ i, 22 ≤ i → i ≤ 43 → NoTwoRun (7 * 2 ^ i + 1)`; it does not need the .092 bound. This
contribution proves that same type (`Lumen.Seven.c12_58 : Given → …`), **conditional on the six fields**, from
(a) the classification (the six fields leave 14 digits per exponent) and (b) 308 kernel-checked certificates that
each of those digits has both ends < ⌈m/10⌉ (the bar of `Long`). So, as mathematics, it is **weaker than the
recorded C12.58** (conditional; bound m/10 instead of .092m; only for the 14 class digits, no statement about the
other digits' ends) but it **yields exactly the field** once the six fields are given, i.e. it moves `c12_58` from
"hypothesis resting on a certifier run" to "Lean theorem from six other hypotheses of the same structure". Nothing
in the six contributions behind those fields mentions C12.58 or the 7·2^i row (`grep` of `unit-list`,
`unit-residuals`, `phase-box`, `box-descent`, `progression-grid`, `spaced-lifts`, `two-lifts`, `finite-square`:
no hit), so there is no visible circularity; I did not read those proofs for a hidden use.

## 5. Dependence on pull request 134 (attack point 5)

The seven-row files import only `Roots` (which imports `Pairs`) and `DigitInputs` of 134 (`grep '^import'`), and
from them use `Dyadic.cancel` (odd cube cancellation mod 2^n), `Given`, `unit_not_long`, `from_table`,
`long_digit`, `long_digit_range`, and through `SevenCheck` the label lemmas `sq_eq`, `cube_eq`, `low`, `high`. None of
`DyadicRow`, `Six`, `Classes`, `Affine` (134's conclusion `c12_37` and its proof) is imported. `Pairs.lean`,
`Roots.lean`, `DigitInputs.lean` read in full: no `sorry`, no axiom.

## 6. The Lean files (read, not compiled)

`CoverSeven.lean` (70), `SevenCheck.lean` (58), `SevenRow.lean` (123), `Ledger.lean` (893; 44 theorems
`valid{i}{P,N}`, 660 rows of which 396 are `(0,0,0,0)` and 264 certificates, plus 44 roots w with their
certificates: 308; each closed by `decide +kernel`), and 134's `Pairs` (66), `Roots` (50), `DigitInputs` (140).
Scan for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque`: **no hit** (only `#print axioms` lines). `generate.py` read:
it searches certificates (square–cube by inverting the square progression, cube–cube at gaps m/28 and at the
seven-class half-centres, and the m − 2 pair at gap 8); soundness does not depend on it, since the kernel checks
every row, and a missing row cannot pass (section 1). `reproduce.sh` read: it rebuilds a narrow slice of the
package by `sed` extraction; nothing in the claim depends on it if referee A compiles against the full package.

## 7. Not checked

- The Lean compile, the axioms and the formal field check (referee A).
- The six fields themselves (they are hypotheses here).
- The exact length of the 99 high and 90 low ends whose first repeat lies beyond 3,000,000 positions (section 3:
  bounded by the certified repeat, re-checked with my own digits, all ≤ ⌈m/10⌉).
- A full scan at i = 27 and at i ≥ 29 (derivation and CRT list only there).
- Whether the proofs behind the six fields use C12.58 in some unnamed form (text search only: no mention).

## 8. Rule breaches of my own

None that I know of. Every computation ran on the M4 in `~/claude/contrib-check-pr136-b/` under `nice -n 19`, one
process at a time (two detached chains, `scan.pid`/`run2.pid`/`run3.pid`, the children's PIDs recorded in
`scan26.pid`, `ends_child.pid`, `scan28.pid`). I stopped three processes, each by a PID recorded before the kill:
the scan loop shell 37553 (to skip i = 27), the first stage-2 shell 38834 and its child 38860 (the buggy `ends`
version; the child's PID read from a `ps` listing and written to `ends_child.pid` first). Nothing written under
`/tmp` on ivory; ivory used only for reading, writing and `awk`/`grep` over the outputs. The plan file was not
touched (the assignment overrides the brief there).
