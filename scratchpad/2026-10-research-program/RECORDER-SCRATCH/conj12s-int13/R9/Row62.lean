import C62Check
/-! Layer I, part 4: one phase case of the c12_62 ledger (contrib/lumen/two-lifts PROOF.md §3, check.py
`phases`) as a real-number inequality, and its soundness from the kernel checker `check62`. -/
namespace LayerI.C62
open Real Finset LayerI

/-! ## The real statement -/
noncomputable def aR : ℝ := 1/2 - 1/(M:ℝ)
noncomputable def T0 : ℝ := (M:ℝ)/20 - 3
noncomputable def Y0 : ℝ := 2 * aR / 3
noncomputable def vR : ℝ := 1 - Y0
noncomputable def YR : ℝ := 1 / (2 * π^2 * aR^2)
noncomputable def wR : ℝ := 8499/100000
noncomputable def hR : ℝ := 15009/1000000
/-- |Û(n)| for the trapezoid U_{w,h}. -/
noncomputable def xR (n : ℕ) : ℝ := |sin (π * wR * n) * sin (π * hR * n)| / (π^2 * hR * n^2)
/-- closed-form upper values of u = Σ x_n, D₁ = Σ √|n| x_n, K = Σ √|l| Y_l (finite part + tail). -/
noncomputable def uU : ℝ := ∑ n ∈ range 4096, 2 * xR (n+1) + 2 / (π^2 * hR * 4096)
noncomputable def D1U : ℝ := ∑ n ∈ range 4096, 2 * √((n+1 : ℕ) : ℝ) * xR (n+1) + 4 / (π^2 * hR * 64)
noncomputable def KU : ℝ := 2 * YR * (∑ j ∈ range 64, 1 / (((j+1 : ℕ) : ℝ) * √((j+1 : ℕ) : ℝ)) + 1/4)
noncomputable def Cc (u D1 K : ℝ) : ℝ := (K * wR + Y0 * D1) / √(M:ℝ) + √(M:ℝ) * (wR + u) / T0
noncomputable def Dc (u D1 K : ℝ) : ℝ := (K * u + D1 * vR) / √(M:ℝ)
noncomputable def tail62 (L N : ℕ) (u : ℝ) : ℝ :=
  YR / (π * N * L^2 * 32^2) + (wR + u) * 2 / (3 * π^4 * aR^2 * ((Rr L : ℝ) - 32 * L - 1)^3)
noncomputable def wt (k N : ℕ) : ℝ := if k = 0 then wR else 2 * xR (k * N)
/-- the charge factor of §3 (10): 1 at full cost, else min(1, (M/2T₀)² e² d² / Δ), e = σ, y = σ|P|. -/
noncomputable def qR (L N r p d : ℕ) : ℝ :=
  if p = 0 ∨ excB L N (Nat.lcm r ((2 - d % 2) * p)) = true
      ∨ ¬ (r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3 < M) then 1
  else min 1 (((M:ℝ) / (2 * T0))^2 * ((2 - d % 2 : ℕ) : ℝ)^2 * (d:ℝ)^2 * r * (L:ℝ)^3
              / ((M:ℝ) - r * (((2 - d % 2) * p : ℕ) : ℝ)^2 * (N:ℝ)^3))
/-- P = j d + v₀ with j = i - R₀, d = r/gcd(k,r), v₀ = (k u₀ mod r)/gcd(k,r). -/
def Pz (L r u k i : ℕ) : ℤ := ((i:ℤ) - Rr L) * ((r / Nat.gcd k r : ℕ) : ℤ) + ((k * u % r / Nat.gcd k r : ℕ) : ℤ)
noncomputable def inner62 (L N r u k i : ℕ) : ℝ :=
  if k = 0 ∧ i = Rr L then 0 else
  (H1 ((Pz L r u k i : ℝ) / (r / Nat.gcd k r : ℕ)) * H1 ((k * L : ℝ) - (Pz L r u k i : ℝ) / (r / Nat.gcd k r : ℕ))
    + (1 + 53/100 * k * L) / M)
  * (qR L N r (Pz L r u k i).natAbs (r / Nat.gcd k r) / √((r / Nat.gcd k r : ℕ) : ℝ))
/-- the left side of the case (L, N, r, u₀): common cost + line sum, to be compared with w a². -/
noncomputable def lhs62 (L N r u : ℕ) (uR D1R KR : ℝ) : ℝ :=
  Cc uR D1R KR + Dc uR D1R KR * √((r * max L N : ℕ) : ℝ) + tail62 L N uR
  + ∑ k ∈ range 33, wt k N * ∑ i ∈ range (2 * Rr L + 1), inner62 L N r u k i

/-! ## Facts -/
lemma M_pos : (0:ℝ) < M := by unfold M; norm_num
lemma M60 : 60 ≤ M := by unfold M; norm_num
lemma M60R : (60:ℝ) < M := by unfold M; norm_num
lemma S_pos : 0 < S := by unfold S; norm_num
lemma S4_pos : 0 < S4 := by unfold S4 S; norm_num
lemma PD_pos : (0:ℝ) < PD := by unfold PD; norm_num
lemma LN_pos : (0:ℝ) < LN := by unfold LN; norm_num
lemma LNn_pos : 0 < LN := by unfold LN; norm_num
lemma PDn_pos : 0 < PD := by unfold PD; norm_num
lemma Mn_pos : 0 < M := by unfold M; norm_num

lemma div_le_cdiv_div (a b T : ℕ) (hb : 0 < b) (hT : 0 < T) :
    (a:ℝ) / (b * T) ≤ (cdiv a b : ℝ) / T := by
  rw [← div_div]; gcongr; exact cdiv_ge a b hb

