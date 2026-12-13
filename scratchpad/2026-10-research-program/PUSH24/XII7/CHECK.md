# CHECK of XII-7 (`PROOF.md`): independent check (Opus), 2026-12-13 16:26–16:41 UTC

Checker's files: `check2/` (scripts and outputs; nothing else edited, no imports from other directories).

## Verdicts

| statement | verdict |
|---|---|
| Theorem 1 (resonant certificate) | **Holds as stated**, given the XII5 inputs [X5.1–X5.5], [X5.8(i)]. I re-derived it line by line. I did not re-derive the XII5 inputs; they were checked yesterday. |
| Corollary P1 (prime m) | **Holds.** Every constant was re-derived. |
| Lemma H (half-sample) | **Holds.** The algebra was re-derived and an own numerical test passed. |
| Lemma S, Corollary V, Lemma D, Lemma Z, Lemma X | **Hold.** Re-derived; Lemma X also checked by own definitional code. |
| Theorem P, analytic part (prime m ≥ B_P = 14,287,922) | **Holds.** B_P recomputed at 50 digits: identical. |
| Theorem P, computational part (458,509 primes in [6,880,923, B_P)) | **Holds.** The computation is exact and complete; an independent re-implementation agrees line by line where compared. |
| §3.7 (ends ⇒ no nice two-run number) | **Holds.** |
| Lemma R | **Holds** (proof re-derived; not tested by me). It is not used by Theorem P. |

**No ERROR and no substantive GAP found.**

**Theorem P as I would sign it.** Let m be prime with m ≥ 6,880,923, and b = m + 1. Then every digit 1 ≤ x ≤ m − 1 has J(x) < m/10 and K(x) < m/10. Consequently base b has no nice number whose digits form two runs. The proof uses three inputs:
- [C12], the reduction;
- the XII5 lemmas [X5.1–5], [X5.8(i)];
- an exact finite computation for m < 14,287,922.

## 1. Statements and chain (as read cold)

- **Theorem 1.** Setting:
  - m = G·M with M prime and M ∤ x.
  - There is an end of length E ≥ 7, and T = ⌊(E − 5)/2⌋ ∈ [1, M].
  - ρ = √(m/d)/T, with d = gcd(x³, m).

  Then the average of the minorant f, periodised over the drift lattice b/M, is at most (M/b)[ρ(b/n₂ − ½) + π²/(12b³)]. The average is taken over the square-digit law v and the cube-position Fejér law w_T.
- **Corollary P1 (G = 1).** D_T(X/m)·|P₁||Q₁| ≥ κ(m, T), where:
  - κ(m, T) = [1 − (√m/T)(4b/T − 1) − 3π²/(2b³)]/(1 + 2/b);
  - P₁ and Q₁ are the means of e(a_i/b) over i ∈ I and of e(b_j/b) over j ∈ J;
  - I and J are the median-split halves (size n₂ = ⌈T/2⌉) of the T-term progressions a_i = [l + (k_c + i)s]_m and b_j = [js]_m.
- **Lemma H.** For any real θ_0, …, θ_{T−1} and any J ⊂ {0, …, T−1}:
  |Σ_J e(θ_j)| ≤ (√2/4)T + ½|S₁| + (√2/8)|S₂|, where S_h = Σ_{j<T} e(hθ_j).
- **Chain for m ≥ B_P.** Suppose an end is ≥ m/10. Then, with E = ⌈m/10⌉, T ≥ t = (m/10 − 6)/2, and κ(m, T) ≥ κ(m, t):
  1. P1 gives D_T(X/m) ≥ κ > ¼ (C1). Lemma D(a) then gives ‖X/m‖ < 1/T.
  2. (C2) together with Lemma D(b, c) gives |τ| ≤ 7.
  3. Corollary V with (C3) gives a small residue: for h = 1 or 2, |σ| ≡ hs satisfies |σ|³ < m − 392.
  4. Lemma Z then forces x ≡ ±1.
  5. Lemma X handles x = 1 and x = m − 1: J ≤ 1 and K = 7. Contradiction.
