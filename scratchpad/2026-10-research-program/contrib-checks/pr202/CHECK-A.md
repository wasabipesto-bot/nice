# Check A of pull request 202 (`contrib/lumen/linear-guard/`, public repository at `1fb6823e`)

Referee A: the text followed line by line, every inequality recomputed in exact arithmetic. Written 2026-12-27,
16:15 UTC (date -u). Files: `contrib-checks/pr202/A/` (`FIRST.md` written after §1 only, before the proof;
`refA.py`, my own program; outputs `out1.txt`–`out3.txt`; `out.txt` is the empty output of a run that hit its
timeout, see Slips). Lean not compiled by me.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW** for the local and written steps (§2, §3, §4 as an audit, §5). No error, no
counterexample. The gaps are of wording and of things the notes cite rather than prove; none changes a statement.
The family conclusion stays **conditional**, as the notes say: on the census of Z12.15 with its known gap G1, on
the uncompiled changes of statements and calls (the clearing hypothesis passed from `bridge_at` down to the
replacement of `clear_dyadic`; `high_first` replaced by the weighted drift; the ratio and retention fields of
Z12.16/Z12.17), and on `BridgeInput` as in Z12.15 §2.1. NOT a theorem of the record; no existence theorem; nothing
effective; nothing at b = 2ℓ.

**The statement the record may state.** On paper, read line by line by referee A, conditional on the census
(G1 included) and on the uncompiled rewiring listed above: there are constants K, N (not effective) such that every
b ≥ N with b mod 4 ≠ 3, b mod 5 ≠ 1 and every whole prime-power component p^v_p(b) ≥ K would have a nice number;
hence (Lean, `progression`, given that conditional assembly as its hypothesis) an M > 0 all of whose positive
multiples would, and a set of bases of positive lower density. K is at least max(2^200, e^(4C₀/η)) with
C₀ = 100000001 and η the proof's mixing parameter (η ≤ 1/20), so K ≥ e^(8·10^9). The record must not state: a
theorem; an effective K or N; the per-step b^(−3) of `block_step` or the b^(−2) of `transfer` (the notes do not
prove them, lines 299–301); anything at b = 2ℓ. Open-list effect (conditional, on paper): 3(d1) answered by the
first alternative (every component ≥ b^(1/40)); 3(d2) answered for components below b^(1/40) that are at least
the constant K; components below K (in particular any bounded component, such as v₂(b) = 1) stay open; 3(d3)
untouched.

## (d) §3.3, transfer and summation — sound (attacked first)

Re-derived myself, step by step (lines 210–280):
- The decomposition n = x + Pz, B = b^m ∣ P = b^r, W = C(x) + (2a, 3a²)z mod B: re-expanded ⌊n²/P⌋, ⌊n³/P⌋; right.
- The refresh by (b^(m−1)ℤ/B)² changes only the top digit pair; the refreshed mean over n < b^i, after undoing the
  split and dividing by p_i, is ρ_(i−1): for each injection of the lower 2i−2 letters, the number of label pairs
  that extend it, summed over all b² top pairs, is (s−2i+2)(s−2i+1) = b²·p_i/p_(i−1). Right.
