# XII-16, reading B (independent referee; started from the statements, then a hostile line-by-line reading)

Written 2026-12-16, work 06:37–06:57 UTC (`date -u`). Working files: `PUSH24/XII16/readB/` (first notes `FIRST.md`,
written before the proof's argument was read; own code; outputs). Eventeo runs in `~/research/xii16-readB/`.
I did not read `NOTES.md`, `READING-A.md` or any other referee's text, and did not use the prover's scripts.

## Verdicts

| statement | verdict |
|---|---|
| Walls: Lemmas 1–3, Proposition 4, Corollary 5 (a)–(e), Proposition 6, Proposition 7 | **PROVED AS STATED** |
| Lemma 8, Theorem B′ (i)–(iv), Law B′ | **PROVED AS STATED** |
| Theorem L, Theorem L₀, Theorem L⁺, Proposition L′ | **PROVED AS STATED** (conditional on [S] (a), (b) only) |
| Theorem P, Proposition M | **PROVED AS STATED** |
| Corollary 12 (and its sharpened form with m₆ > 10,560) | **PROVED AS STATED**, conditional only on the cited results [C12], [X5.1], [S](a)(b), [V], [C3] with Theorem E of C12.15, [C4], [C8], [C9] |

**Statement that may be recorded.** For every base b with m = b − 1 ≥ 2·10¹⁷ and m / (2^{v₂(m)}·3^{v₃(m)}) > 10,560
(and more precisely for every m ≥ 2·10¹⁷ not of the forms (α′) 2^e·H′, e ≥ 4, H′ odd ≤ 2,177; (β′) 3^f·W, 3 ∤ W ≤ 10,560;
(γ′) 2^e·3^f·H, f ≥ 2, gcd(H, 6) = 1, H ≤ 2,688), base b has no nice two-run number [a]^u[c]^v. No gap; slips only
(below). Written proof; nothing in Lean; it inherits the trust of [S] (two readings), [V], and the four cofactor
theorems (each checked twice or three times per EXPERIMENTS.md).

## My case split for Corollary 12 (built from the statements before reading the proof; it agrees with §7)

1. **5 | m or m ≡ 2 (mod 4):** [V] (XII-14 Proposition V, read: "no nice number at all", no size condition).
2. **Otherwise, the bar.** If [a]^u[c]^v is nice then u + v = L ≥ (m + 1)/5, u ≤ K(a), v ≤ J(c), so
   max(K(a), J(c)) ≥ L/2 > m/10, and an integer > m/10 is ≥ ⌊m/10⌋ + 1 ≥ ⌈m/10⌉: **the bar ⌈m/10⌉ suffices; no pair
   with both ends below it can pass.** Edge digits: c = 0 impossible (J = 0, K ≤ L − 1); a = m gives u ≤ 2, so c ∈
   [1, m − 1] has J(c) ≥ L − 2 > m/10; c = m gives K(a) ≥ L − 1, a ∈ [1, m − 1]. So some digit 1 ≤ x ≤ m − 1 has a long
   end. The one-run case is not a two-run number; a = 0 is not a leading digit.
3. **Unit digits:** [S](b) (m ≥ 2·10¹⁷): none has a long end. **Non-unit:** [S](a): one of the 15 classes.
4. **Theorem L:** m ∈ {3P, 4P, 8P, 9P}, P prime (P ≥ m/9 > 2.2·10¹⁶), or m₆ ≤ 31,886 (≤ 10,560 by L′).
5. **Cofactor theorems** (I opened each entry and read the exact statement):
   - 3P: C12.16 Theorem C, "M ≥ 44,184,955 prime, (H) ⟹ no nice two-run number". (H): every x ∈ 𝒦₃(3M) = (1; ±1)
     has J, K ≤ L − ⌈7m/100⌉. C12.15 Theorem E: for **every prime M ≥ 631**, every x ∈ 𝒦₃ (same set: x = 3x′,
     3x′³ ≡ ±1 mod M; checked against XII13 §0) has J, K ≤ ⌈13m/100⌉ − 1. Implication checked by me:
     ⌈13m/100⌉ + ⌈7m/100⌉ ≤ ⌈m/5⌉ + 1 ≤ ⌈(m + 1)/5⌉ + 1 = L + 1, so ⌈13m/100⌉ − 1 ≤ L − ⌈7m/100⌉. **(H) holds for every
     prime ≥ 631, so [C3] is unconditional for every prime P ≥ 44,184,955.** At our size Theorem E is in its analytic
     range (M ≥ 654,387,561), not its computation.
   - 4P: C12.32, every prime P ≥ 4,000,000, no nice two-run number (statement about every digit; no extra hypothesis).
   - 8P: C12.34, every prime P ≥ 2,000,000, no nice two-run number ("pairs only" refers to the digit bound O8, not to
     a hypothesis).
   - 9P: C12.13 Theorem C, every prime M ≥ 4,775,437 (checked three times).
   Every P handed over is ≥ 2.2·10¹⁶, far above all four thresholds; no further condition on P in any of them.

**m ≥ 2·10¹⁷ that I could not place: none** (other than the heavy-smooth m, which the statement excludes). Specific
worries from `FIRST.md`, each resolved: "almost prime" cofactors (G·P₁P₂, G·p₁·P, G·P²) are excluded by Step 2(b)
(H composite ⟹ m ≤ 10·H\*² ≈ 1.017·10¹⁰); G = 7 by Step 4 (D = 1, N₀ = m/7 prime to 14); G ≥ 11 by Step 1;
G ∈ {2, 5, 6, 10} and every 5 | m, m ≡ 2 (mod 4) by [V]; digits just below the bar cannot form a passing pair
(item 2); a shape between L's list and the cofactor theorems does not exist (L outputs exactly 3P, 4P, 8P, 9P with P
prime, which is the hypothesis of the four theorems).