- **Chain for [6,880,923, B_P).**
  1. Lemma G1 gives |τ| ≤ 10. G1 is the same as XII5's Corollary P′ at α = 1/10; I confirmed both.
  2. Computation G2 exhibits a square–cube collision inside both windows of length ⌈m/10⌉, for every digit with x³ ≡ τ and 0 < |τ| ≤ 12, other than 1 and m − 1.
  3. Lemma X handles x = 1 and x = m − 1.

## 2. Re-derivations, in the author's order of suspicion

### §2: M | r_h, and |U(m)| = D_T

- **M | r_h for h ∉ Mℤ.** Take 1 ≤ |h| ≤ 2m − 1 with M ∤ h. Then ℓ = m/gcd(h, m) has v_M(ℓ) = v_M(m) ≥ 1. Since M ∤ x and M is prime, M ∤ X, so M ∤ e₀ = gcd(ℓ, X). Hence M | r, r ≥ M ≥ T, and r | m/d gives √r ≤ √(m/d). **Correct.**
- **The boundary frequencies.** Inside |h| < 2b, the only frequencies outside the range of [X5.8(i)] are ±2m (which is in Mℤ) and ±(2m+1). For ±(2m+1), F(2 − 1/b) ≤ π²/(24b³). **Correct.**
- **Subtracting the mass.** Subtracting F(0)|V(0)| = ½ from the [X5.5] mass is legitimate, because every term of the mass is ≥ 0.
- **Poisson identity (2).** ĝ(ξ) = (1/b)F(ξ/b)e(−ξ(y+½)/b). Summing over the lattice (1/M)ℤ gives Σ_n g(φ + n/M) = M Σ_k ĝ(kM)e(kMφ). **Correct.**
- **|U(m)| = D_T(X/m).** m·φ(k) = X·C(k,2) + X(km+1)/m², and the first term is an integer. So the phase is Ω_{k₀} + κX/m, and the Fejér sum gives Σ_κ w_T(κ)e(κz) = T⁻²|Σ_{j<T} e(jz)|² = D_T(z) ≥ 0. This is exact: there is no sign issue and no condition on τ.
- **|V(m)| = |P₁||Q₁|.** This uses e(−m y/b) = e(y/b) for integer y, and y_p ≡ A + εm + a_i − b_j (mod b) on I × J. **Correct.**
- **P1 constants.** Re-derived:
  - ½ − 2F(m/b)|VU| − 2F(2m/b) ≤ ρ(b/n₂ − ½) + π²/(12b³);
  - F(2 − 2/b) ≤ π²/(3b³);
  - 4F(1 − 1/b) = 1 + 1/b + sin(π/b)/π ≤ 1 + 2/b;
  - 2ρ(b/n₂ − ½) ≤ (√m/T)(4b/T − 1).

  These give κ exactly as stated.

### Lemma H

- **The identities.** With β = 1/√2:
  - c − cos = (cos − β)²/(4β);
  - c = (½ + β²)/(4β) + ½cos + cos(4πt)/(8β) = √2/4 + ½cos 2πt + (√2/8)cos 4πt.

  Since c ≥ 0, summing over J ≤ summing over all T. **Correct.**
- **Where "√2/2" comes from.** It is (√2/4)T divided by n₂ ≥ T/2, in Corollary V.
- **Strictness.** The inequality the chain needs is strict: ν(Λ*, b) < κ, condition (C3). It holds strictly at B_P (margin 1.5·10⁻⁸) and fails at B_P − 1.
- **Own test** (`check2/lemh.py`): 3,000 samples (random, clustered, progressions). The best subset over 720 directions reaches at most 0.99998 of the bound.

### Lemma S, Corollary V, Lemma D, Lemma Z

