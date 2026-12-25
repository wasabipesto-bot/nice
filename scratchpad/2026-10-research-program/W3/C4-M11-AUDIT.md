# C4-M11-AUDIT: independent audit of Theorem S2 of `W3/C4-M11.md` (two columns at a prime base, e = 1)

Brief: `W3/BRIEF-C4M11-AUDIT.md` (read whole). Rules: `TOOLS/IVORY-RULES.md` (read whole). Files: `W3/c4m11-aud/`.

## State and next step

- (2026-12-25 15:51 UTC) Step 1 derived from the definitions before reading the author's Step 1 (§1); verdicts §2
  written before the referee's report was opened; runA started on the M4 at 15:51:52 UTC (PID 57631).
- Verdict, see §0. Comparison with the referee: §4 (written after §0–§3).

## 0. Verdict

**PROVED (as stated).** Every step of Theorem S2 (Steps 1–4, the first form, the second form and the three uniform
cases ≤ 30·b^s) follows from the pinned definitions; I followed each line myself. No gap, no statement used outside
its hypotheses, no counterexample. One citation slip in the report (not a gap): Step 1 and §0 cite "Lemma 2C of
[M9]", but Lemma 2C is in `W3/C4-M8.md` §5 (line 188); [M9] has no Lemma 2C. The statement used is the one there,
and it also follows directly from the window (my §1).

The public record may state: *at a prime base p with s ≥ 2 and e = 1, every rectangle X × Y on which the cube window
depends on the column alone ((W\*)), and which has at least two columns, has |X| ≤ 30·p^s.* It must not state that
this bounds |X|·|Y|, that it settles (M) or (MF), or anything about conjecture 4, composite bases, or s = 1.

## 1. Step 1 from the definitions (mine, written before reading the report's Step 1)

Setting (BRIEF-C4M lines 18–20, C4-Q §1): b = p, B = p^s, U = pB, N = BU = pB², valid prefixes x ∈ [U/b, U) =
[B, pB), exactly N_x = (p − 1)B of them; y ∈ [0, B), n = xB + y, window w(x, y) = ⌊(T + y³/B)/U⌋ mod B = ⌊n³/N⌋ mod B.
Put Z_y(x) = n³ mod BN; then w = ⌊Z_y/N⌋, so w(x, y) = v ⇔ Z_y(x) ∈ [vN, (v + 1)N).

Two columns y < y′ of a (W\*) rectangle, δ = y′ − y, σ = y + y′, windows v (column y), v′ (column y′), c = v′ − v.
For every x ∈ X: Z_{y′}(x) − Z_y(x) ∈ [cN − N + 1, cN + N − 1] (integers), and Z_{y′} − Z_y ≡ n′³ − n³ (mod BN) with
n′³ − n³ = 3δn² + 3δ²n + δ³ = **3δB²x² + 3δBσx + (y′³ − y³)**. Hence, with the integer
D(x) := (Z_{y′}(x) − y′³ − Z_y(x) + y³)/B (both summands integers since B | Z_y − y³):

**(Step 1)** for every x ∈ X: D(x) ≡ g(x) := 3δx(Bx + σ) = 3δBx² + 3δσx (mod N), and
−N < B·D(x) + (y′³ − y³) − cN < N, i.e. D(x) lies in the OPEN interval of length 2U centred at
(cN − (y′³ − y³))/B (as integers: the closed range |B·D + y′³ − y³ − cN| ≤ N − 1).
Equivalently, the phase f(x) = g(x)/N = (3δ/(pB))x² + (3δσ/(pB²))x satisfies ‖f(x) − θ₀‖ < 1/B for one θ₀ (fixed by
v, v′, y, y′), an open arc of length 2/B; the modulus is N = pB² for g, the arc half-length U = pB. The range: all
x ∈ X ⊆ [B, pB), N_x = (p − 1)B values. Nothing about fibres is used.

