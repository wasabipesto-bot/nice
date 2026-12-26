# PR 162 (`contrib/lumen/all-tails/`, issue 161): referee A

Report written 2026-12-26, finished 02:18 UTC (`date -u`). Lean not compiled by me. Working files `contrib-checks/pr162/A/`
(`FIRST.md`, `refA.py`, `consts.py`, outputs `a.out`, `b.out`, `c.out`, `consts.out`); computed on the M4 in
`contrib-check-pr162-a`, one foreground process at a time, busy count read before each start (2, 4, 4, 3).

## Verdict

**PROVED AS STATED, in writing, non-effectively** (the slips below are harmless and need no repair). Every step of
§§1–6 was read line by line; I found no failing step. The one outside input, Proposition TV, is used exactly as it is
recorded (TL.2: `W3/TL-2Q-PE-REFEREE.md` §3, second reading `W3/TL-2Q-TV-READER.md`), with its hypotheses checked.

## Recordable statement

There are an ineffective b₀ and an absolute constant (13 suffices from the text) such that for every integer b ≥ b₀
and every 1 ≤ d ≤ ⌊b/2⌋ (saturation included, both parities), with T_d, M_d = (b)_(2d)/b^d the objects of our TL
entries and P2, ρ_d = T_d/M_d, D = ⌈ln b⌉, τ the divisor count and c(b) the largest t with t² | b:
|ρ_d − 1| ≤ 13·D²·τ(b)²·c(b)/b, and |ρ_d − ρ_D| ≤ b^(−10) for D ≤ d ≤ ⌊b/2⌋. Consequently T_(i+1) ≤ (b − 2i)·T_i for
every D ≤ i < b/2 at every b ≥ b₀, and (with TB.8, Theorem H (a)–(c)) Conjecture T at every level for b = 2q,
q ≥ q₀ prime, q₀ ineffective. b₀ is astronomically large: the step of §4 needs ln n ≳ 84·ln H*, n ≈ ln b/(2 ln H*),
H* = (2^4096)!, so ln ln b₀ ≳ 84·2^4096·2838. Nothing is said about the existence of a nice number (the notes say so).

The model is the same (b)_(2d)/b^d at every base; no parity weights appear, and none are needed: the deviation of
our TB.2/TB.3 weights sits in the error term (depth one exactly: ρ_1 − 1 = (1 − ∏_(p^a‖b)(1 + p^⌊a/2⌋))/(b − 1),
of size ≤ τ(b)c(b)/b; checked for 3 ≤ b ≤ 2000).

## The argument as I verified it

- **§1** h = product of whole primary factors ≤ J = 2^4096, h ≤ J! = H*; n = ⌊ln b/(2 ln H*)⌋, H = h^n ≤ √b. Then s > 1
  for b > H*, so in every family (primorials, 2^i·3^j, prime powers, 2q, primes) a surviving mode has a prime p | s with
  p^w > J. p_i(A) ≥ (2e)^(−2i) from (K)_(2i) ≥ (K/e)^(2i) (log-concavity; exact check K ≤ 300) and K ≥ b/2 + i.
- **§2, (2)** Sign separation (4^i, conflicting signs on a shared letter), W = C(x) + (2a, 3a²)z mod B (B | P),
  conditional mean over classes mod h^m s^k, Cauchy–Schwarz to E_x|E_z f|², TV as recorded (r = i − ⌊i/6⌋ ∈
  [5m, 5m + 5]; τ(b^r) ≤ (b^r)^(1/200) ≤ b^(m/20) for large b), Parseval, survival: Q ∤ h^m s^k ⇒ some p | s with
  v_p(Q) = β > wk, so p^β > J^k; p^β | a(2u + 3v′a) ⇒ p^g | a or p^g | 2u + 3v′a, g = ⌈β/2⌉, probability ≤ 4p^(−g) ≤
  4J^(−k/2) (p = 2, 3 included). The undoing of the projection: h^m s^k = b^k h^l, each upper word uniform in its
  class mod h^l (s^l members), and (F)_(2l)/(b^(2l)·p_i(A)) = 1/p_j(A) exactly, as the notes say
  (since (K)_(2j)(K − 2j)_(2l) = (K)_(2i)). Exact control: the main term computed by the notes' formula equals the
  directly projected probability at 9 toy splits, equals ρ_i when h = b and ρ_j when h = 1 (`c.out`).
- **§3, (3)–(4)** D_n − D_(n−1) = sum over the H² − (H/h)² modes with h ∤ u or h ∤ v′ (the depth-(n−1) words are the
  first n − 1 letters of each word; b^(n−1) ≡ 0 mod h^(n−1); same j = d − n, same S_v); the order average P_u;
  E|P_u|² = 1/n! when u·b^r mod H are distinct (true for h ∤ u, (h, s) = 1: the Lean lemma); (3/H)^n residue bound;
  identity (3) (both weights are b^j/(K)_(2j+n)), admissibility |A ∪ [z]| + j = |A| + d. Exact controls: identity (3)
  in 32 cases (b = 6, 7, 8, |A| ≤ 2, j, n ≤ 2); the mode expansion, |E e_H(uX + v′Y)| ≤ E|P_u| and E|P_u|² = 1/n! at
  five toy settings (b = 6, 10, 12, 15, 12 with h = 2, 2, 3, 3, 4; floating point, error ≤ 1.1e−14).
