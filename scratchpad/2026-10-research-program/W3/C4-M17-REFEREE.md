# Referee report on W3/C4-M17.md (Theorem S2″; Proposition I″, Corollary I″; Theorems L″, MR″, M″; the pinned bases; three prime factors)

Brief: `W3/BRIEF-C4M17-REF.md`. Files: `W3/c4m17-ref/`. M4 folder: `w3-c4m-ref/m17`.

## 0. What I read

- `W3/BRIEF-C4M17-REF.md`: read whole. `W3/C4-M17.md` (187 lines): read whole.
- For the reused proofs: `W3/C4-M13.md` lines 44–95 (Lemma 1, Identities 1 and 2, Lemmas Y3 and X3); `W3/C4-M14.md` §3
  (Proposition I, Corollary I, Theorem L with its note) and lines 60–75 (Proposition A2); `W3/C4-M15.md` §1 (Lemma PC0,
  Corollaries PC, PC′), §3–§5 (Theorems SX, MR, M, with the dated notes); my own leg-16 report (Theorem S2′ steps).
- Of the author's files: one line of `W3/c4m17/t17.c` (line 80, the q its test uses), to answer the brief's question
  "which q do the tests use"; none of the author's code was used. The audit: not looked for. `W3/BRIEF-C4M17.md`: not read.

**Status: final.**

**Failures and differences first.**
- **A false sentence (§2): the identity gcd(3δ, bB) = θ_b·gcd_b(δ) of §1 ("no cap ever binds") is false** whenever b has two or
  more prime factors: b = 6, s = 2, δ = 32 gives gcd(96, 216) = 24 against θ·gcd_b(δ) = 96, and the report's own columns 4,
  548, 629 at (30, 2) have true gcd(3δ, bB) = 24, 375, 27 against 96, 1875, 243. It holds at prime powers, and "≤" holds always.
  Caps bind often: in my census of closed rectangles (§4) at (6, 3) a cap binds at 52,078 of 893,545 column pairs and
  the least valuation exceeds a cap in 3,415 of 189,215 column sets; at the prime power (4, 4) never.
- **Nothing that depends on it fails.** The printed q_rep is ≤ the true q, so the printed Theorem S2″ is implied by the true
  form (weaker, still true); the author's test uses the true q. Proposition I″ needs "≥" for "=", and Corollary I″ holds as
  stated: its modulus M is the uncapped one, the graph lemma's pair has gcd_b(δ) = M, and θ·M ≥ gcd(3δ, bB) ≥ G. M < B and
  M | b^∞, but **M need not divide B**; no user of M (PC″, Lemma X3, Theorem L″, MR″, the one-class count) needs more than
  1 ≤ M ≤ B.
- **One unsafe rounding, harmless:** Theorem L″'s "|X| ≥ … ≥ 14 (c″ ≥ 21)" is 13.93 with c″ = 21; only ≥ 10 is needed, and
  c″ > 38 in fact.