- **Lemma S.** It uses a_i/b = a_i/m − a_i/(mb), and the geometric sum ≤ 1/(2‖hs/m‖). Correct.
- **Corollary V.** The constant (1 + √2/4)/(2Λ) + π(2 + √2)/b is recomputed exactly.
- **Lemma D.** (a) follows from sin πu ≥ 2u. (b) follows from tan Ty ≥ T tan y. (c) follows because sinc decreases on (0, π]. Correct.
- **Lemma Z.**
  1. (hs)³ ≡ h³X² ≡ h³τ², and the bound gives equality in ℤ.
  2. Hence τ² is a cube, so τ = t₀³ and s ≡ t₀².
  3. Then x·t₀² ≡ t₀³ gives x ≡ t₀.

  Correct.

### Threshold B_P, recomputed (`check2/consts.py`, 50-digit decimal with my own sine)

- **B_P.** The least m with (C1)–(C3) is **14,287,922**. At B_P: κ = 0.581999946, D_t(8/m) = 0.572789544, Λ* = 12.1326005, ν = 0.581999931. (C3) binds; at B_P − 1 it fails by 1.7·10⁻⁹.
- **Monotonicity.** On 19,197 geometric grid points in [6.8·10⁶, 10¹¹]:
  - κ increases;
  - D_t(8/m), D_t(11/m) and ν(Λ*) decrease.

  I found 0 violations. The analytic monotonicity arguments of §3.1 and §3.6 also re-derive.
- **Lemma G1.** At m = 6,880,923: κ = 0.39766 and D_t(11/m) = 0.32676 < κ, while D_t(10/m) = 0.4053 > κ. So the bound |τ| ≤ 10 is exactly what P1 gives.

### Lemma X (`check2/lemx.py`, own definitional digits by big-integer b-adic inverse and long division)

- **Every b in [9, 1,500]:** J(1) = 0, K(1) = 7, J(m−1) ≤ 1 and K(m−1) = 7, with 0 failures.
- **305 larger m** (including 6,880,931, 14,287,961, 10⁹ + 7, and 300 random m ≤ 10¹²): the low-end collisions and the repeat at u = 8 are confirmed.
- Note: for x = 1 the forced digits already repeat at u = 7. K = 7 comes from the convention K ≥ 7; this is consistent with the text.

### §3.7: the reduction

- **Ends of the digits 0 and m.** From the definitions: J(0) = 0 (both digit-0 values are 0) and J(m) = 1 (square digits 1, 0, 0, …; cube digits m, m, …). K(m) = 2 by C12's definition.
- **Why the theorem gives the conclusion.** L = ⌈b/5⌉ ≥ (m+1)/5 > m/5. So two ends that are each < m/10 cannot reach L.
- **The cases.**
  - Case a = m needs J(c) ≥ L − 2 > m/10, which holds for m > 18.
  - Case c = 0 is impossible, since v ≥ 1 and J(0) = 0.
  - Case c = m needs K(a) ≥ L − 1.
  - In every other case max(K(a), J(c)) ≥ L/2 > m/10.

  All of these are handled correctly. Equal digits (a = c) are not two-run words. The strictness is fine: J ≤ ⌈m/10⌉ − 1 < m/10, because m is prime and so not divisible by 10.

## 3. The computation

### Exactness

`gap.py` and `lib7.probe_fast` use integer arithmetic only. A digit is cleared only on an exhibited cube-digit = square-digit coincidence inside the window:
- **Low end:** cube positions 0…E₀−1 against square positions 0 and 2…E₀−1.
- **High end:** the forced window for u = E₀.

Undecided digits would fall back to the exact end; there were none. I re-derived the closed forms independently and they agree with the author's:
- **Low square:** y′_k = A_k + [A_k ≥ s] with A_k = (−q − 1 + (k+1)s) mod m. The +1 carry is absorbed at k₀ ≤ 1, because two consecutive y′ = m would need s ≡ 0.
- **High square:** A_j + [A_j + s ≥ m].
- **Cubes:** walked by multiplication by b^{∓1} mod m³.

### Completeness