- **§4** H²√(3^n/n!) ≤ (3eH*⁴/n)^(n/2) (H ≤ H*^n, n! ≥ (n/e)^n) ≤ b^(−20) eventually; R = b^5 dominates (2e)^(2D)
  once ln b > 2.53; ≤ b/2 steps of 2b^(−40) + b^(−15) sum to ≤ b^(−10); the strong induction over depth, simultaneous
  over all admissible A, uses ρ_j(A ∪ [z]) only at j = d − n < d. Correct.
- **§5** Digit i ≥ 1 of v², v³ moves by 2uz, 3u²z mod b; collision probabilities gcd(2u, b)/b, gcd(3u², b)/b,
  gcd(u(2 − 3u), b)/b; initial pair b | u²(u − 1); mean gcds ≤ 6τ²c (measured max ratio 0.125 for b ≤ 2000), initial
  pair count ≤ τc (equality at primes); C(2d, 2) < 2d²; 1 − p_d ≤ 2d²/b (exact b < 120). 1 − T_d/b^d ≤ 12d²τ²c/b
  checked against exact T_d at 116 pairs (b ≤ 40, 48, 60; d ≤ 3).
- **§6** M_(i+1)/M_i = x(x − 1)/b, x = b − 2i; ρ_i ≥ 1/2 and b(ρ_(i+1) − ρ_i) ≤ 1/2 give level i (the Lean `step`).
  For i ≥ D the increment is ≤ 2b^(−40) + b^(−15) from (4), at i = D and at the last levels alike, so the
  assignments' heaviest point is answered: the per-level estimate is (4), not the headline (1). TB.8 cited as
  recorded (Theorem H (c) gives levels 1–4, (a) odd i ≥ 3, (b) even i ≥ 6; all i < D once q ≥ 96D² + 16D).

## Slips (no repair needed)

1. §2: "m ≥ i/7" holds only for i ≥ 35 (fails at i = 29) and "k ≥ i/8" needs about i ≥ 120; both are covered by i ≥ D,
   b large. The bound (2) also needs ln b ≥ 10,495 (b-part: 224·(ln 16e² + 40 + ln 8)); the J-part closes at every i
   (exponent −43.95 per level). Absorbed in "sufficiently large".
2. §6 cites TB.8 for "levels 1, 2, 4"; Theorem H (c) gives 1 to 4. Harmless.
3. `Mixed.lean` imports `Mathlib.Basic.Real.Basic`; the usual module is `Mathlib.Data.Real.Basic`. I could not check
   our Mathlib (none on ivory); see the compile report.

## The §6 explicit alternative (conditional on PR 160)

Arithmetic only: at ln b ≥ 2760, 2·3200·196·(ln b)²·b^(−1) < 1 (log 29.9 against 2760) and b^(−2.10) + 2b^(−3.6) <
1/(2b); TB.8 at i = 1080 needs q ≥ 111,991,680. The inputs (PR 160's (1), §6, (9)) were not checked by me; the
explicit statement stands or falls with PR 160.

## The contributor's checks (read, not run)

`primary()`: the prime-power survival count for p^β ≤ 2^7, 3^5, 5^3, 7², 11² (108,095 = Σ(p^(2β) − p^(2β−2)), confirmed);
would catch a wrong slope-gcd step. `residue_projection()`: b^k h^l bookkeeping and frequency distinctness at toy
coprime splits. `inversion()`: the exact mode expansion of D_n − D_(n−1) (cyclotomic). `start()`: §5 budgets to 1000
(the initial pair only against 6τ²c, weaker than the text's τc). None tests the size of (2), (4) or TV, nor any
instance of the theorem, as the notes say. My own versions: survival at 84,167 primitive pairs (p ≤ 13), max ratio
3/4 of the bound; frequency separation for h, s ≤ 12, n ≤ 5: 0 failures.

## Lean (`Mixed.lean`, read)

Scan: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom` declaration, `opaque`; the only hits are the two `#print axioms` lines.
`frequencies`: for 0 < h, h ∤ a, (h, s) = 1, i ↦ a(hs)^i mod h^n is injective on Fin n (the distinctness of §3).
`step`: for reals b > 0, 1 ≤ x ≤ b, r ≥ 1/2, b(t − r) ≤ 1/2, M ≥ 0: t·(x(x − 1)/b·M) ≤ x·(r·M) (the §6 algebra). Both
proofs read as correct. They prove neither (1), (2), (4), TV, nor the induction: everything substantive is in writing.

## Not checked

TV re-derived only to the extent of its hypotheses (relied on as recorded); the divisor bound τ(N) = N^(o(1)) taken as
standard; PR 160; the notes' remarks on prime-power and 2q rates; nothing numerical of the theorem (b₀ unreachable).

## What it changes

P2: answered for every sufficiently large integer base, all depths ≤ ⌊b/2⌋, non-effectively (Z3.6/TL.2/TL.3 stay the
explicit statements). P1: Conjecture T at levels i ≥ ⌈ln b⌉ for b ≥ b₀; levels below ⌈ln b⌉ need PR 164 except at
2q (TB.8). TL.2–TL.4: their ranges at 2q are subsumed qualitatively, not at their explicit ln b ≥ 2,760.

## Rule breaches

None known. Nothing of mine runs on the M4 (all runs were foreground and finished; process count 0 at 02:18 UTC).
