# PR 82 (`contrib/lumen/seven-dyadic/`, issue 81): referee A

Read at `0f67052` in `~/projects/niceness-conjectures/contrib/lumen/seven-dyadic/` (PROOF.md, NOTES.md, Spacing.lean
and the imported `two-pair/Wall.lean` read in full; bounds.py read; verify.py, bridge.cpp, controls.py, reproduce.sh
read for format only, not run, not copied). Working files `contrib-checks/pr82/A/` (FIRST.md written before the proof
was read; numerics82.py, check82.py, exc36.py, ends82.py, Axioms82.lean and their outputs `*.out`, `lean-compile.log`).
Computation on eventeo in `~/research/contrib-check-pr82-a/`, one process at a time, `nice -n 15`, `ulimit -v 3000000`.

## Verdict

**PROVED AS STATED.** The necessary list (§§1–3) re-derived and every constant recomputed exactly at every one of the
22 exponents with the actual T; the finite computation (§4) **re-run in full at all 22 exponents** with my own
generator and certifier: my lists have exactly the contribution's sizes (160,570 at i = 22, 23; 5,364 at i = 24 … 43;
428,420 digits), every one of the 856,840 ends is certified by an exactly recomputed repeated label, all below
E = ⌈.09m⌉ except one: i = 36, x = 122,067,316,497, low end — the same single exception as the text — certified below
L′ = ⌈.092m⌉. No gap; no slip that changes a line. `Wall.lean`, `Spacing.lean` and my axiom file compiled, exit 0, axioms [propext, Classical.choice, Quot.sound].

## Statement that may be recorded

