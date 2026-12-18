# PR 80 (`six-classes`, issue 79): referee A (follows the text; written 2026-12-18, finished 13:07 UTC)

## Verdict

**PROVED AS STATED (class-conditional).** No gap that needs a new argument. Two small slips in the text, neither of
which changes a bound, are listed below. The Lean files compile (exit 0) with the standard axioms only. Lean covers
two things: the local wall step for a non-zero residue (`scaled`) and the whole case 4·2^e·H with 7 ≤ H ≤ 255
(`small_four`). The rest is written, and I checked all of it as a proof: the zero-residue chain, the choice of
divisor for every m, the placement, and the end dictionary.

## Recordable statement (class-conditional)

Let m = b − 1 > 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4). Let 1 ≤ x < m, g = gcd(x², m), and suppose that
Q·x³ = g·m·A ± T for an integer A, where (g, Q, T) is one of (3,1,9), (4,1,8), (4,2,16), (4,1,16), (7,1,49), (8,1,64).
Then for every integer a there are integers a ≤ i < j < a + 49m/500 with Z(i) = Z(j), and hence J(x) ≤ ⌈49m/500⌉ − 1
and K(x) ≤ ⌈49m/500⌉ + 5, both < ⌈m/10⌉. This holds except for the following shapes of m (P prime):

| row | exceptions |
|---|---|
| (3,1,9) | 3P, 3·2^i |
| (4,1,8), (4,2,16) | 4P, 8P, 2^i, 3·2^i |
| (4,1,16) | 4P |
| (7,1,49) | 7·2^i |
| (8,1,64) | none |

**The statement assumes that x is in the class.** It classifies nothing. Below the threshold of the recorded
classification (C12.51, 10¹⁴), it closes no base by itself.

**Against XII16 Theorem L (§6):**
- (3;1;9), (4;1;16), (7;1;49) and (8;1;64) match it exactly.
- (4;1;8): this table adds 3·2^i to Theorem L's list. That is a weaker claim, not a conflict.
- (4;2;16): this table drops Theorem L's 2^e·H with 5 ≤ H ≤ 21,510. That is new, proved here by `small_four` and by
  the walls.

**Against the exact run (`ends_by_class.txt`):** the long ends it lists in these rows lie only at 4P, 8P, 3P and 6P.
6P has m ≡ 2 (mod 4), so it is outside the claim. Every listed shape is an exception or outside the claim:
consistent.

**What remains for a nice word.** Suppose a nice two-run word has a long digit in one of the six classes. Each
exception except one is closed for every digit by recorded results:
- 3P, 4P and 8P: C12.44, which uses [C3], [C4] and [C8] (P > 5.3·10⁶, 4·10⁶ and 2·10⁶ here).
- 2^i (C12.37) and 3·2^i (C12.41).

That leaves 7·2^i with 22 ≤ i ≤ 43; 7·2^21 lies inside the exact run, and 7·2^44 is above 10¹⁴ (C12.53). The
contribution's sentence on this point is therefore correct, but only as a conditional.

## Checks of the written parts

- **Zero residue (H | f²tD).** Moving the wall from s to s + 2fD changes v by 2ftD/H, which is an integer for f = 2
  and even for f = 1, so s + 2fD is also a wall.
  - With j = f, Lemma 1 gives the same signed increment δ = ftb/(mH) at both steps. Since 2|δ| ≤ c/H < 1, the
    floor cannot change at both steps.
  - The three positions (s − fD)/2 … (s + 3fD)/2 lie inside [(s − λ)/2, (s + λ)/2]. Correct.
- **Placement and wall sets.**
  - Γ = 2H for the integral walls, Γ = 2H for the half-integral walls (H may be even), and Γ = H for both together
    (D and H odd; v is automatically even).
  - Positions are in [a, a + Γ/2 + λ).
  - Every hypothesis of `scaled` holds in every branch: c = 2f|t| + 1 is odd and ≥ 5; 2(c+2)² ≤ 2,450 ≤ H; and
    2f|t|(m+1) ≤ cm.
