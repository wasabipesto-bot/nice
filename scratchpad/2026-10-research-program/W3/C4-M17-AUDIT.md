# C4-M17-AUDIT: independent audit of Theorems S2″, Corollary I″, L″, MR″, M″ (`W3/C4-M17.md`)

Brief: `W3/BRIEF-C4M17-AUDIT.md` (read whole), `TOOLS/IVORY-RULES.md` (read whole). Files: `W3/c4m17-aud/`. Labels: [P] checked
by proof here, [C] computed here (program and output named), [J] judgement. Abbreviations as in the audited report: e = 1,
B = b^s, N = N_x = (b − 1)B, gcd_b(n) = Π_{p|b} p^(v_p(n)), θ_b = 3 if 3 | b else 1, γ\*_b, C″_b, c″_b, m₀″, T₀″ as there.

## State and next step

- (2026-12-26 02:12 UTC) Started. My attempt at the two key steps (§1) was worked out before I opened `W3/C4-M17.md`, but
  written into this file only after I had read it (slip 1, §9). Verdicts (§2) written before any computation and before
  opening the referee's report or the author's programs; §3–§5 after my tests; the referee's interim report and two of
  the author's files read last (§6).
- (02:18:13 UTC) **Finished.** Nothing of mine runs (§8).

## 0. Verdict first

**Report first (A2):** the "may state" sentence of M17 §6, M17 §0 item 3 and the brief's quotation of the claim ("b ≥ 2")
include **b = 2**, where nothing is proved for **s = 80, …, 84** (2^s ≥ 36.95¹⁴·2^(19/3) holds, the exact conditions fail at
cap 5 until s = 85, Theorem M′ proves s ≥ 87). The referee's proposed sentence has the same omission. Theorem M″ as M17 §5
states it (b ≥ 4) is not affected.

