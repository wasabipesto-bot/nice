# Brief for the referee of `W3/C4-M17.md` (conjecture 4, e = 1, COMPOSITE bases: Theorem S2″, the two-column bound at every base; Corollary I″, one class modulo M at bases with at most two prime factors; Theorems L″ and MR″; Theorem M″: the size bound with constant 1000 for long blocks at bases with at most two prime factors up to 10⁸; what is proved with three prime factors)

Written by the director, 2026-12-26. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
**Your report: `W3/C4-M17-REFEREE.md`; your files: `W3/c4m17-ref/`** (names fixed). You edit nothing else. Rules,
coverage statement and hand-back exactly as in `W3/BRIEF-C4M16-REF.md` and `W3/BRIEF-C4M15-REF.md` (M4 folder
`~/claude/w3-c4m-ref/`, at most two processes of yours, the busy count read first in a call of its own and no
start at five or more; the PIDs of the programs themselves recorded at the start; no computation on ivory;
nothing under `/tmp` or `/dev/shm` on ivory; runs detached with a marker and a due time; one look when due and
NOT before; keep the runs to minutes; nothing copied to the M4 from outside the program directory; every tool
call under ten minutes with an explicit timeout).

**One rule is added, and it binds: no passing of time with clock readings or idle commands.** Your last session
read the clock 79 times on ivory while it waited for due times. If a run is not due, write; if nothing is left
to write, hand back with the marker and the due time. Seven other readers share the M4 today: keep every run
small.

For your information: leg 16 is public as entry C4.19, with your report and the audit (PROVED, no repair). This
leg follows your §6 opinion. The brief of the leg is `W3/BRIEF-C4M17.md` (you may read it; its sketch, the graph
lemma included, is mine and was unchecked when I wrote it). **If Theorem M″ stands, the size bound holds at most
pinned bases with e = 1 that have at most two prime factors: read every step as if it were wrong.** An
independent audit runs beside you; do not look for its report before yours is written.

## What is claimed (the report is the authority; read it whole)

- **[P] Theorem S2″:** every base b ≥ 2, s ≥ 2, two columns of a (W\*) rectangle at difference δ:
  |X| ≤ 3.085·γ\*_b·N_x/√q + 24.36·√g_b·(b/(b − 1))·√(bB) + 6.169·b, with q = bB/(θ_b·gcd_b(δ)),
  γ\*_b = (√2 if b even)·Π_{p | b}(1 + p^(−1/2)), θ_b = 3 if 3 | b and 1 otherwise, gcd_b(δ) = Π_{p | b} p^(v_p(δ)).
- **[P] Corollary I″ (at most two distinct prime factors):** |X| ≥ m₀″ puts all columns of Y in one class
  modulo a divisor M of a power of b with M ≥ B/(b·c″_b·L²), c″_b ≤ 1657. It uses a graph lemma: two complete
  multipartite graphs on one vertex set, each with at least two parts, share an edge.
- **[P] Theorems L″ and MR″:** |Y| ≤ 2 + 27.1·b^(1/3)·B/|X| for |X| ≥ T₀″; the middle range with a general modulus.
- **[P] Theorem M″:** at most two distinct prime factors, b ≤ 10⁸, s ≥ 2, K = 1000, b^s ≥ 36.95¹⁴·b^(19/3)
  (36.95¹⁴ ≤ 8.9·10²¹): every (W\*) rectangle at e = 1 with |Y| ≥ 2 has |X||Y| ≤ 1000·b^(s+1/3). The bound b ≤ 10⁸
  is said to enter only in the top range; without it the constant is said to be
  max(1000, 40.72·b^(1/6) + 104.4·b^(−1/3) + 27.1).
- **[P] The pinned bases:** every pinned base b ≥ 168 with e = 1 and at most two distinct prime factors meets
  the condition; up to 3000, 700 of the 756 such composite bases by proof (exactly those from 172 on), 705 by scan.
- **[P]/[C] Three or more prime factors:** one class modulo one large M is not forced; proved only: at least
  |Y|^(1/ω) of the columns lie in one class modulo (G/θ)^(1/ω). Closed rectangles at (30, 2) with columns 4, 548, 629
  (pairwise gcds 32, 625, 81, overall gcd 1), all with |X| ≤ 8.
