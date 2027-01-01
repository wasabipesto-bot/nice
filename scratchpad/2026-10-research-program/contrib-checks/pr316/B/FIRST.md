# PR 316 (claim 315), referee B: FIRST.md (written before reading the contributed argument beyond its statements)

Sources read so far: `TRANSFER.md` §§1–3 (C4.37), the C4.37 entry, the assignment chain, issue 315, the printed
statements of the recorded objects (window, sample, empirical, meanShift, Regular, Small, poly, torus, curve,
probability/closeTo of C4.82, Scale/record_scale of C4.80), and the two statements `compare`, `translation` as the
assignment quotes them. Nothing of `NOTES.md` or the Lean proofs.

## 1. What the third paragraph of §3 states

Setting: I = [1/2, 3/4), grid t = (j + ξ)/N, R_* = b^r, β = R_*/N, z(t) = R_*P(t) mod 1, P = (t², t³). G(t) is any
complex test, |G| ≤ 1, depending only on the first r digits of t² and t³ in the two slots, i.e. on the pair
(⌊R_*t²⌋, ⌊R_*t³⌋) (this is the componentwise floor d(t); the record does not say "floor of R_*P" but "first r
digits", which is the same thing for t ∈ [1/2, 1) since t², t³ < 1). F is the convolution, ‖F‖∞ ≤ 2, ‖∇F‖∞ ≪ D.

Sentences and content:
1. H = ⌊b^(−γi)/β⌋ ≫ b^(4γi). (So Hβ ≤ b^(−γi), i.e. R_*·H/N ≤ b^(−γi).)
2. "Average the grid expression after translating j by h = 0, …, H − 1, with end loss O(H/N)." The sample
   translated is the grid sum E_t G(t)F(z(t)): each h replaces j by j + h (t by t + h/N); the end loss compares
   the window sum with the sum over the translated window; size O(H/N) (implicitly O(H/#W) with #W ≍ N/4),
   absolute constant.
3. "The test G is unchanged except at a set of probability O(b^(−γi)), because the change in R_*P(t) has each
   coordinate bounded by 4b^(−γi) and §2.4 applies." So G(t + h/N) = G(t) off the points where a coordinate of
   z(t) is within 4b^(−γi) of an integer (the coarse strip of §2.4, probability O(b^(−γi))); cost at such a point
   O(1) (|G|, |F| bounded). Constant: absolute times the constant of §2.4 (C4.82 gives 9π²).
4. "At endpoints one can extend the digit tests by their definitions over the slightly larger interval." The
   translated points t + h/N may lie beyond 3/4: G is evaluated there by its definition (digits of t², t³), no
   hypothesis on G outside I beyond |G| ≤ 1. (The record's G is "bounded by one" everywhere; Lean's `bounded`
   is at realized pairs only, hence a cap is needed in Lean.)
5. Taylor: z(t + h/N) = z(t) + hβP′(t) + O(R_*(H/N)²) mod 1; effect on F is O(D·b^(−2γi)/R_*)
   (= ‖∇F‖·R_*(H/N)² with H/N ≤ b^(−γi)/R_*). Implied constant: that of ‖∇F‖ ≪ D times the Taylor constant.
6. "Consequently it remains to bound E_t G(t)A(t, z(t)), A(t, z) = H^(−1)Σ_{h<H} F(z + hβP′(t))." Note: in the
   record's target G reads the ORIGINAL t, and A reads the original t in P′. So the record's statement is
   |E_t G F(z) − E_t G A(t, z)| ≪ H/N + b^(−γi) + D b^(−2γi)/R_*, all ≪ b^(−γi) (using H/N ≤ b^(−γi)/R_* and
   D/R_* ≤ 1). The "O" constants may depend on nothing (absolute) or on c, γ by §1 ("Constants may depend on
   c, γ"); asserted for b large.

## 2. My own derivation

Definitions: W = {j : t_j ∈ [1/2, 3/4)}, g_j = U(d(t_j))F(Z(t_j)), S1 = E_W g_j,
S2 = E_W U(d(t_j))·A(t_j, Z(t_j)), s = h/N, β = R/N.
(i) End loss. For each h ≥ 0: Σ_{j∈W} g_{j+h} − Σ_{j∈W} g_j = Σ_{(W+h)\W} g − Σ_{W\(W+h)} g; each set has
  min(h, #W) elements (W is an interval of integers), so |difference| ≤ 2·2·min(h, #W) ≤ 4h provided |g| ≤ 2 on
  W ∪ (W + h). Dividing by #W: 4h/#W; averaged over h < H: 2(H − 1)/#W ≤ 4H/#W (factor-2 room). Needs g bounded
  OUTSIDE W too (the translated points): |U| ≤ 1 at pairs reached only outside the window is NOT implied by
  "|U| ≤ 1 at realized pairs" — a cap (or extension) is needed. Empty window: both means 0 (Lean's /0).
(ii) Geometry. R·P(t+s) − R·P(t) = Rs(2t, 3t²) + (Rs², Rs²(3t + s)). Linear part = hβ(2t, 3t²) (sign +, order h
  to the first power). For 0 ≤ t ≤ 3/4, 0 ≤ s ≤ 1/4: remainders ≤ Rs² and ≤ (5/2)Rs², sum ≤ (7/2)Rs² ≤ 5Rs²;
  total move per coordinate ≤ Rs(2t + s) ≤ (7/4)Rs and ≤ Rs(3t² + 3ts + s²) ≤ (37/16)Rs, both ≤ 4ε when Rs ≤ ε
  (extreme at t = 3/4, s = 1/4 only for the bounds; 4 is loose: 37/16 suffices).
(iii) Floors. Both coordinates of R·P are increasing in t ≥ 0, so d(t+s) ≠ d(t) only if some coordinate of R·P
  crosses an integer in (RP(t), RP(t+s)], i.e. only if {R t^k} ≥ 1 − (move) > 1 − 4ε, in particular within 4ε of
  an integer (closed or open strip both fine here, since the move is < 4ε strictly when ε > 0... at Rs = ε the
  move is ≤ 37/16·ε < 4ε). A point with an integer coordinate ({·} = 0) does not change its floor under a move
  < 1. So the strip needed is one-sided and narrower (width 37/16·ε below integers) than the closed 4ε strip.
(iv) Cost per point. Off the strip: |U(d)|·|F(Z(t+s)) − F(Z(t) + hβP′)| ≤ 8πD·‖(Rs², Rs²(3t+s))‖₁ ≤ 8πD·5Rs² =
  40πDRs² ≤ 40πDR(H/N)² (Lipschitz applied to the UNWRAPPED points RP(t+s) and RP(t) + hβP′(t), equal mod 1 to
  the arguments by periodicity of F; no wrap problem). On the strip: |U(d′)F(·) − U(d)F(·)| ≤ 2 + 2 = 4, needs
  |U(d′)| ≤ 1 at the new pair (cap again when t + s ≥ 3/4).
(v) Total: |S1 − S2| ≤ 4H/#W (or 2(H−1)/#W) + 40πDR(H/N)² + 4p, p = share of W with a coordinate of Z within 4ε
  of ℤ. Record parameters: #W ≥ N/4 − 1 ≥ N/8, H/N ≤ ε/R ≤ ε/8 gives 4H/#W ≤ 32H/N ≤ 4ε/R·8... i.e. ≤ 32ε (with
  R ≥ 1) — so 32 needs only R ≥ 1; D ≤ R gives 40πDR(H/N)² ≤ 40π(DR)(ε/R)² ≤ 40πε²·(D/R) ≤ 40πε; p ≤ 9π²ε
  (coarse, C4.82) gives 36π²ε. Total (32 + 40π + 36π²)ε.
Hypotheses without which a step fails: |F| ≤ 2 (end loss and strip cost); F periodic (wrap); Lipschitz in ℓ¹
with 8πD (Taylor term); t ≥ 0 on the window (monotone floors; true on [1/2, 3/4)); s ≤ 1/4 and t + s ≤ 1
(remainder constant 5 and move ≤ 4ε); Rs ≤ ε; U bounded at every pair met (cap); N > 0; H > 0 (H = 0: A = 0 by
Lean's division, S2 = 0, bound 0 + 0 + 4p can fail).
Degenerate cases to test: ξ < 0 and ξ ≥ 1 (pure reindexing); a point exactly at distance 4ε (closed strip
needed? no — see (iii), but the statement uses the closed strip); integer coordinate; h = 0 (no cost) and
h = H − 1; #W = 1 (bound ≥ 4H ≥ 4 > trivial 4); H > #W (end loss > 4 ≥ trivial); wrap of either coordinate
(Z near 1 moving past 1, always a floor change); Rs = ε exactly.

## 3. Where I expect a formal statement to be weakest

- The cap: if `bounded` asks |U| ≤ 1 only at realized pairs, the shifted sum meets unrealized pairs (t ≥ 3/4); the
  statement must cap or extend, and the comparison must be unaffected on the sample (both sides read only W).
- Whether `digits` reads exactly (⌊Rt²⌋, ⌊Rt³⌋) and the strip event is the coarse event of C4.82 with the SAME
  scale (B = 1), width 4b^(−γi), closed, whole-sample denominator.
- Whether `translation` is asked at R = level b i c and D = cutoff, and whether D ≤ R and #W ≥ N/8 are derived
  or assumed; whether H·R/N ≤ b^(−γi) is a hypothesis (the record has H = ⌊b^(−γi)/β⌋, which meets it).
- What it is not: it is not (5), not the smoothing step, not a bound for E G·A; the multiplier reads the original
  floors on both sides (as the record's target does).
Refutation: any admissible (R, N, ξ, D, H, U, F) with |S1 − S2| > loss; mutants: strip term dropped, open strips,
multiplier reading one finer digit (a digit not fixed by the strip argument), H/N > 1/4, t up to 1, end loss
constant 2 with values bounded by 1... (each must fail, or be reported as room).
