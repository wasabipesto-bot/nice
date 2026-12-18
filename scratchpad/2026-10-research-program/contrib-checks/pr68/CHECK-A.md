# PR 68 (`heavy-seven`, issue 67), referee A (written 2026-12-18 05:43 UTC)

Read in the public working copy `~/projects/niceness-conjectures/contrib/lumen/heavy-seven/` (PROOF.md, NOTES.md,
Seven.lean in full; bounds.py, test.py, reproduce.sh read only: not run, not copied). My files: `contrib-checks/pr68/A/`
(`FIRST.md` written before the proof; `ledger.py`/`ledger.out`, `digits.py`/`digits.out`, my own programs and their
outputs). Computation on eventeo in `~/research/contrib-check-pr68-a/` (one process at a time, nice 15, ulimit -v 3 GB);
Lean in `~/research/contrib-check-pr68-a/lean/`. I did not read referee B's files.

## Verdicts

**(i) Local theorem: PROVED, WITH THE GAPS FILLED BELOW** (the gaps are unstated verifications; no step fails).

**(ii) Synthesis (§6): the LOGIC of the handoffs is CORRECT**: every (class, shape) cell left open above 2·10¹⁷ by
Theorem L, its table and Proposition L′ lands in exactly one input, each used in the form and at a threshold ≤ 2·10¹⁷
at which it is stated. I do not vouch for the inputs #60, #64, #66 or the rows C12.35–C12.41.

## Recordable statements

**(i) Local theorem.** Let m = 7·2^i ≥ 2·10¹⁷ (i ≥ 55), b = m + 1, and n = [a]^u[c]^v (a ≠ c) a nice two-run number.
Then neither run has length ≥ m/10 with a digit x such that gcd(x², m) = 7. Along the way (§3): a digit with
gcd(x², m) = 7 and an end ≥ ⌈0.085m⌉ satisfies x³ ≡ ±49 (mod 7m), and no such digit has an end ≥ ⌈0.115m⌉.
Inputs: [C12] (XII2 §0); XII5 §0 and Lemma 1 (digit forms); XII15 Lemmas A, B, C, E, F, H, Corollaries A, D and the
proofs of Propositions 1–2 (re-run with the parameters of §§2–5, d = 7, a separate square digit); XII8 Lemmas 1 and 3
(middle cube segment; generic in m).

**(ii) Synthesis.** IF
1. XII14 Proposition V (5 | m or m ≡ 2 mod 4: no nice number);
2. XII16 Corollary 12 with Proposition L′ (m ≥ 2·10¹⁷, m₆ > 10,560: no nice two-run number; includes [C3], [C4], [C8],
   [C9] and XII15 Theorem S(a), (b));
3. XII16 Theorem L with its table and Proposition L′ (m ≥ 2·10¹⁷, 5 ∤ m, m ≢ 2 mod 4: a digit with an end ≥ ⌈m/10⌉
   is in the table, at the listed shapes, with the L′ constants);
4. the rows C12.35–C12.41: no nice two-run number for m = 2^e (e ≥ 24), 3^e (e ≥ 16), 4·3^j (j ≥ 14), 3·2^i (i ≥ 23),
   9·2^i (i ≥ 21);
5. #60 (`smooth-interior`): m = 2^i·3^j, i, j ≥ 3, m ≥ 10¹⁶ ⟹ no nice two-run number;
6. #64 (`four-sixteenth`): m ≥ 10¹⁶, gcd(x², m) = 4, 2x³ = 4mA ± 16, A odd ⟹ J(x), K(x) < m/16 + 100√m (< m/10);
7. #66 (`heavy-nine`): m ≥ 10¹⁶, 7 ≤ m₆ ≤ 31,886, gcd(x², m) = 9 ⟹ J(x), K(x) < ⌈m/10⌉;
8. the local theorem (i) above (m = 7·2^i ≥ 2·10¹⁷);

THEN no base b with b − 1 ≥ 2·10¹⁷ has a nice two-run number.

## The cells (my own enumeration from XII16 §6, with L′)

After 1 and 2: m ≥ 2·10¹⁷, 5 ∤ m, m ≢ 2 (mod 4), m₆ ≤ 10,560. A nice word has a run of length ≥ m/10 > ⌈m/10⌉ − 1
whose digit lies in [1, m − 1] (a ≠ 0; c = 0 impossible; a = m forces u ≤ K(m) = 2, c = m forces v ≤ J(m) ≤ 1,
XII5 §0); its end is ≥ the run, so Theorem L applies. Shapes G·P (P prime > 2·10¹⁶) have m₆ ≥ P: not heavy-smooth.
- m₆ = 1 (m = 2^i3^j, i ≠ 1): i = 0, i = 2, j = 0, j = 1, j = 2 → the five rows (4); i, j ≥ 3 → #60 (5). Any class.
- m₆ > 1 (so m₆ ≥ 7, since 5 ∤ m): (3;1;9) only 3P, 3·2^e → none; (4;1;8) only 4P, 8P, 2^e → none; (4;1;16) only 4P →
  none; (8;1;64) none; (4;2;16) 2^e·H → #64 (6); (7;1;49) only 7·2^e → local theorem (8); all five g = 9 classes →
  #66 (7), m₆ ≤ 10,560 ≤ 31,886. No cell is left over; no input is used below its threshold.