- **Divisor choice for every m** (g = 3, 7 split by p ≤ 2000, R > 1, R = 1; g = 4 split by R ∈ {1, 2}, R ≥ 4; g = 7
  odd and g = 8 take D = 1). I re-derived every branch. The valuations are v₃ = 1, v₇ = 1, v₂ = 3 for g = 8, and
  v₂ = 2 for (4,1,16). Every size use at m > 1.6·10⁷ holds, and the tightest is width/m ≤ 0.0963 < 0.098:
  - g = 3, p > 2000: (1/4 + 78/2000)/3.
  - g = 4, R = 1: (1/3 + 102/2000)/4 = 0.0961.
  - Elsewhere: H > 1,142, H > 1,400, H > 2,000, D ≥ 15,000, 240·255² < 1.6·10⁷.
- **What replaces L₀'s threshold of 1.02·10¹⁰:** the residue is reduced modulo H (not N), so H ≥ 2(c+2)² replaces
  N ≥ 2(4|τ|+2)². The divisor is chosen per shape, and `small_four` covers the small odd cofactors.
- **The q·D = 2 form is never used.** The pairs are (j₁, j₂) = (fr, 3fr), that is, c ∓ rD and c ∓ 3rD (the corrected
  form). The separation is checked exactly by Wall's `criterion`, and the zero-residue chain uses single steps.
- **End dictionary:** XII16 (E), with B = ⌈49m/500⌉ − 1, at negative positions too. Then
  ⌈m/10⌉ − ⌈49m/500⌉ > m/500 − 1 > 6.

**Slips (no bound changes):**
1. "H > 16,000,000/(7·2000)" is the bound for g = 7; the bound for g = 3 is larger.
2. For R = 2 it uses c = 17, but only c = 9 occurs.

(Two further points I first noted are not slips: the valuation argument for (4,1,16), m/4 odd, is complete, and the
width H + 31D/12 in `small_four` is proved in Lean.)

## Controls (my own `A/ctl80.py`, standard library, eventeo, nice 15, 3 GB)

- **Walls mode.** The written choice was replayed at 42 moduli from 1.6·10⁷ to 1.8·10¹³: every branch,
  12P, 16P, 24P, 33P, 4P², 8P², 3P², 8P³, 2^e·{7, 9, 11, 17, 253, 257}, 7P, 28P, 7·3·2^i and 8PQ.
  - For 163 window starts per digit, including negative ones, I checked the claimed pair or chain.
  - Result: **0 failures**. The largest span was 0.0833m.
- **Brute force (longest run of distinct labels over 1.2m positions around 0).**
  - At 11 non-excepted moduli near 1.6·10⁷: maxima m/12, m/24, m/16, 0.0714m, … all below the bar.
  - At the exceptions 3P and 7·2^22: 0.1667m and 0.124m. So the exceptions are real, and the test detects long runs.
- **Not checked:**
  - All window starts at small moduli (the period 2m² is too long at sizes where the claim applies).
  - The contribution's `test.py` and `reproduce.sh`: read, not run.

## Lean

**Scan:** clean. The only hits are `#print axioms` lines.

**Compile.** Run in `~/research/contrib-check-pr80-a/lean`, in a scope with MemoryMax = 7.5 GB, using
`-DwarningAsError=true`, on the unmodified sources (sha256 recorded in the log):

| file | exit |
|---|---|
| `two-pair/Wall.lean` | 0 |
| `Short.lean` | 0 |
| `Scaled.lean` | 0 |
| my `A/AxCheck.lean` | 0 |

`scaled`, `small_four`, `scale_choice`, `choose_odd`, `hit` and `criterion` all depend on
[propext, Classical.choice, Quot.sound]. The log is `A/lean/lean.out`.

**What Lean proves:**
- `scaled`: the integer form of the wall step for any relation X = mB + gt, any m = gDH, any wall s with the parity
  condition, H ∤ f²tD and H ≥ 2(c+2)².
- `small_four`: the full claim for m = 4DH, 7 ≤ H ≤ 255, X = 2mA ± 8.

The zero-residue chain, the choice of divisor and the dictionary are in writing only.

## Own rule breaches

None.
- Nothing was written under /tmp.
- I computed on eventeo one process at a time.
- An ivory `ps` listing showed another agent's command line, including a path under pr80/B. I did not open any B
  file.
- No process of mine is left running on ivory or eventeo.