- Modes of f: exactly those with not (b ∣ u₀ and b ∣ v₀). For such a mode one p^e ∥ b with p^e not dividing both;
  β = v_p(D) ≥ me − (e−1) = (m−1)e + 1. Constancy in z ⇔ D ∣ a(2u+3va) (z runs over a full period). With
  J = p^⌈β/2⌉: J ∣ a or J ∣ 2u+3va. In the second case g = gcd(J, 3v) divides 2u, hence gcd(J, 2u, 3v), which is
  1, 2 or 3 because gcd(J, u, v) = 1 (J ∣ D). So at most 1 + 3 classes mod J (the notes' 7 is safe).
  **Exhaustive check** (`survival`): every p ∈ {2,3,5,7}, D = p^β ≤ 260, every (u, v) not both ≡ 0 mod p, all a:
  max Pr·J = 3 ≤ 7. J ≥ (p^e)^((m−1)/2) ≥ c^((m−1)/2).
- Each mode is bounded before its mass is summed: E_unif Ψ = Σ|f̂|²·Pr(constant) ≤ 16·7c^(−(m−1)/2). No union over
  primes, no count of modes, no τ(b), no factor ω(b) enters. TV costs 16·16b^(−m/16) (Ψ ∈ [0,16]).
- **The one-step bound**, exact: 4√(112X + 256Y) ≤ 4(√112·√X + 16√Y) ≤ 64(√X + √Y); with c ≥ 2^200, b ≥ 2^1600:
  E_i ≤ 2^(4i+7−50(m−1)). Checked as exact rationals in powers of two for 1153 ≤ i < 1400 at the worst case
  c = 2^200, b = 2^1600 (`transfer`), including E_i ≤ T_(i−1) − T_i = 15·2^(−4i).
- **The summation**: 8i + 7 ≤ 50(⌊i/6⌋ − 1) holds for every i > 293 (exhaustive to i < 200,000, and for larger i
  from ⌊i/6⌋ ≥ (i−5)/6: 50(i−11)/6 ≥ 8i + 7 ⇔ i ≥ 296). Telescoping: per inventory the drift from depth 1152 to
  any depth g is ≤ T_1152 = 2^(−4608), with no dependence on g, b, τ(b) or the number of components.
- **The weighted budget**: Σ w_n ≤ high ≤ 2|A_b| gives |mixed(ν,g,g) − mixed(ν,g,1152)| ≤ 2|A_b|·2^(−4608) ≤
  2|A_b|/1000, the h₁ of `independent_bound` exactly as Lean states it (the package needs only ≤ 0.035|A_b|; the
  budget 0.035 + 0.055 + 0.01 = 0.1 re-added). Room: size μ_n − 2i ≥ b − 4g ≥ b/2 from 8g ≤ b. Right.
- **Where the old coupling went.** In the record (Z12.16 §4, Z12.17 §4) the per-step error was a power of b
  (b^(−4), b^(−11/10)) multiplied by "at most b steps". Here the saving c^(−(m−1)/4) is a power of a CONSTANT whose
  exponent grows with the depth (m = ⌊i/6⌋ because a mode must survive at the top of m digit pairs), against the
  amplification 16^i: this is the "geometric saving in depth", and it is real. It needs log₂ c > 96 asymptotically:
  **mutant** c = 2^96 gives log₂ E_i = 35, 31, 31 at i = 1153, 6000, 60000 (no decay, not summable).
- **What is not proved and not needed.** The compiled transfer chain (`block_mix` → `block_step` → `transfer`)
  ties its per-step b^(−3) to a saving that must beat a power of b; with a constant component it cannot. The notes
  do not use it: they replace the call to `high_first` in `independent_bound` by the weighted drift — the same
  replacement as Z12.15's row 15 ("chain bypassed", `Z12/N12-LARGE-COMPONENTS.md` §2.2 and §3.1), written, not
  compiled. `inventory_low`, the other user of `transfer`, is outside the existence closure (N12 §2.2 citing N10).
  So no factor b, τ(b) or ω(b) is hidden in a constant; the dependence is on the rewiring only.
- Gap filled (wording): line 276 "needs only c ≥ 2^200, b ≥ 2^1600" is right for the displayed bound; the TV
  hypothesis on τ also needs m ≥ 192, i.e. i ≥ 1152 (stated at line 181).

## (a) §2, the guard — sound

- Producer, set side by side: `bridge_at` sets a = guard − w; `choose_cut` gives w < W = ⌊G/2⌋ + 1 (cross reading
  B §1 in the record, as cited in N12 §1); `make_rows` holds `hu` (H^40 ≤ b^a) and derives "height ≤ b^a" for
  `pack` at the SAME a (N12 §1, lines 93–94). Lemma N12.1 used H^40 ≤ b^a with p^(40e) ≥ b; the new alternative uses
  H ≤ (p^e)^a directly. G = ⌊3η⌊(b+3)/5⌋⌋ and H = ⌊e^(C₀b)⌋ are those of the record (N9's opening definitions; the
  Lean `guard`, `height` are local copies of these formulas, identified by reading only).
- The chain 2a ≥ G > 3ηL − 1 ≥ 3η(b−2)/5 − 1 ≥ ηb/2 re-derived (a ≥ ⌈G/2⌉; L ≥ (b−1)/5, so (b−2)/5 is safe;
  ηb/10 ≥ 2 ≥ 1 + 6η/5 at η ≤ 1/20). **Exact check** (`guard`): η ∈ {1/20, 1/21, 2/43, 1/137, 7/151, 1/1000}, 20,000
  consecutive b from ⌈20/η⌉ each, every w ≤ ⌊G/2⌋: 12,709,324 cuts, least 4a/(ηb) = 1.107 (η = 2/43, b = 466,
  w = 6); every displayed inequality of the chain asserted. Mutants fail: w = ⌊G/2⌋ + 1 (η = 1/20, b = 401, w = 7);
  3a in place of 4a (η = 1/20, b = 400).
- Height bound used: H ≤ A_p^a from A_p ≥ e^(4C₀/η) and 4a ≥ ηb; exponential in C₀/η, independent of b, at every
  permitted cut. The clearing obtained (`Cleared b a H`: r·b^a/q = j/t + z, 0 ≤ j < t ≤ H, gcd(j,t) = gcd(b,t) = 1,
  every 0 < q ≤ H, every signed r) is the statement `clear_dyadic` gives its callers, at the same a; it is the exact
  criterion of N6.1 made sufficient. **Exhaustive** (`clearing`): b ≤ 300, a ≤ 4, H ≤ 2000, r ∈ {−7,−1,0,1,5}:
  2,392,000 cases, the computed clearing agrees with ⌊log_p H⌋ ≤ a·v_p(b) everywhere, and the sufficient condition
  never fails.
- Mixed alternatives per component inside one base: `allCuts` takes the disjunction prime by prime; right.
- Order of quantifiers: `inputs` takes η (and C) before producing N; K = e^(4C₀/η) is built from η. Right.
- The changed calls (`make_rows`, `pack`, `restore_coeff`, `small_near`, replacement of `clear_dyadic`,
  `reduced_mem`) are described in words only; not compiled (as the notes say).

## (b) §3.1, the start — sound

- Q = p^⌈e/3⌉, Q³ ≥ A_p ≥ 2^200 ⇒ Q ≥ 2^66 ⇒ Λ = ⌊Q/4⌋ ≥ 2^64 ≥ 1000·2314² = 5,354,596,000 (the consumer
  `inventory_start`'s scale requirement; Lean `start`). Λf_k ≤ (3/4)b^kS ≤ b^kS ≤ 2b^kS (the factor-2 form).
- Induction re-derived: Qf₁ ≤ b(3+7t) ≤ 3bS(1,t) = b(9+15t); step needs 10k+5t+1 ≤ 3(4k+3+2t). Right.
- Against Z12.16: "above b^(1/10)" entered the start only through Q > b^(1/30) to meet this constant requirement
  (Z12.16 §3 last lines); a constant scale suffices. b ≥ 2^120000 is kept for rows 1–13 (sizes, s ≥ 120000).
- Primes 2 and 3: any component may start, including 2^e or 3^e (the count of Z12.16 §3, root counts 4 and 3, the
  three gcd bounds, checked in the record by both referees of that pull request; I verified the substitution only:
  2(j−1) ≤ e − j and 3(j−1) < e for j = ⌈e/3⌉). A base 2^x·3^y with both components ≥ K, and every even base with
  c(b) ≥ K, is served by the start and by the transfer (kernel: at most 3 classes at p = 2, 3).

## (c) §3.2, Proposition TV — sound

- Per component (er + 1)^16 ≤ ((e+1)(r+1))^16 ≤ (A·2^m)^16 ≤ A^m, using e+1 ≤ 2^e ≤ A, r + 1 ≤ 6m + 1 ≤ 2^m and
  16m ≤ 200(m−16); then τ(b^r) ≤ Π(e_p r + 1) gives τ(b^r)^16 ≤ b^m with no constant per prime. Re-derived.
- **Exact**: all primes below X ∈ {50, 200, 450} (15, 46, 87 components), each raised to the least power ≥ 2^200
  (log₂ b up to 17,700), m ∈ {192, 300}, r ∈ {5m, 6m}: τ(b^r)^16 ≤ b^m as integers.
- Observation (not an error): the per-component inequality holds for EVERY component at m ≥ 192, even A = 2
  ((6m+1)^16 < 2^163 ≤ 2^192); so the divisor hypothesis of TV never needed a component bound. Z12.16's
  (1+rs)^9 was the only place the count of components entered it.
- Proposition TV itself is stated for every b ≥ 3 (its §3 statement), so its use at composite b is in range.

## (e) §4, the 25 rows — no row needs a component bound in terms of b

Against `Z12/N10-ASSEMBLY.md` §3 and `Z12/N12-LARGE-COMPONENTS.md` §3.1, row by row:
- 1–13: sizes and congruences; b ≥ 2^120000 and admissibility; even bases with several components rest on the
  census with G1, as in the record (Z12.16 point 3). No component bound.
- 14–16: constants only (§3 above).
- 17, 18, 22 (band place): `band_separate` (Z12.17) has NO component hypothesis; the "p^40 ≥ b" of Z12.17 came from
  the clearing lemma, not from the band (Z12.17 entry, "where q < p⁹ entered"). Re-derived the case V = UR^28·d:
  R^730 ∣ C(r + jR^28d) ⇒ R^730 ∣ C·r^27 (r^27 − (−jR^28d)^27 is a multiple of r + jR^28d, and (R^28)^27 = R^756),
  while 0 < |C·r^27| < R^727. Size case: 0 < |C(rU+jV)| < R^700·2R^29·U ≤ UR^730. V a power of b, so comparable by
  divisibility with UR^28. Right. The two-branch correction (`SceneAG.cross`, `SceneAG.lower` only) agrees with the
  small point recorded under Z12.17.
- 19 (upper place): the retention rule holds for every R ≥ 4 (Z12.16 entry); τ(R^15) ≤ R^4 is per component
  (15e+1 ≤ 2^(4e) ≤ p^(4e)). "At most nine components" in Z12.16 came from its family condition (each component
  above b^(1/10), lines 25–29 of its notes), used in its τ bound (1+rs)^9 and survival 7b^(−(m−1)/20) — both replaced
  in §3 here — not in the retention rule. The signed field (gcd(R^15, |t|) < R^5 via `natAbs`) is Z12.16's point 2.
- 20–21: D = product of the A_p with A_p^(42g) ∤ 3cj; (b/D)^(42g) ≤ 3R^22 ≤ R^23 ⇒ D ≥ b^(19/42); D^x ≥ L^(16·19/42)
  = L^(7.24) > L^5 > 12R^22L^4 ≥ |3cjm|. No component bound. Right.
- 23: forwarding. 24: §2 (first or second alternative). 25: off the path (no claim made).
- So the only uses of a component bound are: c ≥ 2^200 (start, transfer) and, at row 24, A_p ≥ e^(4C₀/η) unless
  A_p^40 ≥ b. Everything else is base-general.

## (f) §5, quantifiers and consequences — sound

- `cutoff`: if eventual P on every admissible family with c → ∞, then one pair K, N. Re-derived (the sequence b_n ≥ n
  with c(b_n) ≥ n is itself such a family). It uses no uniformity of η; in fact η = min(η₀, η*) is one constant
  (`Z12/N10-ASSEMBLY.md` §4), so even the direct route works; the compactness route is harmless.
- M = 20(N+1)(K!)^K: every positive multiple is ≡ 0 mod 4 and mod 5, ≥ N+1, and has p^K ∣ b for p ≤ K (2^K ≥ K),
  components ≥ p > K otherwise. Checked at three (K, N) and seven multiples each.
- Density: c(b) ≥ K ⇔ for each prime p < K, b is a unit or 0 mod D_p (least power ≥ K); for p ≥ K automatic.
  Formula re-derived. **Exhaustive over one period**: K = 6: 336/1800 = 14/75; K = 8: 14448/88200 = 86/525;
  K = 10: 65360/529200 = 817/6615 — each equals the product formula exactly; the residue test equals the
  factorisation test for b < 20,000 at K = 10. Lower density only, as the notes say. Nothing effective.
- Examples: all 87 primes below 450, each raised to the least power ≥ 450: components in [450, 450²), max^40 < b,
  20 ∣ b (exact). The 80-prime claim: product ≥ X^π(X) ≥ X^80 > (X²)^40 > component^40. Right.

## (g) The Lean files (read in full; not compiled by me)

Scan of brief rule 5 over the five files: no hit (`decide` occurs, never `native_decide`; no `sorry`, `axiom`,
`IO`, `#eval`, …).
- `Guard.length`: η ≤ 1/20, 20 ≤ ηb, w < ⌊G/2⌋+1 ⇒ ηb ≤ 4(G − w). `constant`: adds e^(4C/η) ≤ A ⇒ H ≤ A^(G−w).
  `fortieth`: H^40 ≤ b^a, b ≤ A^40 ⇒ H ≤ A^a. (§2's three inequalities.)
- `Clearing.remaining`, `reduce`, `clear`: the b-part of q divides b^a under the cap, and the reduced
  representative; `allCuts`: the two alternatives per prime at every window cut ⇒ `Cleared`; `spectrum`: the real
  equality. (§2's clearing.)
- `Components.start` (Λ ≥ 1000·2314²), `one` (per-component τ bound), `tv` (τ(b^r)^16 ≤ b^m for all components
  ≥ 2^200, m ≥ 192, r ≤ 6m). (§3.1 scale, §3.2.)
- `Transfer.step`, `drift`, `weighted`: given |ρ(i+1) − ρ(i)| ≤ 2^(4(i+1)+7−50(⌊(i+1)/6⌋−1)) for 1152 ≤ i < d and
  weights ≥ 0 summing to ≤ 2A, the weighted drift is ≤ 2A/1000. The one-step analytic estimate is a HYPOTHESIS.
- `Family.inputs` (η before N; the clearing at every cut and the τ bound eventually on a growing family),
  `cutoff`, `multiples`, `progression` (assembly as an explicit hypothesis).
- Not carried by any Lean statement: the per-step estimate of §3.3 (projection, refresh, Parseval, survival, TV);
  Proposition TV; the start's counting (only its scale); the link from the local `guard`/`height` to the port's
  declarations; every rewiring of §2 and §4; `BridgeInput`; the assembly.

## (h) The script (read, not run)

No step of the proof rests on it (the notes call it controls). I recomputed by my own code the three periods (336,
14448, 65360: equal), the 87-prime example (equal), and my own cut and fraction counts over different ranges (so
996,711 and 415,420 are not reproduced as numbers; the properties they test are, more widely). Its negative controls
(window relaxed, 3 for 4, H^40 ≤ b^a alone at b = 2·3^51, a = 1, H = 4) are of the kind I ran as mutants.

## (j) Kill rules of issue 201 (read only)

Met as written: a bound from the actual producer at every allowed cut with η before N (§2, `inputs`); divisor
loss, projection, weighted budget and the other consumers audited for component-count and size assumptions (§3,
§4: none found by me either); key inequalities in Lean; boundary and negative controls present; census and rewiring
kept as hypotheses; no claim on 2ℓ, on unrestricted existence or on the staff assembly.

## Slips of the notes (none load-bearing)

- Line 260: "at most seven classes" — at most 4 (1 + gcd(J,3v) ≤ 1 + 3); safe.
- Line 88: L ≥ (b−2)/5 where (b−1)/5 holds; safe.
- §3.2 and `one` assume components ≥ 2^200 for the divisor bound, which holds without it at m ≥ 192.

## Not read, not checked

The port's sources (declarations identified through the record's readings only); `Z12/N10-REFEREE.md` beyond E3;
the bodies of Z12.16's and Z12.17's Lean files; the proof of Proposition TV (statement only); the check reports of
pull requests 198 and 200; N9 beyond its opening definitions; the bridge's other consumers of the spectrum. The
other referee's files: not read.

## Slips of mine

- My first run on the M4 (one process, nice 19) hit its own 540-s timeout with no output: my survival loop was
  sized too large (D up to 3000); my second run hit its 180-s timeout inside an unbounded Fraction loop. Both were
  ended by their timeouts; both loops were cut down and rerun. Nothing of mine runs on the M4 or on ivory
  (checked at 16:14 UTC, date -u).
