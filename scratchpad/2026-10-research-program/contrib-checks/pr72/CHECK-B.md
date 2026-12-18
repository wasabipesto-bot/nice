# PR 72 (`joint-cutoff`, issue 71): check by referee B

Written 2026-12-18, finished 05:45 UTC (from `date -u`). Contribution read in
`~/projects/niceness-conjectures/contrib/lumen/joint-cutoff/` (PROOF.md, NOTES.md; `bounds.py`, `test.py`,
`Reduced.lean` not run, not compiled, not copied). Own files in `contrib-checks/pr72/B/`. Referee A's files not read.
Role: foundations, everything below the thresholds of the cited results, the §5 handoffs at 10¹⁴, exact controls.

## Verdicts

**(i) Local theorem (§§1–4): PROVED AS STATED** (two harmless slips below). The text uses no statement of XII15 or
XII16 outside the range in which it is stated: what is re-used below 10¹⁶ / 2·10¹⁷ is the *method* of XII15 §§2–9
(lemmas without size conditions), with every size-dependent inequality re-derived at M = 10¹⁴. My independent
evaluation of every table line holds at 10¹⁴, with at least 27 % slack on the cost.

**(ii) Conditional extension (§5): the LOGIC IS COMPLETE AND EACH INPUT IS USED IN ITS RANGE OR RE-PROVED HERE AT
10¹⁴.** Every (class, shape) cell that Theorem L₀ + Proposition L′ leave at m ≥ 10¹⁴, m₆ ≤ 10,560, lands in exactly
one input. The extensions of 64 and 68 down to 10¹⁴ are proofs, not remarks (re-checked line by line below). I do
not vouch for 64, 66, 68 themselves.

## Recordable statements

**(i)** For every m = b − 1 ≥ 10¹⁴: (a) every unit digit x has J(x), K(x) < ⌈m/10⌉ (no congruence on m); (b) if
moreover 5 ∤ m and m ≢ 2 (mod 4), a digit with an end ≥ ⌈m/10⌉ satisfies Q·x³ = g·m·A + τ, gcd(Q, A) = 1,
g = gcd(x², m), with (g; Q; |τ|) one of the eleven classes (3;1;9), (4;1;8), (4;1;16), (4;2;16), (7;1;49), (8;1;64),
(9;1;27), (9;1;54), (9;2;27), (9;2;54), (9;3;27); (c) hence (with XII16 L₀, L′, XII14 V, [C3], [C4], [C8], [C9])
no base with b − 1 ≥ 10¹⁴ and m₆ > 10,560 has a nice two-run number.

**(ii)** IF
1. pull request 64, Proposition of `four-sixteenth` §§1.2–4 (the arithmetic shape and the sweeps), used from the
   input "m | 4r(X − 4x), r ≤ 22" — **re-proved here at 10¹⁴** (the §1.1 step replaced by PR 72's zero-mode test at
   the bar .1; every size use of §§2–4 re-checked at N = √m ≥ 10⁷);
2. pull request 66, Lean theorem `nine` (no threshold; hypothesis R ≥ 50,000·H) — **cited in its own range**
   (R = m/(9H) ≥ 50,000·H holds since 9·50,000·10,560² = 5.02·10¹³ < 10¹⁴; the written passage of 66 that cites
   Theorem S(a) at 10¹⁶ is replaced by (i)(b));
3. pull request 68, local theorem for m = 7·2^i — **re-proved here at 10¹⁴** (i ≥ 44) with PR 72's error bound (1)
   and the new progression lengths f (all margins and plateaux re-checked);
4. pull request 62 (recorded C12.46, 16·10⁶ < m < 10¹⁶) and pull request 60 (recorded C12.45, m ≥ 10¹⁶) for
   2^i·3^j, i, j ≥ 3 — **cited in their own ranges**;
5. C12.35, C12.37, C12.38, C12.39/40, C12.41 (rows 3^e e ≥ 16, 2^e e ≥ 24, 4·3^j j ≥ 14, 9·2^i i ≥ 21, 3·2^i
   i ≥ 23; all thresholds < 5·10⁷) — **cited in their own ranges**;
6. XII16 Theorem L₀ (from 1.02·10¹⁰), Proposition L′ (from 1.02·10¹⁰), XII14 Proposition V, [C3], [C4], [C8], [C9]
   (P ≥ m/9 ≥ 1.1·10¹³) and XII15 Proposition 6 (from 10¹²) and Lemma T (m ≥ 71) — **cited in their own ranges**;

THEN no base b with b − 1 ≥ 10¹⁴ has a nice two-run number.

## (a) What of XII15 / XII16 is needed at 10¹⁴, and how it is supplied

