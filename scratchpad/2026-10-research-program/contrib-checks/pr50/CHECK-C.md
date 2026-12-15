# PR 50 (`contrib/lumen/mixed-ends/`), third independent reading (referee C)

Read at `48838db` in the public working copy. My first notes, written before reading the proof, are in `pr50/C/FIRST.md`.
I did not read the other two referees' folders or reports. Working files: `contrib-checks/pr50/C/`.

## Verdict

**PROVED AS STATED**, relative to the cited lemmas, which I re-read for this modulus. There are slips only: no gap,
and nothing that changes a number.

**Recordable statement.** For every j ≥ 29 and b = 4·3^j + 1 there is no nice two-run root [a]^u[c]^v in base b. The
proof is written only, with no computed part. It does not use the exact run, pull request 46 or pull request 48, as
it says: the only reference to #48 is "the idea" of a local test in NOTES, and no result is cited. j ≥ 29 enters in
exactly one inequality, the impossibility of (3) in §2.

## 1. Hidden hypotheses in the cited lemmas, for m = 4·3^j

I read each proof, not only its statement, looking for uses of primality, oddness of m, coprimality with 6, a large
prime factor, or a Gauss sum evaluation:

- **XII2 §0 [C12]**: the reduction to the two ends, and L = ⌈b/5⌉. General.
- **XII5 Lemma 1** (digit forms): purely periodic expansions with gcd(b, m) = 1 and b ≡ 1 (mod m). No hypothesis on m.
- **XII5 Lemma 2** (windows): general. It gives E ≤ m/g + 4 (positions 2 … E − 3).
- **XII5 Lemma 3** (minorant): independent of m.
- **XII5 Lemma 4** (median split): order statistics only. General.
- **XII5 Lemma 5** (mass): Poisson summation plus the distinctness of the labels. General. It holds for any square
  window, separately from the cube window.
- **XII5 Lemma 6** (certificate): uses only that every square digit of the window differs from every cube digit of
  the window. Windows of different lengths in different places are allowed, as §3 says.
- **XII5 Lemma 7** (Gauss expansion): this is the point where a composite modulus divisible by 4 could break. It does
  not. The phase is a·C(k, 2)/r with the half shift η = ½ for even r, and |c_t|² = r⁻¹ follows from the orthogonality
  Σ_k e(auk/r) = r·[r | u], which needs only gcd(a, r) = 1. No quadratic Gauss sum is evaluated, so the degenerate
  sum modulo 4 never appears. I checked |c_t| = r^(−1/2) numerically for r ∈ {2, 4, 8, 12, 36, 108, 324}, all units a
  and all t: the error is at most 1.9·10⁻¹² (`gauss.out`).
- **XII5 Lemma 8**: the bounds D_T ≤ 1/(T² sin²) and Σ_t csc²(π(z + t/r)) = r² csc²(πrz). General, with any linear
  term β.
- **XII8 §0 and Lemma 1** (digits away from the junctions): b ≥ 8 only.
- **XII8 Lemma 2** (lifted arithmetic progression, period m/gcd(B, m)): general. It is used in §5 with σ of 3-adic
  valuation 3.
- **XII8 Lemma 3(a, b, d)**: general. Part (c) is the only part that uses m = G·M, and the PR does not use (c). The PR's
  claims, written out:
  - F(k) = X·C(k, 2) + c₁k − Xk/m + const, with c₁ = −Σ_{f>k} Y_f(f − 2). So η = −1 and dW = c₁.
  - d | c₁ follows either from d | Y_f for f > k, or from d | Y_f for f ≤ k (because Σ Y_f = Σ f·Y_f = 0).
  - Checked on real words: 15,206 actual digits of n³ in the X₇ and X₁ segments, in both orientations at j = 4, 5, 6,
    with 0 mismatches; d | c₁ held in all 159 designated cases (4 for the even side, 27 for 3A, 3C), with 0 failures
    (`realtests.out`).
- **XII14 §2, Lemma W**: the proof uses the primality of P only to solve E₁ ≡ 0 (mod P). The PR replaces this step by
  (2) modulo M, a power of 3, and inverts 2t, which needs only 3 ∤ t. I re-derived the whole of §2 (next section).
  Nothing else in Lemma W depends on P.

