# C4-M16-AUDIT: independent audit of Theorem S2′ and Theorem M′ of `W3/C4-M16.md`

Brief: `W3/BRIEF-C4M16-AUDIT.md` (read whole). Rules: `TOOLS/IVORY-RULES.md` (read whole). Files: `W3/c4m16-aud/`.

## State and next step

- (2026-12-25 23:59 UTC) Brief and rules read; definitions (`W3/C4-Q.md` §1, `W3/BRIEF-C4M.md` lines 10–40) read.
  Theorem S2′ attempted from its statement alone (§1) before the author's proof was read; then the chain line by line (§2).
- (2026-12-26 00:04:39 UTC) runA started on the M4 (`run.sh`: `thraud`, then `s2aud` parts G, B, A, one program at a
  time), shell PID 66626 (its children run one after another under it); due 00:10 UTC; finished 00:04:47 UTC.
- §0–§4 written before the referee's report, its files and the author's programs were opened; §5 at 00:06 UTC.
- **Done. Nothing to report first** (no gap, no counterexample). Nothing runs (checked 00:06:33 UTC).

## 0. Verdict

**PROVED.** Theorem S2′, Proposition I′, Corollary I′, Theorem L′, Theorem MR′, Theorem M′ and the statement on the
pinned prime bases from 193 on are proved as stated. No counterexample, no statement used outside its hypotheses,
no rounding in the unsafe direction that matters (one rounding note, N1 below, is harmless and needs no change).

Notes (none changes a statement):
- **N1** (§4, (U4)): "Kp^(1/3)B/(4(8p/3 + 2)) ≥ 68.18p^(−2/3)B" does not follow from the printed intermediate
  4(8p/3 + 2) ≤ 14.67p (that gives 68.166); it follows from the exact 4(8p/3 + 2) ≤ (44/3)p for p ≥ 2 (1000·3/44 =
  68.18), so it is right. In any case the needed thresholds have room.
- **N2** (Theorem L′): the additive 60 in (60 + 10.1p^(1/3))B uses |X| ≤ 30B for |Y| ≥ 2, i.e. the **old** Theorem S2
  (uniform form, `W3/C4-M11.md` §2, audited PROVED). The author does not say this; it is legitimate (the old theorem is
  still true), and it is the only place where the old S2 enters the new chain other than through what is replaced.
- **N3** (Theorem MR′): c_p enters the old proof only through P₀ = m²/(p·c_p·B) (Corollary I), in U, L, lo's entries
  3–6 and the cluster condition; A₀ only through lo's first entry and T₀. Both are replaced consistently.

**The one sentence the public record may state:** *at a prime base p, for every block length s with
p^s ≥ 53.27^14·p^(19/3) (53.27^14 < 1.49·10²⁴), every rectangle X × Y with |Y| ≥ 2 on which the cube window at e = 1
depends on the column alone ((W\*)) has |X|·|Y| ≤ 1000·p^(s+1/3), whatever the fibres; in particular this holds at
every pinned prime base p ≥ 193 with e = 1.* It must not state: anything for |Y| = 1 beyond the trivial bound
(p ≤ 31,600), anything at composite bases, anything at s below the threshold (163 and 173 are only [C]), that this is
(MF) without the words "two columns", or anything about conjecture 4.

## 1. Theorem S2′ from the statement (before reading the proof)

**Starting fact, from the window.** e = 1: U = pB, prefixes x ∈ I = [B, pB), N = (p − 1)B, b^L = pB². With
g_y(x) := (xB + y)³/(pB³), ⌊n³/(pB²)⌋ mod B = ⌊B·{g_y(x)}⌋, so W(x, y) = w iff {g_y(x)} ∈ [w/B, (w + 1)/B).
g_y′ − g_y = 3δx²/(pB) + 3δσx/(pB²) + (y′³ − y³)/(pB³) (the x³/p term cancels). If the windows at y and y′ are
constant (w, w′) on X, then g_y′(x) − g_y(x) ≡ (w′ − w)/B + (t′ − t) mod 1 with t, t′ ∈ [0, 1/B), so with
θ₀ := (w′ − w)/B − (y′³ − y³)/(pB³): ‖f(x) − θ₀‖ < 1/B, f = α₂x² + α₁x, α₂ = 3δ/(pB), α₁ = 3δσ/(pB²). No fibre is
used. Reduced denominator q = pB/gcd(3δ, pB): p^(s+1−v) for p ≠ 3, 3^(s−v) for p = 3 (v = v_p(δ) ≤ s − 1, as δ < B).