For each i with 22 ≤ i ≤ 43 and b = 7·2^i + 1 (m = b − 1), every digit x (0 ≤ x ≤ m) has J(x) < ⌈.092m⌉ and
K(x) < ⌈.092m⌉ (XII2 §0 [C12] definitions); every end is < ⌈.09m⌉ except possibly the low end of x = 122,067,316,497
at i = 36, which is ≤ 44,016,364,158 = 0.09150m (contribution's witness, recomputed exactly). Hence base b has no nice
two-run number (2(L′ − 1) < ⌈b/5⌉ at all 22 exponents). With C12.44 (b ≤ 16,000,000 covers i ≤ 21:
7·2^21 + 1 = 14,680,065) and C12.53 (m ≥ 10¹⁴ covers i ≥ 44: 7·2^44 = 1.23·10¹⁴, 7·2^43 = 6.16·10¹³ < 10¹⁴) the whole
row m = 7·2^i, i ≥ 0, has no nice two-run number. The result assumes no classification and uses no pending pull request.

## The reduction and the coverage (attack point 1)

u + v = L = ⌈b/5⌉, u ≤ K(a), v ≤ J(c). If every end is < L′ then u + v ≤ 2(L′ − 1); exact at every i = 22 … 43:
2(L′ − 1) < L (e.g. i = 22: 5,402,262 < 5,872,026; i = 43: 11,329,367,812,602 < 12,314,530,231,092). Digits 0 and m:
J(0) = 0, J(m) ≤ 1, K(m) = 2 (XII5 §0). Coverage boundaries as above (`numerics82.out`).

## Step-by-step check of §§1–3 (attack point 2)

**§1.** Windows: high end ≥ l gives distinct square digits p ∈ [2, l − 3] ⊂ [z₂ + 1, u − 3] and cube digits
j ∈ [3, l − 4] ⊂ [z₃ + 1, u − 4], i.e. k = j − 1 ∈ [2, l − 5]; low end ≥ l gives digits 0 … l − 1 of both, the text uses
p ∈ [2, l − 3] and k = −j − 1 ∈ [−l, −1]. Correct. Label formulas: tested against long division and b-adic division for
every x at m = 28, 56, 112, 224 (40,768 labels, 0 mismatches, including the binomial forms used by my rechecker and
XII5 Lemma 1's y = N + [·] forms). Square period m/g with E − 4 positions: g ≤ m/(E − 4) < 12 exactly at all 22 i;
possible g = gcd(x², 7·2^i) ≤ 11 are 1, 4, 7 (even power of 2 times 1 or 7), giving exactly the three rows
x = y (7 ∤ y, d = 1, Z = y³), x = 2y (7 ∤ y, d = 8, Z = y³), x = 7y (y odd, 7 | y allowed, d = 7, Z = 49y³).

**§2.** Lemma 5 mass: b/n₂ − ½ < 44 with the actual n₂ at every i. Lemma 9 with divisor B_k/d: B_k | m, g | d | B_k,
B_k/d = (odd part of m/d)·2^k (so "2-part of r ≤ 2^k" ⇔ r | B_k/d, since r | m/d), gcd(s, B_k) = gcd(x², B_k) = g for
each row (y odd, 7 ∤ y in rows 1–2; 49y² with y odd in row 3). The layering argument (|U(h)| ≤ u at the first subgroup
entered, telescoped) re-derived. Caps (1 + r²/4T²)² < r·u_k², m/d < u_k²T², 2^k < T checked for every k = k₀ … last + 1
at every i. **Costs** (text form M_k = 2c_g(g + B_k/T)β − ½ / Lemma 9 with exact N_k and n₂), worst at i = 22:
d = 1: **0.459449** / 0.458144 (claim .460); d = 8: **0.433462** / 0.416362 (.434); d = 7: **0.486464** / 0.485478
(.487); all < ½ − 8/b³, and decreasing in i. Odd-r frequencies: enumerated from the definitions (ℓ | m, p < 2ℓ coprime,
e₀ = gcd(ℓ, d), r = ℓ/e₀ odd < 2^k₀, N = pd/e₀): the N-sets equal the text's formula ({1…6, 8…13}; {1…111} \ 7ℤ ∪
{1…15}; {1…13}), N < 2dr. Even r: N odd, q = 2N, H odd, t ≡ 2 (mod 4) re-derived; largest even r below 2^k₀ is 448
(d = 1, 8) and 512 (d = 7). **Inversion** (4th powers, exact, every i): odd r: mθ ≤ 144.87 ≤ 164 (d = 1, 8; r = 7),
40.03 ≤ 46 (d = 7; r = 1); even r: |t| ≤ 6,556.0 < 7,400, 8,618.1 < 9,700; θ < .001; sin(πz) ≥ 3.14z for z ≤ .001.

**§3.** Relation (q, τ = dt, ζ = dH); walls N = m/D, τ(2c − 1) + 2ζ ≡ 0 (mod m/D) ⇔ t(2c − 1) + 2H ≡ 0 (mod M),
M = m/(dD) a power of two (2^{i−1}, 2^{i−3}, 2^i); gcd(2t, M) = 4 and 4 | t − 2H, so one class mod P = M/4. XII16
Lemma 1 with j = 2 (type I) gives the change 2Dτb/m² = 2βdDt/m, Lemma 2 the one-sided interval of length ε.
*Three centres:* second difference of βF at spacing P is βXP² ≡ XP²/m = Zm/(16dD²) = Z·2^{i−6}/7 (d = 1, D = 14),
Z·2^{i−7}/7 (d = 8, D = 7), exact denominator 7 as 7 ∤ Z; 2ε ≤ 0.0565 < 1/7; room 3P + 2qD ≤ E − 6 (q ≤ 4dR − 1) at
every i. *Two centres (d = 7, D = 1, P = m/28):* re-derived 8Δ = bZ(2k + P − 1) + 2Z + 2Z/m (XP = Zm/4), A odd (b, Z,
2k + P − 1 odd), t′ = 2Z − mA ≡ 2 (mod 4), |t′| < 8mε = 112β|t| ≤ 1,086,400.04 < 1,086,500. Second step: relation
(q = 2, τ = 7t′, ζ = 7A) with D = 1, the same wall class mod m/28; XII16 Corollary 5(b) (pairs (2, 6), qD = 2 ≥ 2,
D|τ|(4qD + 4 + 4/m) = 7|t′|(12 + 4/m) ≤ m): holds for every i ≥ 24, fails at i = 22, 23 (91,266,000 > m) — so keeping
(2) as a list rule there is necessary, as the text does. The text uses (2, 6), not the false (2, 4) form at qD = 2
(XII16 §0 item 2). Room m/28 + 12 ≤ E − 6 and 2P + 2qD ≤ E − 6 at every i.

## The finite computation, re-run at every exponent (attack point 3)

My own programs (written from the mathematics, label code structured as our `pr58/A/check58.py`): `check82.py gen`
(odd cube root mod 2^i/f by bit lifting, the cube condition mod 7, CRT, all representatives y < m/h; rows (1) with the
N-sets and bounds 164/164/46, and (2) 98y³ ≡ t′, |t′| < 1,086,500, at i ≤ 23). Generator tested against direct
enumeration of the rule conditions over every x < m at i = 8, 10, 12, 14 (with (2)) and 12, 14, 16 (without (2)): equal
sets. `check82.py run` certifies each end (square–cube pairs by inverting the square progression at cube positions;
cube–cube pairs u, u + w with Xw small mod m); each certificate is rechecked by the binomial label formula and the
windows of §1 at E; an end not closed at E is certified at L′. Output `A/runall.out` (3 min on eventeo).

| i | listed (mine = text) | rows d=1 / d=8 / d=7 / (2)-only | sq–cube | cube–cube | needed L′ | uncertified at L′ |
|---|---|---|---|---|---|---|
| 22, 23 | 160,570 each | 1,062 / 4,248 / 54 / 155,206 | 321,133 each | 7 each | – | 0 |
| 24 … 43 | 5,364 each | 1,062 / 4,248 / 54 / 0 | 10,721 – 10,726 | 2 – 7 | only i = 36: x = 122,067,316,497, low | 0 |

Totals: 428,420 digits, 856,840 ends, 856,729 square–cube and 111 cube–cube (text: 856,719 / 121; different search),
exactly one end above E. Per-exponent lines with list hashes in `A/runall.out`.

**The exceptional end (i = 36).** m = 481,036,337,152, x = 7y, y = 17,438,188,071 (g = d = 7); 49y³ ≡ 7 (mod m), i.e.
x³ ≡ 49 (mod m): the class (7; 1; 49), the one where long ends are expected in this row. The contribution's witness
recomputed exactly (modular powers and, independently, the binomial formula): C(−44,016,364,159) = S(33,192,808,717)
= 405,316,056,495, so the low end is ≤ 44,016,364,158 = 0.091503m < L′ = 44,255,343,018. My own search found
C(−44,132,929,826) = S(2,437,692,272) = 411,430,717,810 (end ≤ 44,132,929,825 = 0.091746m). An extended search at E
(20,000 + 300,000 cube positions, 200,000 differences w) found no repeat below E = 43,293,270,344. **The exact length of
this end was not computed**: by long division it needs ~4.4·10¹⁰ steps per sequence and a first-repeat search over
~8.8·10¹⁰ labels, out of reach of the Python-only rule; so whether this end reaches E is open, as the text says, and the
claim does not need it.

**Brute force below the range** (`ends82.py`, long division / b-adic division only, every digit, bar E = ⌈.09m⌉):
i = 7 … 13 (m = 896 … 57,344): the only digit with an end ≥ E is **i = 9, x = 273 = 7·39 (high end)**, and it is on the
list; at every i = 7 … 13 every digit with an end ≥ E is on the list both with and without rule (2) (`A/ends_small.out`,
`A/ends_12_13.out`). (Outside the claim: the analytic part needs m ≥ 7·2^22, so this is a control only. A run at
i = 14 was started and stopped by its recorded PID to make room for the Lean compile.)

## Lean (attack point 4)

Scan of `Spacing.lean` and `Wall.lean` for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
`extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: no hit except the
`#print axioms` lines. Both byte-identical to the working copy (sha256 119ed193…cb23be Spacing, 65f47402…a476d3 Wall,
unmodified). Compiled on eventeo in `~/research/contrib-check-pr82-a/lean/` (links to the resolved packages as in
`contrib-check-pr46-a/lean/`, Lean 4.36.0; no `lake update`, no cache get), at 14 GB available, each file in a systemd
user scope MemoryMax=7500M MemorySwapMax=0 under `flock ~/research/pr-lean.lock`, `lake env lean -o build/F.olean
src/F.lean` with `build/` on LEAN_PATH, one attempt, 13:09:58–13:10:12 UTC: **Wall exit 0, Spacing exit 0, Axioms82
exit 0**, no warnings or errors printed (`A/lean-compile.log`). Axioms: `short_residue`, `triple`, `at_wall`, `close`
and all of Wall's printed theorems: [propext, Classical.choice, Quot.sound] (`even_halfTerm`, `even_far`: [propext,
Quot.sound]).