| statement | stated from | use in PR 72 | verdict |
|---|---|---|---|
| XII15 Lemmas A, B, C, E, F, G, H, Corollary A | no size (B(c): m > 440) | as stated | in range |
| XII15 Lemma D(iii) (line not an axis) | m ≥ Q²·max(d, g⁴/d) ≤ 3.6·10⁷ | as stated | in range |
| XII15 Props 1, 2 (passes) | proofs valid for all m; thresholds only via (L1), (L2) | re-run with the new bound (1) at M | re-proved |
| XII15 Props 3, 7 (zero mode, (L3), resultant) | 2·10¹⁷ / 10¹⁶ via ledger | re-run; resultant products ≤ 2.0·10¹² < 10¹⁴ (my J: 37.7, 24.1, 10.0, 8.5, 7.6 for g = 3, 4, 7, 8, 9; 17.2 for units, product 5.0·10⁹) | re-proved |
| Theorem S(a) pruning to 11 classes | 10¹⁶ | own box cover Q ≤ 60, t ≤ 300, 57 non-kept pairs | re-proved |
| XII15 Props 4, 5 (units, lines (1,−4), (1,−1)) | 2·10¹⁷ | re-run: (1,8) margin .048962 vs cost .00372; diagonal survivors r ∈ {1,2,3,4}, {1,2}, {1} — identical to XII15 | re-proved |
| XII15 Prop 5′ (reduction to 𝔈(m)) | stated under 2·10¹⁷ | its proof is pure algebra (I re-read it: no size use) | valid below its stated threshold |
| XII15 Prop 6, Lemma T | 10¹², m ≥ 9 | cited | in range |
| XII16 L₀ (wall part), L′ (10,560) | 1.02·10¹⁰ | cited; L′'s only size use is S = m/H > 110 | in range; **10,560 is still the right constant** (it comes from N_min/g, not from m) |
| XII16 Theorem L, Law B′, Theorem P | L, P from 2·10¹⁷ only because of [S]; B′ needs N ≥ N_min | not used directly; L₀ is used | not needed |
| [C3], [C4], [C8], [C9] | P ≥ 44,184,955 | P ≥ 1.1·10¹³ | in range |

## (i) The new ingredient, re-derived

- **Reduced modulus.** gcd(m, Q²(l+nR)X) = gcd(m, Q²X)·gcd(Z, l+nR) since gcd(Z, Q²X/gcd(m,Q²X)) = 1; gcd(m, Q²X)
  divides gcd(m,Q²)·d ≤ dQ²; d | gcd(m, Q²X) gives Z | m/d | m/g; R is a unit mod m/g. Axis bounds A²√|l|, A²√|n|
  follow. Exact control (`controls_b.py`): 243,780 real cases (m in 10¹⁴…10¹⁸, random, smooth, G·P, heavy shapes;
  g ≤ 9; Q ∈ {1,2,3,7,8,60}): identity, Z ≥ m/(dQ²), Z | m/d, gcd(R, Z) = 1 and both axis bounds — 0 failures.
- **Block lemma.** Re-derived: each monomial of the Vandermonde in (i+nR, j+nR, k+nR) contains two distinct letters,
  so G_iG_jG_k | Z·(j−i)(k−i)(k−j) < 10⁶·Z. Control: 298 moduli (smooth, many-prime, CRT), 80 blocks each,
  adversarial starts: at most one exceptional l per block observed; 59,600 random triples, divisibility 0 failures.
- **The sums a, z.** Σ_{j≥1}(j−½)⁻² = π²/2 < 6, Σ(j−½)^{−3/2} ≈ 4.78 < 5.66; centre block 2p, 2√(p/π); correct.
- **Ledger** (`ledger_b.py` → `ledger_b.out`; my own series with N = 200,000 and the XII15 tails; floating point,
  not intervals). Every line of §§2–4 holds; my costs are 0.5–1.5 % below the text's (more terms). First pass:
  margins 1186.5, 3559.5, 4746.0, 8305.6, 9492.1, 10678.6 vs costs 931.9, 1254.7, 1632.6, 1583.4, 1581.4, 2168.0
  (millionths). Plateau and fit conditions of every row hold. Cover of the box and the count 57 (13, 19, 6, 6, 13)
  reproduced; no non-kept pair has D ≥ .85 or a cube t²/(Q²g).