- **[C]:** S2″ at 563,553 column pairs of 21 sets, 0 failures, largest ratio 0.0181; the core of the graph lemma
  on 29.0 million closed rectangles of 13 sets with at most two prime factors, 0 exceptions; mutants.

## What you do

1. **Every [P] statement, step by step**, with verdict and the sentence the record may state. Attend to:
   - **The identity gcd(3δ, bB) = θ_b·gcd_b(δ)** ("as δ < B, v_p(δ) < v_p(B) for every p | b: no cap ever binds",
     §1). I believe this sentence is FALSE at composite bases: b = 6, s = 2, B = 36, δ = 32 has
     gcd(96, 216) = 24, not 96; the report's own columns 4 and 548 at (30, 2) differ by 2⁵·17 against
     v₂(900) = 2. Decide it. Then follow BOTH quantities through the leg: the true q = bB/gcd(3δ, bB) (what the
     Gauss-sum argument gives) and the report's q. Theorem S2″ with the report's smaller q would still be
     true, only weaker: is that so, and which q do the tests use? **Corollary I″ is the place where it
     matters:** a large X bounds the TRUE gcd(3δ, bB) from below, which caps each valuation at v_p(bB); the
     modulus M of the conclusion: is it built from capped or uncapped least valuations, does the graph
     lemma's pair give M ≥ the bound in either reading, is M a divisor of B, of bB, or only of a power of
     b, and which of these do Corollary PC′, Lemma X3 and Theorems L″ and MR″ need of M?
   - **Theorem S2″:** steps 1 to 3 of Theorem S2′ at every base (reread them for any use of primality: the
     starting fact from Lemma 1(b) of leg 13, the Gauss sum for a general modulus q′, gcd(a, q′) = 1); step 4:
     Σ_{h≤H} √gcd(h, q) ≤ H·Π_{p | q}(1 + p^(−1/2)) (your own argument; check the author's use), the factor g′_h
     for even q, the constants 45.94 and 3.8082 and every rounding.
   - **Corollary I″:** the graph lemma, proved by you; the classes "modulo p^(m_p + 1)" when m_p is at its cap or
     when all pairs have the same valuation; exactly two prime factors and prime powers (one factor); the
     factor 3 when 3 | b and when not; c″_b ≤ 1657 recomputed; the threshold m₀″.
   - **Theorems L″ and MR″:** every earlier proof that is reused (Lemma X3, Theorem L of leg 14, Lemma PC0,
     Corollaries PC and PC′, Theorem MR of leg 15, their leg-16 forms): reread each for a use of the prime
     base (not only of a prime-power modulus): p ∤ something, a field argument, a valuation of B, the count
     of residues. Say for each: base-free as written, base-free after the change the author gives, or not.
   - **Theorem M″:** each inequality recomputed with bc on the M4 (input from a file); the three ranges of
     |X| cover every rectangle with |Y| ≥ 2; where b ≤ 10⁸ enters and whether the old bound |X| ≤ 30B (or what
     replaces it at a composite base) is proved there; the constant without it; the hypotheses of Theorem SX
     at composite b; 36.95 and 8.9·10²¹ and their rounding; prime powers b = p^a (4, 8, 9, 16, 25, 27).
   - **The pinned list:** the inequality for the pinned s for EVERY b ≥ 168 with e = 1 and at most two prime
     factors (and b ≤ 10⁸: the statement must carry it), by proof, and the list to 3000 by your own program.
   - **Three prime factors:** the weaker statement's proof; the example at (30, 2) from the definition.
2. **Your own programs:** (a) S2″ at every column pair of composite sets of your choice, with the TRUE q and
   with the report's q, the count from the definition of the window; a mutant; (b) for closed rectangles at
   sets with two prime factors: the least valuations, capped and uncapped, and the conclusion of
   Corollary I″ wherever its hypothesis holds (say plainly if it never holds in reach); pairs where a cap
   binds (count them); (c) your own scan of the conditions of Theorem M″ and the pinned list to 3000 against
   the author's table.
3. **What Theorem M″ means inside the line** (as in your last §4): what now holds at which pinned bases with
   e = 1, what is missing (three or more prime factors: 626 pinned bases up to 3000; the bases below 168;
   e ≥ 2), and that nothing about conjecture 4 follows.
4. **Your opinion, labelled:** the next statement to aim at.

**A failing step, a counterexample on exact data, or a disagreement with the table: report it first.**
