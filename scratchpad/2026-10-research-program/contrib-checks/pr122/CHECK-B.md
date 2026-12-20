# PR 122 (`contrib/lumen/balanced-clt/`): check by referee B

Written 2026-12-20; `date -u` read 14:36:17 UTC just before writing. Working files are in `pr122/B/`:
`FIRST.md` (written before reading the proof), `denum.c` with the outputs `out/` and `analyze.py` with
`analyze_out.txt` (real roots), and `model.py` with `model_out.txt` (exact model checks). I did not read `pr122/A/`,
`CHECK-A.md`, or any A or B file of pull requests 124, 126, 128 or 130. `check.py`, `reproduce.sh` and `Shared.lean`
were not run. I read `Shared.lean`'s role from NOTES only; compiling it is A's task.

## Verdict

**PROVED, GIVEN the inputs from C10.5 and C10.6, WITH THE SLIPS BELOW.** None of the slips changes the theorem.

- Of the two scales, only the low one (p_L ≍ log b, U ≍ (log b)²/log log b) lies inside the range the pr120 reports
  checked (U ≤ b^(2/5)). There K·b^δ ≤ b^δ' for any δ < δ' < 1/20, so C10.6 S3 applies as checked.
- The high scale has U ≍ b^(1/2−δ)/√(log b · log log b), which is far outside that range (b^.39). It rests on the
  new §1. I went through every place where #120 §3 uses U ≤ b^(2/5) or (1), and each is replaced correctly (list
  below).
- §§2–5 are correct as I re-derived them.
- I found no false lemma and no failed exact identity.

## Recordable statement

Fix K ≥ 1 and 0 ≤ δ < 1/20. Then there is b₀(K, δ) such that the following holds for every b ≥ b₀ with
b ≢ 1 (mod 5).
- Take n uniform on any nonempty union of classes mod b − 1 of the interval where len(n²) + len(n³) = b, ordinary
  digits, both leading digits included. This covers the sieve when it is nonempty.
- Take any partition of the alphabet into parts of m_i labels, each part a union of J_i intervals, with
  J_i·b/m_i ≤ K·b^δ.
- Let E be the event that every part holds exactly m_i digits, and D the number of distinct digits.
- Then Pr(E) > 0 and sup_z |Pr((D − (1−e⁻¹)b)/√((e⁻¹−2e⁻²)b) ≤ z | E) − Φ(z)| ≤ C_{K,δ}·b^(−1/4+δ/2)(log b)^(3/4)(log log b)^(−1/4).

This is conditional on:
- (i) #118 §§2–5 as re-run in #120 §§2–3 (C10.6's own conditionality; both checked twice);
- (ii) the PR's §1 extension of #120 §3 to U up to ≍ b^(1/2−δ)/√(log b log log b), checked here;
- (iii) CLT (PUSH24) Lemmas 2, 3(b,c) and 5 and [E], and CLT.2 §3 (the conditional range argument), all used inside
  their hypotheses (part sizes ≥ b^(1−δ)/K → ∞; Lemma 3(b) needs m ≥ 1000).

**b₀ is astronomically large, and the (log log b)^(1/4) gain is only an O-statement.** The high-scale interior
contraction (§1) needs 4U²·log b ≤ c_K·b^(1−2δ)/40 with U ≈ 64·b^(1/2−δ)/(ω√(tl)). With #120's constants this gives
c_K = 1/(2304K²). It holds only once log log b ≥ about 1.5·10⁹·K²/ω², because the PR's choice
p_H = b^(1/2−δ)√l/t^(3/2) leaves the inequality satisfied only through l → ∞.
- So "improves CLT.2 asymptotically" holds only from a doubly exponential b. NOTES concedes that no explicit crossover
  is claimed.
- Choosing p_H = ε·b^(1/2−δ)·l/t^(3/2) with a small fixed ε would satisfy the constraint without l → ∞ (and formally
  give l^(−1/2)). The text does not claim this, and nothing depends on it.

## My derivation of the conditional law (model of independent uniform digits)

Conditioning iid uniform labels on the part totals makes the labels inside part i iid uniform on that part's m_i
labels. It is a sample WITH replacement inside the part; without-replacement effects only enter the joint part
string. So

  D | E = Σ_i Occ(m_i draws, m_i boxes), independent over the parts.

Each part has load exactly 1, which gives:
- E Occ(m,m) = (1 − e⁻¹)m + 1/(2e) + O(1/m);
- Var Occ(m,m) = (e⁻¹ − 2e⁻²)m + 0.0191 + O(1/m) (exact formula: `model_out.txt` M2);
- hence E(D|E) = ab + r/(2e) + o(1) and Var(D|E) = vb + 0.019r + o(1), for one part, for several, and for any sizes.

**a and v are unchanged at leading order.** The reason: unconditionally the gradient of E(D | part totals) is e⁻¹ in
every part while the totals sum to b, so the linear term of Var E(D | totals) vanishes. Conditioning removes only
O(r) variance and shifts the mean by O(r). With r ≤ K·b^δ, both are O(b^(δ−1/2)) in sd units, below the rate.