## 2. Re-derivations

**§2, centres.** Put Δ = 2iqD and k = z − iqD. Then

  F(z + iqD) − F(z − iqD) ≡ diD·[t(2z − 1) + 2(ηH + qW)] + 2ηiDτ/m (mod m).

The bracket is the same for i = 1 and i = 2, and dDM = m. So (2) gives the stated congruence for both i.

For the remainder I find G = F(z − qD) − F(z − 2qD) = m(dDHw + h)/2 − 3τqD²/2 + ηDτ/m with w = 2z − 3qD − 1, which is
the PR's formula. Hence

  B·G ≡ −(Dτ/m)(3qD/2 − ηB) (mod ½).

The two conditions that follow are 3qD/2 ≥ 5B and 4(3/2 + B/4) < 7.1; both hold exactly.

The large displacement:
- d = 1, 4: D·(F(k + M) − F(k)) ≡ ηZ (mod m). This uses M odd, so (2k + M − 1)/2 is an integer.
- d = 27: F(k + 2m/27) − F(k) ≡ 2ηZ (mod m).
- Hence |Z|_m ≤ 2BD²d|t| = 2592B|t| and 648B|t| for d = 1 and 4, and |2Z|_m ≤ 2BDd|t| = 216B|t| for d = 27. These are
  the PR's values.

**Cost of taking the 2-part out of the centre modulus.** (2) must be solved modulo an odd number, so the whole factor 4
of m goes into dD. For d = 1 a factor 9 is also needed, so that 2M = m/18 fits the .07m window. D enters the binding
inequality as D⁴: q_new·D² in the short displacement and D² in |Z|_m.

The binding row is d = 1, D = 36: m ≥ 7.1·36²·2592·B·1.1·10⁷ = 2.6236·10¹⁴. The 2-part's share is the factor 4⁴ = 256
relative to D = 9. D = 9 is not actually available, because m/9 is even; that is the point. This costs about
log₃ 256 ≈ 5 exponents of j, and it is a fixed factor because v₂(m) = 2. In rows d = 4 and d = 27 the margin is a factor
of 17 to 19, so they do not bind.

**§3.** I checked each of these:
- r < 520,000 in I and II, and r < 700,000 in III;
- θ < .001;
- 2mθ < 1.1·10⁷ (actual maxima 5.07·10⁶ in I, 9.42·10⁶ in II, 1.0022·10⁷ in III);
- for r ≤ 4: 2mθ < 1500 in I and II (741 and 1376) and < 1200 in III (1171.3);
- the identity rβ = p(d/e₀)(W + ηZ/m);
- "3 | r ⇒ 3 ∤ q, so 3 ∤ t";
- the grid h = jm/4, or h = jm/108 for d = 27;
- θ = ‖p′Z/m + [r > 1]/2‖;
- 2f(3/4) = .73754 and 2f(3/2) = .090845;
- the costs (.0431, .0560, .0541 against .044, .057, .055).

All of these are exact rationals, with π and sin enclosed (`consts.py`, `consts.out`, ALL PASS at j = 29, 30, 40).

**The shifted active-index test (r = 2, 4).** For q even, gcd(q, H) = 1 forces H odd. Then
p′H/q + ½ ∈ ℤ ⇔ q | 2p′ and 2p′/q is odd ⇔ p′/q + ½ ∈ ℤ. For q odd both sides fail when r > 1. So the equivalence
holds. For the index that produced (q, t), H′ + [r > 1] is even, so that index is active.

**§4.**
- **Use I** (an even digit prime to 3; X = 8y³, d = 4, Z = 2y³ ≡ ±2 (mod 9)): t ≡ ±6 (mod 27). The totals are .258 for
  |t| ≥ 12 (the true least value is 21) and .4900 for |t| = 6, against .5. With the actual T the |t| = 6 total is .4851.