**My route** (it is the author's, step for step). Fejér: F_K ≥ 4K/π² on ‖θ‖ ≤ 1/(2K), K = ⌊B/2⌋, 1/B ≤ 1/(2K).
Trapezoid w = (1/R)·1_J ∗ 1_[0,R), J = [B − R + 1, pB − 1] (M = N + R − 1 integers): w = 1 on I, Σw = M,
|ŵ(ξ)| ≤ min(M, 1/(4R‖ξ‖²)). Then |X| ≤ (π²/(4K))(M + 2Σ_{h<K}(1 − h/K)|T_h|). Splitting x by residues mod q′
(the reduced denominator of hα₂) gives T_h = (1/q′)Σ_k ŵ(β + k/q′)G(a, −k; q′) with β = hα₁; |G| ≤ √(gcd(2, q′)q′);
the q′ points form a shifted grid, one within 1/(2q′) of 0 (bound M) and at most two at distance ≥ (j − 1/2)/q′ for each
j ≥ 1, total ≤ M + π²q′²/(4R). Sum over h by Lemma G and partial summation; h = 0 gives the 6.169p term, the q′² term
gives C_b√(pB) through q ≤ pB, R ≥ ρN. My own (first) bookkeeping had Σ(1 − h/K) over h < K as K − 1 instead of
(K − 1)/2 on the error term; the author's is right (smaller).

**Lemma G (mine).** q = p^t, H ≥ 1: √gcd(h, q) = 1 + Σ_{j=1}^{t}[p^j | h](p^(j/2) − p^((j−1)/2)), so
Σ_{h≤H} √gcd(h, q) ≤ H(1 + Σ_{j≥1} p^(−j)(p^(j/2) − p^((j−1)/2))) = H(1 + (1 − p^(−1/2))·p^(−1/2)/(1 − p^(−1/2))) =
(1 + p^(−1/2))H. At p = 2 the sum needed is Σ √(g′_h·gcd(h, q)), g′_h = gcd(2, q/gcd(h, q)); g′_h·gcd(h, q) ≤ gcd(2h, q)
(if q/gcd(h, q) is even then v₂(h) < t and gcd(2h, q) = 2gcd(h, q)), and gcd(2h, 2^t) = 2gcd(h, 2^(t−1)), so the sum is
≤ √2(1 + 2^(−1/2))H = (1 + √2)H. This is the form [M11] Lemma G states and the one Step 4 uses at p = 2.

## 2. The chain, line by line (verdicts)

| Statement | Verdict | Notes |
|---|---|---|
| S2′ setting and starting fact (§1 lines 47–50) | proved as stated | derived from the window myself (§1); q formula and v ≤ s − 1 right; K ≥ 2 as B ≥ 4 |
| S2′ Step 1 (weight) | proved as stated | w = 1 on I (x − i ∈ [B − R + 1, pB − 1] for x ∈ I, 0 ≤ i < R); W = M ≤ (1 + ρ)N since R ≤ ρN + 1; transform factorises; each geometric sum ≤ min(length, 1/(2‖ξ‖)) |
| S2′ Step 2 (count) | proved as stated | F_K ≥ 0 and w ≥ 1_I ⊇ X; T_(−h) = conj(T_h) |
| S2′ Step 3 (identity, Gauss sum, points) | proved as stated | a ≡ (h/g)a₀ prime to q′ = q/g; |G|² = Σ_t e((at² + kt)/q′)Σ_r e(2art/q′) (substitution r → r + t), inner sum q′ iff q′ | 2t, gcd(2, q′) such t; q′ = 1 (G = 1) and q′ = 2 (G ∈ {0, 2}) included; grid: a point d + k/q′ with j = min(k, q′ − k) is at distance ≥ j/q′ − |d| ≥ (j − 1/2)/q′, at most two per j; Σ 1/(j − 1/2)² = π²/2 |
| S2′ Step 4 (sum over h) | proved as stated | Lemma G as in §1 (p odd: gcd(h, q); p = 2: (1 + √2)H via gcd(2h, q)); Abel: Σ_{h<K}(1 − h/K)c_h = (1/K)Σ_{H<K}C(H) ≤ γ(K − 1)/2; Σ_{h<K}(1 − h/K) = (K − 1)/2 on the q′² term; q′ ≤ q ≤ pB; N/K ≤ 2(p − 1)B/(B − 1) ≤ 2p iff B ≥ p |
| S2′ constants (ρ = 1/4) | proved as stated | (π²/4)(5/4) = 3.08425, π⁴/4 = 24.3523, (π²/2)(5/4) = 6.16850, all rounded up; C_b(2) = 68.9005 ≤ 68.91, C_b(3) = 36.54, C_b(p ≥ 5) ≤ 30.45 |
| Proposition I′ | proved as stated | |X| ≥ m₀′ gives C_b√(pB) + 6.169p ≤ |X|/2; p ≠ 3: N/√q = ((p − 1)/p)B·p^(−(s−1−v)/2); p = 3: 2B·3^(−(s−v)/2), then ÷3. Values recomputed: c′₂ 55.470, c′₃ 126.29, c′₅ 51.029, c′₇ 53.107, c′₁₁ 53.294, c′₁₃ 52.926, limit 38.069; max over p ≠ 3 is p = 2 (over primes ≥ 5 it is p = 11, as c′ = 0.1954·c); c′ ≥ 38.0 since (1 + t)(1 − t²) > 1 for t = p^(−1/2) < 0.618 (p ≥ 3) and c′₂ > 38 |
| Corollary I′ | proved as stated | needs |Y| ≥ 2 (vacuous otherwise); p^μ ≥ p^(s−1)/(c′L²) |
| Theorem L′ | proved as stated | [M14] Theorem L with note: c enters through p^(μ+1) ≥ B/(c′L²) (first bullet) and ⌈2w′⌉ = 1 iff |X|⁴ ≥ 4c′²p³B³/3 (T₀′); |X| ≥ 10 from (4·38²·8/3)^(1/4) = 11.14; (12·55.48)^(1/3) = 8.731 = 6.93·2^(1/3); (12·53.3)^(1/3) = 8.616; (24·126.3)^(1/3) = 14.47 = 10.04·3^(1/3); so n ≤ 2 + 10.1p^(1/3)L. The 60 uses the old S2 (N2) |
| Theorem MR′ | proved as stated | P₀ = m²/(p·c′·B) from Corollary I′ (same form); U, L with 2592, 613,420 and c′; lo′, hi′ entries are the old ones with c′ (old audit's repairs carry over: the printed entries are implied); cluster condition K³ ≥ 10368c′ (10376·126.3 = 1.31·10⁶ ≤ 10⁹); n ≤ 1 trivial (m ≤ hi′ ≤ Kp^(1/3)B/393) |
| Theorem M′, (U1) | proved as stated | 2·68.91 + 2·6.169 = 150.16 ≤ 150.2, p ≤ √(pB) |
| (U2) | proved as stated | 126.3³ = 2.0147·10⁶ → 6.457p^(4/3); 157.68p² ≤ 150.2√(pB) iff B ≥ 1.1024p³; 140.39p^(7/6); (7.074·10¹⁷·126.3⁶/10²¹)^(1/5) = 77.91, (77.92/150.2)¹⁰ = 1.414·10⁻³; 12, 6.46p^(4/3), 140.4p^(7/6) ≤ 150.2p^(3/2) ≤ 150.2√(pB) (B ≥ p²) |
| (U3) | proved as stated | cap 2: 7.8930¹⁰ = 9.4·10⁸; cap 3: 55.424² = 3071.8; cap 4: 32.248⁶ = 1.13·10⁹; **cap 5: 150.2·354.6/1000 = 53.261, exponent 1/2 − 1/21 = 19/42, so B ≥ 53.261¹⁴p^(19/3)**; cap 6: 4(8p/3 + 2) ≤ 14.67p for p ≥ 2, 2.2034² = 4.855; cap 7: 166.96² = 27,876 |
| (U4) | proved as stated (N1) | (4·126.3²/3)^(1/4) = 12.076; 59.03² = 3484.5; 4.7474⁴ = 507.9; 68.18 by (44/3)p; 2.2030² = 4.853; 0.17718⁴ = 9.855·10⁻⁴ |
| Theorem M′, assembly | proved as stated | three ranges: m ≤ M_SX (SX: B ≥ 171p, K ≥ 11, s ≥ 1); M_SX < m < T₀′ ⇒ m ∈ [lo′, hi′] (lo′ ≤ 150.2√(pB) ≤ M_SX < m and m < T₀′ ≤ hi′; m ≥ 12 automatically); m ≥ T₀′: L′, (60 + 10.1p^(1/3))B ≤ 1000p^(1/3)B. Every condition implied by B ≥ 53.27¹⁴p^(19/3) for p ≥ 2 (the largest other one is 1.13·10⁹p³). p = 2, 3: only through γ₂, g₂, c′₃, all in the worst constants. m ≤ 11 and |Y| = 2 inside SX/MR′/L′. |Y| ≤ 1 excluded because S2′ (hence Corollary I′, MR′, L′) needs two columns and the only bound is m ≤ (p − 1)B |
| §4 s₀ table (proved column) | proved | s₀ = ⌈19/3 + 55.6552/ln p⌉: 87, 57 (56.994), 41, 35, 30, 29, 26, 22 (37), 19 (83, 101) recomputed |
| §5 pinned bases | proved as stated | L ≥ (p − 1)/5, s = (L − 1)/2 ≥ (p − 6)/10; both parts increasing; at 193: 18.7 − 6.3333 − 55.656/5.26269 = 1.79; the list below 193 with e = 1, s ≥ 2 (23, 43, 53, 73, 83, 103, 113, 163, 173) recomputed by hand from L = ⌊(p + 3)/5⌋; 163 (17.26 > 16) and 173 (17.13 > 17) fail the proved condition |

**Earlier proofs reread for the brief's question** (`W3/C4-M14.md` §3 read whole, `W3/C4-M15.md` read whole): Proposition I
uses S2 (second form) once, to give |X| ≤ 2·main term under |X| ≥ (π²/2)A₀; Corollary I only applies Proposition I;
Theorem L uses Corollary I (c_p), T₀ (A₀, c_p) and |X| ≤ 30B (N2); Theorem MR uses Corollary I (c_p, A₀ through its
hypothesis), lo's first entry, T₀ in hi. No logarithm and no A₀ enters elsewhere. So the new chain replaces exactly
what is needed.

## 3. Tests [C] (own programs `W3/c4m16-aud/s2aud.c`, `thraud.c`, `run.sh`, run on the M4)

runA (00:04:39 → done.marker 00:04:47 UTC), outputs copied into `W3/c4m16-aud/` (`thr.out`, `G.out`, `B.out`, `A.out`).
- **Part B, S2′ at every column pair** (exact integer windows from the pinned definition, largest joint class at each pair
  y < y′ against S2′ with the q of that pair), 15 sets: (2, 4), (2, 5), (2, 6), (2, 8), (2, 9), (3, 3), (3, 4), (3, 5), (5, 2),
  (5, 3), (7, 2), (7, 3), (11, 2), (13, 2), (17, 2); exhaustive over pairs, 330,033 pairs. **0 failures** of S2′ and of the
  unrounded Step-4 form. Largest class/S2′ 0.0236 at (7, 2) (y′ = 4, class 15, q = 343), 0.0228 at (3, 5); largest
  class/Step-4 form 0.051 at (3, 5). Mutant N/(2√q) exceeded at 13 of 15 sets (not (3, 4), (17, 2)): the counts reach the
  order N/√q.
- **Part A, Steps 1–3 at pairs (y₀, y₀ + δ), y₀ ∈ {0, 1}, every δ, every 1 ≤ h < K**, at (2, 4), (2, 5), (2, 6), (3, 3), (3, 4),
  (5, 2), (7, 2): 14,508 (δ, h) cases, 210 with q′ = 1 and 96 with q′ = 2. Phases reduced exactly in integers before the
  trigonometric call. w = 1 on I and Σw = W checked. Identity of Step 3: largest |difference| 1.4·10⁻¹³ (4·10⁻¹⁶ of W);
  |G| ≤ √(gcd(2, q′)q′): 0 failures, equality attained; per-h bound: 0 failures, largest ratio 0.9997 at (3, 4);
  **Step 2 with the exact T_h** (|class at the pair| ≤ (π²/(4K))(W + 2Σ(1 − h/K)|T_h|)): 0 failures, largest ratio 0.33.
- **Part G, Lemma G** (Σ_{h≤H} c_h ≤ γ_pH, c_h as in Step 4) for p ≤ 13, q = p^t ≤ 5·10⁶, every H ≤ 2·10⁵: 0 failures,
  largest ratio 0.9992.
- **thraud**: the exact conditions (SX's printed caps, MR′'s lo′, hi′ with per-p c′_p and m₀′, T₀′, B ≥ 171p,
  K³ ≥ 10376c′_p, L′'s final inequality), in logarithms, no tolerance, every prime p ≤ 101, s ln p ≤ 5000; and the proved
  condition. In every p the covered s form **one interval reaching the scan end**, and **no s satisfies the proved
  condition without being covered**. Pinned prime bases b ≤ 3000 with e = 1, s ≥ 2: 108; proved condition at 99,
  exactly b ≥ 193 (margin 2.09 at 193); exact conditions at 101 (also 163, 173; margins −1.26, −0.13).

## 4. My table against the author's

Exact scan, least covered s (mine = author's at every p ≤ 101): 85 (2), 48 (3), 34 (5), 28 (7), 24 (11), 23 (13), 21 (17, 19),
20 (23), 19 (29, 31), 18 (37–43), 17 (47–61), 16 (67–101). Proved s₀: 87, 57, 41, 35, 30, 29, 26, 26, 25, 23, 23, 22, 22, 22, 21,
21, 20, 20, 20, 20, 20, 20, 19, 19, 19, 19 — the author's column exactly. Pinned: 99 proved (b ≥ 193), 101 by the scan, the
same nine bases not covered. The scan ends differ by one (7213 against 7212 at p = 2; I stop at s ln p ≤ 5000, the author
at ln(pB) = 5000); immaterial, since beyond the scan the proved condition covers every s.

## 5. Comparison (written after §0–§4; referee report and author's outputs opened only now, 00:06 UTC)

**Referee** (`W3/C4-M16-REFEREE.md`, read whole at 00:06 UTC; its §1 verdict table, §3 tests, slips and "what runs" were
still placeholders then): every verdict agrees with mine (S2′ and M′ proved as stated; the earlier proofs use S2 only
through the replaced quantities and through |X| ≤ 30B, which stands — my N2, N3). **One difference of wording:** the
referee calls "≥ 68.18p^(−2/3)B" in (U4) a rounding the unsafe way (1000/14.67 = 68.166); I find 68.18 correct through
the exact 4(8p/3 + 2) ≤ (44/3)p (1000·3/44 = 68.18). Both of us find it harmless. The referee also notes that "with at
least two columns" is no restriction against (MF) (which assumes |Y| ≥ 2); I agree, and my sentence keeps the clause
only to be explicit.

**Author's outputs** (`W3/c4m16/thr16.out`, `runA.log` read; the programs `s2p16.c`, `thr16.c` not read): the exact-scan
intervals and the pinned list agree with mine at every p and b (scan ends differ by one, as said in §4). Two small
remarks: the author's §4 table prints "29, 31 … ≥ 1455" where p = 29 ends at 1483 (both scan ends, immaterial); and the
author's identity test reached only 1.2·10⁻⁸ at (7, 2) because the phases were not reduced before the trigonometric
call — with exact integer reduction the identity holds to 1.4·10⁻¹³ (§3), so that limit was the program's, as the author
said.

## 6. Coverage; slips; what runs

**Coverage.** `W3/BRIEF-C4M16-AUDIT.md`, `TOOLS/IVORY-RULES.md`, `W3/C4-M16.md`, `W3/C4-M15.md`, `W3/C4-M16-REFEREE.md`
(after §0–§4): read whole. `W3/C4-Q.md`: §1 only (lines 91–121). `W3/BRIEF-C4M.md`: read whole. `W3/C4-M11.md`: §2 only
(lines 54–128). `W3/C4-M14.md`: §3 only (lines 156–237). `W3/C4-M15-AUDIT.md`: lines 1–155 (§0–§2). Author's
`W3/c4m16/thr16.out` and `runA.log`: read after §0–§4; the author's programs and the referee's files `W3/c4m16-ref/`: not
read. Lemma X3, Proposition A2, Corollaries PC/PC′ and Theorem SX's proof: not redone (audited earlier); SX's statement
and caps as printed are used.

**Slips.** (1) My first sketch of Step 4 summed Σ_{h<K}(1 − h/K) on the error term as K − 1 instead of (K − 1)/2 (only
a larger constant; the author's is right). (2) A first draft of this report's head carried a stray date fragment;
rewritten before anything else was added. (3) The pair count in §3 was first written as 328,233; corrected to 330,033
from the outputs.

**What runs.** Nothing: runA (shell PID 66626 on the M4, children sequential) ended at 00:04:47 UTC (done.marker);
checked at 00:06:33 UTC on the M4 and on ivory, nothing of mine is running. Nothing ran on ivory beyond file handling and
ssh.