- **Primes.** My own Eratosthenes sieve gives 458,509 primes in [6,880,923, 14,287,922).
- **Blocks.** The gap file's 371 B lines are contiguous to 14,287,921, and the per-block prime counts agree for every block.
- **Digit counts.** I counted digits by Euler's criterion. That is 22 per prime when m ≡ 2 mod 3, and 3·#{cubic-residue τ} − 2 when m ≡ 1 mod 3. The counts agree **for every block**: 11,917,354 in total, of which 10,084,010 have |τ| ≤ 10.
- **Cube roots.** The author's root finder handles m ≡ 1 (mod 3) via the 3-Sylow subgroup. Each root set is closed under multiplication by ω, and its count is confirmed.

### Independent re-implementation (`check2/myprobe.py`)

My re-implementation shares no code with lib5 or lib7. It uses:
- my own digit forms;
- cube roots by Cantor–Zassenhaus on x³ − τ, with the root count asserted against Euler's criterion.

Validation (`val.py`):
- **Digit forms:** 8,543,664 digit values for every x at every prime 11–257, positions up to 2m + 5, against definitional big-integer digits. 0 mismatches.
- **Probe soundness:** every x at every prime 41–1,499, at cuts m/10 and m/4, against brute-force J and K. 0 false clearances with E₀ ≥ 8. The 36 "false" high-end clearances at E₀ ≤ 7 are the K ≥ 7 convention. The author's probe has the same property; it is irrelevant here, since E₀ ≥ 688,093.

Runs:
- **Line-by-line comparison** (`sample_blocks.out`): nine complete author blocks, with my probe in author-compatible mode. The blocks are:
  - the first, which contains the 50 smallest primes;
  - the last, which contains the 50 largest;
  - the block holding the maximum of 6,762 steps;
  - six random blocks.

  On all nine blocks, nprimes, ndigits, maxsteps and nundecided agree exactly, including maxsteps 3325, 6762 and 4783.
- **Random sample** (`sample_random.out`): two seeds, each with 2,000 random primes plus the 50 smallest and 50 largest. That is 4,100 prime runs (≈ 4,000 distinct primes; the 100 edge primes are in both) and 108,882 digits, run with my full-window probe. 0 undecided. Max steps 4,783, at x = m − 2 (τ = −8) near B_P.

### All-digit probes with the compiled XII6 `bridge.c`

I built it in `check2/` and ran `enum`, which lists every digit with an end ≥ ⌈3m/40⌉ (`enum.out`):
- m = 6,880,931, 6,880,943, 6,880,963;
- m = 14,287,961, 14,287,963, 14,287,979;
- four random primes of the range: 8,542,537, 8,559,277, 9,922,057, 10,596,847.

**No digit listed at any of the ten** (1.9–4.1 s each). As a positive control, b = 101 lists its known E lines.

## 4. Findings

- **ERROR:** none.
- **GAP:** none substantive. Theorem P depends on the XII5 lemmas, whose check (yesterday) I did not redo.
- **SLIPs and remarks:**
  1. **§4, Lemma G1: the threshold is not tight.** The threshold 6,880,923 is inherited from XII5. G1's two conditions already hold from m = 5,507,972. This is harmless: it only means the computational range could start lower.
  2. **§3.6, B_P: the margin is tiny.** The binding condition (C3) has margin 1.5·10⁻⁸ at B_P. The author's floats (with a 10⁻⁹ guard) and my 50-digit recomputation give the same B_P. This is not an issue, but the constant is not robust to any loosening.
  3. **`lib7.probe_fast`: K ≥ 7 convention.** Like any probe, it would "clear" the high end falsely for E₀ ≤ 7, because of the K ≥ 7 convention. Irrelevant here.
  4. **`gap.py`: fallback length.** The fallback `J_exact(b, x, E0 + 1)` computes the end only up to E₀. It is never reached (0 U lines).

## 5. Not checked

- **The XII5 inputs** [X5.1–5], [X5.8(i)], and [C12]'s reduction: cited, and checked previously.
- **§5 and the G ≥ 2 data:** the claims, the C7/C8 numbers, and `mid.py`/`mid.out`.
- **Lemma R** numerically: I only re-derived its proof.
- **The cube roots of every prime.** I did not rerun `check.py` K3 over every prime. My own root finder covered only the 4,100-prime sample and the nine blocks. The per-block counts agree with Euler's criterion for every prime.