This agrees with the theorem's a, v and with (7), where e_i edge positions give am − h/e:
- exact check: |mean − (am − h/e)| ≤ 0.22(1 + h²/m);
- |Var − vm| ≤ 0.027·(.7 + 4.03h) for m ≥ 1000, h ≤ m/2.

**Rate.** Matching p moments with sub-Gaussian bounds gives Esseen at cutoff ≍ √p, hence Kolmogorov error ≍ p^(−1/2).
- The rate is p_H^(−1/2) with p_H ≍ b^(1/2−δ)√l/t^(3/2), which gives b^(−1/4+δ/2)t^(3/4)l^(−1/4). I confirmed this
  exactly.
- p is capped by the comparison: U ≍ k ≍ pt/l with U²t = o(b^(1−2δ)).
- The rate is a limit of the method, not of the law. In the model the true rate is b^(−1/2).

## Step-by-step

**§1 (the comparison at both scales).** I re-derived (2): d ≍ Ut, U ≍ k ≍ pt/l, so U_H ≍ b^(1/2−δ)/√(tl),
d_H ≍ b^(1/2−δ)√(t/l) and U_H²t ≍ b^(1−2δ)/l. Uses of #120's tests (1) in its §3:
- (a) Small sum (2^13/ω)·b^(k+1−Uω): only Uω ≥ A + k + 6 is needed. ✓
- (b) Blocks: ⌊b/(3(5U+1))⌋ − k ≥ b/(40U) needs only k < U and U² = o(b). ✓
- (c) Interior contraction: #120's longest-interval bound 1 − 2^(−12)b^(−3δ) is replaced by the weight of the long
  intervals.
  - Labels in intervals shorter than m_i/(2J_i) number fewer than m_i/2.
  - Each long interval (N ≥ b^(1−δ)/(2K), ‖t‖ ≥ 1/(3b)) has modulus ≤ 1 − b^(−2δ)/(1152K²) by #120's pair-gap
    computation, or ≤ 1/2 when N‖t‖ ≥ 1.
  - Averaging gives 1 − b^(−2δ)/(2304K²). ✓
  - The product over b/(40U) blocks is ≤ b^(−4U) iff 160U²t ≤ c_K·b^(1−2δ). This is asymptotically true (see b₀
    above).
- (d) #120's (69UB)² ≤ b^(1−δ)/200 (used for η in its §4) FAILS at the high scale when δ = 0, since (UB)²/b is about
  t/l. The PR does not use it: §2 keeps the completion weights B_y exactly. ✓
- (e) The envelope with K·b^δ: G = O_K(b^δ log b) ≤ b^γ. ✓ Large sum 2^11·b^(−3U+γ(10+κU)): ✓. Phase error
  b^(1+7U−D): ✓. M ≥ b^(6.3U): ✓.
- (f) #118 §§2–4 and (9) need only lower bounds on T and M ≥ T^(…). I grepped #118 for upper bounds on T or U and
  found none, so the larger U is harmless there. I did not re-read #118 in full.

**§2.** The identity (4) is the multinomial cancellation. Exact rationals: 1,595 random cases, 0 failures. The bound
|log(B_y/P_*)| ≤ 2d²/m_* holds in every case with d < m_*/2 (`model_out.txt` M3).
- Relative accuracy is right: the error is Σ_y R_y·B_y(H) ≤ b^(−16p)·max B_y, and max B_y/Z ≤ e^(4d²/m_*). At δ = 0
  this is e^(O(t/l)), harmless against the b^p of slack.
- The comparison is used at up to k ≍ pt/l prescribed positions. That is far beyond ⌊b^.39⌋ at the high scale, and
  §1 carries it.
- Given y, the part strings are uniform and the labels are iid inside their parts. I confirmed this exactly by brute
  force at b ≤ 7 (56 cases, with and without fixed edge parts, including a non-interval part): the law of D given E
  equals the convolution of occupancy laws in every case (M1).

**§3.**
- The hit sum (5) ≤ p holds because n_i ≤ m_i and the forbidden list is shared (2,000 random cases).
- e_k(q) ≤ (Σq)^k/k! holds (2,000 random cases).
- The Bonferroni bracket on the unnormalised measure Pr(· ∩ E) is valid.
- Summing the common R_y against Σ_|I|=j B_y(H_I) ≤ B_y·p^j/j! gives b^(−16p)e^p·max B_y. ✓
- (ep/k)^k ≤ b^(−32p) since k·log(k/(ep)) ≥ (64pt/l)(l/2). ✓
- (6): the coefficient sum is ≤ (4b)^j (the text says (5b)^j), and each product is an avoidance event with at most j
  labels in total. ✓

**§4.**
- McDiarmid gives the component tail 2exp(−2vx²b/(b−d)) ≤ 2exp(−2vx²), hence E|Z|^p ≤ (C√p)^p. p_H is even, so the
  transfer of E Z^p is legitimate.
