# Referee report on TL/EFFECTIVE.md (the tail law made effective)

A tail-nice residue is not a nice number: it says only that the last (b − 1)/2 digits of r² and of r³ are b − 1 distinct
digits.

*Written 2026-12-23 17:35 UTC (from `date -u`) by an independent referee, working alone. Read: `TL/EFFECTIVE.md` (all), the brief of line TL (not published),
`TL/e/b1check.py`, `asym.py`, `check.py`, `b1check_out.txt`, `OPEN.md` P2, `Z3/REFEREE-P2.md`, the outside paper
`paper/Conjecture_3.md` lines 127–183 (Section 3; data, nothing run from the clone). My scripts and outputs: `TL/e-ref/`.*

Labels: **proved here** (argument in this report), **verified by computation** (script, command, output), **read**,
**a source's claim (unchecked)**, **my judgement**.

## Verdict per item

1. **Statements: correct.** T_k, the model b^k(b)₂ₖ/b^(2k), the range 1 ≤ k ≤ (b − 1)/2 (the full range: 2k distinct
   labels in [b] force 2k ≤ b, i.e. k ≤ (b − 1)/2 for odd b), and T_K(b) ≥ (1 − 10⁻⁶)·b!/b^K > 0 (K = (b − 1)/2,
   (b)_(b−1) = b!) is exactly the existence of a tail-nice residue in P2's sense (the low K digits of r² and of r³,
   b − 1 distinct values). Proved here (by definition).
2. **Lemmas 0–4 and the induction: proved as stated.** Every line and constant recomputed (below). The centring for
   primes is exact as claimed. The error is relative at every step and accumulates additively in R_d; Lemma 1 covers
   d ≤ 16. One sentence to add (repair R2).
