# XII-13 notes (2026-12-14, 17:05–18:13 UTC)

Files (this directory): `SKETCH.md` (kill tests and their rules, written before any run; results in §4),
`PROOF.md`, `lib13.py`, `thresholds.py` → `thresholds.out`, `check.py` → `check.out`, `compX.sh` (`exc3.c`,
`exc_digits3.py`, `probe3.c`, `probe_check3.py`) → `exc.in`, `exc.summary`, `exc_probe.summary`; kill test KT-0:
`mkbases3.py`, `kt_run.sh`, `ends.c` (XII-9's driver, sha256 ffec99b3…, compiling the unmodified `bridge.c` of XII-6,
sha256 20209ec8…), `validate.sh` → `validate.out`, `kt_bases.*.txt`, `kt.0.out`, `kt.1.out`, `kt_classify3.py` →
`kt.summary`; finite range: `mkdig3.py`, `bridge_cost.sh` → `bridge_cost.out`; `compX2.sh` → `exc2.summary`,
`exc2_probe.summary` (run); `mkdig3b.py`, `bridgeB_agg.py`, `bridgeB.sh` (the bridge of Theorem R(c): not run).
All runs longer than a few seconds were made on eventeo under `~/research/xii13/` (at most two processes,
`nice -n 10`, under `timeout`); on ivory only `thresholds.py` (40 s, `nice -n 19`), part L of the checker and
tests of a second or less. Nothing is left running on either machine; other agents' directories and processes on
eventeo were not touched. Two tool calls were declined by the harness: a foreground wait before a status poll
(I went on with other work and polled later), and the launch of the bridge of Theorem R(c) (§4: not run).

## 1. Status, exactly

**Proved (written proof, a test of every lemma, no independent check, nothing in Lean):**
1. Proposition A: for m = 3M the certificate at the five resonant frequencies jM classifies the digits with an end
   ≥ ⌈7m/100⌉: lists at M₀ = 3,700,000 (12 + 158 classes up to sign), 7,875,024, 44,184,955 (8 + 32).