- **Use II, d = 1**: the bound .057 + .738/2 + .091·.708 = .4904.
- **Exactly one even digit.** Only the designated segment is used: X₇ when a is even, X₁ when c is even. In both cases
  the coefficient is x²(3z − 2x), d = 4 and Z = y²(3z − 4y) ≡ −4y³ ≡ ∓4 (mod 9), so t ≡ ±12 (mod 27) and |t| ≥ 12. The
  total is .4947. The factor 4 of c₁ comes from the upper terms 3a²(c − a), a³ (X₇) or the lower terms −c³, 3c²(c − a)
  (X₁). I confirmed this on real words, as above.
- **Two even digits**: the digit sum gives n²(n + 1) ≡ 2·3^j ≡ 2 (mod 4), which is impossible for even n.

**§5.**
- The four values of Z are A³, C³, (3C − 2A)A² and (3A − 2C)C². All are odd and prime to 3.
- A ≡ C (mod 3) holds because 2(2A − C) + (2C − A) = 3A. The square sums are 9C(C − 2A) and 9A(2C − A), with periods of
  real n² digits as predicted (`realtests.out`).
- A ≢ C (mod 9): 3^j | n², so 27 | n, so 9 | L, but 5L − m ∈ {1, 2, 3, 4}.
- gcd(q, t) = gcd(q, mH) = gcd(q, m), because gcd(q, H) = 1. v₃(t) = v₃(q), because v₃(q) ≤ 5 < j.
- 6561 | m/g.

**The finite test, recomputed by my own code (`local.py`, `local.out`).** The weights f are exact upper bounds; float
screening came within 10⁻⁶ of .445 for no pair. My counts:
- **76 pairs (q, |t|)**, the largest q being 150;
- **120 residues** modulo 6561;
- **38 roots** modulo 2187;
- **476** ordered pairs that agree modulo 3 and differ modulo 9;
- **16** pairs after the (3C − 2A)A² test, and **0** after the (3A − 2C)C² test (taking the tests in the other order
  also leaves 16 after the first);
- **the bit set of `Local.lean` equals my set S exactly**, and its `roots` list equals mine.

Sensitivity (`sens.out`):
- the result stays at 0 for thresholds .40, .35 and .30, and with |t| up to 2400;
- it fails at .25 (12 pairs survive);
- **without the condition gcd(q, t) = gcd(q, m), 16 pairs survive at .445.** That condition is therefore load-bearing.
  I re-derived it above; it is correct.

## 3. Case coverage

| digit type (parity, v₃) | longest run | where it is excluded |
|---|---|---|
| 0 (c only), m | ≤ 2 | lengths: the partner would need a run ≥ .13m, which no type has |
| odd, v₃ = 0 (includes 1 and m − 1) | < .07m | §4, use II with d = 1 |
| odd, v₃ ≥ 2 | ≤ m/81 + 4 | square period |
| even, v₃ ≥ 1 | ≤ m/36 + 4 | square period |
| even, v₃ = 0 | < .13m | §4, use I |
| odd, v₃ = 1 | ≤ m/9 + 4 | (in pairs below) |

Since w > .07m (the argument is not circular), only the following pairs remain:

| pair | how it is excluded |
|---|---|
| (even, even), both prime to 3 | digit sum modulo 4 |
| (even, 3‖odd) and (3‖odd, even), both splits | §4, segment X₇ or X₁ on the even side |
| (3‖odd, 3‖odd) | §5 |

The case a = c is excluded by definition. I could not find a pair type that has no place in these tables.

## 4. The binding inequality

The inequality that decides the threshold is 7.1·36²·2592·B·1.1·10⁷ ≤ m (row d = 1 of §2), where the left side is
2.62356·10¹⁴. Its margin is the ratio m / left side:

| j | m | holds? | margin |
|---|---|---|---|
| 29 | 2.74522·10¹⁴ | yes | 1.046 |
| 28 | 9.150·10¹³ | no | 0.35 |

The other margins do not depend on j, and they are the closest to .5:
- .4947 in §4, mixed case;
- .4900 in §4, use I with |t| = 6;
- .4904 in §4, use II with d = 1;
- 2mθ ≤ 1.0022·10⁷ against 1.1·10⁷ in III.

No quantity gets worse as j grows.

