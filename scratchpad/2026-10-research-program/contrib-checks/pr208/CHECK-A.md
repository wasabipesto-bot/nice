# PR 208 (`contrib/lumen/full-heads/`), referee A: line by line, exact arithmetic

Written 2026-12-27 (started 21:10 UTC, report 21:22 UTC, both by `date -u`). Files: `contrib-checks/pr208/A/`
(`FIRST.md`, written before the proofs were read; `constants.py`/`.out`, `level1.py`/`.out`, `gridG.py`/`.out`, run on
the second machine). The other referee's files not read. Lean not compiled by me. `check.py`, `extract.sh`,
`reproduce.sh` read, not run.

## Verdict

**No error, no counterexample, no failing step found. PROVED, WITH THE GAPS FILLED BELOW, as a written argument
CONDITIONAL ON estimate (5) of `paired-heads/TRANSFER.md` (PR 206).**
- **Claim 1, the prefix count (1):** sound given TRANSFER (5). §2 (the new uniform start) re-derived in full; §3's two
  changes to TRANSFER re-derived (both referees of PR 206 checked TRANSFER only for the band [1/2, 3/4) and z* ≥ 3b/4;
  the band [1/2, 199/200) and z ≥ 7s are checked only here). Constants and thresholds ineffective.
- **Claim 2, the reduction (2) and the equivalence at scale b^Ω(s):** sound. One step is written, not in Lean (gap 1).
- **§5 partial construction:** sound as a conditional on PR 206 NOTES §2 (fixed-letter lemma) at A = 9, i.e. on the
  part of PR 206 checked in outline only; it claims no all-pass rectangle, correctly.

Per section: §1 statement: matches my `FIRST.md` (a). §2.1–§2.4: sound (every constant recomputed in fractions).
§3: sound, conditional as above. §4: sound (gap 1 filled). §5: sound as stated. §6: claims nothing the proof needs.

## Gaps filled and slips (in order of weight)

1. **§4, the pairs of the final rectangle pass by a written step, not by `join_of_left`.** `join_of_left` needs the
   whole `low ++ leftWord` = E(y) ++ H(x) to avoid the window; in the selected rectangle w_K × v_K only K = set D(x)
   is known to miss W(y) (v_K counts windows missing K, not H(x)). The text says "Every one of the w_K v_K pairs
   passes" without a citation; §6 lists only "the sufficient condition". Fill: by definition and `hlo` (inside
   `forced_sub`), forcedDigits b x y = E(y) ++ D(x) exactly; E(y) nodup (V), D(x) nodup and disjoint from E (D ⊑ H by
   `common_sub`, H rep-free outside E), so the list is nodup; the window is W(y) (`same_window`); E ∩ W(y) = ∅ (V),
   D ∩ W(y) ⊆ K ∩ W(y) = ∅; n ∈ A_b as below. So every pair passes; the step is correct, but Lean does not carry it.