- Taylor and integration to Ω = √p/(2C₂) give O(2^(−p)).
- Lemma 5 is applied per component at the scaled argument (the du/u measure is scale-free, and |u| ≤ s/2 covers Ω).
- The Gaussian mismatch is O(β + ζ), with β ≪ K·b^(δ−1/2) + b^(−1/2−δ)t/l and ζ ≪ b^(−1/2−δ)√(t/l). Both are
  o(p_H^(−1/2)), using δ < 1/2.
- Esseen is applied to the centred Z₁, and the translation back costs O(β). (8) ✓

**§5.**
- The martingale ranges are ≤ h_i/m_i per central draw and 1 per added draw, with Σ ≤ Σh_i²/m_i + h ≤ 2h, which gives
  the tail 2exp(−y²/h) and moments 2·j!·h^j. ✓
- r + d_H²/m_* = o(√h) needs δ < 1/6. ✓
- The final error √(t·h)/√b ≍ b^(−1/4−δ/2)t^(3/4)l^(−1/4) matches.

## Slips (none affects the result)

1. **(2) and §5: d_L = O(t²/l) is wrong; it is ≍ t³/l.** Here p_L ≍ t, k_L ≍ t²/l, U_L ≍ t²/l and d ≍ Ut. The §5
   term b^(−1/2)t²/l becomes b^(−1/2)t³/l, which is still o(p_H^(−1/2)).
2. **The constant c_K is not stated.** With #120's constants it is 1/(2304K²) (above). The asymptotic requirement
   (log log b beyond about 1.5·10⁹·K²) should be said, since the abstract speaks of an "improvement".
3. **"(5b)^j"** should be (4b)^j (harmless overcount).
4. **"Hoeffding" for the component.** It is McDiarmid's bounded-difference inequality on the draws (or Hoeffding via
   CLT Lemma 2's Bernoulli representation). Either works.

## Numerics (the M4, own code; trend only)

`denum.c` enumerates every root with len(n²) + len(n³) = b, per class mod b − 1. This covers b = 12–15, 17–20,
22–25, 27–30, 32–34 (7.2·10⁹ roots at b = 34), plus 10⁹ uniform samples at b = 35, 37–40. Interval endpoints at
b = 12 and 17 agree with pr120's. E2 is the two-part event [0, ⌊b/2⌋) holding exactly ⌊b/2⌋ digits; E3 uses thirds.

| b | P(E2) | mean(D \| E2) − ab | Var(D \| E2)/(vb) | KS to model law \| E2 | KS to Φ (raw) | KS to Φ, model itself |
|---|---|---|---|---|---|---|
| 20 | .163 | +.29 | 1.060 | .027 | .223 | .251 |
| 25 | .148 | +.32 | 1.039 | .015 | .207 | .222 |
| 30 | .138 | +.27 | 1.039 | .024 | .175 | .199 |
| 33 | .137 | +.31 | 1.028 | .014 | .179 | .193 |
| 34 | .133 | +.32 | 1.027 | .012 | .180 | .192 |
| 38 | .128 | +.33 | 1.024 | .010 | .167 | .177 |
| 40 | .121 | +.29 | 1.026 | .017 | .159 | .176 |

- **Conditioning on balance does not shrink the variance.** Var(D|E2)/(vb) tracks the model's 1.01 plus O(1/b), as
  derived. The unconditional ratio is 1.03 (model 1.005).
- **The mean sits a little below the model's ab + 2·(1/(2e)) = ab + .376.** That is the leading-digit edge effect
  (the low part is over-filled at the edges), which the theorem carries in its edge record.
- **The real law given E2 is close to the model conditional law, and the distance falls slowly with b.** Even b
  sit at .02–.05, odd b at .004–.015.
- The same holds per class (max over classes about equal to the pooled value) and on the sieve (for example b = 34:
  .0117). E3 is similar: .008 at b = 34.
- **The sup distance to Φ is dominated by the lattice:** the model law itself is .18–.19 from Φ at these b, because
  the span 1/√(vb) is about 0.5 sd. That is O(b^(−1/2)), below the claimed rate asymptotically.
- The claimed rate b^(−1/4)t^(3/4) is above 1 here, so the numerics cannot test (1). Nothing contradicts it.

## Not checked

- #118 itself beyond the grep in (f). The pr118 and pr120 reports are relied on for C10.5 and C10.6 at the
  parameters they cover.
- The explicit value of b₀, beyond the order-of-magnitude estimate above.
- `Shared.lean` (A compiles it).
- `check.py` and `reproduce.sh`: not run.

## Rule breaches

None.
- All computation ran on the M4 in `~/claude/contrib-check-pr122-b/`, at nice 19, one process at a time.
- The enumeration was detached with nohup, PID 28662 (recorded in `run.pid` after a quoting slip had written `$!`
  there), and polled with short sleeps on the M4. It finished at 14:34 UTC.
- ivory: file writes, scp and ssh, plus one trivial in-place string edit of my own `model.py` with python3. Nothing
  went under `/tmp`.
- eventeo was not used.
- At the end nothing of mine is running on the M4 or on ivory.