**Verdict: PROVED AFTER REPAIR.** Theorem M″ as stated in M17 §5 (4 ≤ b ≤ 10⁸, ω(b) ≤ 2, B ≥ 36.95¹⁴·b^(19/3)) is proved; its
proof contains one false sentence (A1: gcd(3δ, bB) = θ_b·gcd_b(δ), "no cap ever binds"; false at every base with two prime
factors, smallest b = 6, s = 2, δ = 16), used only in the safe direction, so the repair is "≤" in §1 and "≥" in Proposition I″.
The repairs to the statements: (i) keep **b ≥ 4** (b = 3 also goes through; b = 2 does not) in every statement and in the
public sentence; (ii) keep **b ≤ 10⁸** in the pinned sentence (the brief's quotation drops it; composite b > 10⁸ have only K_b).
**Corrected statement:** *Let 3 ≤ b ≤ 10⁸ have at most two distinct prime factors, e = 1, s ≥ 2, b^s ≥ 36.95¹⁴·b^(19/3). Then every
(W\*) rectangle X × Y with |Y| ≥ 2 has |X||Y| ≤ 1000·b^(s+1/3); in particular at every pinned base 172 ≤ b ≤ 10⁸ with e = 1 and
at most two distinct prime factors.* (With "4 ≤ b" it is M17's own statement.)

## Running processes

None (§8).

## 1. My own attempt at the two key steps (before reading the author's proofs)

**(i) The two-column bound.** With T(x, y) = (xB + y)³/(bB²) and the window ⌊T⌋ mod B, (W\*) at columns y < y′ gives
⌊T(x, y)⌋ ≡ w_y, ⌊T(x, y′)⌋ ≡ w_{y′} (mod B) on X, so T(x, y′) − T(x, y) ∈ (w_{y′} − w_y) + Bℤ + (−1, 1); dividing by B,
f(x) = α₂x² + α₁x with α₂ = 3δ/(bB), α₁ = 3δ(y + y′)/(bB²) satisfies ‖f(x) − θ₀‖ < 1/B on X (the constant term goes into θ₀).
In lowest terms α₂ = a₀/q with **q = bB/gcd(3δ, bB)**, and gcd(3δ, bB) = Π_{p|b} p^(min(v_p(3δ), v_p(bB))). At a prime base
v_p(δ) < s, so the minimum is never the cap; **at a composite base it can be**: b = 6, s = 2 (B = 36, bB = 216):
δ = 32 = 2⁵ has v₂(δ) = 5 > v₂(bB) = 3, gcd(96, 216) = 24, **q = 9**, while θ₆·gcd₆(32) = 3·32 = 96 and bB/96 = 2.25;
δ = 18: gcd(54, 216) = 54, **q = 4** (= bB/(θ·gcd_b(18)) = 216/54, no cap there). In general
**gcd(3δ, bB) ≤ θ_b·gcd_b(δ)**, with equality iff no cap binds, so bB/(θ_b·gcd_b(δ)) ≤ q (a lower bound for q, not q).
*Divisor sum:* √n = Σ_{d|n} g(d) with g multiplicative, g(p^j) = p^(j/2) − p^((j−1)/2) ≥ 0 (telescoping); so
Σ_{h≤H} √gcd(h, q) = Σ_{d|q} g(d)⌊H/d⌋ ≤ H Σ_{d|q} g(d)/d = H Π_{p^k‖q}(1 + Σ_{j=1}^k (p^(j/2) − p^((j−1)/2))p^(−j)), and the
inner sum is at most (1 − p^(−1/2))Σ_{j≥1}p^(−j/2) = p^(−1/2). Hence ≤ H·Π_{p|q}(1 + p^(−1/2)).

**(ii) The combinatorial step.** Suppose gcd(3δ, bB) ≥ G for every difference of Y, b = p^a r^c. For k ≤ v_p(bB) the
relation "min(v_p(3(y − y′)), v_p(bB)) ≥ k" is an equivalence relation (ultrametric), likewise for r. *Two equivalence
relations whose union is the complete graph: one of them is complete* (if u, v are not E₁-related, every w is E₁-related
to at most one of them, hence E₂-related to the other, and u E₂ v; so all of Y is one E₂-class). Let k\* be the least
capped p-valuation over pairs (all pairs have ≥ k\*, some pair = k\*). At threshold k\* + 1 the pairs not p-related have
p-part p^(≤ k\*), so their r-part is ≥ G/p^(k\*); with m := the least such r-exponent level, the lemma makes Y one class for
"r-part ≥ r^m". So every 3δ (capped) is divisible by p^(k\*)r^m ≥ G: **Y lies in one class modulo M′ with M′ ≥ G/θ_b
(M′ | bB, after removing the factor 3 of 3δ when 3 | b)**: the full G, not √G. *Three prime factors:* three equivalence
relations covering K_n need not contain a complete one (the triangle {a, b}, {b, c}, {a, c}, or the three perfect
matchings of K₄), so only a sub-class survives: with t_i the largest class of E_i, n ≤ t₁⋯t_ω (induction on ω via one
representative per E₁-class), so some class has ≥ n^(1/ω) elements, modulo a prime power ≥ G^(1/ω)/(factor of 3).

## 2. Line-by-line verdicts on `W3/C4-M17.md` (written before computing and before the referee's report)

Read against §1 and against the prime-base proofs reread for this purpose (`W3/C4-M16.md` §1 Steps 1–4 and §3–§5;
`W3/C4-M15.md` §1, §3, §4 with the dated notes; `W3/C4-M14.md` §3; `W3/C4-M13.md` §1–§2; `W3/C4-M11.md` §2).

| # | Statement (M17) | Verdict |
|---|---|---|
| 1 | §1 Step 1 (f, α₂, α₁, ‖f − θ₀‖ < 1/B; q = bB/gcd(3δ, bB)) | proved as stated (= my §1 (i)); [M13] Lemma 1(b) is base-free |
| 2 | §1 "As δ < B, v_p(δ) < v_p(B) for every p \| b, so gcd(3δ, bB) = θ_b·gcd_b(δ) exactly (no cap ever binds)" | **false** at every base with ω ≥ 2 (A1) |
| 3 | §1 Steps 1–3 of S2′ "use nothing about b" | proved as stated (weight, Fejér, Gauss sum \|G\| ≤ √(g′q′) for every q′, grid sum: reread, no base used) |
| 4 | §1 Step 4: Σ_{h≤H} √gcd(h, q) ≤ H·Π_{p\|q}(1 + p^(−1/2)); g′_h·gcd(h, q) ≤ gcd(2h, q) ≤ 2^[2\|q]·gcd(h, q); Σ√(g′_h gcd(h, q)) ≤ γ\*_b·H | proved as stated (= my §1 (i); with q the true denominator, whose primes divide b) |
| 5 | §1 rest of Step 4 (q′ ≤ q ≤ bB, N/K ≤ 2b by B ≥ b, √g′ ≤ √g_b) | proved as stated (with q the true denominator) |
| 6 | **Theorem S2″** with q := bB/(θ_b·gcd_b(δ)) | **proved after repair** (A1): proved with the true q = bB/gcd(3δ, bB); the printed q is ≤ the true q, so the printed bound is weaker and follows; the printed q need not be an integer |
| 7 | γ\*₆ = 3.8081, γ\*₁₀ = 3.4936, γ\*₃₀ = 5.512; γ\*_b ≤ 3.8082 for ω ≤ 2; C″_b ≤ 45.94 for **composite** b ≥ 4 (b = 4 the maximum); "q > b/3" | proved as stated (C″_b ≤ 45.94 also at every prime ≥ 3; **not at b = 2**, C″₂ = 68.91: see A2) |
| 8 | Proposition I″ ("θ_b·gcd_b(δ) = gcd(3δ, bB) ≥ G") | proved after repair: "=" is "≥" (A1); the conclusion θ_b·gcd_b(δ) ≥ G holds either way (directly from S2″ as printed) |
| 9 | Lemma (two complete multipartite graphs share an edge) | proved as stated (same content as my two-equivalence-relation lemma) |
| 10 | Corollary I″ (one class modulo M = Π p^(m_p), M ≥ G/θ_b = B/(b·c″_b·L²)) | proved as stated. M divides a power of b and every difference, M ≤ B − 1; **M need not divide B or bB** (Y = {0, 32} at (6, 2): M = 32): no later step needs it to (A3) |
| 11 | c″ = c′_p at primes; c″₆ = 1150.2, c″₁₀ = 376.5, c″₄ = 124.9, c″₉ = 224.6; c″_b ≤ 1657 (ω ≤ 2), c″_b ≥ 21 | proved as stated (by hand; bc check §5) |
| 12 | "Where earlier legs used that the base is prime" list | right and complete for the chain used (§3 below) |
| 13 | §4 K₄ example; Lemma (covering by equivalence relations); Corollary I‴ | proved as stated |
| 14 | §4 data at (30, 2) (columns 4, 548, 629, \|X\| = 2, Gall = 1) | checked by computation (§5) |
| 15 | Corollary PC″ (coset modulo any M ≥ 2, M ≤ B) | proved as stated (Lemma PC0 in z; 1/M + 1/B ≤ 1; for M = 1 Corollary PC is stronger) |
| 16 | Theorem L″ | proved as stated (gaps and gcd of the triple are nonzero multiples of M; X3 base-free; ⌈2w′⌉ = 1 from \|X\| ≥ T₀″; (12·1657)^(1/3) = 27.09) |
| 17 | Theorem MR″ | proved as stated (uses only M ≥ m²/(b·c″·B), Y in one coset of M, PC′, A2, and (b − 1)B ≤ bB) |
| 18 | Theorem M″ as stated in §5 (b ≥ 4, ω ≤ 2, b ≤ 10⁸, B ≥ 36.95¹⁴·b^(19/3)) | **proved as stated** (every inequality recomputed, §3) |
| 19 | §0 item 3 and the §6 "may state" sentence (no b ≥ 4: "every base b ≤ 10⁸ with at most two distinct prime factors (prime powers included)") | **not proved at b = 2** (A2) |
| 20 | Where b ≤ 10⁸ enters; K_b without it | proved as stated; "cannot be replaced by a condition in s" holds for this method only, not as a statement about rectangles (changed after the referee's report, §6) |
| 21 | Thresholds s₀(b) = ⌈19/3 + 50.535/ln b⌉ (b = 4 … 121) | proved as stated (by hand at every listed b) |
| 22 | Pinned bases: every pinned b ≥ 168, e = 1, ω ≤ 2, **b ≤ 10⁸** | proved as stated; the brief's quoted "in particular" sentence drops b ≤ 10⁸ and is **not proved for composite b > 10⁸** (A4) |
| 23 | "[C] check up to 3000" (756 with ω ≤ 2; 700 = exactly b ≥ 172) | recomputed (§5) |

### Gaps and repairs

**A1 (a false sentence; no statement falls).** §1, "The valuation of 3δ": "As δ < B, v_p(δ) < v_p(B) for every p | b". At a
composite base this fails: v_p(δ) can reach ⌊log_p B⌋ > v_p(B). Smallest instance: b = 6, s = 2, δ = 16: v₂(16) = 4 >
v₂(bB) = 3, gcd(48, 216) = 24 ≠ θ₆·gcd₆(16) = 48; the true q is 9, the printed q is 216/48 = 4.5 (not an integer).
(δ = 32: true q 9, printed 2.25; δ = 27: v₃(81) = 4 > v₃(216) = 3, true q 8, printed 216/81.) **Repair:** keep
q := bB/gcd(3δ, bB) (Step 1's own definition) in Steps 2–4 and in the theorem; add "gcd(3δ, bB) ≤ θ_b·gcd_b(δ), with
equality when no p | b has v_p(3δ) > v_p(bB)". Then every later use is in the safe direction: S2″'s bound is decreasing in
q, so the printed form follows; Proposition I″ gives θ_b·gcd_b(δ) ≥ gcd(3δ, bB) = bB/q ≥ G; Corollary I″ and everything
after it use only that inequality; q > b/3 holds for both. Nothing else in the report depends on the equality.

**A2 (the public sentence includes b = 2, where nothing is proved for 80 ≤ s ≤ 84).** Theorem M″ itself says b ≥ 4, but
§0 item 3, the §6 "may state" sentence ("at every base b ≤ 10⁸ with at most two distinct prime factors (prime powers
included)") and the brief's quotation ("b ≥ 2") drop it. At b = 2: C″₂ = 68.91 > 45.94, so (U1) fails; with the exact
constant m₀″ ≈ 137.8·√(2B), cap 5 needs B ≥ (137.8·354.6/1000)¹⁴·2^(19/3) ≈ 48.9¹⁴·2^(19/3), i.e. s ≥ 85 (Theorem M′ proves
s ≥ 87, its scan 85). The condition 2^s ≥ 36.95¹⁴·2^(19/3) holds from s = 80. **So s = 80, …, 84 at b = 2 are claimed by
the sentence and proved by neither leg.** At b = 3 the proof of M″ goes through unchanged (C″₃ = 36.54, c″₃ = 126.3,
B ≥ 4b), so b = 3 could be added. **Repair:** "b ≥ 3" (or keep "b ≥ 4") in every statement of Theorem M″.

**A3 (the modulus).** Corollary I″'s M need not divide B or bB. Checked: PC″ only substitutes y = y₀ + Mz on an
interval of length ≤ B/M + 1; Theorem L″ only uses that h₁, h₂, k are nonzero multiples of M; Theorem MR″ only uses
M ≥ m²/(b·c″·B) and M ≤ B (true since a nonzero difference is < B). Lemma V of [M11] (|Y| ≤ B/p^μ, which with a general M
would read |Y| ≤ ⌈B/M⌉) is not used in the chain. No repair needed.

**A4 (the pinned sentence).** The pinned statement is proved for 168 ≤ b ≤ 10⁸; M17 §5 says so; the brief's
quotation ("In particular … for every base b ≥ 168 …") omits b ≤ 10⁸. For composite b > 10⁸ only K_b in place of 1000 is
proved (K_b = 40.72b^(1/6) + 104.4b^(−1/3) + 27.1, above 1000 from b ≈ 1.86·10⁸ on, by `scan.py`; my hand estimate 1.6·10⁸ in the first draft of this line was wrong). Prime b > 10⁸ are covered by Theorem M′.

## 3. The transfer: every use of the prime base in the chain (reread, [P])

- [M13] Lemma 1, Identities 1–2, Lemmas Y3, X3: the definition of the window and divided differences only; no base used.
- [M11] §2 Step 1 (the phase) and Steps 2–3: base-free; Step 4 (Lemma G) needs q a prime power: replaced by the divisor-sum
  bound of M17 Step 4, proved (my §1 (i)). The uniform form |X| ≤ 30B of Theorem S2 is prime-only and is **not** used
  by M″ (the top range uses S2″ with q > b/3 instead); Lemma V and Corollary I's |Y| ≤ B/p^μ are not used.
- [M16] S2′ Steps 1–3: base-free (Gauss sum bound |G| ≤ √(gcd(2, q′)q′) for every q′ and every a prime to q′);
  Step 4: q′ ≤ q ≤ bB, N/K ≤ 2(b − 1)B/(B − 1) ≤ 2b (B ≥ b), q^(3/2)/N ≤ (bB)^(3/2)/((b − 1)B): base-free. The form of q is the
  one place with a slip (A1). Proposition I′ (p = 3 special form): replaced by "θ_b·gcd_b(δ) ≥ G", which agrees with c′₃ at
  b = 3 ((12.34γ₃)²/3 = 3(6.17γ₃·2/3)²).
- [M14] Corollary I: replaced by Corollary I″ (graph lemma). Theorem L with the dated note: the only uses of the prime are
  "gaps and k are nonzero multiples of p^μ" (true for M) and p^(μ+1) ≥ B/(cL²) (now M·b ≥ B/(c″L²)); the arithmetic
  (n − 2)³ ≤ 12(b − 1)c″L³ and ⌈2w′⌉ = 1 re-derived; |X| ≥ 10 holds (c″ ≥ 21, b ≥ 4, B ≥ 16 give ≥ 111). Its step
  2|X| ≤ 60B (old S2) is not used by M″.
- [M15] Lemma PC0, Corollary PC: base-free. PC′ with p^μ → M: needs only M ≥ 2 integer (1/M + 1/B ≤ 1), M ≤ B; for M = 1
  Corollary PC (stronger). Theorem SX: base-free (B ≥ 171b). Theorem MR: uses the modulus only through
  M ≥ m²/(b·c·B) (U = K³bB/(2592c″m), L = 613,420c″²b^(7/3)B/(K²m²) re-derived from PC′ with this bound) and the cluster
  count (b − 1)B/U + 1 ≤ m/4 + 1 (K³ ≥ 10368c″). The n ≤ 1 case is not needed by M″ (|Y| ≥ 2).
- Theorem M″ conditions, recomputed by hand and by `scan.py` (§5): (U1) 2·45.94 + 12.338/2 = 98.05 ≤ 104.2 (b ≤ √(bB)/2 needs
  B ≥ 4b); (U2) 14,581.3, 27,141, 1841.9, 1710.6 (rounded up in M17), conditions 19,583·b^(5/3), 67,845·b³, 312.5·b^(4/3),
  16.42¹⁰ = 1.426·10¹²·b^(19/3); (U3) 878.4; 5.476¹⁰ = 2.424·10⁷; 1478.4; 22.37⁶ = 1.253·10⁸; 36.949¹⁴; 2.336 (via 68.18; 1.742 with
  32b/3 + 8 ≤ 12.67b at b ≥ 4); 13,416; (U4) 43.74 (↑ 43.75); 1677, 87,330, 2.34, 0.1696. All agree with M17 (each rounded
  in the safe direction) and all are implied by cap 5's condition. Ranges: m ≤ M_SX (SX); M_SX < m < T₀″ ⊆ [lo″, hi″]
  (MR″, since lo″ ≤ 104.2√(bB) ≤ M_SX and hi″ ≥ T₀″); m ≥ T₀″ (L″ + S2″ with q > b/3: m ≤ (20.353√b + 52.11)B). Every
  rectangle with |Y| ≥ 2 falls in one range; |X| ≤ 11 is inside SX; |Y| = 2 needs nothing beyond these. Top range:
  40.72b^(1/6) + 104.4b^(−1/3) + 27.1 = 904.6 at b = 10⁸ and equals 1000 at b ≈ 1.86·10⁸.
- b = 4, 6, 8, 9, 12: c″ = 124.81, 1150.10, 169.9, 224.51, 1391.62; C″ = 45.934, 41.340, 39.372, 27.405, 37.582; all within
  the bounds used. Proved s₀ = 43, 35, 31, 30, 27; exact scan 42, 33, 29, 26, 25 (= M17's table).

## 4. Three prime factors

The K₄ example and the covering lemma are right (my §1 (ii)). Corollary I‴ is right as stated (k_p is the least
integer with p^(k_p) ≥ (G/θ_b)^(1/ω), so p^(v_p(δ)) ≥ (G/θ_b)^(1/ω) ⇔ v_p(δ) ≥ k_p). The (30, 2) example is real (§5).
One slip in §5 of M17: the list "626 have three or more distinct prime factors (30, 42, 66, 70, 78, 102, 105, 110, …)"
names 30, 70, 78, 110, which have e = 0 (L = 6, 14, 16, 22), and omits 84; the pinned e = 1 bases with ω ≥ 3 begin
42, 66, 84, 102, 105, 114, 126, 132, 154, 156, 165, 174. The count 626 is right.

## 5. Tests [C] (own programs, on the M4; outputs copied to `c4m17-aud/tests.out`, `scan_pinned.out`, `scan_small.out`)

`c4m17-aud/aud.c` (pinned window at e = 1, exact 128-bit integers; written from the definition, not from t17):
- **S2″ at every column pair** (largest joint window class against S2″ with the TRUE q = bB/gcd(3δ, bB) and with the
  PRINTED q), exhaustive at 16 sets: ω = 2: (6, 2), (6, 3), (10, 2), (10, 3), (12, 2), (14, 2), (15, 2), (18, 2), (20, 2),
  (21, 2); prime powers (4, 3), (8, 2), (9, 2), (16, 2), (25, 2); prime (7, 2) as a calibration (largest ratio 0.02355, as
  in [M16]). 0 failures with either q. Largest ratio 0.01807 at (21, 2), δ = 147, class 280, q = 21 (the t = 3 family;
  as M17); 0.01804 at (9, 2). **The cap binds** (true q ≠ printed q) at 33 of 630 pairs at (6, 2), 264 at (10, 2), 331
  at (12, 2), 1,104 at (14, 2), 828 at (15, 2), 813 at (6, 3), 3,120 at (18, 2), 432 at (20, 2), 3,384 at (21, 2),
  15,128 at (10, 3), and never at a prime power: A1 is real at every ω = 2 set tried. Mutant N/(2√q) fails at
  (6, 2), (4, 3), (8, 2), (18, 2), (25, 2), (7, 2) and nowhere else (M17 names the same five composite sets).
- **Graph-lemma core on closed rectangles** (every closed (W\*) rectangle, |X| ≥ 2, enumerated by closure): Gmin = Gall
  at every rectangle with |Y| ≥ 2 at (6, 2) (3,961), (10, 2) (110,564), (12, 2) (339,237), (14, 2) (987,587),
  (15, 2) (1,314,872) and the prime power (9, 2) (62,017): 0 exceptions. At ω = 3: (30, 1): 2,513 exceptions of 78,471,
  largest ratio 9, columns 2, 11, 27, |X| = 2; (42, 1): 9,072, ratio 7 (both as M17). Corollary I″ itself has no instance:
  m₀″ > N_x at every set in reach (e.g. (15, 2): m₀″ = 2(26.1·√3375 + 92.5) ≈ 3,218 > N_x = 3,150).
- **(30, 2), columns 4, 548, 629:** exactly two joint classes of size ≥ 2, both of size 2 (the largest X = {3553, 14144}),
  and both have closure exactly {4, 548, 629}: a closed (W\*) rectangle with Gmin/Gall = 32. Confirmed.

`c4m17-aud/scan.py` (the exact conditions of Theorem M″ with per-b constants, in logarithms, no tolerance):
- Pinned b ≤ 3000, e = 1, s ≥ 2: 1,382 composite, **756 with ω ≤ 2**, 626 with ω ≥ 3. The proved condition holds at
  **700, exactly b ≥ 172**; the exact conditions at **705** (also 153, 155, 162, 164, 166); none of the 700 fails an
  exact condition; the 51 left (22 … 152) fail cap 5 (and at s ≤ 4 also hi ≥ T₀ or B ≥ 171b). Pinned primes: 101 of 108
  (as [M16]). **Identical to M17's numbers.**
- Thresholds: proved s₀ / exact s₀ = 43/42 (b = 4), 35/33, 31/29, 30/26, 29/27, 27/25, 25/22, 23/20, 23/19, 21/19, 20/17,
  18/17, 17/15 (b = 6, 8, 9, 10, 12, 15, 21, 25, 36, 49, 100, 121): identical to M17's list.
- **b = 2: the exact conditions fail (cap 5) at s = 78 … 84 and hold from s = 85**, while the printed condition
  2^s ≥ 36.95¹⁴·2^(19/3) holds from s = 80: A2 confirmed. b = 3: they hold at every s ≥ 48, so b = 3 could be included.

## 6. Against the referee (`W3/C4-M17-REFEREE.md`, interim, read after §2–§5 were written) and the author's files

Read afterwards: the referee's report (whole, interim status, its S2″ run pending); of the author's files, `c4m17/t17.c`
lines 1–6 and 68–85 (by grep: its S2″ test uses the **true** q = bB/gcd(3δ, bB), line 80) and `c4m17/thr17.out` lines 1–60.
- **Agreement:** the false identity (A1) with the same repair; M need not divide B; every reused proof base-free after the
  substitutions; (U1)–(U4); the pinned count (756, 700 from 172, 705, 51 left, 626); the thresholds; the (30, 2) example
  (the referee also finds the second class {12553, 23144}, as I do: two classes).
- **Where I differ or add:** (1) **A2 (b = 2)**: the referee's §7 sentence ("at every base b ≤ 10⁸ with at most two distinct
  prime factors and every block length s with b^s ≥ 8.9·10²¹·b^(19/3)") includes b = 2 and is not proved there for
  s = 80 … 84; it needs "b ≥ 3" (or 4). (2) The referee notes three things I did not: Theorem L″'s "≥ 14" is 13.93 at c″ = 21
  (harmless, ≥ 10 is needed; I computed 13.93 and passed over the rounding); γ\*₁₀ printed 3.4936 is 3.49388 (low by 0.0003, unused;
  my program prints 3.49388); "cannot be replaced by a condition in s" is a remark on the method, not a [P] statement — I
  agree, and change my verdict on item 20 to "proved for the method; as a statement about rectangles, not proved".
  (3) I add the e = 0 names in M17's ω ≥ 3 list (§4), which the referee does not mention.
- The author's thr17 table agrees with my scan at every base I compared (4 … 121, and the pinned counts).

## 7. What the public record may state, and must not

**May state:** *At every base 4 ≤ b ≤ 10⁸ with at most two distinct prime factors (prime powers included) and every block
length s with b^s ≥ 8.9·10²¹·b^(19/3), every rectangle at e = 1 on which the cube window depends on the column alone ((W\*))
and which has at least two columns satisfies |X|·|Y| ≤ 1000·b^(s+1/3), whatever the fibres; in particular at every pinned
base 172 ≤ b ≤ 10⁸ with e = 1 and at most two distinct prime factors.* (3 ≤ b is also proved.)
**Must not state:** b = 2 at this threshold; anything for composite b > 10⁸ with constant 1000; anything at bases with three
or more distinct prime factors; the identity gcd(3δ, bB) = θ_b·gcd_b(δ); "b ≤ 10⁸ cannot be removed" as a theorem;
anything about conjecture 4 itself.

## 8. Running processes and where things are

All my runs were foreground calls on the M4 (folder `w3-c4m-aud5`, nice 19, one process at a time, busy count 0, 0, 0, 1, 3
read in its own call before each start): the S2″ pair tests (02:14:47–02:14:57 and 02:15:05–02:15:21 UTC), the closed-rectangle
tests and the (30, 2) check (02:15:28–02:15:31, 02:15:38–02:16:17), the two scans (02:16:57–02:16:58). Checked at 02:18:13 UTC:
no process of mine on the M4 or on ivory. Nothing was computed on ivory (Python there only for editing this report, with
-I -B); nothing written under /tmp or /dev/shm.

## 9. Coverage and slips

**Coverage.** Read whole: `W3/BRIEF-C4M17-AUDIT.md`, `TOOLS/IVORY-RULES.md`, `W3/BRIEF-C4M.md`, `W3/C4-M17.md`, `W3/C4-M16.md`,
`W3/C4-M15.md` (with its dated notes), `W3/C4-M14.md`, `W3/C4-M17-REFEREE.md` (interim). Read in part: `W3/C4-Q.md` (head and
§1), `W3/C4-M13.md` (lines 1–180: §0–§4), `W3/C4-M11.md` (§2 whole; Lemma V's lines by search), `W3/c4m17/t17.c` (lines 1–6,
68–85, by search), `W3/c4m17/thr17.out` (lines 1–60). Not read: `W3/C4-M15-AUDIT.md`, `W3/C4-M16-AUDIT.md`, the author's other
files, the referee's files.
**Slips.** (1) The brief asks for the own attempt before reading the author's proofs: I worked §1 out before opening
M17, but wrote it into this file only after reading M17. (2) My first S2″ run printed only "usage" (the M4's shell did not
split the loop variable); rerun at once, nothing else ran. (3) A first-draft estimate (K_b = 1000 at b ≈ 1.6·10⁸) was wrong;
the scan gives 1.86·10⁸, corrected in A4. (4) My verdict on item 20 changed after the referee's report (§6 (2)).