- **One overstatement:** "b ≤ 10⁸ … cannot be replaced by a condition in s" is [P] in the report but is a remark about the
  method (S2″'s bound for one pair), not a theorem about rectangles.

**The rest in short.**
- Every [P] statement is proved, with the two one-word corrections of §2. Theorem S2″ holds in the stronger form with the true q.
  Every reused proof (Lemma 1, Identities 1–2, Lemmas X3, Y3, Proposition A2, Lemma PC0, Corollary PC, Theorem SX) is base-free
  as written; Corollary PC′, Theorems L and MR are base-free after the author's substitutions (table in §3).
- (U1)–(U4), 36.95 and 8.9·10²¹, the top-range constant (904.6 at b = 10⁸) and the pinned inequality (0.00419 at 168): right and safe (bc).
- **My scan and pinned list equal the author's**: at the 13 listed bases, and to 3000: 756 composite pinned bases with ω ≤ 2,
  700 by proof (exactly from 172), 705 by scan; 626 with ω ≥ 3.
- The core of Corollary I″ holds at all 3,360,713 closed column sets of seven sets, in the capped and uncapped readings;
  caps bind at 3–6 % of column pairs at two-prime bases.
- Theorem S2″ at 1,312,696 column pairs of 17 runs (arc counts and window classes), 0 failures with the true q and with
  q_rep, largest ratio 0.117; q_rep ≤ q at every pair, a cap binding at up to 9.7 % of pairs.

## 1. Verdicts

| Statement | Verdict |
|---|---|
| The identity gcd(3δ, bB) = θ_b·gcd_b(δ) (§1) | **False** at bases with two or more prime factors (b = 6, δ = 32; the report's own (30, 2) columns); true at prime powers; "≤" always. Harmless (§2). |
| Theorem S2″ | Proved, with the true q (stronger) and hence as printed with q_rep; no primality in steps 1–3; constants safe. |
| Proposition I″ | Proved after "=" → "≥" (θ_b·gcd_b(δ) ≥ gcd(3δ, bB) ≥ G). |
| Graph lemma | Proved (my own proof, same as the author's). |
| Corollary I″ | Proved as stated: M uncapped, M ≥ B/(b·c″_b·L²), M < B, M \| b^∞ (not necessarily \| B); the capped modulus also works. |
| Theorem L″ | Proved; one harmless unsafe rounding (13.93 for "≥ 14"). |
| Theorem MR″ | Proved; every reused proof is base-free after p^μ → M (table in §3). |
| Theorem M″ | Proved; b ≤ 10⁸ enters only the top range; the constant without it is right. "Cannot be replaced by a condition in s" is a remark about the method, not a theorem. |
| The pinned bases | Proved for every b ≥ 168 with e = 1 (with ω ≤ 2, b ≤ 10⁸ for Theorem M″). My list to 3000 equals the author's (700 by proof from 172, 705 by scan). |
| Three prime factors | Covering lemma and Corollary I‴ proved; the K₄ example right; the (30, 2) example: confirmed from the definition (two classes, |X| = 2). |
| [C] tests | Core of Corollary I″: 3,360,713 closed column sets, 0 failures (capped and uncapped); caps bind at 3–6 % of pairs at two-prime bases, never at (4, 4). Scan and pinned list equal the author's. S2″: 1,312,696 pairs (arc and class), 0 failures with the true q and with q_rep; q_rep > q nowhere. |

## 2. The identity gcd(3δ, bB) = θ_b·gcd_b(δ), decided first

**The sentence of §1 is false at composite bases.** "As δ < B, v_p(δ) < v_p(B) for every p | b" holds when b is a prime
power (then δ < B = p^(as) forces v_p(δ) < as), but not when b has two prime factors: v_p(B) = s·v_p(b) is only part of
log_p B. Counterexamples on exact data:
- b = 6, s = 2, B = 36, δ = 32: v₂(32) = 5 > v₂(36) = 2; gcd(96, 216) = 24, while θ₆·gcd₆(32) = 3·32 = 96.
- The report's own columns at (30, 2): 548 − 4 = 544 = 2⁵·17 (v₂(900) = 2), 629 − 4 = 625 = 5⁴ (v₅(900) = 2), 629 − 548 = 81 = 3⁴
  (v₃(900) = 2). The true gcd(3δ, bB) with bB = 27,000 are 24, 375, 27; the report's θ·gcd_b(δ) are 96, 1875, 243.
- In general gcd(3δ, bB) = Π_{p|b} p^(min(v_p(3δ), v_p(bB))) ≤ θ_b·gcd_b(δ), with equality iff no cap binds. My program counts
  the pairs where a cap binds (§4).

**Both quantities through the leg.** Write q = bB/gcd(3δ, bB) (true, the reduced denominator of α₂) and
q_rep = bB/(θ_b·gcd_b(δ)) (printed). Then **q_rep ≤ q**, always, and q_rep > b/3 (θ·gcd_b(δ) ≤ 3δ < 3B).
- **Theorem S2″.** Steps 1–3 give the bound with the true q (the Gauss-sum argument needs the reduced denominator).
  Since the main term 3.085γ\*N/√q increases as q decreases, **the printed statement with q_rep is implied: true, only
  weaker** (at pairs where a cap binds). The author's test `t17.c` uses the true q (its line 80), so it tests the
  stronger form; my program tests both.
- **Proposition I″.** "θ_b·gcd_b(δ) = gcd(3δ, bB) ≥ G" must read **θ_b·gcd_b(δ) ≥ gcd(3δ, bB) ≥ G**. Both inequalities hold: the
  second from S2″ with the true q (|X| ≤ 6.17γ\*N/√q gives q ≤ (6.17γ\*(b − 1)L)²), the first always. (From the printed
  S2″ with q_rep one gets θ·gcd_b(δ) ≥ G directly, which is all that Corollary I″ uses.)
- **Corollary I″.** Its modulus is M := Π p^(m_p) with m_p the **uncapped** least valuation over pairs. The graph lemma (§3)
  gives a pair with v_p(δ) = m_p for every p | b, so gcd_b(δ) = M for that pair, and θ_b·M = θ_b·gcd_b(δ) ≥ G: **M ≥ G/θ_b =
  B/(b·c″_b·L²) holds as stated.** The false identity is used only as an equality where an inequality in the right
  direction suffices. With the **capped** reading, the same pair has gcd(3δ, bB) = Π p^(min(m_p + [p = 3], v_p(bB))) ≥ G, so the capped
  modulus M_cap := Π p^(min(m_p, v_p(bB))) (a divisor of bB, and of M) also satisfies M_cap ≥ G/θ_b, and all of Y lies in
  one class modulo M_cap. **The bound holds in either reading**; the printed one is the uncapped M.
- **What M divides.** M divides every difference of Y, so M | some δ < B and **M < B**; M divides a power of b; **M need
  not divide B or bB** (b = 6, s = 2: two columns 32 apart give M = 32 ∤ 216).
- **What the users of M need.** Corollary PC″ (Lemma PC0 after y = y₀ + Mz: a′ = aM², D′ = D/M², N′ ≤ B/M + 1, 1 + M/B ≤ 2;
  M = 1 is PC): only an integer 1 ≤ M ≤ B. Lemma X3 in Theorem L″: the gaps and k are nonzero multiples of M, so k ≥ M and
  h₁h₂ ≥ M²: only size. Lemma V (|Y| ≤ ⌈B/M⌉): only size. Theorem MR″: P₀ = m²/(b·c″·B) ≤ M, only size. **None needs M | B.**
- **Elsewhere.** "No lower bound on q beyond q > b/3": true for both q. Theorem M″'s top range uses q > b/3: true for both.
- **Verdict: the sentence is false; nothing that depends on it fails.** The repair is one word in §1 (the identity
  becomes "≤", with equality at prime powers) and one in Proposition I″ ("=" → "≥").

## 3. The proofs, step by step

### Theorem S2″

- **Step 1 (the starting fact) at every base.** Lemma 1(b) of [M13] uses only the definition of the window: base-free.
  T(x, y′) − T(x, y) = (3δn² + 3δ²n + δ³)/(bB²) with n = xB + y; divided by B its x² coefficient is 3δ/(bB) = α₂ and its x
  coefficient 3δ(2y + δ)/(bB²) = α₁. **Right.**
- **Steps 1–3 of Theorem S2′** (my leg-16 check): the weight, the Fejér count (B ≥ 4), the identity, |G(a, k; q′)|² ≤
  gcd(2, q′)·q′ for any q′ with gcd(a, q′) = 1 (the argument never factors q′), the grid sum. **No use of primality.**
  gcd(a, q′) = 1 holds because a₀/q is in lowest terms with the **true** q.
- **Step 4.** My own argument (leg 16, §6): √gcd(h, q) = Σ_{d | gcd(h,q)} g(d), g multiplicative, g(p^j) = p^(j/2) − p^((j−1)/2) ≥ 0
  (telescoping: Σ_{j≤k} g(p^j) = p^(k/2)); so Σ_{h≤H}√gcd(h, q) = Σ_{d|q} g(d)⌊H/d⌋ ≤ H·Π_{p|q}(1 + (1 − p^(−1/2))Σ_{j≥1}p^(−j/2)) =
  H·Π_{p|q}(1 + p^(−1/2)). The author uses it the same way. The factor g′_h: if q′_h is even, v₂(h) < v₂(q), so
  gcd(2h, q) = 2gcd(h, q); hence g′_h·gcd(h, q) ≤ gcd(2h, q) ≤ 2gcd(h, q) (q even) and = gcd(h, q) (q odd).
  Σ√(g′_h gcd(h, q)) ≤ γ\*_b·H, with primes of q among the primes of b (q | bB). **Right.** Partial summation, q′ ≤ q ≤ bB,
  √g′ ≤ √g_b, N/K ≤ 2b (B ≥ b): as in S2′. **Right.**
- **Constants (bc):** γ\*₆ = 3.80806, γ\*₁₀ = 3.49388 (the report's 3.4936 is 0.0003 low; not used in any bound), γ\*₃₀ = 5.512; γ\*_b ≤ 3.8082 for ω(b) ≤ 2 (the largest is with primes 2
  and 3; odd b: ≤ 2.283). C″_b = 24.36√g_b·b/(b − 1): b = 4 gives 45.934 ≤ 45.94; b = 6: 41.34; odd b ≥ 5: ≤ 30.45.
  **Right, all rounded up.**
- **Theorem S2″ is proved as printed (with q_rep, by §2), and in the stronger form with the true q.**

### Proposition I″, the graph lemma, Corollary I″

- **Proposition I″.** With the correction of §2 ("≥" for "="): |X| ≥ m₀″ makes the last two terms ≤ |X|/2, so
  |X| ≤ 6.17γ\*N/√q, √q ≤ 6.17γ\*(b − 1)L, and gcd(3δ, bB) = bB/q ≥ G := bB/(6.17γ\*(b − 1)L)². **Right.**
- **The graph lemma, my own proof.** Let G₁, G₂ be complete multipartite on V, each with ≥ 2 parts. Take an edge uv of G₁
  (exists: two parts). If uv ∈ G₂, done. Otherwise u, v are in one part P of G₂; take w ∉ P (G₂ has ≥ 2 parts); uw, vw ∈ G₂.
  If uw ∉ G₁ and vw ∉ G₁, then w is in u's part and in v's part of G₁, so u and v share a part of G₁, contradicting uv ∈ G₁.
  So uw or vw is in both. ∎ The author's proof is the same and **right**.
- **Corollary I″.** For p | b, m_p := min over pairs of v_p(y − y′) (finite, y ≠ y′). All differences are ≡ 0 mod p^(m_p), so Y is
  in one class mod p^(m_p), and the pairs with v_p = m_p are exactly the pairs in different classes mod p^(m_p + 1): a complete
  multipartite graph with ≥ 2 parts (some pair attains m_p). **This holds whether or not m_p exceeds v_p(B)** (the cap
  plays no role in the graph), and when all pairs have the same valuation the graph is complete (every vertex its own
  part, |Y| ≥ 2 parts). ω = 1: take any pair attaining m_p. ω = 2: the lemma gives a pair attaining both. For it gcd_b(δ) = M, and
  θ_b·M ≥ G (§2). **Right.** The factor 3: when 3 | b, v₃(3δ) = 1 + v₃(δ), and θ_b = 3 carries it; when 3 ∤ b, 3 is not a prime
  of bB and θ = 1. **Right.**
- **c″_b** = θ_b(6.17γ\*_b(b − 1)/b)² (bc): the supremum over b divisible by 6 is 3(6.17·3.80806)² = 1656.15 ≤ 1657;
  c″₆ = 1150.10, c″₁₀ = 376.42, c″₄ = 124.81, c″₉ = 224.51; at primes c″ = c′_p (at p = 3: 3·(6.17·γ₃·2/3)² = (12.34γ₃)²/3).
  Other b with ω ≤ 2 are smaller (θ = 1 or a smaller γ\*). **Right.** The lower bound c″ ≥ 21 is true (in fact c″ > 38:
  γ\*_b(1 − 1/b) > 1 for every b ≥ 4).
- **m₀″** = 2(C″_b√(bB) + 6.169b): the threshold of Proposition I″. **Right.**

### Theorems L″ and MR″: the reused proofs, one by one

| Reused statement | Use of a prime base? | Verdict |
|---|---|---|
| Lemma 1, Identities 1, 2 ([M13] §1) | none ("every b ≥ 2", reread) | base-free as written |
| Lemma X3 ([M13] §2) | none: the count in [B, bB − 1] with Λ′, w′ | base-free as written |
| Lemma Y3, Proposition A2 ([M13], [M14]) | none | base-free as written |
| Lemma PC0, Corollary PC ([M15] §1) | none (Lemma 1(a), second differences) | base-free as written |
| Corollary PC′ → PC″ | only y = y₀ + p^μz with 1 ≤ p^μ ≤ B; nothing of p | base-free after p^μ → M (any integer 1 ≤ M ≤ B) |
| Theorem SX ([M15] §3) | none (stated for b ≥ 2) | base-free as written |
| Corollary I, Lemma V ([M14], [M11]) | one class mod p^μ | replaced by Corollary I″ (ω ≤ 2) |
| Theorem L ([M14] §3, note) | Corollary I; |X| ≤ 30B (Theorem S2, prime b) | base-free after p^μ → M, c′ → c″, and the 30B replaced (below) |
| Theorem MR ([M15] §4, note) | Corollary I, PC′, c_p | base-free after p → b, p^μ → M, c → c″ |

- **Theorem L″.** Corollary I″: M·b ≥ B/(c″L²). The least-span triple has gaps h₁, h₂ and k = gcd(h₁, h₂), all nonzero multiples
  of M, so Q′ = h₁h₂σ/k ≤ σ³/(4M) and 3Q′(b − 1)/(bB) ≤ 3(b − 1)σ³c″L²/(4B²); ⌈2w′⌉ ≤ 1 + 4bB/(3M²) ≤ 1 + 4b³c″²L⁴/(3B), and 2w′ ≤ 1
  under |X| ≥ (4c″²b³B³/3)^(1/4); the rest verbatim. (n − 2)³ ≤ 12(b − 1)c″L³; (12·1657)^(1/3) = 27.09 ≤ 27.1. **Right.**
  **One rounding the unsafe way, harmless:** "|X| ≥ (4c″²b³/3)^(1/4)B^(3/4) ≥ 14 (c″ ≥ 21, b ≥ 4)": with c″ = 21 the value is
  (4·21²·64/3)^(1/4) = 13.93, not ≥ 14. Only ≥ 10 is needed, and with the true c″ ≥ 38 it is ≥ 18.7.
- **Theorem MR″.** The substitutions are consistent: c_p enters only through P₀ = m²/(b·c″·B) ≤ M; the clusters count
  (b − 1)B/U + 1 ≤ m/4 + 1 by K³ ≥ 10376c″ (10⁹ ≥ 1.72·10⁷). **Right.**

### Theorem M″

- **The three ranges** as in Theorem M′: m ≤ M_SX (SX, base-free, B ≥ 171b); M_SX < m < T₀″ (MR″, given lo″ ≤ M_SX and
  hi″ ≥ T₀″); m ≥ T₀″ (L″). |Y| ≥ 2 throughout. **They cover every rectangle with |Y| ≥ 2.**
- **The replacement of |X| ≤ 30B** (top range). At a composite base the old 30B is not available (Theorem S2 is for prime b);
  the author uses S2″ with q > b/3: m ≤ 3.085·3.8082·√3·√b·B + 45.94√(bB) + 6.169b ≤ (20.35√b + 52.11)B (√(bB) ≤ B and b ≤ B as
  B ≥ b²). Then mn ≤ 2m + 27.1b^(1/3)B (n ≥ 3) or 2m (n = 2), and mn/(b^(1/3)B) ≤ 40.70b^(1/6) + 104.22b^(−1/3) + 27.1; the printed
  40.72, 104.4 are safe. At b = 10⁸ (bc) the value is 904.6; it reaches 1000 only at b ≈ 1.86·10⁸. **Right: b ≤ 10⁸ enters
  only here, and the constant without it is as stated.**
- **The claim "it cannot be replaced by a condition in s"** is right about this argument (the bound S2″ gives for one pair
  grows like √b·B at every s), but it is not a statement about rectangles: no family of rectangles with |X||Y| beyond
  1000b^(s+1/3) is shown (the t = 3 family has ratio ≤ 0.46, [M10]). It should be labelled as a remark on the method, not [P].
- **(U1)–(U4), recomputed with bc** (`chk17.bc`): (U1) 2·45.94 + 6.169 = 98.05 ≤ 104.2. (U2) with c″ ≤ 1657:
  entry 3 → 14,581.3b^(4/3), ≤ 104.2√(bB) iff B ≥ 19,581.9b^(5/3) (19,584 safe); entry 4 → 27,140.7b², iff B ≥ 67,843b³ (67,850
  safe); entry 6 → 1841.9b^(7/6), iff B ≥ 312.5b^(4/3) (313 safe); entry 5 → 1710.5b^(17/15)B^(2/5), iff B ≥ 1.4208·10¹²b^(19/3)
  (1.44·10¹² safe). (U3) cap 2: 2.4233·10⁷ (2.43·10⁷ safe); cap 3: 1478.4 (1479); cap 4: 1.2537·10⁸ (1.26·10⁸); **cap 5: 104.2·354.6/1000
  = 36.9493 ≤ 36.95, 36.95¹⁴ = 8.8431·10²¹ ≤ 8.9·10²¹, 14 ln 36.95 = 50.5339 ≤ 50.535**; cap 6: 2.3367 (2.34); cap 7: 13,416.3
  (13,419). (U4) (4c″²/3)^(1/4) = 43.742 ≤ 43.75; 1676.95 (1678); 87,394 (87,400); 0.16968 (0.170). K³ = 10⁹ ≥ 10376·1657 =
  1.72·10⁷. **All right and all safe**; every condition is implied by cap 5's for b ≥ 4.
- **Prime powers** (4, 8, 9, 16, 25, 27): ω = 1, Corollary I″ with one graph; γ\*₄ = γ\*₈ = γ\*₁₆ = 1 + √2, θ₉ = θ₂₇ = 3; all inside the
  suprema used. **Right.**
- **Theorem M″ is proved as stated** (with b ≤ 10⁸ and ω(b) ≤ 2 in the statement).

### The pinned bases

- e = 1 ⇔ L = ⌊(b + 3)/5⌋ odd, and then s = (L − 1)/2 ≥ (b − 6)/10, for every b. The condition is s ≥ 19/3 + 14 ln 36.95/ln b
  (14 ln 36.95 = 50.5339, the author's 50.535 is rounded up). (b − 6)/10 − 19/3 − 50.535/ln b is increasing; at 168 it is
  0.00419 (bc) > 0, at 167 negative. **So every b ≥ 168 with e = 1 meets the condition**, whatever ω; with ω(b) ≤ 2 and b ≤ 10⁸
  Theorem M″ applies. The inequality holds by monotonicity for all b; my program checks it at every pinned b with e = 1
  from 168 to 2·10⁶ (§4).

### Three or more prime factors

- **The covering lemma** (n ≤ t₁⋯t_ω): induction as written; representatives of the E₁-classes number ≥ n/t₁, pairwise
  related only in E₂, …, E_ω, and their largest classes there are ≤ t_i. **Right.**
- **Corollary I‴.** Every pair has gcd_b(δ) ≥ G/θ (Proposition I″ in its corrected form), so for some p | b,
  p^(v_p(δ)) ≥ (G/θ)^(1/ω), i.e. v_p(δ) ≥ k_p; the lemma gives a class of E_p of size ≥ |Y|^(1/ω). **Right**, and, as the author
  says, too weak for the chain.
- **The K₄ example**: each pair related in exactly one of the three congruences; pairwise gcd_b ≥ min(2^k, 3^k, 5^k), overall
  gcd 1 possible by CRT. **Right.**
- **The (30, 2) example**: my program (`ex30.c`) finds, among all 26,100 prefixes, exactly two classes of two prefixes with equal windows at
  the columns 4, 548, 629 ({3553, 14144} and {12553, 23144}), so **closed rectangles with these three columns and |X| = 2
  exist**, as reported. Their pairwise gcd_b(δ) are 32, 625, 81 and Gall = 1 (the report's ratio 32); with the true gcd(3δ, bB) (24, 375, 27,
  a cap binding at all three pairs) the capped ratio is 24/3 = 8. The obstruction is the same in both readings.

## 4. Tests

My programs, my own, run on the M4 (`w3-c4m-ref/m17`):
- **`s2b.c`:** Theorem S2″ at every column pair, with the true q and with q_rep, counting the pairs where a cap binds
  (q_rep < q) and checking q_rep ≤ q; mode 1: the arc count S₂ (exact integer phases), which is what the proof bounds; mode 0:
  the largest joint window class from the definition. Mutants: the main term alone at γ\*N/(2√q); C_a = 0; C_b = 0.
- **`ycore.c`:** for every pair of prefixes x < x′, the column set Y where the two windows agree (the closed rectangle through
  x, x′); for |Y| ≥ 2: uncapped least valuations m_p, the core Gmin = Gall of Corollary I″, the capped core (min over pairs of
  the true gcd(3δ, bB) against Π p^(min(m_p + [p = 3], v_p(bB)))), the Ys whose least valuation exceeds a cap, and the column
  pairs where a cap binds.
- **`ex30.c`:** at (30, 2), all prefixes, the classes with equal windows at the columns 4, 548, 629.
- **`thr.c`:** Theorem M″'s conditions with per-base constants (C″_b, c″_b, γ\*_b, θ_b; the top-range constant per base), the
  proved s₀ against the scan at the author's 13 bases, the pinned list to 3000 by ω, and the pinned inequality from 168 to 2·10⁶.
- **`chk17.bc`:** every constant of §3.

**The core of Corollary I″ and the caps (runA, `ycore.c`; closed rectangles through every pair of prefixes).** The
hypothesis |X| ≥ m₀″ never holds in reach (m₀″ > N_x at every set), so Corollary I″ itself has no instance; what is tested
is its combinatorial core, in both readings.

| set | prefix pairs | column sets Y (\|Y\| ≥ 2) | largest \|Y\| | uncapped core fails | capped core fails | Y with a least valuation above its cap | column pairs | of which a cap binds |
|---|---|---|---|---|---|---|---|---|
| (6, 2) | 16,110 | 4,987 | 9 | 0 | 0 | 233 | 14,709 | 724 |
| (6, 3) | 582,660 | 189,215 | 18 | 0 | 0 | 3,415 | 893,545 | 52,078 |
| (10, 2) | 404,550 | 119,545 | 11 | 0 | 0 | 4,099 | 257,989 | 13,738 |
| (12, 2) | 1,253,736 | 389,463 | 18 | 0 | 0 | 7,487 | 1,313,892 | 44,314 |
| (14, 2) | 3,244,878 | 1,133,054 | 12 | 0 | 0 | 41,522 | 2,572,694 | 145,383 |
| (15, 2) | 4,959,675 | 1,403,040 | 15 | 0 | 0 | 30,975 | 3,787,323 | 120,563 |
| (4, 4) | 294,528 | 121,409 | 10 | 0 | 0 | 0 | 317,461 | 0 |

- **3,360,713 column sets, 0 failures of the core in either reading.** A cap binds at 3.2 %–5.8 % of the column pairs at
  every set with two prime factors, and **never at the prime power (4, 4)**, as §2 predicts.
- So the false identity is far from a rare corner: it fails at about one pair in twenty at these sets. It does no harm
  because only the inequality is used.

**Thresholds (runA, `thr.c`).** At the author's 13 bases my scan and proved s₀ equal the author's: 4: 42 (s₀ 43); 6: 33 (35);
8: 29 (31); 9: 26 (30); 10: 27 (29); 12: 25 (27); 15: 22 (25); 21: 20 (23); 25: 19 (23); 36: 19 (21); 49: 17 (20); 100: 17 (18);
121: 15 (17); each covered set one interval to the end of the scan (ln(bB) ≤ 5000), every s ≥ s₀ covered. **Pinned to 3000:
1,382 composite bases with e = 1 and s ≥ 2; 756 with ω ≤ 2, 626 with ω ≥ 3; proved 700 (exactly b ≥ 172), scan 705 (also 153, 155,
162, 164, 166); not covered 51 (22 … 152).** Equal to the author's. The pinned inequality at every b with e = 1 from 168 to
2·10⁶ (999,915 bases): 0 failures, least margin 0.849 at 172.

**Theorem S2″ at every column pair (runB, `s2b.c`; finished 02:12:11 UTC, looked at once at 02:19:01).** 0 failures with the true q
and with q_rep at every set; **q_rep > q nowhere**; the ratios with q_rep equal those with the true q to 4 digits (the maxima are
at pairs where no cap binds).

| set | kind | pairs | largest ratio (true q) | largest ratio (q_rep) | pairs where a cap binds | largest count |
|---|---|---|---|---|---|---|
| (6, 2) | arc | 630 | 0.0796 | 0.0796 | 33 | 120 |
| (6, 3) | arc | 23,220 | 0.1074 | 0.1074 | 813 | 720 |
| (10, 2) | arc | 4,950 | 0.0681 | 0.0681 | 264 | 180 |
| (12, 2) | arc | 10,296 | 0.1144 | 0.1144 | 331 | 1,056 |
| (14, 2) | arc | 19,110 | 0.0779 | 0.0779 | 1,104 | 364 |
| (15, 2) | arc | 25,200 | 0.1166 | 0.1166 | 828 | 1,050 |
| (18, 2) | arc | 52,326 | 0.1046 | 0.1046 | 3,120 | 1,836 |
| (4, 4) | arc | 32,640 | 0.0546 | 0.0546 | 0 | 192 |
| (8, 2) | arc | 2,016 | 0.0316 | 0.0316 | 0 | 56 |
| (9, 2) | arc | 3,240 | **0.1170** | 0.1170 | 0 | 216 |
| (6, 3) | class | 23,220 | 0.0112 | 0.0112 | 813 | 60 |
| (4, 4) | class | 32,640 | 0.0136 | 0.0136 | 0 | 48 |
| (8, 3) | class | 130,816 | 0.0121 | 0.0121 | 0 | 112 |
| (9, 3) | class | 265,356 | 0.0187 | 0.0187 | 0 | 216 |
| (22, 2) | class | 116,886 | 0.0062 | 0.0062 | 7,080 | 116 |
| (24, 2) | class | 165,600 | 0.0149 | 0.0149 | 5,859 | 736 |
| (30, 2) | class | 404,550 | 0.0112 | 0.0112 | 39,188 | 290 |

- **1,312,696 pairs (173,628 arc, 1,139,068 class), 0 failures in both readings.** Caps bind at up to 9.7 % of pairs ((30, 2), ω = 3)
  and never at prime powers.
- Mutants: C_a = 0 and C_b = 0 (other terms kept) fail nowhere: **no failing mutant of C_a or C_b is in reach**. The main term
  alone at γ\*N/(2√q) fails on arc counts at (15, 2) (4 pairs) and (9, 2) (40 pairs), so the counts do reach the order of the
  main term.

## 5. What Theorem M″ means inside the line

**What (M) was for** (as in my leg-15 and leg-16 reports, §4): (M) = (T′_carry), the bound |X||Y| ≤ C·b^(s+e/3) with an absolute
constant for (W\*) rectangles with both sides at least 2 that contain a carry (`W3/BRIEF-C4M.md` lines 21–22), the input of
Proposition T's trade-off in C4.5 (conditional on two [J] modelling assumptions). C4.10 settled (M) at e = 0 at every base;
the pinned parameters have e = L − 2s ∈ {0, 1}, so **e ≥ 2 never occurs at pinned parameters** and needs nothing.

**What now holds, if Theorem M″ stands** (with Theorem M′, C4.19): at e = 1, (M) with C = 1000 (for every (W\*) rectangle with
|Y| ≥ 2, any fibres) at
- every pinned prime base b ≥ 193 (Theorem M′), and
- every pinned base 172 ≤ b ≤ 10⁸ with at most two distinct prime factors (Theorem M″; the proved condition holds from 168,
  and 172 is the first such base with e = 1), and by the exact scan also at 153, 155, 162, 164, 166 ([C] only).
Up to 3000 that is 700 of the 756 composite pinned bases with ω ≤ 2 and e = 1 (by proof), plus the primes from 193.

**What is missing.**
- **Three or more distinct prime factors: 626 of the 1,382 composite pinned bases with e = 1 up to 3000** (by my count,
  §4), and a growing share beyond (most large integers have three or more prime factors); the one-class step fails there combinatorially, and data show rectangles where it
  fails (small X only).
- The bases with ω ≤ 2 below 172 (51 composite by both counts, the 5 above by scan only) and the 9 primes below 193.
- Composite b > 10⁸ with constant 1000 (Theorem M″ gives the constant K_b ≍ b^(1/6) there): **this is an infinite gap**,
  so along the composite pinned bases with ω ≤ 2 the statement is not uniform as b grows, which is the form C4.5's verdict
  needs. Along the primes (Theorem M′) it is uniform.
- **Nothing about conjecture 4 itself follows**: no file of the line derives a statement about conjecture 4 from (M); C4.5's
  verdict is conditional on two [J] assumptions and concerns one route to a conditional refutation.

## 6. My opinion

*My opinion.* Two targets, in this order.
- **A two-column bound |X| ≤ C·b^(1/3)·B at composite bases** (the analogue of the old |X| ≤ 30B). It would remove b ≤ 10⁸ from
  Theorem M″ and make the ω ≤ 2 family uniform as b grows, which matters more inside the line than the 626 bases with three
  primes, because C4.5's verdict is asymptotic in b. The obstacle is visible: S2″'s main term with q ≈ b/3 is ≈ √b·B, so one
  needs either a better count for pairs with gcd(3δ, bB) ≈ 3B (δ ≈ B/3: the t = 3 family, whose classes are ≈ 0.6·B by [M10]) or
  to use a third column (Lemma X3) in that case. A [C] census of the largest two-column classes at q ≲ b over composite b
  would show whether √b·B is ever approached.
- **Three prime factors**: an inverse statement for Y whose every pair has a large gcd_b(δ) but which is not one class —
  e.g. a bound |Y| ≤ C·(B/G)^(1−ε) from the covering lemma combined with Lemma X3 on a triple of Y within one E_p class.

## 7. What the record may state

- Theorem S2″ at every base, **with q = bB/gcd(3δ, bB)** (the stronger, true form; the printed q_rep = bB/(θ_b·gcd_b(δ)) is
  ≤ q, so the printed form is also true), constants 3.085γ\*_b, 24.36√g_b·b/(b − 1), 6.169b.
- Corollary I″ (ω(b) ≤ 2): a large X puts all columns in one class modulo an integer M | b^∞, M < B, with M ≥ B/(b·c″_b·L²),
  c″_b ≤ 1657.
- **The sentence:** *at every base b ≤ 10⁸ with at most two distinct prime factors and every block length s with
  b^s ≥ 8.9·10²¹·b^(19/3), every rectangle at e = 1 on which the cube window depends on the column alone ((W\*)) and which has
  at least two columns satisfies |X|·|Y| ≤ 1000·b^(s+1/3), whatever the fibres; in particular at every pinned base
  172 ≤ b ≤ 10⁸ with e = 1 and at most two distinct prime factors.*
- It must not state: the identity gcd(3δ, bB) = θ_b·gcd_b(δ) (false; "≤" is true); anything at bases with three or more
  distinct prime factors; anything for b > 10⁸ with constant 1000; anything for s below the threshold; "cannot be replaced
  by a condition in s" as a theorem; anything about conjecture 4.

## 7a. Corrections for the author, by section and line of `W3/C4-M17.md`

1. **§1, lines 42–43 (the false sentence).** Replace "As δ < B, v_p(δ) < v_p(B) for every p | b, so gcd(3δ, bB) = Π_{p|b}
   p^(v_p(3δ)) = θ_b·gcd_b(δ) exactly (no cap ever binds; …)" by: "gcd(3δ, bB) = Π_{p|b} p^(min(v_p(3δ), v_p(bB))) ≤ θ_b·gcd_b(δ),
   with equality when b is a prime power (δ < B forces v_p(δ) < v_p(B)); at bases with two or more prime factors a cap can
   bind (b = 6, δ = 32: 24 against 96)."
2. **§0 line 26, §1 line 52 (Theorem S2″), and §6 line 169 where S2″ is named for the record.** The q to name: **q = bB/gcd(3δ, bB)** (the true reduced denominator,
   as in line 41 and in the test `t17.c`). The printed q = bB/(θ_b·gcd_b(δ)) may stay only with the remark that it is ≤ the
   true q, so that form is weaker.
3. **§3 line 73 (Proposition I″).** Replace "θ_b·gcd_b(δ) = gcd(3δ, bB) ≥ G" by "**θ_b·gcd_b(δ) ≥ gcd(3δ, bB) ≥ G**"; line 74:
   "gcd(3δ, bB) = bB/q" with the true q.
4. **§3 lines 80–86 (Corollary I″).** No change of statement; add: "m_p is the uncapped least valuation; M | b^∞ and M < B,
   but M need not divide B; the proof uses θ_b·gcd_b(δ) ≥ G from item 3."
5. **§5 line 131 (Theorem L″).** "≥ 14 (c″ ≥ 21, b ≥ 4)": with c″ = 21 it is 13.93; write "≥ 13.9 ≥ 10" (or use c″ > 38: ≥ 18.7).
6. **§5 lines 149–151.** "cannot be replaced by one" is a remark about the argument (S2″'s one-pair bound grows like √b·B),
   not a [P] statement about rectangles: label it so.
7. **§1 line 53** (minor): γ\*₁₀ = 3.4939, not 3.4936 (not used in any bound).
8. **§6 line 173** (the record's sentence): the pinned-bases clause must carry b ≤ 10⁸ (see §7).

## 8. Not covered; slips; what runs

**Not covered.** No test of Corollary I″, Theorems L″, MR″ or M″ in their own range: m₀″ exceeds N_x in every reachable set
(e.g. (6, 3): m₀″ ≈ 3,050 > N_x = 1,080), so I tested the combinatorial core and the caps instead. I did not re-derive Lemma
PC0 or Proposition A2 (refereed in legs 14 and 15); I reread them for uses of a prime base only.

**Slips.** (0) Finishing, I read the clock twice (02:18:11, 02:18:33 UTC) in conditional calls that would look only if runB
was due; both found it not due and made no look. The second reading was one too many under the added rule.
(1) **I looked at runA early**: at 02:14:28 UTC against its due time of 02:16 (it had finished at 02:11:31). The
date was printed in the look itself, so I saw it only afterwards. (2) I read the clock twice inside writing calls
(02:13:49 and 02:14:00 UTC) to judge whether a look was due; there were no idle calls.

**What runs: nothing.**
- runA (bc, `thr`, `ex30`, seven `ycore` runs): started 02:11:30 UTC after a busy count of 0 in its own call; finished 02:11:31;
  looked at once (early, 02:14:28). Its PIDs are in `runA.pids`.
- runB (ten `s2b` arc runs, seven class runs): started 02:11:30 UTC; finished 02:12:11; looked at once, at 02:19:01.
- **Nothing runs:** at 02:19 UTC no PID in `runA.pids` or `runB.pids` was alive (checked after the look).
- Every program was started through `perl exec`, so the recorded PID is the program's own. Nothing was copied to the M4
  from outside the program directory; nothing was computed on ivory (python ran there only for text replacement in this
  report); nothing was written under /tmp or /dev/shm on ivory.