2. Theorem A3 (3 | x, exact counting, Lemmas 7–13 = XII-10's Lemmas 1–7 rewritten for cosets of 3ℤ): six classes at
   the bar 7/100 (thresholds 3.5–7.9·10⁶), five classes (1; ±t), 2 ≤ t ≤ 6, at the bar 13/100 (0.58–2.3·10⁶).
3. Theorem A1 (3 ∤ x, x³ ≡ τ, |τ| ≤ 10: exact counting on the sublattices modulo 3; new): thresholds 13.5–44.2·10⁶.
4. Theorem B (3 ∤ x, weighted certificate + Lemma V, with the frequency h = m treated by its main term): every digit
   with the profile and |τ(x)| ≥ 23 from M = 10,819,336; |τ| = 11 … 22 from 11.3–40.3·10⁶.
5. Theorem D (the middle for all pairs of 𝒮 = classes (1; ±t), t ≤ 6, both runs ≥ ⌈7m/100⌉) from M = 2,000,000.
6. Lemma E (the digits 3, m − 2, m − 3 by explicit collisions at positions O(√m); 1, 2, m − 1 cited).
7. Theorem C: under (H), no nice two-run number in base 3M + 1 for every prime M ≥ 44,184,955. Theorem R: under (H),
   for M ≥ 3,700,000 a nice word has a digit of the listed classes with a long end.

**Computed (finite, part of a stated result):** the lists and thresholds (`thresholds.out`); Computation X (800,832
integers, 48,030 exceptional primes ≥ M₃, 99,634 digits, 199,268 exhibited collisions, all re-checked); Computation X₂
for Theorem R(c) (the 49 classes listed at 7,875,024, threshold 10,819,336: 1,226,274 integers, 126,026 primes,
262,254 digits, 524,508 exhibited collisions, all re-checked; 18:09–18:10 UTC).

**Measured only:** KT-0 (199 bases, all digits): largest non-class end 0.0565·m, class (1; ±2); no digit with 3 ∤ x
reaches m/25.

**Assumed:** (H). (XII-12's Theorem E, M ≥ 631, gives it; its check was finished at 17:55 UTC; not verified by me.)

**Not done:** the finite range (§4); Lean; an independent check.

## 2. Decisions, and what was tried and dropped

1. **Which α.** The hypothesis E₃ = L − ⌈7m/100⌉ forces the bar 7/100 for every digit paired with a 𝒦₃ digit. At
   that bar the non-resonant term of the certificate is 1633/√(d·m): the classification exists from M ≈ 1.2·10⁶ for
   3 | x (d = 3) but only from M ≈ 3.6·10⁶ for 3 ∤ x (d = 1), and that fixes the all-digit range (232 core-hours).
   The list at the bar 7/100 is not too long (8 + 32 classes at M₃), so I did not ask the other prover for a smaller
   E₃; what a smaller one would buy is in `PROOF.md` §13 (bar 17/200: all thresholds divided by 2 to 2.3).
2. **(1; ±2) at the bar 0.07: dropped.** True end m/18 = 0.0556·m; exact counting needs the window to see
   0.07 − 0.0556 of drift: ℓ = 0.065, threshold 3.17·10⁹. Replaced by: ends < 0.13·m (ℓ = 0.335, threshold 1.25·10⁶)
   plus the middle (Theorem D). The same for (1; ±3) (49.2·10⁶ at 0.07, 0.58·10⁶ at 0.13), and, for uniformity and
   lower thresholds, for all (1; ±t), t ≤ 6.
3. **Could every listed class of 3 | x go through the middle? No.** The pair a ≡ ±2c (mod M), a ∈ (1; ±4),
   c ∈ (2; ±1) is resonant for X₁ and X₇ (t_a²q_at_c/q_c = 8 is a cube) and half-resonant for X₅ (phase 5j/M). So the
   classes with q⁰ = 2, 3 stay on the side of the ends (bar 0.07), where exact counting is cheap (teeth 3/q⁰ apart).
4. **Walls (Theorem W): not used.** m/6 is above both bars.
5. **3 ∤ x, the frequency h = m.** New for G = 3 (for G = 9 the corresponding frequency j = 9 never resonated on the
   residual classes). |U(m)| = D_T(τ/m) exactly, and |P(m)||Q(m)| ≈ 0.72 for any weights filling [0, θ) and [θ, m)
   (the centre of a_i − b_j is m/2 whatever θ is). Tried on paper: (a) shifting the windows to change the phase of
   V(m): needs windows of length m/4, doubling the mass (threshold × 4); (b) mixtures of two configurations: same
   phase, no cancellation; (c) the sign of the term (it is ½·|V||U|·cos 2π(A/b + ω_{k₀}), favourable for half of the
   digits only). Dropped all three; the classes |τ| ≤ 22 are caught one by one instead.
6. **Exact counting for 3 ∤ x.** First written with windows on which ⌊(τk + P)/m⌋ is constant (length m/|τ|); then
   the jump was absorbed in κ = e + δ exactly as in XII-10's Lemma 3, which removes the restriction. The cost is the
   split modulo 3 (T₁, T₂, T₃ each a third): thresholds 13.5·10⁶ (τ = ±1) to 44.2·10⁶ (τ = ±10). A hexagon weight
   (as in XII-12) instead of the rectangle would lower the mid-τ thresholds by an estimated factor 2 to 4; not done.
7. **Profile.** XII-10's profile (R₀ = 12, C = 800) gives Ξ = 1.26 and M_B ≈ 15·10⁶ here; (24, 1600) gives Ξ = 1.114,
   M_B = 10.8·10⁶ and 12,513 pairs (r, |ν|) per class; (24, 3200) would give M_B ≈ 9.4·10⁶ and M₃ ≈ 38·10⁶ for twice
   the exceptional integers. Chosen: (24, 1600). A Tukey window (mass factor 1.1 instead of 1.5) would lower M_B by
   about 1.9 but not M₃ (set by τ = ±10 in exact counting); not done.
8. **x = m − 2, m − 3.** Their square step is 4, resp. 9: no profile, and neither the certificate nor Lemma 12
   applies. An explicit collision exists at cube position ≈ √(m/2), resp. √(4m/27) (the cube digit is a quadratic
   reduced once or twice modulo m and lands on the short square progression); Lemma E.
9. One false alarm: part C3 of the first checker run failed twice by 5·10⁻¹² (two mathematically equal values of
   D_T computed from different residues, T ≈ 4·10⁵); the tolerance was 10⁻¹², now 10⁻⁸. Nothing else failed.

## 3. Numbers

**KT-0** (`kt.summary`): 199 bases, 182 digit-ends ≥ m/25: 𝒦₃ 127 (largest 0.11116·m), (1; ±2) 55 (largest 0.05651·m
at b = 953,872; 0.05581·m for m ≥ 10⁶). By range of m: [10⁵, 3·10⁵): 0.0555; [3·10⁵, 10⁶): 0.0565; [10⁶, 2·10⁶): none
≥ m/25; [2·10⁶, 4·10⁶): 0.0558; [4·10⁶, 8·10⁶): 0.0525; [8·10⁶, 1.6·10⁷): 0.0558.

**Thresholds** (`thresholds.out`): M_T3 = 7,875,024; M_S1 = 2,276,752; M_D = 2,000,000 (integrality from 1,699,300);
M_B = 10,819,336; per τ: 1: 13,462,067 (A1); 2: 15,909,335; 4: 23,376,453; 5: 28,974,204; 7: 37,509,678;
8: 40,438,505; 10: 44,184,955; 11: 40,292,185 (B); 13: 27,908,346; 14: 23,825,265; 16: 18,214,206; 17: 16,286,252;
19: 13,562,574; 20: 12,610,727; 22: 11,272,682. **M₃ = 44,184,955.** Smallest double-precision excess at a
threshold: 1.15·10⁻⁹.

**Computation X** (`exc.summary`, `exc_probe.summary`; 17:40 UTC, under a minute): 1,920 input lines, 800,832
integers, 84 zeros (the digits 1, 2, m − 1, m − 2), 55,417 triples, 48,030 primes from 44,186,147 to 36,203,714,791,
110,834 digit incidences (69,544 with q⁰ = 1, 41,290 with q⁰ = 2), 99,634 distinct digits, 2,978,379 cube digits
computed (15 per digit-end), 199,268 witnesses, 0 wrong, 0 undecided.

**Checker** (`check.out`): 30 lines ok, CHECK PASSED; 323 s on eventeo (three full runs: the first failed part C3
by a float tolerance, see §2 item 9; the second and third passed; the third differs by lemma names only).

## 4. The finite range (what exists, what it costs; nothing of it was run)

- 333,334 ≤ M < 3,700,000 (234,732 primes, Σ b = 1.39·10¹²): all digits with `bridge.c` of XII-6, **232 core-hours**
  at XII-9's measured 6.0·10⁻⁷ s per unit of b (about 39 hours on eventeo's six cores, alone). No analytic tool at
  the bar 7/100 reaches below 3.6·10⁶ for 3 ∤ x. For 3 | x the classification exists from 1.2·10⁶, which would save
  a third of the digits above that; not designed.
- 3,700,000 ≤ M < 10,819,336 (451,955 primes): the prober `probe3.c` on the 158 + 6 classes of Theorem R(a);
  measured on chunks of 2,000 values of M (`bridge_cost.out`, eventeo, one process, load 10): 331 digits and 3.0 ms
  of probe per prime (34–51 cube digits per digit-end), 5.7 ms per prime for the lists in Python: **about 1.1
  core-hours**; a list generator in C would bring it to a quarter of an hour. Not run (over ten minutes).
- 10,819,336 ≤ M < 44,184,955 (1,956,491 primes): after Computation X₂ only the digits with x³ ≡ ±τ, τ ≤ 22, M below
  the threshold of τ, are left (Theorem R(c)), about 12 per prime once 1, 2, m − 1, m − 2 are left to Lemma E (in a
  plain scan m − 1 and m − 2 cost ≈ √m probes each: that was the 1.7–2.8 ms per prime of `bridge_cost.out`).
  `bridgeB.sh` measured on three slices of 20,000 values of M at 12, 20, 30 million: 3,623 primes, 62,746 digits,
  1,816,519 cube digits computed (14.5 per digit-end), **no undecided digit-end**; 0.15 ms of lists and 0.08 ms of
  probe per prime: about 7 minutes of CPU for the range. **I prepared the run and the harness declined the tool
  call that launched it (18:12 UTC); I stopped there and did not start it by another route.** If it is run and
  reports no undecided digit-end, Theorem R(c) lowers the theorem's threshold from 44,184,955 to 10,819,336.
- Every witness format, checksum and merge check is as in XII-10 §9 (`probe_check3.py wit` re-derives each witness
  from the definitions).

## 5. What remains, and what each item needs

1. **(H)**: XII-12's Theorem E. Nothing from me.
2. **The finite range**, as above: first `bridgeB.sh` (7 minutes; closes M ≥ 10,819,336 under (H)), then the prober
   on 3,700,000 ≤ M < 10,819,336 (1.1 core-hours), then the all-digit range. The 232 core-hours are the real cost; they fall to 50 if the other prover's
   witnesses are re-run at the cut ⌈23m/200⌉ on M < 6.5·10⁸ (then the bar is 17/200 and the classification of 3 ∤ x
   starts at 1.7·10⁶).
3. **An independent check**, first of `PROOF.md` §6 and §7 (the two places named at its top).
4. Optional sharpening: hexagon weights in §6 (M₃ → about 1.5·10⁷); a C list generator.