3. **Finite part: proved with a repair (R1).** The double-precision sum is replaced by my exact-integer upper bound:
   Σ_{17≤d≤1500} ε_d ≤ 1.36636·10⁻⁷ at b = e⁵⁴ (author: 1.37·10⁻⁷); tail Σ_{d>1500} ≤ 2.18·10⁻¹⁸ with κ₁ = 0.02968,
   κ₂ = 0.06225 (author's values confirmed). b = e⁵⁴ is the worst case: proved (Lemma 0(c) plus R2).
4. **Threshold: consistent.** What is proved is b ≥ e⁵⁴ = 2.8308·10²³; 3·10²³ is a weaker round-up. Just below, the
   geometric tail (d > 1500) is what fails (verified by computation, float diagnostic only): at ln b = 53.25 the best
   tail is 1.0·10⁻⁴, at 53.0 it is 8.7; the finite part is not binding (2.9·10⁻⁷ at ln b = 52.5). The method's
   asymptotic limit with these lemmas: ln b > 52.05 (author 52.07; agrees within grid resolution).
5. **Witnesses: all 110 verified** (verified by computation, my own program from P2's definition): every prime
   5 ≤ b ≤ 613 has exactly one line, every line passes, none needs zero-padding (r² ≥ b^(K−1) in every case).
6. **Against the paper: faithful, self-contained, new.** Nothing of the paper is used as a black box; every lemma is
   re-proved in the report and checked here. The paper has no explicit b₀ ("for sufficiently large b", "T = 10000"; read,
   l. 176), so the explicit threshold is new. The architecture (sign trick, block step, wrapping + Fejér/Weyl offset
   lemma, centring, projection) is the paper's and is credited as such; the changes (biased signs with √q_r via
   Cauchy–Schwarz, k = m − 1 with exact prime centring, the √gcd sums, Lemma 0(b), Lemma 1) are the report's own.
7. **Judgements: mostly labelled; two wordings to fix (R3).** The cost fit is labelled [J] ("least squares by eye on
   the band means"); the feasibility limits past b ≈ 700 sit under "Extrapolated [J]". But Summary item 3 ("so neither side
   will close this gap") and the sentence "the method of §2 cannot go below about e^52 without a new idea" are stated
   without a label; they are judgements.
8. **Two sentences for P2:** at the end.

## Repairs

- **R1 (finite part).** Replace "evaluated in double precision … [V]" by the exact evaluation: `TL/e-ref/fincheck.py`
  (floats only choose m and θ; each term is bounded above in integer arithmetic with e^(−27) ≤ (10¹⁵/2718281828459045)²⁷
  rounded up, √2 ≤ 1.414214, √19 ≤ 4.3589015, exp(bΛ(2d/b)) ≤ 1 + 10⁻¹⁵, θ = 1 − j/10⁶ exact, every term rounded up to
  a multiple of 10⁻⁶⁰). Output `TL/e-ref/fincheck_out_54.txt`: sum ≤ 1.366357·10⁻⁷, largest term 1.704·10⁻⁸
  (d = 28, m = 1, θ = 1 − 0.068966). The tail uses Decimal at 50 digits (correctly rounded ln/exp); κ₁, κ₂ have margins
  ≥ 0.029 against rounding of order 10⁻⁴⁵.
- **R2 (monotonicity in b, one sentence).** For b > b₁ the depths 1500 < d ≤ (b − 1)/2 are covered by the tail bound,
  whose prefactor dψ(x) does not depend on b and whose other factors b^(−m/2), b^(−s/2) decrease in b; for
  d ≤ 1500, exp(bΛ(2d/b)) is nonincreasing (Lemma 0(c)). So the sum at any b ≥ e⁵⁴ is at most the sum at e⁵⁴ over all
  d ≥ 17. The report says "every factor is nonincreasing" but not that the longer range of d is covered.
- **R3 (wording).** "with a margin of six orders of magnitude" (Summary item 2) is wrong: the finite sum is a factor
  3.6 below its allowance 5·10⁻⁷. `b1check.py` prints OK against 1/4 (its header names THEOREM.md), not 5·10⁻⁷;
  harmless, but the report should cite the 5·10⁻⁷ test. Label Summary item 3 and the "cannot go below e^52" sentence [J].

## Line-by-line check (proved here unless marked)

**Lemma 0.** (a) −ln(1 − i/b) is squeezed between b∫ over [(i−1)/b, i/b] and over [i/b, (i+1)/b] of −ln(1 − t);
∫₀^z −ln(1 − t)dt = Λ(z) (derivative of (1 − t)ln(1 − t) is −ln(1 − t) − 1). (b) g″ = 1/(1 − z) − (c²/2)/(1 − cz) ≥
(1 − c²/2)/(1 − z) > 0 since cz ≤ z; g(0) = 0 gives g(z)/z nondecreasing; 2 − Λ(c) = ψ(1 − c) with
1 − c = (2m + 1)/(2d). Needs 2d ≤ b, true. (c) d/db[bΛ(j/b)] = z + ln(1 − z) ≤ 0; ψ′ = −ln x. Consequences: Λ(z) ≤ z
gives 1/p_d ≤ e^(2d). All correct.

**Lemma 1.** Root: r₀² ≢ r₀³ iff r₀ ∉ {0, 1}; excluding 2/3 makes r₀(2 − 3r₀) a unit. Depth j ≥ 1: digit j of
(n + tb^j)² is (⌊n²/b^j⌋ + 2nt) mod b = A + 2r₀t (the t²b^(2j) term is above digit j); same for the cube with 3r₀²t.
Two bijections, ≤ 2j bad t each, one t with x = y: ≥ b − 4j − 1 continuations. 3 + Σ_{j=1}^{d−1}(4j + 1) =
2d² − d + 2 = 498 at d = 16. Upper: Λ(z) ≤ z² for z ≤ 1/2 (series z²/2 + z³/6 + …), exp(1024/10¹⁰) ≤ 1 + 1.03·10⁻⁷.
Correct. This covers every d < 17.

**Lemma 2.** P²z² ≡ 0 mod b^d since 2r ≥ d; 3xP²z² ≡ 0 likewise; 2xz ≡ 2az, 3x²z ≡ 3a²z mod B since B | P. Correct.

**Lemma 3** (each use of r ≥ 4m + 12s marked ★). H = b^(m+2s), Y = b^(2m+6s), ρ = b^(−s)/B.
3HY = 3b^(3m+8s) ≤ P ★; ρB = b^(−s) ≤ 1/2.
Shift: point masses of x′ = w + By are ≤ 1/P and equal 1/P on [BY, P): TV ≤ BY/P = b^(3m+6s−r) ≤ b^(−m−6s) ★.
⌊x′²/P⌋ mod B = ⌊B·{x′²/(PB)}⌋: correct; a(x′) = w mod B exactly uniform; the joint TV is ≤ E_w of the conditional
TV (a is a function of w). Fejér: K_H ≤ 1/((H + 1)sin²πt) ≤ 1/(4(H + 1)t²), τ ≤ 1/(2(H + 1)ρ),
2τ ≤ B b^s/H = b^(−s). Enlargement: B²((1/B + 2ρ)² − B⁻²) = 4ρB(1 + ρB); each point in ≤ 2 × 2 enlarged cells (2ρB < 1);
∫|f| ≤ ‖f‖₂ and ‖f‖₂² ≤ Σ|ν̂|² (|K̂| ≤ 1). Energy: I re-derived the phase [3lvX² + (2hv + 3lBv²)X + hBv² + lB²v³]/P;
X = w + By is complete mod P as w runs over [0, P). Gauss bound: X = Y + u gives |S|² = p^n Σ_{p^n | 2αu} e(·) ≤ p^(n+t)
for odd p. l = 0: 0 < |2hv| < 2HY < P, only v = 0, 1/Y. l ≠ 0: |α| = 3|lv| < 3HY ≤ P, gcd(3lv, P) = gcd(lv, P) (p ≠ 3).
Σ_{v≤N} √gcd(v, p^r) ≤ N(1 + Σ_{j≥1}(p^(j/2) − p^((j−1)/2))p^(−j)) = N(1 + p^(−1/2)); hence c = 2(1 + b^(−1/2)) (crude
but valid: Pr(|v| = k) ≤ 2/Y). Totals: ((2H + 1)² − 1)/Y = 4(1 + 1/H)H²/Y; H²/√P = b^(2m+4s−r/2) ≤ b^(−2s) ★ (this is
where the constant 12 is forced). Collect: b^(−m−6s) + b^(−s) + 4b^(−s)(1 + b^(−s)) + 4b^(−s)√(4(1 + 1/H) + c²(2 + 1/H)),
and at b ≥ 10¹⁰: 4√12.0002 = 13.857, total ≤ 18.857·b^(−s) ≤ 19b^(−s). Correct.

**Lemma 4.** Sign identity: for fixed labels, E_σ[S_σF_σ] = θ^(2r)(1 − θ)^(2m)·1[all 2d distinct] (a repeat inside a
group kills the indicator, a repeat across groups needs both signs). Main term: Π_k (k = m − 1) replaces the top digit of
each coordinate by an independent uniform label; averaging signs gives c_θ·1[E_(d−1)]·(b − 2d + 2)(b − 2d + 1)/b² =
c_θ·1[E_(d−1)]·p_d/p_(d−1); exact. Error: b | x forces digit 0 of x² and x³ both 0, so S_σ = 0 unless a is a unit;
S² = S and S|Ψ|² ≤ 1[a unit]|Ψ|², a [0, 1]-valued function of (a, C₂, C₃) (|Ψ| ≤ 1 as G ∈ [−1, 1]); E_σE_xS_σ = θ^(2r)q_r.
Π_k is the projection onto functions invariant under b^k(Z/B)², so Ĝ = F̂ off the set {b | u and b | v} and 0 on it.
**Centring exact for primes (proved here):** for a unit a, v_b(2u + 3av) = min(v_b(u), v_b(v)) when these differ (p ∤ 6),
which is 0 on the support of Ĝ, so no solution; if v_b(u) = v_b(v) = 0, then a ≡ −2u/(3v) mod B: exactly one unit,
fraction 1/φ(B) = 1/(b^(m−1)(b − 1)) of the units. Hence E ≤ B⁻¹Σ|Ĝ|² ≤ b^(−m)E_wF_σ, E_σE_wF_σ = (1 − θ)^(2m)p_m.
c_θ⁻¹θ^r = θ^(−r)(1 − θ)^(−2m) and √(A + Δ) ≤ √A + √Δ give the stated bound. Correct. (For a prime power b = p^e with
e ≥ 2 the valuation argument fails; the lemma is rightly stated for primes only.)

**Theorem.** Parameters: s = ⌊(d − 5m)/12⌋ ≥ 1 forces d ≥ 17 at m = 1 (r = 16 = 4 + 12), and r = d − m ≥ 4m + 12s ≥ m.
Strong induction R_j ≤ 2: the step at d uses only R_r, r = d − m < d. Dividing Lemma 4 by p_d with √q_r ≤ √2·√p_r and
√p_r/p_d ≤ exp(min(dψ(x), bΛ(2d/b))) (the second via √p_r ≤ 1 and Lemma 0(a)) gives exactly ε_d. Telescoping from
R₁₆: R_d ∈ [1 − 498/b − 1.37·10⁻⁷, 1 + 2·10⁻⁷ + 1.37·10⁻⁷] ⊂ [1 − 10⁻⁶, 1 + 10⁻⁶] and ≤ 2, closing the induction. The
error is relative at every step (Lemma 4 is divided by p_d before summing), so the exponential smallness of p_d plays
no role beyond the factor √p_r/p_d, which is paid for in ε_d. Tail (recomputed): x ≤ 0.054 + 1.5/d ≤ 0.055,
ψ(0.055) = 1.214523; s ≥ (0.73d − 16)/12; κ₁ = 0.054(27 − ln(50/3)) − ψ − ln(1/0.94) = 0.029677;
κ₂ = 0.73·54/24 − ψ − ln(1/0.94) − 0.108 ln(50/3) = 0.062253; constant of the second term ln√2 + ½ln19 + 2ln(50/3) + 36;
geometric sums from 1501: 2.18·10⁻¹⁸. Join at 1500 correct (finite part covers 17..1500, tail 1501..∞).

## The Theorem as it stands after this reading

For every prime b ≥ e⁵⁴ (≈ 2.83·10²³; in particular every prime b ≥ 3·10²³) and every 1 ≤ k ≤ (b − 1)/2,
|T_k(b)/(b^k·(b)₂ₖ/b^(2k)) − 1| ≤ 10⁻⁶; hence T_((b−1)/2)(b) ≥ (1 − 10⁻⁶)·b!/b^((b−1)/2) > 0, and a tail-nice residue
exists for every such b. Written proof (EFFECTIVE.md §2 with R1, R2), refereed once (here), not in Lean.

## Computations (verified by computation)

- Witnesses: `cd TL/e-ref; nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 300 python3 -I wcheck.py ../e/witnesses.txt'`
  → `wcheck_out.txt`: "primes 5..613: 110 lines: 110 missing: [] extra: []", "verified 110 failed []", no padded case.
  Own code: digits from divmod on the full integers r², r³, and again from r² mod b^K, r³ mod b^K; trial-division primality.
- Finite part and tail: `… timeout 120 python3 -I fincheck.py 54 1500` on ivory (5.6 s, load 0.24) → `fincheck_out_54.txt`.
- Threshold diagnostic (floats, not a proof): `diag.py` on the M4 (`~/claude/tl-ref/`, nice 19, one process, busy count 2
  read before) → `diag_out.txt`.

## What I did not check

The search program `tsearch.c` and the cost table (not needed: witnesses are checked from scratch); `energy_check.py`
(a sanity check, not used by the proof); the [J] numbers 45.7 and 42.3 for other kernels (unwritten, rightly labelled);
the paper's Section 3 beyond reading it for faithfulness (its checking is `Z3/REFEREE-P2.md`'s).

## Two sentences for the public record (P2)

> Tail-nice residues (an r mod b^((b−1)/2) whose square and cube end in b − 1 distinct digits; these are not nice numbers)
> exist for every prime 5 ≤ b ≤ 613, by computation (110 witnesses, each checked by two independent programs). For every
> prime b ≥ 3·10²³ a written proof (refereed once, not in Lean), which makes every constant explicit along the architecture
> of Section 3 of the outside proof of conjecture 3, gives |T_k(b)/(b^k(b)₂ₖ/b^(2k)) − 1| ≤ 10⁻⁶ for all
> 1 ≤ k ≤ (b − 1)/2 and hence a tail-nice residue; the primes 613 < b < 3·10²³ remain open.

## Dead end (for DEAD-ENDS.md, my judgement backed by the diagnostic)

With Lemmas 0–4 as written the scheme cannot pass below ln b ≈ 52.05: at depth d ≈ (b − 1)/2 the normalisation
√p_r/p_d ≈ e^(dψ(m/d)) (ψ ≥ 1) must be paid by b^(−m/2) and b^(−(d−5m)/24), and the best (m/d, θ) balances at
ln b ≈ 52.05; lowering b₁ substantially needs a different offset lemma (smaller constant than 12 in r ≥ 4m + 12s) or a
different normalisation, not finer bookkeeping.

## Hygiene

No subagents. ivory: three short runs, each in the full IVORY-RULES form with load read before (0.19–0.34), longest 5.6 s;
files only in `TL/e-ref/` and this report; nothing under /tmp or /dev/shm. M4: one run (`diag.py`, under 5 min,
foreground, `timeout 280`), busy-process count read first in a separate call (2); file only in `~/claude/tl-ref/`; no
sleep anywhere. Final `ps` on ivory and the M4: nothing of mine running. Nothing in `TL/e/` or `EFFECTIVE.md` changed;
nothing from the clone run; nothing pushed or sent. Rules not followed: none.