## What I re-derived by hand

- **Lemma 1, Lemma 3** (the identity u₁ − u₂ ≡ H/2 − Ω + nσε, both parity claims), **Lemma 2**, **Proposition 4**
  (the signed interval (−pε, pε): nε − j₂ε = −pε, nε + j₁ε = pε), every line of **Corollary 5** (Ω for (2,4), (2,6),
  (2,10), (1,3), (1,7); the "in particular" forms, e.g. q·D = 2 with 7|τ|qD² ≤ m ⟹ 12D|τ| + 4D|τ|/m ≤ m).
- **Proposition 6:** Ω ≡ r²ω/N, ‖Ω‖ = r²|ω|/N needs r²|ω| ≤ N/2: (a/y + 1)²y is convex on [1, a] with end values
  (a + 1)², 4a, and (a + 1)² < (4|τ| + 2)² ≤ N/2; r|ω| ≥ a; j₂ε ≤ 1.5(4|τ| + 1)²/N < 1; the translation case (both
  signs, both wrap cases); type H with r′ odd ≤ 2|τ| + 1 (see slip 1).
- **Proposition 7** (2n_I − 1 − 2λ ≥ Γ consecutive centres), **(E)** (K: positions z₃ … u − 5, at least u − 6 of them).
- **Lemma 8** (N | gY ⟺ N₀ | Y; the two solvability conditions; (a), (b), (c)) and **Theorem B′** (i)–(iv) (Γ = 2N₀,
  N₀, 2N₀, N₀/2 resp. N₀).
- **Theorem L:** Step 0 (v_p(g) = min(2v_p(x), v_p(m)); v₂(4mA ± 16) = 4 ≠ 3), Step 1 (the D = (S/g)h divides m,
  gcd(N, g) = g, the identity (110c₁ + 60)(σ − 10) − 10c₁σ − 60 = (100c₁ + 60)(σ − 11)), Step 2(b) (S·p₁ ≥ 11 in every
  class with g ≥ 3; composite H ⟹ m ≤ 1.0168·10¹⁰), Step 3, Step 4 (r = 2, r′ = 3 for qD = 1; r = r′ = 1 for
  (9; 3; 27)), Step 5 class by class (D odd where type H is used; N₀ as stated; the f ≥ 3 inequality
  3^f/10 − 1 ≥ 3^{f−2}·17/30, equality at f = 3; the |τ| = 54 rows with W ≥ 10,561 for f = 2 and all f), Step 6
  ((2; 1; 8): m/(4h) + 198h + 6; (2; 4; 4): H ∈ {P, 3P, 5P} because every other odd H has a divisor h ≥ 7 with
  H/h > H\*; (5; 1; 25), (6; 1; 36) with r = r′ = 1, g = 7 and g = 9 at v₂ = 1). Every H\* value; ledger lines 8–16
  (e.g. line 12 is m/45 + 495·24,040 + 6 < m/10 ⟺ m > 152,997,4xx, with the H\* of (9; 3; 27)).