On the row 7·2^i itself only (4;2;16) and (7;1;49) can carry a long end, so #64 + (i) close it, as §0 says.

## Gaps filled (in order of seriousness; none changes the statement)

1. §2 "the same implication holds for this external cube". Filled: in XII15 Lemma A the cube enters only through
   identity (1), D(k) = ⌊F + z⌋ − m⌊F/m⌋, which holds for every real F with z = {F/m}, D = ⌊bz⌋; everything else
   uses the square digit (x², s, g, R, [X5.1](a),(b)). Tested in situ at real size (below): 33,552 addresses that fell
   in the window, all equal digits.
2. §2 axis bound "gcd(RX, m) = 7". Filled for each case: g = 1 (N = m) and g = 4 (N = m/4 = 7·2^(i−2)) give
   gcd(R, m) = 1; g = 7 (N = 2^i) gives R odd, and 7 ∥ m, X odd, 7 | X give gcd(RX, m) = 7. Determinant:
   (m/7) | r r′ q² det since gcd(X/7, m/7) = gcd(odd, 2^i) = 1. Axes off the line since m ≥ 7·80².
3. §1 uses Lemma B for a RUN of length ≥ E (not an end); the forced digits are actual digits of n², n³ for run length
   ≥ E. Verified exactly on full n², n³ (i = 8, 9, 10; 177,084 digit checks, 0 failures).
4. §4 spans: cross ≥ .1m − 7 − 2⌈.001m⌉ − 14 ≥ .098m − 23 (text: −24); interior ≥ .085m − 5 − 2⌈.001m⌉ ≥ .083m − 7
   (text: −9). Both harmless.

No slip found in the algebra: X5 identities (3ac² − 2c³ = Σ_{f>v} Y_f, ≡ 5a³ ≡ ±245 mod 7m with c = m − a), the
sign/complement argument, parity exclusion of Q = 2 at U₀ = 7, 49 | τ, τ ≠ 0, T₁ ≥ .0424m, the position budgets
QT + Q/2 ≤ ρm, all checked by hand and in code.

## What I recomputed and tested

- `ledger.py` → `ledger.out`: all seven rows of §5 with my own evaluation of S₀, S_{1/2} (200,000 terms + XII15 §5
  tails), exact rationals for supports, plateaus, d₀ (Lemma H with the worst end of each range), λ (π² < 10),
  (7/m)^{1/4} < 7.7·10⁻⁵, √m ≥ isqrt(2·10¹⁷), T ≥ (10⁻⁵ − 1/M)m. All pass; error/left: extraction .111, long .059,
  short Q = 3 .086, short Q ≥ 4 .089, short U₀ ≥ 14 .089, cross g = 1, 4 .129, interior .018. My evaluated errors are
  below the text's closed-form bounds in every row (consistent). Tightest non-Fourier margins: long row support
  .804 ≤ .805, plateau .712 vs d₀ .6879; Q = 3 cell d₀/(p − r) = .9905. Spans 4.80 > 4, 20.33 > 7. Monotone in m.
- `digits.py` → `digits.out`: Part 1 (i = 8, 9, 10, the ±49 sevens, partners of gcd 1 and 4, both orders, three
  splits): high/low square and cube windows, the F-forms, the middle segment (both via XII8 ρ_k and via §4's F), and
  X ≡ ±245 (mod 7m), against the full big integers: 0 failures. Part 2, at the claim's size (i = 55, 56, 57, 60, 64,
  80, 100, 128): the two sevens (always a₊ + a₋ = m), the proof's own progressions (step 8 cross, step 1 middle), the
  circuit centre (|t| ≤ |δ|, δ = ±392/m resp. ∓245/m confirmed), then ±400 steps: in all 112 searches (cross both
  orientations, g = 1 and 4, both signs; middle at three splits) collisions exist, and every address in the window
  gave equal digits computed from the definitions (modular powers), 33,552 in all.

Not checked: the inputs of the synthesis (#60, #64, #66, C12.35–C12.41, XII16, XII15 themselves: relied on their
readings as stated); the text's closed-form series bounds A, B (not needed: my direct evaluation is smaller);
bounds.py and test.py not run.

## Lean

`Seven.lean` (read in full): `cancel`, `cube_cancel`, `combine`, `middle` (m = 7·2^i, 0 < a, c < m, a ≠ c, 7 | a, c,
both odd, a³ = 7mA + 49e, c³ = 7mB + 49f, e, f = ±1 ⟹ a + c = m, f = −e, 3ac² − 2c³ = 7mJ + 245e), `circuit` (the
signed progression selection of (2) in units 1/m²). Scan: no hit except the file's own `#print axioms` lines.
Compiled on eventeo (Mathlib fc4f59e, Lean v4.36.0, systemd scope MemoryMax=7500M, MemorySwapMax=0, flock,
`-DwarningAsError=true`): exit 0; my `AxCheck.lean`: exit 0, `middle`, `circuit`, `cube_cancel` depend on
[propext, Classical.choice, Quot.sound], `combine` on [propext]. The Lean file proves the §4 algebra and the circuit
lemma only; not the windows, the projection, the ledger, or the theorem.

## Rule breaches

None. Nothing of mine is left running on ivory or eventeo.