**Comparison.** The report's Step 1 (C4-M11 lines 59–65) and Lemma 2C (C4-M8 lines 188–194): same polynomial
3δx(Bx + σ), same modulus N, same open interval of length 2U, same range [B, pB), same q = pB/gcd(3δ, pB). No
difference. (Lemma 2C's H_y is (Z_y − y³)/B, Lemma 0 of C4-M.md, the same as mine.) Only the citation [M9] is wrong.

## 2. The remaining steps, line by line

| Statement (C4-M11 §2) | Verdict |
|---|---|
| Step 1: phase, ‖f(x) − θ₀‖ < 1/B; q = pB/gcd(3δ, pB); q = p^(s+1−v) ≥ p² (p ≠ 3), 3^(s−v) ≥ 3 (p = 3) | proved as stated |
| Step 2: Fejér identity, F_K ≥ 0, F_K ≥ 4K/π² on ‖θ‖ ≤ 1/(2K); K = ⌊B/2⌋ ≥ 2; majorant inequality | proved as stated |
| Step 3 (i): differencing identity, J_d of N_x − d integers, |S_h|² ≤ N_x + 2Σ_{d=1}^{N_x−1}|…| | proved as stated |
| Step 3 (ii): geometric sum ≤ min(|J|, 1/(2‖θ‖)); reduced denominator q′_h = q/gcd(2h, q) | proved as stated |
| Step 3 (iii) Lemma Q (incl. q′ = 1, 2; block count; residue sum) | proved as stated |
| Step 3 (iv) Lemma W2: |S_h|² ≤ 2N_x²/q′_h + N_x(9 + 6 ln pB) | proved as stated |
| Step 4 Lemma G (p odd; p = 2) | proved as stated |
| Theorem S2, first form; second form | proved as stated |
| Uniform cases: 26.24·B (p = 2), 29.23·B (p = 3), 26.21·B (p ≥ 5); monotonicity | proved as stated |
| Corollary S2p | proved as stated (restates S2) |

Details of what I checked:
- **Step 2.** |Σ_{j<K} e(jθ)|² = Σ_{|h|<K}(K − |h|)e(hθ) gives the identity. For 0 < |θ| ≤ 1/(2K), |θ| ≤ 1/2:
  sin(πK|θ|) ≥ 2K|θ| (πK|θ| ≤ π/2) and sin π|θ| ≤ π|θ|; at |θ| = 1/(2K) exactly the bound still holds. The arc of
  Step 1 has ‖·‖ < 1/B and 2K ≤ B for B even and odd, so 1/B ≤ 1/(2K): the strict arc is inside the closed range of the
  lower bound. B ≥ p² ≥ 4 gives K ≥ 2. X ⊆ I and F_K ≥ 0 allow summing over all of I. The real sum is bounded by
  N_x + 2Σ(1 − h/K)|S_h| ≤ N_x + 2Σ|S_h|.
- **Step 3.** f(x + d) − f(x) = α₂(2dx + d²) + α₁d: slope 2α₂d, α₁ gone. d = 0 gives N_x, ±d conjugate. With
  α₂ = a/q, gcd(a, q) = 1: gcd(2ha, q) = gcd(2h, q), so 2ha/q = a′/q′ with q′ = q/gcd(2h, q), gcd(a′, q′) = 1 — yes,
  lowest terms. Lemma Q: in a block of ≤ q′ consecutive d the residues da′ mod q′ are distinct; residue 0 costs ≤ N_x;
  Σ_{r=1}^{q′−1} q′/(2 min(r, q′ − r)) ≤ q′·H_{⌊q′/2⌋} ≤ q′(1 + ln q′); q′ = 1: one residue, (M + 1)(N_x + 1) ≥ M·N_x
  covers the trivial sum; q′ = 2: 1 ≤ 2(1 + ln 2). (iv): the algebra gives 2N_x²/q′ + N_x(5 + 2λ) + 2q′(1 + λ) exactly;
  q′ ≤ q ≤ pB ≤ 2N_x (N_x = (p − 1)B ≥ pB/2) and λ = ln q′ ≤ ln pB.
- **Step 4.** √(p^min(v,m)) = 1 + Σ_{j=1}^{m}[p^j | h](p^(j/2) − p^((j−1)/2)); Σ_j p^(−j)(p^(j/2) − p^((j−1)/2)) =
  (1 − p^(−1/2))Σ_j p^(−j/2) = p^(−1/2). For p odd gcd(2h, q) = gcd(h, q) as q is odd (p = 3 included: q = 3^(s−v)). For
  p = 2: gcd(2h, 2^m) ≤ 2gcd(h, 2^m) and the same telescoping at p = 2: γ₂ = √2(1 + 2^(−1/2)) = 1 + √2.
- **Assembly.** √(A + E) ≤ √A + √E; Σ_{h=1}^{K−1} q′_h^(−1/2) = q^(−1/2)Σ√gcd(2h, q) ≤ γ_p(K − 1)/√q (H = K − 1 ≥ 1).
- **Uniform cases.** N_x/K ≤ 2(p − 1)B/(B − 1), decreasing in B, ≤ 2p²/(p + 1) at B = p², ≤ 2B/(p + 1). Main term:
  q ≥ p² (p ≠ 3) gives (p − 1)B/p; p = 2: √2(1 + √2) = 3.4142; p ≥ 5: 2√2(1 + 5^(−1/2)) = 4.0933 (uses (p − 1)/p < 1
  and γ_p decreasing); p = 3, q ≥ 3: 2√2(1 + 3^(−1/2))·2/√3 = 5.1516. Error: 2√(p^(1−s)(9 + 6(s + 1)ln p))·B; the ratio
  s → s + 1 is (1/p)(1 + 6 ln p/(9 + 6(s + 1)ln p)) ≤ (1/p)(1 + 1/(s + 1)) < 1; at s = 2, (9 + 18 ln p)/p is decreasing
  for p ≥ 2 (9 − 18 ln p < 0); values 6.554 (2, 2), 6.194 (3, 2). Sums ×π²/4: 10.636 → 26.24; 11.846 → 29.23;
  10.621 → 26.21. All ≤ 30. p = 3 is the tightest case (29.23).
- **Smallest set** p = 2, s = 2: B = 4, K = 2, only h = 1, q ∈ {8, 4, 8} for δ = 1, 2, 3; every step applies.

## 3. Tests [C] (own program `c4m11-aud/aud.c`, from the definitions of BRIEF-C4M lines 18–20; run on the M4)

runA, 15:51:52 → 15:52:44 UTC (marker `runA.done`), one process at nice 19; outputs `c4m11-aud/out_p*_s*.txt`.
Exhaustive over every pair y < y′ of [0, B) and every valid x ∈ [B, pB) in 24 sets: p = 2 (s = 2 … 10),
p = 3 (s = 2 … 6), p = 5 (s = 2, 3, 4), p = 7 (s = 2, 3), p = 11, 13, 17, 19, 23 (s = 2); up to 523,776 pairs per set.
- **Theorem S2 directly** (exact integers, __int128): M₂(y, y′) = max over window pairs (v, v′) of #{x : w(x, y) = v,
  w(x, y′) = v′} = the largest X of a (W\*) rectangle with columns {y, y′}. **0 failures** of M₂ ≤ first form, of
  first form ≤ second form, and of second form ≤ 30·B, in every set. Largest M₂/first form: 0.0252 (p = 2, s = 2).
  Largest second form/(30B): 0.881 (p = 3, s = 2) — the tightest uniform case is p = 3, as the proof says.
  Largest M₂: 0.125·B (p = 2, s ≥ 5), 0.222·B (p = 3, s ≥ 3), 0.333·B (p = 3, s = 2), 0.306·B (p = 7, s = 2),
  0.24·B (p = 5, s = 2); at p = 2, 3 the maximum sits at v = v_p(δ) = s − 1 (δ = B/2, resp. B/3 at y = 0).