## 5. Slips (no gap)

1. §2: "M = m/(dD) is an odd power of three" means an odd number that is a power of three: 3^(j−2) for d = 1 and 4,
   and 3^(j−3) for d = 27. The exponent is not necessarily odd.
2. §1 and §4: "E ≤ m/g + 4" is right for the window positions as stated. Every use of it (m/9 + 4, m/36 + 4,
   m/81 + 4) has a large margin.
3. §4, use I: "|t| ≥ 12" is a weaker form of the truth, which is |t| ∈ {6, 21, 33, …}. This is harmless.

## 6. Exact tests (all of my own code, standard library only)

- **`consts.py`**: every explicit inequality of §§1–5, in exact rationals, at j = 29, 30 and 40, and the threshold at
  j = 27, 28, 29.
- **`local.py`**: the §5 enumeration and a comparison with the bit set of `Local.lean` (equal).
- **`sens.py`**: the sensitivity runs listed above.
- **`realtests.py`**: real big-integer words at j = 4, 5, 6 (120 words in three classes). The cube-segment formula (1)
  with η = −1 and d | c₁ was checked in both orientations. The square-period claim of §5 was checked on real n².
- **`refl.py`**, the exact digit function with adversarial constants that put the first left digit against a digit
  boundary:
  - **Short displacement** (j = 12–15, d = 1, 4, 27): 1,576 centres. One of the two pairs collides at every centre,
    with **0 failures**; the second pair alone is needed 33 times. The identity of §2 held 3,152 times out of 3,152.
  - **Large displacement** (j = 16–18): 1,218 cases. In the 20 cases where both i = 1 pairs fail, the bound on |Z|_m
    or |2Z|_m holds every time, and the short displacement with (q_new, t_new) then collides, again 0 failures.
  - **Negative control** (`negctl.py`), with the hypothesis 7.1d|t|qD² ≤ m violated by a factor of 10 to 60: neither
    pair collides at 641 of 1,005 centres, so the test can fail.
- **`search.py`**: an exhaustive search over all ordered digit pairs and all splits. It uses a digit-sum filter solved
  as a linear congruence in u, followed by a full big-integer check of every survivor.
  - Results: no nice two-run word at j = 1, 2, 3, 4 (b = 13, 37, 109, 325).
  - Positive control: it finds 69 in base 10.
  - j = 5 (b = 973) was started on eventeo (`~/research/contrib-check-pr50-c/`, nice 15) and **hit its 540 s limit
    without finishing**. It was not rerun, because the machine was heavily loaded (load 9.6). This changes nothing,
    since every base up to 10⁶ (j ≤ 11) is already verified.

## 7. Not checked

- The real §3–§5 windows at j ≥ 29: they are about 10¹³ positions long, so cannot be computed. The analytic chain
  rests on the XII5 lemmas, which I re-read.
- [C12] itself (the reduction to the two ends and L = ⌈b/5⌉): I accepted it as cited.
- The exhaustive search at j ≥ 5.
- The contributed `audit.py`, `tests.py` and `reproduce.sh`: I read none of them and ran none.

## 8. The Lean file `Local.lean`

- **Scan.** The only hits are the four `#print axioms` lines (matched by "axiom"). There is no `sorry`, `native_decide`,
  `#eval` or `IO`. The finite tables use `decide +kernel`.
- **What it proves.** `no_pair`: for any integers A, C with A ≡ C (mod 3) and A ≢ C (mod 9), the four values A³, C³,
  (3C − 2A)A² and (3A − 2C)C² cannot all lie, modulo 6561, in the 120-element bit set. `reduce_middle` proves the
  reduction from modulo 6561 to modulo 2187.
- **What it does not prove.** It does not prove that the bit set is the right set; I established that by my own
  computation. It does not touch the analytic reduction or anything about digits.
- **Compilation.** I did not compile it; referee A did.

## 9. Rule breaches

None. All my work on ivory was niced, one process at a time, written in my own directory, with nothing under /tmp. One
eventeo run was stopped by its own timeout. **Nothing of mine is left running on ivory or eventeo**: I checked with
`ps` on both.
