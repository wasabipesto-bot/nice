# C4-M17-AUDIT: independent audit of Theorems S2″, Corollary I″, L″, MR″, M″ (`W3/C4-M17.md`)

Brief: `W3/BRIEF-C4M17-AUDIT.md` (read whole), `TOOLS/IVORY-RULES.md` (read whole). Files: `W3/c4m17-aud/`. Labels: [P] checked
by proof here, [C] computed here (program and output named), [J] judgement. Abbreviations as in the audited report: e = 1,
B = b^s, N = N_x = (b − 1)B, gcd_b(n) = Π_{p|b} p^(v_p(n)), θ_b = 3 if 3 | b else 1, γ\*_b, C″_b, c″_b, m₀″, T₀″ as there.

## State and next step

- (2026-12-26 02:12 UTC) Started; own attempt (§1) done before opening `W3/C4-M17.md`; verdicts (§2–§4) written before
  any computation and before opening the referee's report or the author's programs.
- Next: tests on the M4 (§5), then the comparison with the referee (§7).

## Running processes

None yet.

## 0. Verdict first

(filled at the end)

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
| 20 | Where b ≤ 10⁸ enters; K_b without it | proved as stated |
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
proved (K_b = 40.72b^(1/6) + 104.4b^(−1/3) + 27.1, above 1000 from b ≈ 1.6·10⁸ on). Prime b > 10⁸ are covered by Theorem M′.