- **Step 1, every (x, pair)** in every set: D(x) ≡ 3δx(Bx + σ) (mod N): 0 failures; the open arc
  −N < B·D + y′³ − y³ − (v′ − v)N < N: 0 failures; its integer closed form |·| ≤ N − 1: 0 failures. Mutation (half
  length N − B instead of N): violated in every set (1 to 3,930 cases), so the test sees the arc's length.
- **Lemmas W2 and G** (12 smaller sets, p = 2 s ≤ 6, p = 3 s ≤ 4, p = 5 s ≤ 3, p = 7, 11 s = 2; every δ, every σ ≡ δ
  mod 2 in [δ, 2B − δ), every 1 ≤ h < K; S_h in double precision with the phase reduced exactly mod N): W2 0 failures
  in up to 472,750 cases, largest |S_h|²/bound 0.477; mutant |S_h|² ≤ N_x²/q′ + N_x violated in 9 of 12 sets (not at
  p = 2 s ≤ 3, p = 3 s = 2, where N_x is tiny). Lemma G for every H < B, every δ: 0 failures; mutant γ = 1 violated in
  every set.

## 4. Comparison with the referee (written after §0–§3)

`W3/C4-M11-REFEREE.md` read whole after §0–§3 and runA were done (its files `W3/c4m11-ref/` listed by name, not read).
- **No difference in any verdict.** Same Step 1 (the referee's integer form, 2pB − 1 residues, is my |·| ≤ N − 1 divided
  by B), same constants 26.24 / 29.23 / 26.21, same reading of Lemma Q at q′ = 1, 2.