## What the Lean file proves and what the text needs

`Wall.lean` (C12.52): `raw m X k = (m+1)·X(m²k(k−1) + 2mk + 2)` = 2m³·βF(k), `digit = (raw / 2m³) mod b` = Z(k)
(`digit_eq`), `pair_raw` (XII16 Lemma 1 at scale 2m³), `miss` (Lemma 2). `Spacing.lean`: `close` (two misses with the
same drift d have residues within |d|); `at_wall` (a wall with m = DN, qX = mζ + τ, τ(2k + 2qD − 1) + 2ζ = Nv and unequal
digits at k, k + 2qD gives `Bad` with drift 2·drift = 4(m+1)mDτ); `triple` (three `Bad` at k, k + P, k + 2P,
14|d| < 2m³ and 7(m+1)XP² = mN ⇒ 7 | N — the order-seven obstruction; with N = bZ·2^{i−6} or bZ·2^{i−7} not divisible
by 7, and 14|d| < 2m³ ⇔ 2ε < 1/7, exactly §3's use); `short_residue` (28P = m, P even, Z odd, 2 | t, qZ = mH + t, the
wall at k, misses at k and k + P with pairs (k, k + 2q) ⇒ ∃ A odd with 2Z − mA ≡ 2 (mod 4) and m|2Z − mA| < 112(m+1)|t|
— exactly (2) before substitution). Not in Lean: the windows, the Fourier/subgroup selection and inversion, the size
bounds, the placement of centres in the window, the application of XII16 Corollary 5(b) in the second step, the
list, the computation, and any statement about nice numbers.

