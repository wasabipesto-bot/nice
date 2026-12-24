# Notes of builder 3 (count), round 12

State (10:12 UTC): L20 DONE; L16 NOT DONE (frozen `count2` is false at P = 1; `count2'` proved). Working on L18
(K3 `mass2`). Nothing of mine runs.

## L16 (K1 `count2`) — NOT DONE: the frozen statement is false; `count2'` proved (10:05 to 10:10 UTC)

- **Primed statement `count2'`**: the frozen statement with one more hypothesis `(hBq : 0 ≤ Bq)` after `h8`.
  **Reason**: at `P = 1` every `a₀` is divisible by `P`, so `h8` is vacuous and `Bq` is arbitrary; with
  `P = H₀ = S = R = 1` (all hypotheses hold, `s = 1`, `Zf = 0`, `u₀ = z₀ = h₀ = 0`) and `Bq = −1` the
  conclusion `|cnt − H₀²·Mm/P| ≤ Bq·S·R` reads `0 ≤ −1`. Lean: `k1_count2_false : ¬ (frozen count2)`, restated in
  `R12CheckL16` (the frozen binders and conclusion token for token, colon → comma). For `P ≥ 2`, `h8` at `a₀ = 1`
  gives `Bq ≥ 0`, so the side condition is missing only in the degenerate case; the consumer (K5, `Bq = H₀√P`)
  is not affected. The text's mathematics is unchanged.
- Files: `src/R12K1Count.lean` (216 lines, 6.4 s), `src/R12CheckL16.lean` (26 lines, 4.4 s); axioms of
  `count2'` and `k1_count2_false`: `[propext, Classical.choice, Quot.sound]`.