lemma aR_eq : aR = ((M:ℝ) - 2) / (2 * M) := by unfold aR; field_simp [M_pos.ne']
lemma aR_pos : 0 < aR := by rw [aR_eq]; have := M60R; apply div_pos <;> linarith
lemma T0_eq : T0 = ((M:ℝ) - 60) / 20 := by unfold T0; ring
lemma Y0_eq : Y0 = ((M:ℝ) - 2) / (3 * M) := by unfold Y0; rw [aR_eq]; field_simp [M_pos.ne']
lemma vR_eq : vR = (2 * (M:ℝ) + 2) / (3 * M) := by unfold vR; rw [Y0_eq]; field_simp [M_pos.ne']; ring

lemma YR_le : YR ≤ ((2 * PD * PD * M * M : ℕ) : ℝ) / ((LN * LN * (M - 2) * (M - 2) : ℕ) : ℝ) := by
  unfold YR; rw [aR_eq]
  have h2 : (2:ℕ) ≤ M := by unfold M; norm_num
  push_cast [Nat.cast_sub h2]
  have hM2 : (0:ℝ) < (M:ℝ) - 2 := by linarith [M60R]
  have hpi : ((LN:ℝ) / PD)^2 ≤ π^2 := pow_le_pow_left₀ (by positivity [LN_pos, PD_pos]) pi_lo.le 2
  have hl : (0:ℝ) < LN := LN_pos
  have hp : (0:ℝ) < PD := PD_pos
  calc 1 / (2 * π^2 * (((M:ℝ) - 2) / (2 * M))^2)
      ≤ 1 / (2 * ((LN:ℝ) / PD)^2 * (((M:ℝ) - 2) / (2 * M))^2) := by
        gcongr
    _ = _ := by field_simp

lemma YR_pos : 0 < YR := by unfold YR; have := aR_pos; positivity

lemma x_le (n : ℕ) (hn : 0 < n) : xR n ≤ ((xQ n).1 : ℝ) / (xQ n).2 := by
  unfold xR
  have h1 := abs_sin_le_sinU (8499 * n) 100000 (by norm_num)
  have h2 := abs_sin_le_sinU (15009 * n) 1000000 (by norm_num)
  have e1 : π * wR * n = π * ((8499 * n : ℕ) : ℝ) / ((100000 : ℕ) : ℝ) := by unfold wR; push_cast; ring
  have e2 : π * hR * n = π * ((15009 * n : ℕ) : ℝ) / ((1000000 : ℕ) : ℝ) := by unfold hR; push_cast; ring
  rw [abs_mul, e1, e2]
  have d1 := sinU_den_pos (8499 * n) 100000 (by norm_num)
  have d2 := sinU_den_pos (15009 * n) 1000000 (by norm_num)
  have hnR : (0:ℝ) < n := by exact_mod_cast hn
  have hpi : ((LN:ℝ) / PD)^2 ≤ π^2 := pow_le_pow_left₀ (by positivity [LN_pos, PD_pos]) pi_lo.le 2
  have hl : (0:ℝ) < LN := LN_pos
  have hp : (0:ℝ) < PD := PD_pos
  unfold xQ
  generalize sinU (8499 * n) 100000 = a at h1 d1 ⊢
  generalize sinU (15009 * n) 1000000 = b at h2 d2 ⊢
  have ha : (0:ℝ) < a.2 := by exact_mod_cast d1
  have hb : (0:ℝ) < b.2 := by exact_mod_cast d2
  calc |sin (π * ((8499 * n : ℕ) : ℝ) / ((100000 : ℕ) : ℝ))| * |sin (π * ((15009 * n : ℕ) : ℝ) / ((1000000 : ℕ) : ℝ))|
        / (π^2 * hR * n^2)
      ≤ ((a.1:ℝ) / a.2) * ((b.1:ℝ) / b.2) / (((LN:ℝ) / PD)^2 * hR * n^2) := by
        have : (0:ℝ) < hR := by unfold hR; norm_num
        gcongr
    _ = _ := by unfold hR; push_cast; field_simp

lemma xQ_den_pos (n : ℕ) (hn : 0 < n) : 0 < (xQ n).2 := by
  unfold xQ
  have := sinU_den_pos (8499 * n) 100000 (by norm_num)
  have := sinU_den_pos (15009 * n) 1000000 (by norm_num)
  have := LNn_pos
  positivity

lemma xR_nonneg (n : ℕ) : 0 ≤ xR n := by unfold xR hR; positivity

lemma wt_le (k N : ℕ) (hN : 1 ≤ N) : wt k N ≤ ((wQ k N).1 : ℝ) / (wQ k N).2 := by
  unfold wt wQ
  split_ifs with h
  · unfold wR; norm_num
  · have hkN : 0 < k * N := Nat.mul_pos (Nat.pos_of_ne_zero h) hN
    have := x_le (k * N) hkN
    push_cast; rw [mul_div_assoc]; linarith

lemma wt_nonneg (k N : ℕ) : 0 ≤ wt k N := by
  unfold wt; split_ifs
  · unfold wR; norm_num
  · have := xR_nonneg (k * N); linarith

lemma wQ_den_pos (k N : ℕ) (hN : 1 ≤ N) : 0 < (wQ k N).2 := by
  unfold wQ; split_ifs with h
  · norm_num
  · exact xQ_den_pos _ (Nat.mul_pos (Nat.pos_of_ne_zero h) hN)

/-! ## |P| and |kL d - P| -/
lemma natAbs_P (i R d v : ℕ) : (((i:ℤ) - R) * d + v).natAbs = absP i R d v := by
  unfold absP
  split_ifs with h1 h2
  · have : ((i:ℤ) - R) * d + v = (((i - R) * d + v : ℕ) : ℤ) := by push_cast [Nat.cast_sub h1]; ring
    rw [this, Int.natAbs_natCast]
  · have hRi : i ≤ R := by omega
    have : ((i:ℤ) - R) * d + v = -(((R - i) * d - v : ℕ) : ℤ) := by
      push_cast [Nat.cast_sub h2, Nat.cast_sub hRi]; ring
    rw [this, Int.natAbs_neg, Int.natAbs_natCast]
  · have hRi : i ≤ R := by omega
    have h3 : (R - i) * d ≤ v := by omega
    have : ((i:ℤ) - R) * d + v = ((v - (R - i) * d : ℕ) : ℤ) := by
      push_cast [Nat.cast_sub h3, Nat.cast_sub hRi]; ring
    rw [this, Int.natAbs_natCast]

lemma natAbs_Q (c i d v : ℕ) : (((c:ℤ) - i) * d - v).natAbs = absQ c i d v := by
  unfold absQ
  split_ifs with h1 h2
  · have : ((c:ℤ) - i) * d - v = (((c - i) * d - v : ℕ) : ℤ) := by
      push_cast [Nat.cast_sub h2, Nat.cast_sub h1]; ring
    rw [this, Int.natAbs_natCast]
  · have h3 : (c - i) * d ≤ v := by omega
    have : ((c:ℤ) - i) * d - v = -((v - (c - i) * d : ℕ) : ℤ) := by
      push_cast [Nat.cast_sub h3, Nat.cast_sub h1]; ring
    rw [this, Int.natAbs_neg, Int.natAbs_natCast]
  · have hci : c ≤ i := by omega
    have : ((c:ℤ) - i) * d - v = -(((i - c) * d + v : ℕ) : ℤ) := by
      push_cast [Nat.cast_sub hci]; ring
    rw [this, Int.natAbs_neg, Int.natAbs_natCast]

/-! ## the charge -/
lemma qR_eq (L N r p d : ℕ) (hL : 1 ≤ L) (hr : 1 ≤ r) (hd : 1 ≤ d) :
    qR L N r p d = ((qQ L N r p d).1 : ℝ) / (qQ L N r p d).2 := by
  unfold qR qQ
  split_ifs with h1 h2
  · simp
  · -- min is 1
    push_neg at h1
    have hlt := h1.2.2
    have hB : 0 < (M - 60) * (M - 60) * (M - r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3) := by
      have := M60; apply Nat.mul_pos (Nat.mul_pos (by unfold M; norm_num) (by unfold M; norm_num)); omega
    have key : ((M:ℝ) / (2 * T0))^2 * ((2 - d % 2 : ℕ) : ℝ)^2 * (d:ℝ)^2 * r * (L:ℝ)^3
        / ((M:ℝ) - r * (((2 - d % 2) * p : ℕ) : ℝ)^2 * (N:ℝ)^3)
        = ((100 * M * M * (2 - d % 2) * (2 - d % 2) * d * d * r * L ^ 3 : ℕ) : ℝ)
          / (((M - 60) * (M - 60) * (M - r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3) : ℕ) : ℝ) := by
      rw [T0_eq]
      have hsub : r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3 ≤ M := hlt.le
      rw [Nat.cast_mul _ (M - r * _ * _ * _), Nat.cast_sub hsub]
      have hM60 := M60
      push_cast [Nat.cast_sub hM60]
      have : (0:ℝ) < (M:ℝ) - ↑r * (↑(2 - d % 2) * ↑p) * (↑(2 - d % 2) * ↑p) * ↑N ^ 3 := by
        have : ((r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3 : ℕ) : ℝ) < M := by exact_mod_cast hlt
        push_cast at this; linarith
      have h60 : (0:ℝ) < (M:ℝ) - 60 := by linarith [M60R]
      field_simp; ring
    rw [key, min_eq_left]
    · simp
    · rw [le_div_iff₀ (by exact_mod_cast hB)]; simp only [one_mul]; exact_mod_cast h2
  · push_neg at h1
    have hlt := h1.2.2
    push_neg at h2
    have key : ((M:ℝ) / (2 * T0))^2 * ((2 - d % 2 : ℕ) : ℝ)^2 * (d:ℝ)^2 * r * (L:ℝ)^3
        / ((M:ℝ) - r * (((2 - d % 2) * p : ℕ) : ℝ)^2 * (N:ℝ)^3)
        = ((100 * M * M * (2 - d % 2) * (2 - d % 2) * d * d * r * L ^ 3 : ℕ) : ℝ)
          / (((M - 60) * (M - 60) * (M - r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3) : ℕ) : ℝ) := by
      rw [T0_eq]
      have hsub : r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3 ≤ M := hlt.le
      rw [Nat.cast_mul _ (M - r * _ * _ * _), Nat.cast_sub hsub]
      have hM60 := M60
      push_cast [Nat.cast_sub hM60]
      have : (0:ℝ) < (M:ℝ) - ↑r * (↑(2 - d % 2) * ↑p) * (↑(2 - d % 2) * ↑p) * ↑N ^ 3 := by
        have : ((r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3 : ℕ) : ℝ) < M := by exact_mod_cast hlt
        push_cast at this; linarith
      have h60 : (0:ℝ) < (M:ℝ) - 60 := by linarith [M60R]
      field_simp; ring
    rw [key, min_eq_right]
    have hB : (0:ℝ) < (((M - 60) * (M - 60) * (M - r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3) : ℕ) : ℝ) := by
      have : 0 < (M - 60) * (M - 60) * (M - r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3) := by
        have := M60; apply Nat.mul_pos (Nat.mul_pos (by unfold M; norm_num) (by unfold M; norm_num)); omega
      exact_mod_cast this
    rw [div_le_one hB]; exact_mod_cast h2.le

lemma qQ_den_pos (L N r p d : ℕ) : 0 < (qQ L N r p d).2 := by
  unfold qQ; split_ifs with h1 h2
  · norm_num
  · norm_num
  · push_neg at h2; exact lt_of_le_of_lt (Nat.zero_le _) h2

lemma chg_le (L N r p d : ℕ) (hL : 1 ≤ L) (hr : 1 ≤ r) (hd : 1 ≤ d) :
    qR L N r p d / √(d:ℝ) ≤ (((qQ L N r p d).1 * S : ℕ) : ℝ) / (((qQ L N r p d).2 * sqrtLo (d * S * S) : ℕ) : ℝ) := by
  rw [qR_eq L N r p d hL hr hd]
  have hs := sqrtLo_le d S hd S_pos
  have hsp : (0:ℝ) < sqrtLo (d * S * S) := by exact_mod_cast sqrtLo_pos d S
  have hq := qQ_den_pos L N r p d
  have hqR : (0:ℝ) < (qQ L N r p d).2 := by exact_mod_cast hq
  have hSR : (0:ℝ) < S := by exact_mod_cast S_pos
  have hsd : (0:ℝ) < √(d:ℝ) := by apply Real.sqrt_pos.mpr; exact_mod_cast hd
  rw [div_le_iff₀ hSR] at hs
  push_cast
  rw [div_div, div_le_div_iff₀ (by positivity) (by positivity)]
  have h0 : (0:ℝ) ≤ (qQ L N r p d).1 := by positivity
  nlinarith [mul_le_mul_of_nonneg_left hs (mul_nonneg h0 hqR.le)]

lemma qR_nonneg (L N r p d : ℕ) (hL : 1 ≤ L) (hr : 1 ≤ r) (hd : 1 ≤ d) : 0 ≤ qR L N r p d := by
  rw [qR_eq L N r p d hL hr hd]; positivity


/-! ## one term -/
lemma hPd_gen (k L R i d v : ℕ) (hd : 0 < d) :
    (k * L : ℝ) - ((((i:ℤ) - R) * (d:ℤ) + (v:ℤ) : ℤ) : ℝ) / (d : ℝ)
      = (((((k * L + R : ℕ) : ℤ) - i) * (d:ℤ) - (v:ℤ) : ℤ) : ℝ) / (d : ℝ) := by
  have hdR : (0:ℝ) < d := by exact_mod_cast hd
  push_cast; field_simp; ring
lemma term_le (L N r u k i : ℕ) (hL : 1 ≤ L) (hN : 1 ≤ N) (hr : 1 ≤ r) :
    wt k N * inner62 L N r u k i ≤ (termN L N r u k i : ℝ) / S4 := by
  unfold inner62 termN
  by_cases h0 : k = 0 ∧ i = Rr L
  · rw [if_pos h0, if_pos h0]; simp
  rw [if_neg h0, if_neg h0]
  dsimp only
  have hg : 0 < Nat.gcd k r := Nat.gcd_pos_of_pos_right _ (by omega)
  have hd : 1 ≤ r / Nat.gcd k r := Nat.div_pos (Nat.gcd_le_right _ (by omega)) hg
  have hP : (Pz L r u k i).natAbs = absP i (Rr L) (r / Nat.gcd k r) (k * u % r / Nat.gcd k r) := by
    unfold Pz; exact natAbs_P _ _ _ _
  have hPd : (k * L : ℝ) - (Pz L r u k i : ℝ) / ((r / Nat.gcd k r : ℕ) : ℝ)
      = (((((k * L + Rr L : ℕ) : ℤ) - i) * ((r / Nat.gcd k r : ℕ) : ℤ)
          - ((k * u % r / Nat.gcd k r : ℕ) : ℤ) : ℤ) : ℝ) / ((r / Nat.gcd k r : ℕ) : ℝ) := by
    unfold Pz; exact hPd_gen k L (Rr L) i _ _ (by omega)
  have b1 := H1_le (Pz L r u k i) (r / Nat.gcd k r) (by omega)
  rw [hP] at b1
  have b2 := H1_le ((((k * L + Rr L : ℕ) : ℤ) - i) * ((r / Nat.gcd k r : ℕ) : ℤ)
          - ((k * u % r / Nat.gcd k r : ℕ) : ℤ)) (r / Nat.gcd k r) (by omega)
  rw [natAbs_Q, ← hPd] at b2
  have bq := chg_le L N r (Pz L r u k i).natAbs (r / Nat.gcd k r) hL hr hd
  rw [hP] at bq
  rw [hP]
  have bw := wt_le k N hN
  have hw0 := wt_nonneg k N
  have hwd := wQ_den_pos k N hN
  have hsp := sqrtLo_pos (r / Nat.gcd k r) S
  have hq0 := qR_nonneg L N r (absP i (Rr L) (r / Nat.gcd k r) (k * u % r / Nat.gcd k r)) (r / Nat.gcd k r) hL hr hd
  have hqd := qQ_den_pos L N r (absP i (Rr L) (r / Nat.gcd k r) (k * u % r / Nat.gcd k r)) (r / Nat.gcd k r)
  have hh1 := hatQ_den_pos (absP i (Rr L) (r / Nat.gcd k r) (k * u % r / Nat.gcd k r)) (r / Nat.gcd k r) (by omega)
  have hh2 := hatQ_den_pos (absQ (k * L + Rr L) i (r / Nat.gcd k r) (k * u % r / Nat.gcd k r)) (r / Nat.gcd k r) (by omega)
  have hA0 := H1_nonneg ((Pz L r u k i : ℝ) / ((r / Nat.gcd k r : ℕ) : ℝ))
  have hB0 := H1_nonneg ((k * L : ℝ) - (Pz L r u k i : ℝ) / ((r / Nat.gcd k r : ℕ) : ℝ))
  have hsd0 := Real.sqrt_nonneg (((r / Nat.gcd k r : ℕ)) : ℝ)
  generalize H1 ((Pz L r u k i : ℝ) / ((r / Nat.gcd k r : ℕ) : ℝ)) = A at b1 hA0 ⊢
  generalize H1 ((k * L : ℝ) - (Pz L r u k i : ℝ) / ((r / Nat.gcd k r : ℕ) : ℝ)) = B at b2 hB0 ⊢
  generalize qR L N r (absP i (Rr L) (r / Nat.gcd k r) (k * u % r / Nat.gcd k r)) (r / Nat.gcd k r) = qr at bq hq0 ⊢
  generalize √(((r / Nat.gcd k r : ℕ)) : ℝ) = sd at bq hsd0 ⊢
  generalize hatQ (absP i (Rr L) (r / Nat.gcd k r) (k * u % r / Nat.gcd k r)) (r / Nat.gcd k r) = h1 at b1 hh1 ⊢
  generalize hatQ (absQ (k * L + Rr L) i (r / Nat.gcd k r) (k * u % r / Nat.gcd k r)) (r / Nat.gcd k r) = h2 at b2 hh2 ⊢
  generalize qQ L N r (absP i (Rr L) (r / Nat.gcd k r) (k * u % r / Nat.gcd k r)) (r / Nat.gcd k r) = q at bq hqd ⊢
  generalize sqrtLo (r / Nat.gcd k r * S * S) = s at bq hsp ⊢
  generalize wQ k N = w at bw hwd ⊢
  have hMR := M_pos
  have hc0 : (0:ℝ) ≤ (1 + 53/100 * k * L) / M := by positivity
  have hAB : A * B ≤ ((h1.1 : ℝ) / h1.2) * ((h2.1 : ℝ) / h2.2) :=
    mul_le_mul b1 b2 hB0 (by positivity)
  have hBq : (A * B + (1 + 53/100 * k * L) / M) * (qr / sd)
      ≤ (((h1.1 : ℝ) / h1.2) * ((h2.1 : ℝ) / h2.2) + (1 + 53/100 * k * L) / M)
        * (((q.1 * S : ℕ) : ℝ) / ((q.2 * s : ℕ) : ℝ)) :=
    mul_le_mul (by linarith) bq (div_nonneg hq0 hsd0) (by positivity)
  have hW := mul_le_mul bw hBq (by positivity) (by positivity)
  refine hW.trans (le_of_eq_of_le ?_ (le_cdiv_scaled _ _ S4 ?_ S4_pos))
  · have h1R : (0:ℝ) < h1.2 := by exact_mod_cast hh1
    have h2R : (0:ℝ) < h2.2 := by exact_mod_cast hh2
    have hqR : (0:ℝ) < q.2 := by exact_mod_cast hqd
    have hsR : (0:ℝ) < s := by exact_mod_cast hsp
    have hwR : (0:ℝ) < w.2 := by exact_mod_cast hwd
    push_cast; field_simp
  · have := Mn_pos
    positivity

/-! ## sums -/
lemma sum_le (L N r u : ℕ) (hL : 1 ≤ L) (hN : 1 ≤ N) (hr : 1 ≤ r) :
    ∑ k ∈ range 33, wt k N * ∑ i ∈ range (2 * Rr L + 1), inner62 L N r u k i
      ≤ (sumN L N r u : ℝ) / S4 := by
  unfold sumN
  simp only [sumTo_eq, zero_add]
  push_cast
  rw [Finset.sum_div]
  apply Finset.sum_le_sum; intro k _
  rw [Finset.mul_sum, Finset.sum_div]
  apply Finset.sum_le_sum; intro i _
  exact term_le L N r u k i hL hN hr

/-! ## the common part -/
lemma pi2_lo : ((LN:ℝ) / PD)^2 ≤ π^2 := pow_le_pow_left₀ (by positivity [LN_pos, PD_pos]) pi_lo.le 2

lemma uU_le : uU ≤ (uN : ℝ) / S4 := by
  unfold uU uN
  rw [sumTo_eq, zero_add]; push_cast
  rw [add_div, Finset.sum_div]
  apply add_le_add
  · apply Finset.sum_le_sum; intro n _
    have hx := x_le (n+1) (by omega)
    have hd := xQ_den_pos (n+1) (by omega)
    calc 2 * xR (n+1) ≤ 2 * (((xQ (n+1)).1 : ℝ) / (xQ (n+1)).2) := by linarith
      _ = ((2 * (xQ (n+1)).1 : ℕ) : ℝ) / (xQ (n+1)).2 := by push_cast; ring
      _ ≤ _ := le_cdiv_scaled _ _ _ hd S4_pos
  · have hl := LN_pos; have hp := PD_pos
    calc 2 / (π^2 * hR * 4096) ≤ 2 / (((LN:ℝ) / PD)^2 * hR * 4096) := by
          unfold hR; gcongr; exact pi_lo.le
      _ = ((2 * PD * PD * 1000000 : ℕ) : ℝ) / ((LN * LN * 15009 * 4096 : ℕ) : ℝ) := by
          unfold hR; push_cast; field_simp
      _ ≤ _ := le_cdiv_scaled _ _ _ (by have := LNn_pos; positivity) S4_pos

lemma D1U_le : D1U ≤ (D1N : ℝ) / S4 := by
  unfold D1U D1N
  rw [sumTo_eq, zero_add]; push_cast
  rw [add_div, Finset.sum_div]
  apply add_le_add
  · apply Finset.sum_le_sum; intro n _
    have hx := x_le (n+1) (by omega)
    have hx0 := xR_nonneg (n+1)
    have hd := xQ_den_pos (n+1) (by omega)
    have hs := sqrt_le_sqrtUp (n+1) S S_pos
    have hSR : (0:ℝ) < S := by exact_mod_cast S_pos
    have hdR : (0:ℝ) < (xQ (n+1)).2 := by exact_mod_cast hd
    have hfin := le_cdiv_scaled (2 * (xQ (n+1)).1 * sqrtUp ((n+1) * S * S)) ((xQ (n+1)).2 * S) S4
      (Nat.mul_pos hd S_pos) S4_pos
    push_cast at hs ⊢
    refine le_trans ?_ hfin
    generalize sqrtUp ((n+1) * S * S) = a at hs hfin ⊢
    generalize xQ (n+1) = xq at hx hdR hfin ⊢
    calc 2 * √((n:ℝ) + 1) * xR (n+1)
        ≤ 2 * ((a : ℝ) / S) * ((xq.1 : ℝ) / xq.2) := by
          gcongr
      _ = _ := by push_cast; field_simp
  · have hl := LN_pos; have hp := PD_pos
    calc 4 / (π^2 * hR * 64) ≤ 4 / (((LN:ℝ) / PD)^2 * hR * 64) := by
          unfold hR; gcongr; exact pi_lo.le
      _ = ((4 * PD * PD * 1000000 : ℕ) : ℝ) / ((LN * LN * 15009 * 64 : ℕ) : ℝ) := by
          unfold hR; push_cast; field_simp
      _ ≤ _ := le_cdiv_scaled _ _ _ (by have := LNn_pos; positivity) S4_pos

lemma KU_le : KU ≤ (KN : ℝ) / S4 := by
  have hS4 : (0:ℝ) < S4 := by exact_mod_cast S4_pos
  have hSR : (0:ℝ) < S := by exact_mod_cast S_pos
  have hsum : ∑ j ∈ range 64, 1 / (((j+1 : ℕ) : ℝ) * √((j+1 : ℕ) : ℝ)) ≤ (KsN : ℝ) / S4 := by
    unfold KsN; rw [sumTo_eq, zero_add]; push_cast; rw [Finset.sum_div]
    apply Finset.sum_le_sum; intro j _
    have hs := sqrtLo_le (j+1) S (by omega) S_pos
    have hsp : (0:ℝ) < sqrtLo ((j+1) * S * S) := by exact_mod_cast sqrtLo_pos (j+1) S
    have hc := cdiv_ge (S4 * S) ((j+1) * sqrtLo ((j+1) * S * S)) (Nat.mul_pos (by omega) (sqrtLo_pos _ _))
    rw [le_div_iff₀ hS4]
    push_cast at hs hc ⊢
    generalize sqrtLo ((j+1) * S * S) = a at hs hsp hc ⊢
    have hj : (0:ℝ) < (j:ℝ) + 1 := by positivity
    calc 1 / (((j:ℝ) + 1) * √((j:ℝ) + 1)) * S4
        ≤ 1 / (((j:ℝ) + 1) * ((a : ℝ) / S)) * S4 := by
          gcongr
      _ = (S4 : ℝ) * S / (((j:ℝ) + 1) * a) := by field_simp
      _ ≤ _ := hc
  have hY := YR_le
  have hY0 := YR_pos
  have hs0 : 0 ≤ ∑ j ∈ range 64, 1 / (((j+1 : ℕ) : ℝ) * √((j+1 : ℕ) : ℝ)) := by
    apply Finset.sum_nonneg; intro j _; positivity
  have hM2 : 2 ≤ M := by unfold M; norm_num
  have hden : 0 < 4 * (LN * LN * (M - 2) * (M - 2)) := by
    have := LNn_pos; have : 0 < M - 2 := by unfold M; norm_num
    positivity
  unfold KU KN
  calc 2 * YR * (∑ j ∈ range 64, 1 / (((j+1 : ℕ) : ℝ) * √((j+1 : ℕ) : ℝ)) + 1/4)
      ≤ 2 * (((2 * PD * PD * M * M : ℕ) : ℝ) / ((LN * LN * (M - 2) * (M - 2) : ℕ) : ℝ))
          * ((KsN : ℝ) / S4 + 1/4) := by gcongr
    _ = ((2 * (2 * PD * PD * M * M) * (4 * KsN + S4) : ℕ) : ℝ)
          / (((4 * (LN * LN * (M - 2) * (M - 2)) : ℕ) : ℝ) * S4) := by
        have : (0:ℝ) < ((LN * LN * (M - 2) * (M - 2) : ℕ) : ℝ) := by
          have : 0 < LN * LN * (M - 2) * (M - 2) := by
            have := LNn_pos; have : 0 < M - 2 := by unfold M; norm_num
            positivity
          exact_mod_cast this
        rw [Nat.cast_mul 4 (LN * LN * (M - 2) * (M - 2))] 
        push_cast [Nat.cast_mul]
        field_simp
    _ ≤ _ := div_le_cdiv_div _ _ _ hden S4_pos


lemma sL_le : (sL : ℝ) / S ≤ √(M:ℝ) := sqrtLo_le M S (by unfold M; norm_num) S_pos
lemma le_sU : √(M:ℝ) ≤ (sU : ℝ) / S := sqrt_le_sqrtUp M S S_pos
lemma sL_pos : 0 < sL := sqrtLo_pos M S
lemma M2 : 2 ≤ M := by unfold M; norm_num

lemma alg_C1 (K D S4 sL S M c1 c2 : ℝ) (h1 : S4 ≠ 0) (h2 : sL ≠ 0) (h3 : S ≠ 0) (h4 : M ≠ 0) (h5 : c2 ≠ 0) :
    (K / S4 * (c1 / c2) + (M - 2) / (3 * M) * (D / S4)) / (sL / S)
      = ((K * c1 * 3 * M + (M - 2) * c2 * D) * S) / ((3 * c2 * M * sL) * S4) := by
  field_simp

lemma Cc_le (u D1 K : ℝ) (hu0 : 0 ≤ u) (hu : u ≤ (uN : ℝ) / S4) (hD0 : 0 ≤ D1)
    (hD : D1 ≤ (D1N : ℝ) / S4) (hK0 : 0 ≤ K) (hK : K ≤ (KN : ℝ) / S4) :
    Cc u D1 K ≤ (CN : ℝ) / S4 := by
  have hS4 : (0:ℝ) < S4 := by exact_mod_cast S4_pos
  have hSR : (0:ℝ) < S := by exact_mod_cast S_pos
  have hsLp : (0:ℝ) < sL := by exact_mod_cast sL_pos
  have hMR := M_pos
  have hw : (0:ℝ) ≤ wR := by unfold wR; norm_num
  have hY0 : (0:ℝ) ≤ Y0 := by rw [Y0_eq]; have := M60R; apply div_nonneg <;> linarith
  have hT0 : (0:ℝ) < T0 := by rw [T0_eq]; have := M60R; linarith
  unfold Cc CN
  rw [show ((cdiv ((KN * 8499 * 3 * M + (M - 2) * 100000 * D1N) * S) (3 * 100000 * M * sL)
      + cdiv (sU * (8499 * S4 + 100000 * uN) * 20) (S * 100000 * (M - 60)) : ℕ) : ℝ) / S4
      = (cdiv ((KN * 8499 * 3 * M + (M - 2) * 100000 * D1N) * S) (3 * 100000 * M * sL) : ℝ) / S4
        + (cdiv (sU * (8499 * S4 + 100000 * uN) * 20) (S * 100000 * (M - 60)) : ℝ) / S4 by
      rw [Nat.cast_add, add_div]]
  apply add_le_add
  · have hKN : (0:ℝ) ≤ (KN : ℝ) / S4 := le_trans hK0 hK
    have e1 : K * wR + Y0 * D1 ≤ (KN : ℝ) / S4 * wR + Y0 * ((D1N : ℝ) / S4) := by gcongr
    have e2 : (K * wR + Y0 * D1) / √(M:ℝ) ≤ ((KN : ℝ) / S4 * wR + Y0 * ((D1N : ℝ) / S4)) / ((sL : ℝ) / S) :=
      div_le_div₀ (by positivity) e1 (by positivity) sL_le
    refine e2.trans (le_trans (le_of_eq ?_) (div_le_cdiv_div _ _ _
      (by have := Mn_pos; have := sL_pos; positivity) S4_pos))
    rw [Y0_eq]; unfold wR
    simp only [Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, Nat.cast_sub M2]
    exact alg_C1 _ _ _ _ _ _ _ _ hS4.ne' hsLp.ne' hSR.ne' hMR.ne' (by norm_num : (100000:ℝ) ≠ 0)
  · calc √(M:ℝ) * (wR + u) / T0 ≤ ((sU : ℝ) / S) * (wR + (uN : ℝ) / S4) / T0 := by
          gcongr; exact le_sU
      _ = ((sU * (8499 * S4 + 100000 * uN) * 20 : ℕ) : ℝ) / (((S * 100000 * (M - 60) : ℕ) : ℝ) * S4) := by
          rw [T0_eq]; unfold wR; push_cast [Nat.cast_sub M60]
          have : (0:ℝ) < (M:ℝ) - 60 := by linarith [M60R]
          field_simp
      _ ≤ _ := div_le_cdiv_div _ _ _ (by
          have := S_pos; have : 0 < M - 60 := by unfold M; norm_num
          positivity) S4_pos

lemma alg_D (K u D S4 sL S M a : ℝ) (h1 : S4 ≠ 0) (h2 : sL ≠ 0) (h3 : S ≠ 0) (h4 : M ≠ 0) :
    (K / S4 * (u / S4) + D / S4 * ((2 * M + 2) / (3 * M))) / (sL / S) * (a / S)
      = ((3 * M * K * u + (2 * M + 2) * D * S4) * a) / ((3 * M * S4 * sL) * S4) := by
  field_simp

lemma Dc_le (L N r : ℕ) (u D1 K : ℝ) (hu0 : 0 ≤ u) (hu : u ≤ (uN : ℝ) / S4) (hD0 : 0 ≤ D1)
    (hD : D1 ≤ (D1N : ℝ) / S4) (hK0 : 0 ≤ K) (hK : K ≤ (KN : ℝ) / S4) :
    Dc u D1 K * √((r * max L N : ℕ) : ℝ) ≤ (DN L N r : ℝ) / S4 := by
  have hS4 : (0:ℝ) < S4 := by exact_mod_cast S4_pos
  have hSR : (0:ℝ) < S := by exact_mod_cast S_pos
  have hsLp : (0:ℝ) < sL := by exact_mod_cast sL_pos
  have hMR := M_pos
  have hv : (0:ℝ) ≤ vR := by rw [vR_eq]; positivity
  have hsr := sqrt_le_sqrtUp (r * max L N) S S_pos
  unfold Dc DN
  have hKN : (0:ℝ) ≤ (KN : ℝ) / S4 := le_trans hK0 hK
  have e1 : K * u + D1 * vR ≤ (KN : ℝ) / S4 * ((uN : ℝ) / S4) + (D1N : ℝ) / S4 * vR := by
    gcongr
  have e2 : (K * u + D1 * vR) / √(M:ℝ)
      ≤ ((KN : ℝ) / S4 * ((uN : ℝ) / S4) + (D1N : ℝ) / S4 * vR) / ((sL : ℝ) / S) :=
    div_le_div₀ (by positivity) e1 (by positivity) sL_le
  have e3 := mul_le_mul e2 hsr (Real.sqrt_nonneg _) (by positivity)
  refine e3.trans ?_
  have hfin := div_le_cdiv_div ((3 * M * KN * uN + (2 * M + 2) * D1N * S4) * sqrtUp (r * max L N * S * S))
    (3 * M * S4 * sL) S4 (by have := Mn_pos; have := sL_pos; have := S4_pos; positivity) S4_pos
  refine le_trans (le_of_eq ?_) hfin
  generalize sqrtUp (r * max L N * S * S) = a
  rw [vR_eq]
  simp only [Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat]
  exact alg_D _ _ _ _ _ _ _ _ hS4.ne' hsLp.ne' hSR.ne' hMR.ne'

lemma tail_le (L N : ℕ) (hL : 1 ≤ L) (hN : 1 ≤ N) (u : ℝ) (hu0 : 0 ≤ u) (hu : u ≤ (uN : ℝ) / S4) :
    tail62 L N u ≤ (TN L N : ℝ) / S4 := by
  have hS4 : (0:ℝ) < S4 := by exact_mod_cast S4_pos
  have hMR := M_pos
  have hl := LN_pos; have hp := PD_pos
  have hY := YR_le; have hY0 := YR_pos
  have hR : 32 * L + 1 ≤ Rr L := by unfold Rr; omega
  have hX : ((Rr L : ℝ) - 32 * L - 1) = ((Rr L - 32 * L - 1 : ℕ) : ℝ) := by
    rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; push_cast; ring
  have hXp : 0 < Rr L - 32 * L - 1 := by unfold Rr; omega
  have hXR : (0:ℝ) < ((Rr L - 32 * L - 1 : ℕ) : ℝ) := by exact_mod_cast hXp
  have hNR : (0:ℝ) < N := by exact_mod_cast hN
  have hLR : (0:ℝ) < L := by exact_mod_cast hL
  have hM2R : (0:ℝ) < (M:ℝ) - 2 := by linarith [M60R]
  have hM2n : 0 < M - 2 := by unfold M; norm_num
  unfold tail62 TN; push_cast; rw [add_div]
  apply add_le_add
  · calc YR / (π * N * L^2 * 32^2)
        ≤ (((2 * PD * PD * M * M : ℕ) : ℝ) / ((LN * LN * (M - 2) * (M - 2) : ℕ) : ℝ))
            / (((LN : ℝ) / PD) * N * L^2 * 32^2) := by
          gcongr; exact pi_lo.le
      _ = ((2 * PD ^ 3 * M * M : ℕ) : ℝ) / ((LN ^ 3 * (M - 2) * (M - 2) * N * L * L * 1024 : ℕ) : ℝ) := by
          push_cast [Nat.cast_sub M2]; field_simp; ring
      _ ≤ _ := le_cdiv_scaled _ _ _ (by have := LNn_pos; positivity) S4_pos
  · rw [hX, aR_eq]
    have hpi4 : ((LN:ℝ) / PD)^4 ≤ π^4 := pow_le_pow_left₀ (by positivity) pi_lo.le 4
    calc (wR + u) * 2 / (3 * π^4 * (((M:ℝ) - 2) / (2 * M))^2 * ((Rr L - 32 * L - 1 : ℕ) : ℝ)^3)
        ≤ (wR + (uN : ℝ) / S4) * 2
            / (3 * ((LN:ℝ) / PD)^4 * (((M:ℝ) - 2) / (2 * M))^2 * ((Rr L - 32 * L - 1 : ℕ) : ℝ)^3) := by
          have : (0:ℝ) ≤ wR := by unfold wR; norm_num
          gcongr
      _ = (((8499 * S4 + 100000 * uN) * 8 * M * M * PD ^ 4 : ℕ) : ℝ)
            / (((100000 * 3 * LN ^ 4 * (M - 2) * (M - 2) * (Rr L - 32 * L - 1) ^ 3 : ℕ) : ℝ) * S4) := by
          unfold wR; push_cast [Nat.cast_sub M2]; field_simp; ring
      _ ≤ _ := div_le_cdiv_div _ _ _ (by have := LNn_pos; positivity) S4_pos

/-! ## the case theorem -/
/-- **One phase case of the c12_62 ledger.** If the kernel checker accepts (L, N, r, u₀), then for any values
u, D₁, K of the three series bounded by their closed forms (the analytic tail lemmas, taken as hypotheses),
the case's upper cost is below the origin term w a². -/
theorem row62 (L N r u : ℕ) (hL : 1 ≤ L) (hN : 1 ≤ N) (hr : 1 ≤ r) (hc : check62 L N r u = true)
    (uR D1R KR : ℝ) (hu0 : 0 ≤ uR) (hu : uR ≤ uU) (hD0 : 0 ≤ D1R) (hD : D1R ≤ D1U)
    (hK0 : 0 ≤ KR) (hK : KR ≤ KU) :
    lhs62 L N r u uR D1R KR < wR * aR^2 := by
  have hu' := hu.trans uU_le
  have hD' := hD.trans D1U_le
  have hK' := hK.trans KU_le
  have h1 := Cc_le uR D1R KR hu0 hu' hD0 hD' hK0 hK'
  have h2 := Dc_le L N r uR D1R KR hu0 hu' hD0 hD' hK0 hK'
  have h3 := tail_le L N hL hN uR hu0 hu'
  have h4 := sum_le L N r u hL hN hr
  have htot : lhs62 L N r u uR D1R KR ≤ (totalN L N r u : ℝ) / S4 := by
    unfold lhs62 totalN; rw [Nat.cast_add, Nat.cast_add, Nat.cast_add, add_div, add_div, add_div]; linarith
  have hck : totalN L N r u * (100000 * 4 * M * M) < 8499 * (M - 2) * (M - 2) * S4 := by
    unfold check62 at hc; exact of_decide_eq_true hc
  have hS4 : (0:ℝ) < S4 := by exact_mod_cast S4_pos
  have hMR := M_pos
  have hR : (totalN L N r u : ℝ) * (100000 * 4 * M * M) < 8499 * ((M:ℝ) - 2) * ((M:ℝ) - 2) * S4 := by
    have := (Nat.cast_lt (α := ℝ)).mpr hck
    push_cast [Nat.cast_sub M2] at this; linarith
  have : (totalN L N r u : ℝ) / S4 < wR * aR^2 := by
    rw [aR_eq, div_lt_iff₀ hS4]; unfold wR
    rw [show 8499 / 100000 * (((M:ℝ) - 2) / (2 * M))^2 * S4
        = 8499 * ((M:ℝ) - 2) * ((M:ℝ) - 2) * S4 / (100000 * 4 * M * M) by field_simp; ring]
    rw [lt_div_iff₀ (by positivity)]; exact hR
  linarith


/-- **The row as a proposition**: case (L, N, r, u₀) of the c12_62 phase ledger holds for every value of the
three series u, D₁, K allowed by the analytic tail lemmas (stated as hypotheses). -/
def Case62 (L N r u : ℕ) : Prop :=
  ∀ uR D1R KR : ℝ, 0 ≤ uR → uR ≤ uU → 0 ≤ D1R → D1R ≤ D1U → 0 ≤ KR → KR ≤ KU →
    lhs62 L N r u uR D1R KR < wR * aR ^ 2

theorem case62_of_check {L N r u : ℕ} (hc : check62 L N r u = true) (hL : 1 ≤ L) (hN : 1 ≤ N) (hr : 1 ≤ r) :
    Case62 L N r u :=
  fun uR D1R KR hu0 hu hD0 hD hK0 hK => row62 L N r u hL hN hr hc uR D1R KR hu0 hu hD0 hD hK0 hK

end LayerI.C62