## Remarks (no gap)

1. The d = 7 cost .486464 against ½ is the thinnest margin of §2 (2.7 %); it is exact and decreases in m.
2. The witness counts (square–cube / cube–cube) and which end needs L′ depend on the search; only "0 uncertified at L′"
   carries the proof. Here my independent search needed L′ at exactly the same single end as the text.
3. "At i = 22, 23 retain (2) … (dropping parity)": the parity t′ ≡ 2 (mod 4) is automatic (98y³ ≡ 2 mod 4), so
   dropping it loses nothing; the rule contributes 155,206 digits.

## What was not checked

- XII5 Lemmas 3–9, XII16 Lemmas 1–2 and Corollary 5 were not re-proved: each use here was checked against the cited
  statement (hypotheses met), relying on their readings for the lemmas themselves.
- The exact length of the exceptional low end at i = 36 (see above).
- Brute force over all digits of a base in the claimed range (i = 22) was not done by me (assigned to B).
- The contributed programs were read, not run.

## Rule breaches

None. On eventeo one process of mine at a time (selftest/gentest, the full run, the i = 36 search, the brute-force
chain — stopped by its recorded PID 3598 —, then the Lean compile); nothing of mine left running there or on ivory.
ivory used for seconds-long checks only (numerics82.py, niced, capped), nothing under /tmp or /dev/shm. Slip of mine:
the PID file of the detached run was first written to `~/ends.pid` on eventeo (shell `cd` scope) and moved into my
directory at once.