- Route: `R10X6LemR` imported (`x6_core`, `x6_l1`, `x6_Wexp`, `x6_S2form`, `x6_sum_tri`, `x6_cond`) — the leg
  table names it "as the model"; I import it rather than copy it. The unit step replaces the prime modulus
  (`k1_reidx`, `k1_S2`, as round 11's `l9_S2`, re-proved here, round 11 not imported).

## L20 (K5a `count_setup`) — DONE (09:20 to 10:05 UTC, 45 minutes)

- Files (sha256 equal on ivory and eventeo; oleans in the shared `build/`):
  - `src/R12K5aScal.lean` 209 lines (the first action, below);
  - `src/R12K5aLem.lean` 546 lines, 14.1 s: integer lemmas (`k5a_sq`, `k5a_round`, `k5a_A`, `k5a_arcAB`,
    `k5a_centre`, `k5a_triP`, `k5a_near`, `k5a_grid`, `k5a_delta0`, `k5a_room`, `k5a_match`, …);
  - `src/R12K5aSetup.lean` 386 lines, 31.2 s: `k5a_core` (ND §4.1 for abstract row data) and `count_setup`;
  - `src/R12CheckL20.lean` 34 lines, 4.5 s: the `example` restating the frozen `count_setup` (sketch
    `R12Ends.lean` lines 70 to 84), closed by `count_setup`.
- `count_setup` is the frozen statement token for token (script: 394 tokens, identical to the sketch).
- `#print axioms`: `count_setup` and `k5a_scalars`: `[propext, Classical.choice, Quot.sound]`. No forbidden word.
- Imports: `R12K5aScal`, `R12K5aLem` (`R12Defs`, `R10E4Dig`, `R10E4Choice`). No round-11 module.
- Route: as in the outline below; no departure from it. `k5a_scalars` is used for all five parts
  ((a) and (d) give |Δ₀| < .69m², (b) the drift, (c) the room for the arc, (e) the square positions).

## L20 (K5a `count_setup`): outline of ND §4.1 against the frozen statement (written before the Lean)

Integers throughout; m = 9·2^i = g·N₀, N₀ = l·P, d = g·c (c = d/g = 1, 2, 1), l = c·λ, x² = g·y², x³ = g·c·Z.
- Window: `Lumen.Address.high` / `low` from `hend` (ε, A, lo, hi = 1, 1, 2, E−5 or −1, 3, −E, −1); hi − lo ≥ E − 7.
- Squares (the rounding rule's right side): for both ε, `square m x ε a = g·u + ρ + [σ ≤ u]`, u = (c₀ + a·y²) mod N₀,
  0 ≤ ρ < g, 1 ≤ σ ≤ N₀ − 1 (from round 10's `e4_sqgen_hi/lo`; s = g·(y² mod N₀), y² mod N₀ ≠ 0 as y is odd).
- Cubes: `digit = ((m+1)·(G mod m³)) / m³`, G = x³·poly(m, k) (round 10's `e4_cube_eq`). With k = k₀ + qλj,
  Q = cZ·C(k,2) + cHλj + C and Δ = Δ₀ + m·d·t·λ·j, Δ₀ = m·X·k₀ + X − m²gC − m²(ρ+1) + mgσ (an integer: m²·δ(0)),
  G = m²g·Q + m²(ρ+1) − mgσ + Δ exactly (uses qZ = mH + t). Rounding rule (6) in integers: if
  0 ≤ m²g(w − σ) + m²(ρ+1) − mgσ + (m+1)Δ < m³, w the lift of z = Q mod N₀ into [σ, σ + N₀), the cube digit is
  g·z + ρ + [σ ≤ z].
- Choice of k₀ and C (|δ(0)| < .69): q·Δ₀ = m²(dHk₀ − qgC) + m·d·t·k₀ + q(X − m²(ρ+1) + mgσ); the grid
  dHk₀ − qgC runs over g·c·ℤ (Bezout from gcd(H, q/c) = 1); the continuous part moves over ≥ .08m·m·d|t| as k₀ runs
  over [lo + qλH₀, hi − qλH₀] (K5a (d)); the class point within q of the target loses m·d|t|·q. So
  |Δ₀| ≤ m²·(max(0, (s₀ − .08d|t|/q)/2) + d|t|/m) < .69·m² (K5a (a)). Drift: |m·d·t·λ·j| ≤ D₁ ≤ .0071·m² (K5a (b)).
- Arc (7): w ∈ [σ + a₁, σ + N₀ − 1 − a₂], a₁ = ⌊(m+1)(D₁ − Δ₀)₊/(m²g)⌋ + 1, a₂ = ⌊(m+1)(Δ₀ + D₁)₊/(m²g)⌋ + 1;
  a₁ + a₂ ≤ .7042·N₀ + 3, and K5a (c) leaves room for 2lR + l: centre z₀ so that ξ + l·z' is in the arc for
  |z' − z₀| < R.
- Quadratic: Q(λj) = c' + l·(U·C(j,2) + V·j), U = Zλq², V = Z·k₀q + Z·q(qλ−1)/2 + H, c' = cZ·C(k₀,2) + C;
  ξ = c' mod l, c = c' div l. U odd for q odd; for 4 | q, V ≡ H odd and the 2-part of U is that of q² (16 or 64).
- Squares in the window: p₀ ∈ [A − l, A) with c₀ + p₀y² ≡ ξ (mod l) (y² invertible mod l = 9, 18, 1);
  p = p₀ + l·h, 2 ≤ h ≤ 2S, lies in [A, A + E − 5] by K5a (e); u₀ = (c₀ + p₀y² − ξ)/l.
- Match: P | Zf(j) − (u₀ + hy²) and z' ≡ u₀ + hy² give N₀ | Q − w and N₀ | (c₀ + p·y²) − w, so the cube digit
  and the square digit are both g·z + ρ + [σ ≤ z].

## First action: `k5a_scalars` (module `R12K5aScal`) — compiled

**The frozen sketch has no Lean statement for `k5a_scalars`** (grep over `F12S/sketch/round12/`: no match). The
statement in `src/R12K5aScal.lean` is my Lean form of A.2's five parts, with A.2's names as `let`s:
`m = 9·2^i`, `g = if d = 1 then 1 else if d = 8 then 4 else 9`, `l = lstr d`, `lam = lamc d`, `P = 2^(kcnt d i)`,
`N₀ = m / g` (natural division; it is exact), `H₀ = H0c P`, `S = Scn P`, `R = Rcn P`, `E = E39 m`; hypotheses
`58 ≤ i`, `d = 1 ∨ d = 8 ∨ d = 9`, `(q, t) ∈ NonCube d`; conclusion, in ℚ:
- (a) `max 0 ((g·gcd(q, d/g)/q − 8/100·d·t/q)/2) + d·t/m < 69/100`
- (b) `d·t·lam·H₀/m ≤ 71/10000`
- (c) `N₀·(29/100) − 8 > 4·l·R`
- (d) `E − 7 − 2·q·lam·H₀ ≥ 8/100·m`
- (e) `↑(l·(2S + 2)) ≤ E − 3`

- File: `src/R12K5aScal.lean`, 209 lines, sha256 `4ce9349d93d2759a11278d873cfaa718221f723c12a68f3cf3afcd49720a097e`
  (same on eventeo). Imports `R12Defs` only.
- Compile: exit 0, 43.3 s wall, peak 6,752 MB (09:17:50 to 09:18:33 UTC). First attempt (09:16:23) failed: one
  `rcases` pattern left `t` unsubstituted in the last case and the single theorem ran over 200,000 heartbeats;
  repaired by one lemma per row (`k5a_d1`, `k5a_d8`, `k5a_d9`, each with `maxHeartbeats 1000000`, finite) over
  the helper `k5a_goal` (the same body), and explicit `rcases` patterns.
- `#print axioms F12S.R12.k5a_scalars`: `[propext, Classical.choice, Quot.sound]`. No forbidden word.
- Helpers: `k5a_E_ge`, `k5a_goal`, `k5a_d1`, `k5a_d8`, `k5a_d9`.
- Proof: per row, P = 2^k with k ≥ 55, m = 9P (d = 1, 9) or 72P (d = 8); the floors enter only as
  `H₀·10000 ≤ P`, `S·100 ≤ 4P`, `R·100 ≤ 6P`, `111m ≤ 1250E`; each pair of `NonCube d` is then linear
  (`norm_num`, `linarith`). Uniform in i.
- Values at i = 58 (exact fractions, my check; they agree with `design12-work/chain.out`, lines "K5a"):
  - (a) largest value .300 / .136 / .684 for d = 1 / 8 / 9: margins .390, .554, .006 (d = 9, (5, 3));
  - (b) largest value .0071 / .0068 / .0009: margins 4.3·10⁻¹⁷ (d = 1, t = 71, the floor in H₀ only), .0003, .0062;
  - (c) slack/m .050, .0125, .0056; (d) slack/m .0080, .0081, .0087; (e) slack/m .0088, .0688, .0799.

## L0 — DONE (09:11 to 09:12 UTC)

- sha256 on ivory (`F12S/sketch/round12/`) and on eventeo (`~/research/f12s-r6/src/`) equal
  `design12-work/sha-ivory.txt` for all three: `R12Defs` b6e7025d…6473, `R12Half` 2dba3538…3198, `R12Local`
  a57e3…7448.
- Copied verbatim (`cp -p`) to `F12S/r12-work/src/`; the hashes are unchanged, the attribution line of
  `R12Half.lean` and `R12Local.lean` is kept.
- Compiled on eventeo through `compile.sh`, one at a time, `free -m` read first (available 12.6 to 13.7 GB):
  `R12Defs` exit 0, 22.2 s, 6,593 MB; `R12Half` exit 0, 2.9 s (`half`: standard three axioms); `R12Local` exit 0,
  5.2 s (`test`, `last`, `obstruction`: standard three axioms).
- Moved (mv, nothing deleted) from `~/research/f12s-r6/` to `~/research/design12/sketch-with-sorry/` on
  eventeo, ten files: `src/R12Layer.lean`, `src/R12Ends.lean`, `src/R12Final.lean`, `src/R12Probe.lean`,
  `src/R12Skel.lean` → `sketch-with-sorry/src/`; `build/R12Layer.olean`, `build/R12Ends.olean`,
  `build/R12Final.olean`, `build/R12Probe.olean`, `build/R12Skel.olean` → `sketch-with-sorry/build/`. The moved
  sources have the sha256 values of `sha-ivory.txt`. The shared `src/` and `build/` now hold only `R12Defs`,
  `R12Half`, `R12Local` (and my `R12K5aScal`) of round 12.

## Slips against the rules

- 09:14 UTC: one `python3 -I -c` on ivory (filtering the two `NonCube` lists, under a second) without the
  nice/ionice/ulimit/timeout wrapper of `TOOLS/IVORY-RULES.md`. Later runs used the wrapper with a load reading.