- **Proposition L′:** H\*\* = max(⌈N_min/g⌉ − 1, ⌊11c₁ + 0.6⌋) recomputed for every row: 962, 577, 2,177, 11,201,
  2,688, 10,560 (the first term binds everywhere). The three forms (α′), (β′), (γ′) all have m₆ ≤ 10,560.
- **Theorem P, Proposition M** (8P: (4; 1; 8) with D = 2, r = 1, P + 12 (+6); (4; 2; 16) with D = 2, QD = 4, P + 24
  (+6); 9P, 3P, 4P likewise).

## The counterexample hunt (own code: `readB/rbz.py`, `zwin.c`, `walls.py`, `bprime.py`; exact integer arithmetic)

| test | scope | outcome |
|---|---|---|
| my Z(k) vs literal digits ([X5.1]) | 300 random (m, x), m ≤ 3,000; 40 high digits of (x/m)³ and 40 low b-adic digits of −x³/m³ each | 24,000 digits, 0 mismatches |
| **item 4: the refutation of the data form of [W-D]** | (b, x, q, τ, D, c) = (70, 7, 2, −4, 1, 3), (130, 124, 2, 8, 1, −18), (209, 18, 1, 8, 2, −3), by literal digits | confirmed: at b = 70 the pairs c ∓ qD give digits 5, 4 and c ∓ 2qD give 63, 62 (no collision; 6\|τ\|qD² = 48 ≤ 69; all positions inside \|k\| ≤ L = 14); the pairs c ∓ 3qD of Cor. 5(b) collide (42 = 42). Same pattern at the other two |
| Corollary 5 (a)–(e), Proposition 6, every digit, q ≤ 4, two representatives of τ, every D \| m, both types, all walls in a window of ±2m | every m from 30 to 260 | 5a 22,276, 5b 36,593, 5c 32,925, 5d 83,955, 5e 46,561, 6I 9,126 (2,574 with r > 1), 6H 7,047 (4,775 with r′ > 1) wall checks: **0 failures** |
| the same on 544 constructed moduli up to 2.5·10⁵ | resonant type I (N = 4τqD − w, small w ≠ 0), resonant type H, translation (N \| 4τqD), balanced G·P₁P₂, G·p₁·P, G·P², prime powers, G ∈ {1, …, 36} | 3,489,672 wall checks (6I: 1,133,054 r = 1, 93,403 r > 1, 318,103 translation; 6H: 256,145 / 170,924 / 10,133; 5a–5e 1,507,910): **0 failures** |
| Lemma 8 by brute force | 4,000 random (g, u, ϵ, Q, A, m, D), every s over two periods | 0 failures (existence, moduli, (a), (c)) |
| **Theorem B′ vs exact longest injective windows of Z** (the theorem's own statement, stronger than J, K ≤ B) | 160 bases ≤ 2·10⁶ chosen to break it: 7P, 12P, 16P, 18P, 21P, 24P, 27P, 28P, 36P, 48P, 54P, 72P, 3P, 4P, 8P, 9P; 2^e·H with H odd just above 2,177 and 21,510; 3^f·W with W just above 2,688, 10,560, 15,973, 31,886; 2^e·3^f·H with H just above 2,688, 16,046; G·P₁P₂; 2^e, 3^f, 2^e3^f; every class digit (≤ 40 per base), window [−m, m]; my own B′ (min over every admissible D and case) | 2,676 class digits, **0 windows longer than the bound**, largest window/bound 0.9999 |
| Theorem B′ vs the exact long ends of `XII11/data/elines_1001_1e6.txt` (5 ∤ m, b ≤ 10⁶) | 80,021 class records | **0 violations** (J ≤ B, K ≤ B + 6), largest end/bound 0.99991 (m = 999,928, K = 124,998) |
| Theorem B′ vs exact J, K of every class digit in `XII15/exp2/cls_digits_b2.jsonl.gz` | 9,734 digits, all 15 classes, 3,554 with 5 \| m, m up to 1.6·10⁷ | **0 violations**, largest 0.999994 (m = 15,734,296 = 8P, K = 1,966,794 against P + 18) |
| Theorem L's table (my own encoding of the table) vs the long ends of the elines file | 79,493 class relations at m ≢ 2 (mod 4), 1,000 ≤ m ≤ 10⁶ | **0 outside the table** |
| longest runs of distinct cube digits from k = −1 and k = 0 (upper bounds for J, K) at the shapes outside the list | the 160 bases above | none reaches m/10 outside the table's shapes: 12P 0.083 (≈ m/12 = the B′ bound with D = 3), 16P 0.063, 7P 0.056, 24P 0.042, 28P 0.036, 36P 0.028, 27P 0.019; 2^e·H (H ≥ 2,179) ≤ 0.063; 3^f·W (W ≥ 2,689) ≤ 0.019; listed shapes: 3^f 0.30, 2^e 0.13–0.18 ((4; 2; 16)), 4P 0.17, 3P 0.16, 8P 0.13, 9P 0.11 |

**Outcome: no counterexample to any statement.** Answers to the specific questions: (i) at the heavy cut-offs the
walls already bite at computable sizes: for 2^e·H with H just above 2,177 the bound of Step 1 with h = 1 is
H + 3·2^e·r, and the measured runs sit just above H (e.g. m = 557,824 = 2⁸·2,179: run 0.0041·m ≈ 2,287); nothing
long appears, so there is nothing that "stops" only at 2·10¹⁷ — the 2·10¹⁷ comes from [S](b) alone, as the ledger
says. (ii) The class (4; 2; 16) (open item O2) has real long cube-digit runs at 4P (to 0.17·m at m = 9,188), 8P and
2^e (0.13–0.18·m); all three are in the table and none enters Corollary 12 (4P, 8P go to [C4], [C8]; 2^e·H is
excluded as heavy-smooth). Proposition M's m/4 + 18 at 4P is the honest proved bound.

## Hidden hypotheses looked for

- q·D odd for type H, s odd, H even (Lemma 3 parity), gcd(N₀, 2u) = 1, solvability of the wall congruence, j₂ε < 1,
  N ≥ N_min: each is in the statement where it is used, and each use in §§5–7 meets it (checked case by case above;
  in Step 5 the D used with type H walls is always odd and Q is odd there; for Q even only type I is used).
- [S](b) for unit digits is used only at m ≥ 2·10¹⁷, its threshold; [S](a) at 10¹⁶ ≤ 2·10¹⁷.
- [X5.1]: used only for (E); confirmed numerically above (no hypothesis on m).
- Theorem L uses [S](a)'s class relation with gcd(Q, A) = 1 only to fix the parity of A in the classes with Q = 2
  (A odd for (9; 2; 54) in Step 5) — legitimate.
- None found.

## Slips (no effect on any statement)

1. Proposition 6, type H: "r′²|ω′| ≤ max((a′ + 2)², 9a′) < (2|τ| + 3)²" — the second inequality for the term 9a′ is
   not justified in the text; it holds because 9a′ = 18|τ|(1 + 1/m) < 4τ² + 12|τ| + 9 for every |τ| ≥ 1 (the naive
   route 9a′ < 9(2|τ| + 1) would fail at |τ| = 1).
2. Corollary 5(a) proof: "4ε < 6ε ≤ 1" should read 6ε ≤ 1 − |2Ω| < 1 (strictness is what Lemma 2 needs); it is.
3. §1 calls the cofactor theorems "each written, checked twice": C12.13 is recorded as checked three times, C12.16
   Theorem C twice (its range-A addendum once); immaterial here since only the analytic ranges are used.

## What I did not check

- The cited inputs beyond their statements: [S] (a), (b) (Theorem S's proof), [V]'s proof, [C12]'s reduction, the
  four cofactor theorems' proofs, and C12.15 Theorem E's proof (I checked only that E implies (H)).
- Theorem B′ at m above 2·10⁶ by exact windows (my program's limit; the prover's `t9` runs to 1.6·10¹² were not
  re-done). B′ itself has no size hypothesis, so the small-m tests test the statement; the size-dependent steps of
  Theorem L are pure arithmetic, which I recomputed.
- The prover's own test programs and outputs (not opened, by the brief); the 175 out-of-table records at m ≤ 532 the
  prover reports from data I did not use.
- Proposition M's consequences in "What a finer pair theorem would need" (not claimed).

## Against the earlier reports

Not read, by instruction (no reading A text, no NOTES.md was opened).

## Rule breaches

None. (The generic brief names the report `CHECK-B.md` and the directory `checkB/`; I followed the director's
message, which names `READING-B.md` and `readB/`.) ivory: only sub-five-second checks (`nice -n 19`, `ulimit -v`), one tiny C compile; nothing under /tmp.
eventeo: one foreground process at a time, `nice -n 15`, `ulimit -v 2000000`, each call under ten minutes, total CPU
about 25 minutes, only in `~/research/xii16-readB/`. Nothing of mine is left running on either machine.