- **One thing the referee did not mention:** the report's citation "Lemma 2C of [M9]" (§0 item 1, Step 1) should be
  [M8] (`W3/C4-M8.md` §5); the referee cites it correctly as [M8] without noting the author's slip. Not a gap.
- **Tests.** The referee tested against S₂ (the arc count, an upper bound for |X|) and listed the true largest class;
  I tested the true largest class M₂ directly against both forms. My largest M₂ per set equals the referee's "true
  largest two-column |X|" in all 23 common sets; I add p = 2, s = 10 (0.125·B). My mutation test is on Step 1's arc
  (half length N − B), the referee's on the spread (U − 1); both fail as they should.

## 5. Coverage; slips; what runs

**Coverage.**
- `W3/BRIEF-C4M11-AUDIT.md`, `TOOLS/IVORY-RULES.md`, `W3/C4-M11.md`, `W3/C4-M11-REFEREE.md`: read whole (the referee's
  report after my verdicts).
- `W3/C4-Q.md`: §1 read (lines 91–121); rest not read. `W3/BRIEF-C4M.md`: read whole (81 lines).
- `W3/C4-M.md`: read in part (grep for H_y and the lift; Lemma 0, lines 74–80). `W3/C4-M8.md`: read in part (§5,
  lines 180–204, Lemma 2C). `W3/C4-M9.md`: only grepped for "Lemma 2C" (none found).
- `W3/c4m11-ref/`: directory listed, no file read. `W3/c4m11/` (author's code): not read.
- Out of scope and not audited: Corollary MF-NF, §3 (Lemma V, Proposition U), composite bases.

**Slips.** (1) At 15:52:09 UTC I looked at the M4 folder 17 s after the start, before writing a due time; the run
had not finished; my next look (15:52:47) found it done. (2) A first copy of the outputs back to ivory failed on a
quoting error (brace pattern); redone with tar. Nothing computed on ivory; only `aud.c` and `run.sh` copied to the M4.

**What runs.** Nothing. runA (driver PID 57631, its `aud` children sequential) finished at 15:52:44 UTC
(`runA.done`); `ps -p 57631` at 15:53 UTC found nothing.