2. **§3 change 1 (band), constants of TRANSFER re-derived for I = [1/2, 199/200).** For t₀ = −u/(3v) ∉ [1/4, 1]:
   t₀ < 1/4 gives |2u + 6vt| ≥ 1.5|v| ≥ 2|u| (t₀ ∈ (0,1/4)) or ≥ max(2|u|, 3|v|) (t₀ ≤ 0); t₀ > 1 gives
   |2u+6vt| = 6|v|(t₀ − t) ≥ 0.03|v| and = 2|u|(1 − t/t₀) ≥ 0.01|u|. So ≫ K with constant 1/200, as the text says.
   Vertices t₀ ∈ (199/200, 1] are inside TRANSFER's vertex treatment, which never needs t₀ ∈ I. The shift bound of
   TRANSFER §3 ("each coordinate ≤ 4b^(−γi)") still holds: |P′| ≤ (1.99, 2.9701) < 4 on I (it was (1.5, 1.69)).
   Nothing else in TRANSFER §2–§3 depends on the band beyond constants (checked place by place: §2.2's
   |u| ≍ |v| ≍ K is for t₀ ∈ [1/4,1]; §3's sublevel set of 2u + 6vt; "shifted points below one" since 0.995 + o(1)).
3. **§3 change 2 (alphabet).** In TRANSFER, z* ≥ 3b/4 is used only in §4 for p_i ≥ 4^(−i) (I found no other use).
   Here each factor of p_i (i ≤ s) is ≥ (z − 2s + 1)/b ≥ (5s+1)/(10s) > 1/2 (`constants.out`), so p_i > 4^(−i) and
   the normalized errors are ≤ 16^i·b^(−γi/2), summing to ≤ 2(16b^(−γ/2))^T = o(1). Sound.
4. **"Full cap s" is not a third change.** TRANSFER (1) already states T ≤ d ≤ b/10; d = s = b/10 is its end point.
   What PR 206 lacked was N: there log_b N/s → α_k < 1/3, so d < (4/3)log_b N < 4s/9. Here
   N = B/((b−1)P^(2s)) ≥ b^((3/4+2ε)s − 1) ≥ b^((3/4+ε)s) once εs ≥ 1, and with c = 1/4 − ε/2, γ = ε/52 one has
   100γ < min(c, 1 − 4c) and 1 − c + 6γ < 3/4 + ε (exact, ε = 1/100 and 1/1000). The step parameters of TRANSFER
   (β ≤ b^(−5γi), Nw ≫ 1, …) are stated in i and N only, as both PR 206 reports re-derived; s does not enter.
   The stability clause (s ≥ 2d) is not used, correctly: D ⊑ H holds with no endpoint condition (`common_sub`).
5. **Only constants, not 1 + o(1), and this is necessary.** A_T/p_T ∈ [c_T/2, 4^T] (lower: §2 plus the grid cost
   O(b^T/N); upper: A_T ≤ 1, p_T ≥ 4^(−T)). An asymptotic form would be false uniformly in Z: an alphabet chosen
   after the cells already moves the first level by a constant factor (b = 1000, continuum: clean/p₁ = 0.389 for a
   greedy Z, 0.93–1.03 for random Z; `level1.out`).
6. **Ineffective.** T = ⌈100/γ⌉ ≥ 5.2·10^5 at ε = 1/100 (`constants.out`), so c_ε ≈ 0.005^T; b must exceed
   16^(2/γ). The record must say "ineffective".
7. Slips (cosmetic): §4 reuses U and L for new quantities (U = Σw_K, L₀), clashing with U = b^(L−s), L = rootLen.
   §5 "Q − p^8 is between 1 and 9": it is exactly 9 for every p prime to 10 (p^8 ≡ 1 mod 10). The (1/(Nw))² term
   that PR 206 referee A found missing in TRANSFER §2.3 carries over, harmless as there.

## Per point

**(a) Statement.** 10 | b ⇒ L = b/5 = 2s, e = 0, U = B; Proposition G at e = 0 gives M_x = P^(2s), M_y = Q^s (family
conditions re-derived). H(x): top s digits of x² and x³ (x² has 2s digits, x³ has 3s on the band). D(x) ⊑ H(x) since
each commonTop is [] or a prefix of the top digits of (xB)^k capped at s, "including when short": correct, and a
bound for H suffices for the X-side (H rep-free in Z ⇒ D rep-free, set D ⊆ Z). b = 60 grid: D ≠ H at all 43,457
points, always prefix-of-each-half (`gridG.out`), consistent with §4's increment 2t(1−1/B) + (1−1/B)²/B > 1
(re-derived). W(y) = digits 2s…3s−1 of y³ = ⌊b^s(η/P^s)³⌋: the pinned window on G (Lemma S: P^sQ^s | x²y,
P^(2s)Q^(2s) | xy²; `family_cube`, `same_window`). Band: n ∈ A_b needs n ≥ b^(2s−1/3); b^(−1/3) < 1/2 for b ≥ 9; on
the band n² has 4s digits, n³ 6s, sum b; rootBound(b,2,3) = 2s for b = 10s (exact), so n < b^L suffices. p(z) =
(z)_(2s)/b^(2s): my count. Where 7s enters: b − z ≤ 3b/10 in §2 (each forbidden letter kills ≤ 1 long child per
coordinate) and z − 2s ≥ b/2 in §3. **Uniform in Z:** yes, see (b), (c).

**(b) §2, re-derived.** §2.1: a ∈ [400/597, 1] ⊂ [2/3, 1] on I; d(a) = 3/10(1+1/a) + 1/100, a·d = 31a/100 + 3/10
> 1/2 (38/75 at a = 2/3), d < 1, p_a = 1 + a − 2ad = 2/5 + 19a/50 > 13/20 (49/75 at 2/3); the long-phase sets have
measure (1 − ad) + a(1 − d) = p_a (fast frame) and (1 − d) + (1/a − d) = p_a/a (slow frame), disjoint as d ≥ 1/2 and
2d − 1/a ≥ 1/50; no third long portion in a slow unit (1/a − 1 < d). All exact (`constants.out`). Long cell: fast
span ≥ d > 1/2, slow span ≈ ad > 1/2 + 1/150, so at most one long cell per unit of either power, across the split by
monotonicity; t-length ≥ 0.61/3·b^(−j) ≥ b^(−j)/6. §2.2: van der Corput (second derivative ≍ |h|/b over ≈ b terms:
O(√b)). ∫_I F′p_a = (2/5)∫F′ + (19/50)∫S′ = 0.62570 exactly; the text's lower bound (19/50)·12800799/8000000 =
0.6080379525 > 0.608; minus 2·3/10 leaves 0.00804 b, so "≥ 0.007 b" for large b. Same-pair repeat: t²(1−t) ≥
39601/8000000 = 0.00495 on I, > 1/b for b > 202. My own count of long first cells: 638 (b = 10³), 6216 (b = 10⁴),
uniqueness per power holds (contributor's certified counts 637, 6215). **§2.3, the order of quantifiers:** Z (hence
the weights w = 1, 1_{Z^c} on fast digits, 1_{Z^c} on slow digits) is fixed first and is the same for all parents;
for each fixed h, interval endpoints on a q-mesh and tolerance δ, the t-measure where |Σ_{J′} w_r e(hα(t)r)| > δb is
≤ O(Σw_r²)/(δ²b²) = O(1/(δ²b)) by orthogonality in α (density of α(t) bounded: |α′| ≥ 2/3), **with a bound
independent of w**; the exceptional set depends on Z, its size does not. A parent is exceptional only if every t in
it is (summation by parts: the actual phase minus α(t)r varies by O(b^(1−j)) in total, a factor 1 + O(|h|)), so
≤ 6b^j·o(1) long parents. No maximum over the ~2^b masks is taken inside (3); no union over masks anywhere. The
parent-dependent part of the mask (earlier letters) is handled deterministically (≤ 4j children, uniqueness per
coordinate), not by the weights: correct. §2.4: long children b ℓ p_a + o(b); forbidden fast ≤ (3b/10)p_a + o(b),
slow ≤ (3b/10)p_a/a + o(b); remainder ≥ b p_a(ℓ − 3/10(1+1/a)) ≥ b p_a/100 ≥ 0.00653b (`growth`: exactly p_a/100 at
w = d). Within-pair repeats: |2t − 3t²| ≥ 1.5|t − 2/3|, affected length O(b^(−j−1/2)) per parent, O(√b) children;
parents near 2/3: O(1 + b^(j−1/2)) = o(b^j). Induction: c_j b^j clean long cells, c_j = 0.007·0.005^(j−1), minus
o(b^j) exceptional parents: sound at every fixed T. **Adversarial Z (my attempt to break it):** at b = 1000, Z
chosen greedily after seeing the cells to kill long cells leaves 70 = 0.070b long clean cells (claim ≥ 0.007b);
greedy by mass leaves clean/p₁ = 0.389. On the b = 60 G-shaped grid (hypothesis P ≤ b^(1/8−ε) NOT met: it needs
b ≥ 3^8) a greedy 18-letter exclusion leaves 34 clean prefixes against N·p(42) = 105.8 (ratio 0.32; random Z
0.69–1.43). Constant factors only; small b cannot test the asymptotic statement (union over 2^60 alphabets with mean
≈ 106 is not controlled there; the proof does not need such a union).

**(c) §3.** Statement used: TRANSFER (5) (|E G(t)(φ − Πφ)(z(t))| ≪ b^(−γi/2), tests bounded by one, G on the first r
digit pairs, φ on the next m pairs, m = ⌊ci⌋), with the sign identity of TRANSFER §4 (4^i E_σ[G_σφ_σ] = clean
indicator; refresh gives (z−2i+2)(z−2i+1)/b² = p_i/p_(i−1)), hypotheses 0 < c < 1/4, 100γ < min(c, 1−4c),
T = ⌈100/γ⌉, N ≥ b^((1−c+6γ)d), d ≤ b/10, b large; (5) is a deterministic bound over ALL bounded tests, so it holds
for every Z at once. Verified by both PR 206 reports (A: (d), (e); B: (d), (e)) for I = [1/2,3/4), z* ≥ 3b/4; the
changes are gaps 2–4 above. Grid: x = M_x((b−1)j + ρ), ρ ≡ rM_x^(−1) (gcd(P, b−1) = 1), t = (j + ρ/(b−1))/N: exact.
Continuum → grid at depth T: the depth-T event is a union of O(b^T) t-intervals, cost O(b^T/N), uniform in Z, ξ.
Error per step 4^i b^(−γi/2), normalized ≤ 16^i b^(−γi/2), sum o(1). Endpoints: only the left endpoint is used.

**(d) §4.** Residues r, −r: n ≡ 0, and b(b−1)/2 ≡ 0 mod b−1 for b even: sieve passed. Single suffix: |E ∪ W| ≤ 3s,
so (1) with z ≥ 7s gives L₀ ≫ N p(7s) sufficient rows (`join_of_left` applies: all of E ++ H avoids W). Group: one
residue and one SET of 2s low letters: M ≥ V/((b−1)C(b,2s)). U = Σw_K ≤ C N p(8s) (upper bound of (1), Z = [b]∖E,
z = 8s). Σ w_K v_K ≥ M L₀ (each sufficient row of y has key missing W(y)). `incidence` (D = 2^b ≥ number of keys):
some K with w_K ≥ L₀/(2·2^b), v_K ≥ M L₀/(2U) ≥ 1. Both sizes in (2) follow. Factors: 2^b, C(b,2s) ≤ 2^b, b − 1,
p(7s)/p(8s) = e^(−0.311s) (`constants.out`), p(7s) = e^(−1.03s) ≥ 4^(−s): all b^(−o(s)). Windows need not be equal:
correct (K ∩ W(y) = ∅ per suffix). Equivalence: V ≥ b^(δs) ⇒ sides b^((δ−o(1))s), b^((3/4+ε−o(1))s); conversely
every suffix of a nonempty all-pass rectangle on G passes both internal tests (E ⊆ forced digits, window W(y)), so
V ≥ |Y|. Limit stated correctly: losses 2^(O(b)) swamp a 2^(cb) scale for small c.

**(e) §5.** The three words: y² mod B = Q^s(Q^sη² mod P^s), y³ mod B = Q^s(Q^(2s)η³ mod P^s) (CRT, Q^s | y²), window
⌊Q^(3s)η³/b^(2s)⌋ = ⌊b^s(η/P^s)³⌋ (y³ < b^(3s)): exact, and V at (3, 20) recomputed by my code: 108 distinct-E,
V = 33 (as `check.py`'s row). What is dropped: only E(y) ∩ W(y) = ∅; then all clauses except that one hold (forced
lists rep-free, window misses every head letter), and nothing all-pass is claimed. Sizes: b = p·Q, Q = p^8 + 9,
log_b p → 1/9 < 1/8 − 1/100; prefix b^((7/9−o(1))s), suffix p^(s−1)/(2·9^s) = b^((1/9−o(1))s). This rests on PR 206
NOTES §2 (2) with U = ∅ (total mass 1 + o(1)) at A = 9 (hypotheses p^6 ≤ R ≤ p^A, p ∤ R met by R = Q): its §2.1, the
re-run of C4.36 at larger R, was checked by both PR 206 referees in outline only. Read, not re-derived by me.

**(f) Lean (read in full; not compiled by me).** Scan of rule 5 (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`,
`implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`): no hit.
`Join.lean` (defs `leftWord` = H(x) as top s digits of (xB)², (xB)³; `low` = E(y)):
- `common_sub`: commonTop b u v s ⊑ top s digits of u. Carries "D ⊑ H" (§1, §4).
- `dig_eq`: a ≡ c mod b^k, i < k ⇒ same digit i. Auxiliary.
- `forced_sub`: rootLen b/2 = s ⇒ forcedDigits b x y ⊑ low b y s ++ leftWord b x s (low digits of n^k = those of y^k).
- `family_cube`: b = PQ, P^(2s) | x, Q^s | y ⇒ (xb^s + y)³ ≡ y³ mod b^(3s) (no coprimality needed). §4.
- `same_window`: with rootLen b = 2s, joinWindow b x y = joinWindow b 0 y. "Window = W(y)".
- `join_of_left`: those hypotheses, n ∈ A b, (E ++ H) nodup and every letter of E ++ H outside the window ⇒
  `JoinPasses b x y`. Carries §4's single-suffix step only (gap 1).
`Mass.lean` (defs `cutoff` = d(a), `freq` = p_a):
- `margins`: for 2/3 ≤ a ≤ 1: 1/2 < a·d, 1/2 < d < 1, p_a = 2/5 + 19a/50, 13/20 < p_a, p_a/a = 1 + 1/a − 2d. §2.1.
- `growth`: w ≥ d(a) ⇒ w p_a − 3/10 p_a − 3/10 p_a/a > 13/2000. §2.4's subtraction (in units of b).
- `initial_margin`: (19/50)((199/200)² − 1/4 + (199/200)³ − 1/8) − 6/10 > 8/1000. §2.2 (value 0.0080379525, exact).
- `incidence`: finite keys ≤ D, Σw ≤ U, v ≤ M, ML ≤ Σwv, U, L, M > 0 ⇒ some key with L ≤ 2Dw, ML ≤ 2Uv. §4.
Ten theorems, four defs. **Not in Lean:** §2's geometry and Fourier estimates, TRANSFER, the grid count, (1), A_b
membership on the band, the passing of the final rectangle's pairs (gap 1), the sizes (2), §5. **Pinned:** `extract.sh`
takes lines 15–26 and 58–85 of `Basic.lean` (namespace, `len`, `dig`, `lowDigits`; `rootLen` … `A`) and 67–95 of
`Statements.lean` (`commonTop`, `forcedDigits`, `joinWindow`, `JoinPasses`) from the repository's audit copy
`F6FULL/.../upstream-2c578d2`, which I compared byte for byte with our pinned copy `Z12/src-df752ab`: identical; the
cuts fall on whole declarations (line 67 starts `def commonTop`, its doc comment 63–66 is left out; line 95 ends
`JoinPasses`). **For the compile:** `Mass.lean` imports `Mathlib.Basic.Real.Basic`; I know of no such module (the reals
are `Mathlib.Data.Real.Basic`). If it is absent from our Mathlib the file fails at the import, not at a proof.

**(g) §6 and scripts.** No step of the proof rests on `check.py`. Its "first" rows are consistent with my own counts
(637/6215 certified vs my 638/6216). Its G rows (b = 60, 80, 120) do NOT satisfy P ≤ b^(1/8−ε) (needs b ≥ P^8);
they only resemble family G. Recomputed: row (3, 20) suffix counts. Not recomputed: rows (5, 16), (3, 40), the
sampled prefix columns.

**(h)** Referee B's point; my small runs are in (b).

**(i) Kill rules of issue 207 (quoted in the assignment).** Lower bound at the fixed starting depth uniform over the
extra mask: met (§2, exceptions counted uniformly in Z, no union). Summably small normalized errors through the full
depth: met, conditional on TRANSFER (5). Correct implication for the actual common strings, residues and family window:
met (`common_sub`, `same_window`, residues r, −r; gap 1 is a missing citation, not a wrong step). Internal window
collision separated explicitly, no all-pass claim: met (§1 open point V; §5).

## What the record may state

"On family G (10 | b, s = b/10, b = PQ with gcd(P, Q) = 1, 3 ≤ P ≤ b^(1/8−ε), M_x = P^(2s), M_y = Q^s), for every
fixed ε ∈ (0, 1/8) and all b ≥ b₀(ε) (ineffective), for every alphabet Z of at least 7s digits and every residue
class mod b − 1, the proportion of multiples x of M_x in that class with x/B ∈ [1/2, 199/200) whose leading list H(x)
(top s digits of x² and of x³) is repetition-free in Z lies between c_ε p(z) and C_ε p(z), p(z) = (z)_(2s)/b^(2s).
Consequently, if V > 0 there is a single-mask all-pass rectangle on G with sides as in display (2), and at scale
b^Ω(s) such rectangles on G exist iff V ≥ b^Ω(s)." Level: written, contributed; read line by line by referee A;
conditional on TRANSFER (5) of PR 206 (checked by two referees for [1/2,3/4) and z* ≥ 3b/4; the band and alphabet
changes checked here only); Lean: local lemmas only (D ⊑ H, window on G, sufficient condition, margins, incidence),
compile pending elsewhere. **Must not state:** any lower bound on V; an all-pass rectangle (on G or elsewhere); (X) on
TZ3, (Q), item 1(b) as a whole, conjecture 4; a (1 + o(1)) asymptotic in (1); explicit constants or bases; the
equivalence at scale 2^(cb); alphabets below 7s, P above b^(1/8−ε), 10 ∤ b; that §5 gives an all-pass rectangle, or
that it is independent of PR 206 NOTES §2.1 (outline-checked). **Open list:** item 1(b) gains the reduction of
family G to the internal suffix count V (low words vs the window, on η < P^s); V itself is open.

## What I re-derived, what I only read

Re-derived: NOTES §1–§5 line by line (every explicit inequality in fractions, `constants.out`); §2 in full; the two
changes to TRANSFER; §4's counting and the incidence argument; §5's word identities and sizes. Only read: TRANSFER (5)
itself beyond the band- and alphabet-dependent places (relying on the two PR 206 reports); PR 206 NOTES §2 (fixed-letter
lemma, C4.36 re-run); issue 207 (the assignment's quotation). Not done: Lean compile (another agent).

## Rule notes (my slips)

Three foreground runs on the second machine (each under 30 s, `nice -n 19`, own `timeout` shorter than the call's),
each after a busy count of 0 read in its own call. Slip: `setrlimit` was refused there, and only `level1.py` carried a
working memory check (RSS); `constants.py` and `gridG.py` had no enforced bound (max RSS 16 and 29 MB, printed). Slip on ivory: one Python edit of this report (string replacement, under a second) ran WITHOUT `timeout 20`, `nice`
and `ionice -c3` (I put `timeout 20` on a following no-op by mistake). Otherwise nothing run on ivory but file handling. Nothing of mine left running on either machine.
