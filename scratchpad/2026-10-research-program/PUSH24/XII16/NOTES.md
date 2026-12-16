# XII-16 notes (newest state first)

## State at 2026-12-16 06:35 UTC (prover; nothing running on ivory or eventeo)

**Done, in `PROOF.md`** (unchecked by anyone else):
- §3 walls: Lemma 1 (pair identity, any D | m, type I = integral centre, type H = half-integral centre, any
  multiplier j), Lemma 2 (XII-14 Step 3), Lemma 3 (difference of the two left ends, exact), Proposition 4 (two-pair
  criterion: collision unless ‖Ω − H/2‖ < p·ε), Corollary 5 ([W-D] for qD ≥ 3; pairs (2,6) for qD ≥ 2; (2,10) for
  qD = 1; [W-D½] for odd qD ≥ 3; (1,7) for qD = 1), Proposition 6 (every divisor with m/D ≥ 2(4|τ|+2)²: scale the
  pairs by r ≤ 4|τ|+1, or translation when N | 4τqD), Proposition 7 (end bound Γ/2 + λ).
- The data statement "[W-D] with q·D ≥ 2" is FALSE for the pairs (c∓qD, c∓2qD): `tests/w2b.out` (135 in-range
  counterexamples, b ≤ 2,200). True with (c∓qD, c∓3qD).
- §4–5: Lemma 8 (wall sets of a class digit, solvability), Theorem B′ (Law B′, four cases).
- §6: Theorem L (m ≥ 2·10¹⁷, 5 ∤ m, m ≢ 2 mod 4: long end ⟹ m ∈ {3P, 4P, 8P, 9P} or m₆ ≤ 31,886, with a table by
  class), L⁺ (no congruences), L₀ (class digits, m ≥ 1.02·10¹⁰, no use of Theorem S).
- §7: Theorem P (shape of m for an end-passing pair; bar 1/10 suffices), Corollary 12 (no nice two-run number for
  m ≥ 2·10¹⁷ not heavy-smooth; cites C12.13, C12.15/16, C12.32, C12.34, Prop. V, Theorem S).
- §6 also: Proposition L′ (sharper constants: heavy-smooth can be taken as m₆ ≤ 10,560; forms (α′), (β′), (γ′)).
- §7 also: Proposition M (longest end at 3P, 4P, 8P, 9P from the walls: m/6, m/8 (m/4 for (4; 2; 16)), m/8, m/9,
  each + O(1)).
- §8 open items O1–O7; §9 tests; §10 ledger; §11 referee's list.

**Tests (all in `tests/`; eventeo outputs in `tests/ev1`, `ev2`, `ev3`, `ev4`):** wl.py is the library (exact digits, walls,
rules, bounds). w1 (identities), w2 (criterion, small m exhaustive), w2b (the q·D = 2 counterexamples), w3/w3b
(Proposition 6 on constructed slow digits incl. resonant and translation cases), w4 (Law B′ ≥ exact ends on 140,260
records of exp2: 0 violations), t6 (the case analysis of Theorem L with the proof's own D at m ≈ 2·10¹⁷ and
≈ 1.02·10¹⁰: 0 failures; `… sharp` for Proposition L′), t7 (the table against the long ends of the data: all inside
from m = 533), t8 (Lemma 8 by brute force), t9 (longest runs of distinct exact cube digits of real digits at m from
1.2·10¹⁰ to 1.6·10¹², against the wall bound: 468 runs, 0 above), w5 (Proposition 6 wall by wall on small bases),
ledger.py.
`ev2/t6_1e10_run1_table_bug_e1.out` is a first run whose 75 "failures" were a slip in the TEST's table for
m ≡ 2 (mod 4) with g = 9 (the proof returned "not excluded", correctly); fixed, re-run in `ev3/`.

**How to continue.**
1. O1 (heavy-smooth): the remaining (class, m) are listed in PROOF §8. The tool is Lemma 8: for N₀ not prime to 2u
   the walls exist iff gcd(2u, N₀) | 2A − ϵu (type I) or gcd(u, N₀) | A (type H). For u ≡ 2 (mod 4) one of the two is
   always solvable at the prime 2 (used). At the prime 3 (g = 9, u = 3 or 6; (3; 1; 9)) the condition is 3 | A-type
   and both types fail for the other residues: this is where the row proofs C12.35–C12.41 work by hand.
   `t6_table.py` prints, for the allowed (class, m), the least wall bound over many D for random A: values < 0.1
   show for which A a wall exists.
2. O2: (4; 2; 16) has NO half-integral walls (Q even; also with the relation (1, ±8, 2A): A is odd, so 2N ∤ E(s)
   for odd s when 4 | m). Its m/16 law is not a wall law.
3. The constants r ≤ 4|τ|+1 and N_min are crude; they matter only for H\* (the size of the heavy family).
4. A referee should start with Lemma 3 / Proposition 4 and with Step 5 of §6.

**Ideas not carried out (none is claimed anywhere).**
- (4; 2; 16) also satisfies the relation (q, τ, ζ) = (1, ±8, 2A) (x³ ≡ ±8 mod 2m, A odd). Theorem B′ with
  (Q, g, u) = (1, 2, 4) and D ⊇ 2^{e−1} gives the same centres with a smaller span (r ≤ 33, Q = 1): H\* would drop
  from 21,510 to 10,950. No type H walls come out of it (2N ∤ E(s) for odd s when 4 | m, as A is odd).
- A version of Theorem U without Theorem S: Theorem C of XII-5 ([X5.C] in XII-14) gives every digit with a long end
  a relation with q ≤ 4·27·6,249 and |τ| ≤ 2.2·10⁶ from m ≥ 2,496,644; Proposition 6 has no size condition on D, so
  any divisor N of m with all prime factors > 2|τ|_max, N ≥ about 4·10¹⁵ and m/N ≥ 11 would give "every end < m/10"
  (uniformly in the cofactor, where Theorem U needs P ≥ 6216·d·min(d, 168,723)^{7/4}). Constants not worked out;
  it would add little to Corollary 12 (only m between 4·10¹⁶ and 2·10¹⁷) but is independent of Theorem S.
- The partner's bar at 8P is 3m/40 − 30 (Proposition M): re-running the ledger of XII-15 §13.2 at α = 0.0749 would
  make Theorem S′ applicable there.

**Dead ends / things tried.**
- Keeping only ‖u₁ − u₂‖ (XII-14 Steps 5–6) loses the sign and forces q·d ≥ 4; the signed interval gives the sharp
  conditions (A) n·qD ≥ 2 + 2/m and (B) D|τ|p(n·qD + 2 + 2/m) ≤ 2m for pairs with n = (j₂−j₁)/2, p = (j₁+j₂)/2.
- For odd n (pairs (2,4)) the half-integer H/2 cannot be controlled (its parity depends on the digit): use even n
  for type I, even p for type H.
- q even, D odd, s even, j odd gives no new centres (it is the relation q/2 when ζ is even, and otherwise the same
  centres as type I).

## Rule log
- ivory: only short runs under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout ≤ 300`, one at a time, load
  checked before each; nothing under /tmp.
- eventeo: `~/research/xii16/`, four sequential drivers (run_ev1/2/3/4.sh), one process at a time, `nice -n 15`,
  `ulimit -v 2000000`; PIDs recorded in run1.pid … run4.pid; all finished by themselves; nothing killed.
- A local `sleep 240` before a status check was declined by the harness; I did not wait in another way (status was
  polled by plain calls between other work).