- **Binding lines and where the ledger fails** (`least_m_b.out`, bisection with the text's parameters): unit row
  Q = t = 4 (margin/cost 1.28 at 10¹⁴) fails below ≈ 5.4·10¹³; 68's row "short Q ≥ 4" ≈ 5.1·10¹³; unit Q 8–15 and
  the unit first pass (1186.5 vs 931.9) ≈ 4.5·10¹³. **What pays for 10¹⁴:** the block lemma: in the unit first pass
  the old estimate A·B₁ = 7,530 is replaced by 924 (10Y·u·v = 508, exceptions 415).

## (ii) The handoffs at 10¹⁴

- **Cells.** With 5 ∤ m, m ≢ 2 (4), m₆ = H ≤ 10,560: G·P shapes impossible (P ≥ m/9 would divide H). H = 1: the
  five rows (i ≤ 2 or j ≤ 2; i = 1 is Proposition V) and 60/62 (i, j ≥ 3). H > 1 (so H ≥ 7): (3;1;9), (4;1;8) need
  H = 1; (4;1;16) only 4P; (8;1;64) none; (4;2;16) → 64; g = 9 → 66; (7;1;49) at 7·2^e → 68 (68 is a pair statement;
  the text applies it to the longer run, whose digit has a long end, and a (4;2;16) digit at 7·2^e goes to 64). No
  cell is left over or double-assigned.
- **64.** The replacement of §1.1: trapezoids (.35, .049, .66, .035), ρ = ν = .001: D = .612 ≤ p − c = .625, w + h
  = .399 < .4 − 20/M; zero mode .119 vs cost .00701 (text .007076); J = 4.73 ≤ 5; resultant 6.9·10⁶ < 10¹⁴; line ±(1,−1).
  With exact gcd weights the cap is r ∈ {1,2,3,4} (stronger than the text's 22). RX ≡ 4x gives m | 4r(X − 4x), which
  is 64's (1). Size uses of 64 §§2–4 re-checked at N ≥ 10⁷ with H = 2R² ≤ 968: H/N < 1/380, 24H + 12 < N,
  4(N−H)(N−2H) > m, window m/16 + 3H + N < E − 5, 9H/N < .024, 2N + m/18 < m/16 − 5, R = 7: 9·98/N < 10⁻⁴, R = 1:
  400/N < .01 and 182/N margin; the residue table is independent of m. All hold. Control: 550 constructed (4;2;16)
  digits (R = 1 … 37, m ~ 10¹¹–10¹³): r on the line (1,−1) equals R exactly, R | 8r and m | 4r(X−4x) always.
- **66.** R = m/(9H) ≥ 50,000H needs m ≥ 450,000H²: holds for H ≤ 14,907 at 10¹⁴, so for H ≤ 10,560. Other
  hypotheses of `nine` (3 | x; x odd when R even; gcd(6, H) = 1; R = 2^a3^b > 1) follow from g = 9 and the shape.
  The written passage's other size uses (m > 48, m ≥ 63R) hold.
- **68.** i ≥ 44 (7·2^43 = 6.16·10¹³ < 10¹⁴ ≤ 7·2^44). All seven rows hold with (1), d₊ = 7, Z a power of two, R odd:
  margins vs costs 4766/1263, 44000/17625, 40000/19307, 70000/52801, 70000/52801, 30000/17573, 70000/17180. New
  plateaux: long d₀ = .68936 ≤ .712; short Q = 3 .49079 ≤ .494; short Q ≥ 4 .36712 ≤ .38; U₀ ≥ 14 .02793; cross
  .00784 ≤ .010; interior .0049. Fit QT + Q/2 ≤ ρm in every row; the circuits 49(.098) > 4, 245(.083) > 7 and the
  partner gcds {1,4,7} (16 ∤ any g ≤ 11) are size-free.

## Gaps and slips (none affects a verdict)

1. Slip: §5 "r ≤ 22 by (L3)" — true but loose; (L3) with exact gcd weights gives r ≤ 4, hence R ∈ {1, 3}.
2. Slip: §1 "since Q ≤ 80" — the passes use Q ≤ 60; 80 is 68's step. The inequality holds either way.
3. Exposition: §3's reduction ("powers of two removed down to those in Q") is a compression of XII15 Prop. 5′; the
   full algebra is there and is size-free; Prop. 5′ is stated under 2·10¹⁷ only for its inputs.
4. Exposition: "P ≥ M/9 > 44,184,955" — true; the relevant fact is P ≥ 1.1·10¹³.

## Not checked

XII15/XII16 lemmas themselves (relied on their readings); the correctness of 64, 66, 68 (only their size uses);
`bounds.py`, `test.py` (read-only rule; not run); `Reduced.lean` (B does not compile); interval arithmetic (my ledger
is double precision with rigorous tails; every margin ≥ 27 % so rounding cannot matter); exact ends at real moduli
near 10¹⁴ (out of reach).

## Runs and rules

All runs on the M4 in `~/claude/contrib-check-pr72-b/`, one foreground process at a time, `nice -n 19`, under 10
minutes each: `ledger_b.py`, `controls_b.py`, `least_m_b.py`; scripts and their `.out` files are in `contrib-checks/pr72/B/`
(copied back from the M4). Nothing written under /tmp on ivory; no eventeo; nothing left running on
ivory or the M4. Deviations: FIRST.md was written after a first read of PROOF.md, not before (recorded in it). When adding my
line to `PLAN-2026-12-13.md` I saw referee A's one-line entry for PR 72 at the top of the State section (it was
already there; this report was complete before that, and nothing in it was changed after).
