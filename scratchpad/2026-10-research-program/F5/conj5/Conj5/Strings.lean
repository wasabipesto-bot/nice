import Conj5.Macro

/-!
# Strings (BLUEPRINT-F5 §4.8, module `Strings`; PROOF Lemma 4.1)
-/

namespace Conj5

open Finset

/-- the number of positions `i < m` where the string shows `r` -/
def symCount (a : ℕ → ℕ) (m r : ℕ) : ℕ := ((range m).filter (fun i => a i = r)).card

/-- the number of `i ∈ [1, m)` with difference `a_{i−1} − a_i ≡ δ (mod p)` -/
def diffCount (p : ℕ) (a : ℕ → ℕ) (m δ : ℕ) : ℕ :=
  ((Ico 1 m).filter (fun i => (a (i - 1) + p - a i) % p = δ)).card

/-! ### Auxiliary lemmas for Lemma 4.1 (leg STRINGS), namespace `Conj5.Strings` -/

namespace Strings

/-- blocks of length `L` -/
theorem sum_blocks {R : Type*} [AddCommMonoid R] (L M : ℕ) (f : ℕ → R) :
    ∑ i ∈ range (L * M), f i = ∑ k ∈ range M, ∑ o ∈ range L, f (k * L + o) := by
  induction M with
  | zero => simp
  | succ M ih => rw [Nat.mul_succ, Finset.sum_range_add, ih, Finset.sum_range_succ, mul_comm L M]

/-- even and odd positions -/
theorem sum_range_two_mul {R : Type*} [AddCommMonoid R] (n : ℕ) (f : ℕ → R) :
    ∑ o ∈ range (2 * n), f o = ∑ t ∈ range n, (f (2 * t) + f (2 * t + 1)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show 2 * (n + 1) = 2 * n + 1 + 1 by ring, Finset.sum_range_succ, Finset.sum_range_succ, ih,
      Finset.sum_range_succ, add_assoc]

/-- the `t`-th residue different from `a` -/
def skip (a t : ℕ) : ℕ := if t < a then t else t + 1

theorem sum_skip {R : Type*} [AddCommMonoid R] {a p : ℕ} (ha : a < p) (g : ℕ → R) :
    ∑ t ∈ range (p - 1), g (skip a t) + g a = ∑ r ∈ range p, g r := by
  obtain ⟨n, rfl⟩ : ∃ n, p = a + 1 + n := ⟨p - a - 1, by omega⟩
  rw [show a + 1 + n - 1 = a + n by omega, Finset.sum_range_add, Finset.sum_range_add, Finset.sum_range_succ]
  have h1 : ∑ t ∈ range a, g (skip a t) = ∑ t ∈ range a, g t :=
    Finset.sum_congr rfl (fun t ht => by rw [Finset.mem_range] at ht; simp [skip, ht])
  have h2 : ∑ t ∈ range n, g (skip a (a + t)) = ∑ t ∈ range n, g (a + 1 + t) :=
    Finset.sum_congr rfl (fun t _ => by
      have : ¬ (a + t < a) := by omega
      simp only [skip, this, ↓reduceIte]; congr 1; omega)
  rw [h1, h2]
  abel

theorem skip_lt {a t p : ℕ} (ha : a < p) (ht : t < p - 1) : skip a t < p := by
  unfold skip; split_ifs <;> omega

/-- the block word `W_a = (a, r_1, a, r_2, …, a, r_{p−1})` -/
def W (a o : ℕ) : ℕ := if o % 2 = 0 then a else skip a (o / 2)

theorem W_even (a t : ℕ) : W a (2 * t) = a := by
  unfold W; rw [if_pos (by omega)]

theorem W_odd (a t : ℕ) : W a (2 * t + 1) = skip a t := by
  unfold W; rw [if_neg (by omega), show (2 * t + 1) / 2 = t by omega]

theorem difE {a r p : ℕ} (ha : a < p) (hr : r < p) :
    (a + p - r) % p = if r ≤ a then a - r else a + p - r := by
  split_ifs with h
  · rw [show a + p - r = (a - r) + p by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
  · exact Nat.mod_eq_of_lt (by omega)

theorem sum_dif_left {a p δ : ℕ} (ha : a < p) (hδ : δ < p) :
    ∑ r ∈ range p, (if (a + p - r) % p = δ then 1 else 0 : ℕ) = 1 := by
  rw [← Finset.card_filter, Finset.card_eq_one]
  refine ⟨if δ ≤ a then a - δ else a + p - δ, ?_⟩
  ext r
  simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_singleton]
  constructor
  · rintro ⟨hr, h⟩
    rw [difE ha hr] at h
    split_ifs at h ⊢ <;> omega
  · intro h
    have hr : r < p := by split_ifs at h <;> omega
    refine ⟨hr, ?_⟩
    rw [difE ha hr]
    split_ifs at h ⊢ <;> omega

theorem sum_dif_right {a p δ : ℕ} (ha : a < p) (hδ : δ < p) :
    ∑ r ∈ range p, (if (r + p - a) % p = δ then 1 else 0 : ℕ) = 1 := by
  rw [← Finset.card_filter, Finset.card_eq_one]
  refine ⟨if a + δ < p then a + δ else a + δ - p, ?_⟩
  ext r
  simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_singleton]
  constructor
  · rintro ⟨hr, h⟩
    rw [difE hr ha] at h
    split_ifs at h ⊢ <;> omega
  · intro h
    have hr : r < p := by split_ifs at h <;> omega
    refine ⟨hr, ?_⟩
    rw [difE hr ha]
    split_ifs at h ⊢ <;> omega

/-- symbol counts in one block -/
theorem sum_W_eq {a p r : ℕ} (hp : 2 ≤ p) (ha : a < p) (hr : r < p) :
    ∑ o ∈ range (2 * (p - 1)), (if W a o = r then 1 else 0 : ℕ) = if a = r then p - 1 else 1 := by
  rw [sum_range_two_mul]
  simp only [W_even, W_odd]
  rw [Finset.sum_add_distrib, Finset.sum_const, card_range, smul_eq_mul]
  have hs := sum_skip ha (fun x => (if x = r then 1 else 0 : ℕ))
  simp only [Finset.sum_ite_eq', Finset.mem_range, hr, ↓reduceIte] at hs
  split_ifs with h <;> simp only [h, ↓reduceIte] at hs ⊢ <;> omega

/-- difference counts in one block, read cyclically -/
theorem sum_W_dif {a p δ : ℕ} (hp : 2 ≤ p) (ha : a < p) (hδ : δ < p) :
    ∑ o ∈ range (2 * (p - 1)),
      (if (W a o + p - W a ((o + 1) % (2 * (p - 1)))) % p = δ then 1 else 0 : ℕ) = if δ = 0 then 0 else 2 := by
  rw [sum_range_two_mul]
  have h1 : ∀ t ∈ range (p - 1), (2 * t + 1) % (2 * (p - 1)) = 2 * t + 1 := by
    intro t ht; rw [Finset.mem_range] at ht; exact Nat.mod_eq_of_lt (by omega)
  have h2 : ∀ t, W a ((2 * t + 1 + 1) % (2 * (p - 1))) = a := by
    intro t
    unfold W
    rw [if_pos]
    rw [Nat.mod_mod_of_dvd _ (Dvd.intro _ rfl)]
    omega
  rw [Finset.sum_congr rfl (fun t ht => by rw [h1 t ht, h2 t, W_even, W_odd])]
  rw [Finset.sum_add_distrib]
  have hl := sum_skip ha (fun x => (if (a + p - x) % p = δ then 1 else 0 : ℕ))
  have hr := sum_skip ha (fun x => (if (x + p - a) % p = δ then 1 else 0 : ℕ))
  rw [sum_dif_left ha hδ] at hl
  rw [sum_dif_right ha hδ] at hr
  have h0 : (a + p - a) % p = 0 := by rw [show a + p - a = p by omega, Nat.mod_self]
  rw [h0] at hl hr
  rcases Nat.eq_zero_or_pos δ with h | h
  · subst h
    simp only [↓reduceIte] at hl hr ⊢
    omega
  · rw [if_neg (by omega)] at hl hr
    rw [if_neg (by omega)]
    omega

/-- the symbol of block `k`: the number of `a ∈ [1, p)` with `N a ≤ k` -/
def blk (p : ℕ) (N : ℕ → ℕ) (k : ℕ) : ℕ := ((Ico 1 p).filter (fun a => N a ≤ k)).card

theorem blk_le (p : ℕ) (N : ℕ → ℕ) (k : ℕ) : blk p N k ≤ p - 1 :=
  (Finset.card_filter_le _ _).trans (by simp)

theorem blk_mono (p : ℕ) (N : ℕ → ℕ) : Monotone (blk p N) := by
  intro k k' hk
  apply Finset.card_le_card
  intro a
  simp only [Finset.mem_filter]
  exact fun h => ⟨h.1, h.2.trans hk⟩

theorem le_blk_iff {p : ℕ} {N : ℕ → ℕ} (hN : Monotone N) {r k : ℕ} (hr1 : 1 ≤ r) (hr2 : r < p) :
    r ≤ blk p N k ↔ N r ≤ k := by
  constructor
  · intro h
    by_contra hk
    push_neg at hk
    have : (Ico 1 p).filter (fun a => N a ≤ k) ⊆ Ico 1 r := by
      intro a ha
      simp only [Finset.mem_filter, Finset.mem_Ico] at ha ⊢
      refine ⟨ha.1.1, ?_⟩
      by_contra har
      push_neg at har
      have := hN har
      omega
    have := Finset.card_le_card this
    simp only [Nat.card_Ico] at this
    unfold blk at h
    omega
  · intro h
    have : Ico 1 (r + 1) ⊆ (Ico 1 p).filter (fun a => N a ≤ k) := by
      intro a ha
      simp only [Finset.mem_filter, Finset.mem_Ico] at ha ⊢
      exact ⟨⟨ha.1, by omega⟩, (hN (by omega : a ≤ r)).trans h⟩
    have := Finset.card_le_card this
    simp only [Nat.card_Ico] at this
    unfold blk
    omega

theorem count_ge_blk {p M : ℕ} {N : ℕ → ℕ} (hN : Monotone N) (hN0 : N 0 = 0) (hNp : N p = M) {r : ℕ}
    (hr : r ≤ p) :
    ∑ k ∈ range M, (if r ≤ blk p N k then 1 else 0 : ℕ) = M - N r := by
  rw [← Finset.card_filter]
  rcases Nat.eq_zero_or_pos r with rfl | hr0
  · simp [hN0]
  rcases Nat.lt_or_ge r p with hrp | hrp
  · have : (range M).filter (fun k => r ≤ blk p N k) = Ico (N r) M := by
      ext k
      simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ico, le_blk_iff hN hr0 hrp]
      constructor
      · rintro ⟨h1, h2⟩; exact ⟨h2, h1⟩
      · rintro ⟨h1, h2⟩; exact ⟨h2, h1⟩
    rw [this, Nat.card_Ico]
  · have hrp' : r = p := le_antisymm hr hrp
    subst hrp'
    rw [hNp, Nat.sub_self, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro k _
    have := blk_le r N k
    omega

theorem count_blk {p M : ℕ} {N : ℕ → ℕ} (hN : Monotone N) (hN0 : N 0 = 0) (hNp : N p = M) {r : ℕ}
    (hr : r < p) :
    ∑ k ∈ range M, (if blk p N k = r then 1 else 0 : ℕ) = N (r + 1) - N r := by
  have h1 := count_ge_blk hN hN0 hNp (r := r) hr.le
  have h2 := count_ge_blk hN hN0 hNp (r := r + 1) hr
  have hpt : ∀ k, (if blk p N k = r then 1 else 0 : ℕ)
      = (if r ≤ blk p N k then 1 else 0) - (if r + 1 ≤ blk p N k then 1 else 0) := by
    intro k; split_ifs <;> omega
  have hle : ∀ k ∈ range M, (if r + 1 ≤ blk p N k then 1 else 0 : ℕ) ≤ (if r ≤ blk p N k then 1 else 0) := by
    intro k _; split_ifs <;> omega
  rw [Finset.sum_congr rfl (fun k _ => hpt k), Finset.sum_tsub_distrib _ hle, h1, h2]
  have := hN (Nat.le_succ r)
  have := hN (show r + 1 ≤ p by omega)
  omega

/-- `Σ_{δ<p} |[x = δ] − [y = δ]|` -/
theorem sum_abs_ind {p x y : ℕ} (hx : x < p) (hy : y < p) :
    ∑ δ ∈ range p, |(if x = δ then 1 else 0 : ℤ) - (if y = δ then 1 else 0)| = if x = y then 0 else 2 := by
  split_ifs with h
  · subst h; simp
  · have : ∀ δ ∈ range p, |(if x = δ then 1 else 0 : ℤ) - (if y = δ then 1 else 0)|
        = (if x = δ then 1 else 0) + (if y = δ then 1 else 0) := by
      intro δ _
      by_cases h1 : x = δ <;> by_cases h2 : y = δ <;> simp [h1, h2] <;> omega
    rw [Finset.sum_congr rfl this, Finset.sum_add_distrib, Finset.sum_ite_eq, Finset.sum_ite_eq]
    simp [hx, hy]

/-- the `ℓ¹` distance of two histograms: one list a prefix-length `n ≤ n'` of positions, entries compared
position by position -/
theorem l1_hist {p n n' : ℕ} (hn : n ≤ n') (d e : ℕ → ℕ) (hd : ∀ j, d j < p) (he : ∀ j, e j < p) :
    ∑ δ ∈ range p, |(∑ j ∈ range n, (if d j = δ then 1 else 0 : ℤ)) - ∑ j ∈ range n', (if e j = δ then 1 else 0 : ℤ)|
      ≤ ((n' - n : ℕ) : ℤ) + 2 * ∑ j ∈ range n, (if d j = e j then 0 else 1 : ℤ) := by
  have hsplit : ∀ δ, ∑ j ∈ range n', (if e j = δ then 1 else 0 : ℤ)
      = ∑ j ∈ range n, (if e j = δ then 1 else 0 : ℤ) + ∑ j ∈ Ico n n', (if e j = δ then 1 else 0 : ℤ) := by
    intro δ; rw [Finset.sum_range_add_sum_Ico _ hn]
  have hpt : ∀ δ, |(∑ j ∈ range n, (if d j = δ then 1 else 0 : ℤ)) - ∑ j ∈ range n', (if e j = δ then 1 else 0 : ℤ)|
      ≤ ∑ j ∈ range n, |(if d j = δ then 1 else 0 : ℤ) - (if e j = δ then 1 else 0)|
        + ∑ j ∈ Ico n n', (if e j = δ then 1 else 0 : ℤ) := by
    intro δ
    rw [hsplit, ← sub_sub, ← Finset.sum_sub_distrib]
    have h0 : 0 ≤ ∑ j ∈ Ico n n', (if e j = δ then 1 else 0 : ℤ) :=
      Finset.sum_nonneg (fun j _ => by split_ifs <;> norm_num)
    calc _ ≤ |∑ j ∈ range n, ((if d j = δ then 1 else 0 : ℤ) - (if e j = δ then 1 else 0))|
          + |∑ j ∈ Ico n n', (if e j = δ then 1 else 0 : ℤ)| := abs_sub _ _
      _ ≤ _ := by
          rw [abs_of_nonneg h0]
          linarith [Finset.abs_sum_le_sum_abs
            (fun j => (if d j = δ then 1 else 0 : ℤ) - (if e j = δ then 1 else 0)) (range n)]
  calc _ ≤ ∑ δ ∈ range p, (∑ j ∈ range n, |(if d j = δ then 1 else 0 : ℤ) - (if e j = δ then 1 else 0)|
        + ∑ j ∈ Ico n n', (if e j = δ then 1 else 0 : ℤ)) := Finset.sum_le_sum (fun δ _ => hpt δ)
    _ = ∑ j ∈ range n, (if d j = e j then 0 else 2 : ℤ) + ∑ j ∈ Ico n n', (1 : ℤ) := by
        rw [Finset.sum_add_distrib, Finset.sum_comm, Finset.sum_comm (s := range p)]
        congr 1
        · exact Finset.sum_congr rfl (fun j _ => sum_abs_ind (hd j) (he j))
        · exact Finset.sum_congr rfl (fun j _ => by simp [he j])
    _ = _ := by
        rw [Finset.sum_const, Nat.card_Ico, nsmul_eq_mul, mul_one, Finset.mul_sum, add_comm]
        congr 1
        exact Finset.sum_congr rfl (fun j _ => by split_ifs <;> norm_num)

theorem divmod_succ {L j : ℕ} (hL : 0 < L) :
    (j % L + 1 < L → (j + 1) / L = j / L ∧ (j + 1) % L = j % L + 1) ∧
      (j % L + 1 = L → (j + 1) / L = j / L + 1 ∧ (j + 1) % L = 0) := by
  have hj := Nat.div_add_mod j L
  constructor
  · intro h
    have e : j + 1 = (j % L + 1) + L * (j / L) := by omega
    rw [e, Nat.add_mul_div_left _ _ hL, Nat.add_mul_mod_self_left, Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h]
    simp
  · intro h
    have e : j + 1 = 0 + L * (j / L + 1) := by rw [Nat.mul_add, mul_one]; omega
    rw [e, Nat.add_mul_div_left _ _ hL, Nat.add_mul_mod_self_left]
    simp

end Strings

/-! ### The rounding of Lemma 4.1 and the marginal sums (leg STRINGS) -/

namespace Strings

/-- `λ_a = (2(p − 1)v_a − 1)/(p − 2)` (and `0` off `[0, p)`) -/
noncomputable def lam (p : ℕ) (v : ℕ → ℚ) (r : ℕ) : ℚ :=
  if r < p then (2 * ((p : ℚ) - 1) * v r - 1) / ((p : ℚ) - 2) else 0

/-- cumulative sums `Λ_a = Σ_{r<a} λ_r` -/
noncomputable def Lam (p : ℕ) (v : ℕ → ℚ) (a : ℕ) : ℚ := ∑ r ∈ range a, lam p v r

/-- block boundaries `N_a = ⌊M₀ Λ_a⌋` (so `n_a = N_{a+1} − N_a`) -/
noncomputable def Ncum (p M₀ : ℕ) (v : ℕ → ℚ) (a : ℕ) : ℕ := ⌊(M₀ : ℚ) * Lam p v a⌋₊

theorem lam_nonneg {p : ℕ} (hp : 3 ≤ p) {v : ℕ → ℚ} (hv : ∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) (r : ℕ) :
    0 ≤ lam p v r := by
  unfold lam
  split_ifs with h
  · have hp' : (3 : ℚ) ≤ p := by exact_mod_cast hp
    have h1 := hv r h
    rw [div_le_iff₀ (by linarith)] at h1
    apply div_nonneg _ (by linarith)
    linarith
  · exact le_refl _

theorem Lam_mono {p : ℕ} (hp : 3 ≤ p) {v : ℕ → ℚ} (hv : ∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) :
    Monotone (Lam p v) := by
  apply monotone_nat_of_le_succ
  intro n
  unfold Lam
  rw [Finset.sum_range_succ]
  linarith [lam_nonneg hp hv n]

theorem Lam_p {p : ℕ} (hp : 3 ≤ p) {v : ℕ → ℚ} (hsum : ∑ r ∈ range p, v r = 1) : Lam p v p = 1 := by
  unfold Lam
  have hp' : (3 : ℚ) ≤ p := by exact_mod_cast hp
  rw [Finset.sum_congr rfl (fun r hr => by rw [lam, if_pos (Finset.mem_range.mp hr)]), ← Finset.sum_div,
    Finset.sum_sub_distrib, ← Finset.mul_sum, hsum, Finset.sum_const, card_range, nsmul_eq_mul, mul_one]
  have : (p : ℚ) - 2 ≠ 0 := by linarith
  field_simp
  ring

theorem Ncum_mono {p M₀ : ℕ} (hp : 3 ≤ p) {v : ℕ → ℚ} (hv : ∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) :
    Monotone (Ncum p M₀ v) := by
  intro a a' h
  unfold Ncum
  apply Nat.floor_le_floor
  exact mul_le_mul_of_nonneg_left (Lam_mono hp hv h) (Nat.cast_nonneg _)

theorem Ncum_zero (p M₀ : ℕ) (v : ℕ → ℚ) : Ncum p M₀ v 0 = 0 := by
  simp [Ncum, Lam]

theorem Ncum_p {p M₀ : ℕ} (hp : 3 ≤ p) {v : ℕ → ℚ} (hsum : ∑ r ∈ range p, v r = 1) : Ncum p M₀ v p = M₀ := by
  unfold Ncum; rw [Lam_p hp hsum, mul_one, Nat.floor_natCast]

theorem round_bound {p M₀ : ℕ} (hp : 3 ≤ p) {v : ℕ → ℚ} (hv : ∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r)
    (r : ℕ) : |((Ncum p M₀ v (r + 1) : ℚ) - Ncum p M₀ v r) - M₀ * lam p v r| < 1 := by
  have hx : 0 ≤ (M₀ : ℚ) * Lam p v r :=
    mul_nonneg (Nat.cast_nonneg _) (by have := Lam_mono hp hv (Nat.zero_le r); simpa [Lam] using this)
  have hy : (M₀ : ℚ) * Lam p v (r + 1) = M₀ * Lam p v r + M₀ * lam p v r := by
    unfold Lam; rw [Finset.sum_range_succ]; ring
  have hy0 : 0 ≤ (M₀ : ℚ) * Lam p v (r + 1) := by
    rw [hy]; exact add_nonneg hx (mul_nonneg (Nat.cast_nonneg _) (lam_nonneg hp hv r))
  have h1 := Nat.floor_le hx
  have h2 := Nat.lt_floor_add_one ((M₀ : ℚ) * Lam p v r)
  have h3 := Nat.floor_le hy0
  have h4 := Nat.lt_floor_add_one ((M₀ : ℚ) * Lam p v (r + 1))
  unfold Ncum
  rw [abs_lt]
  constructor <;> linarith

theorem sum_range_pred_succ {R : Type*} [AddCommMonoid R] {b : ℕ} (hb : 2 ≤ b) (f : ℕ → R) :
    ∑ r ∈ range (b - 1), f r = f 0 + ∑ i ∈ range (b - 2), f (i + 1) := by
  rw [show b - 1 = (b - 2) + 1 by omega, Finset.sum_range_succ', add_comm]

theorem cast_b2 {b : ℕ} (hb : 2 ≤ b) : ((b - 2 : ℕ) : ℚ) = (b : ℚ) - 2 := by
  push_cast [Nat.cast_sub hb]; ring

theorem sum_Astar {b : ℕ} (hb : 20 ≤ b) : ∑ r ∈ range (b - 1), Astar b r = 1 := by
  have hb2 : (b : ℚ) - 2 ≠ 0 := by
    have : (20 : ℚ) ≤ b := by exact_mod_cast hb
    linarith
  have h0 : Astar b 0 = QQ b / (2 * (1 - 3 / 20)) := by simp [Astar]
  have h1 : ∀ i, Astar b (i + 1) = (1 - QQ b / (2 * (1 - 3 / 20))) / ((b : ℚ) - 2) := by
    intro i; simp [Astar]
  rw [sum_range_pred_succ (by omega), h0, Finset.sum_congr rfl (fun i _ => h1 i), Finset.sum_const, card_range,
    nsmul_eq_mul, cast_b2 (by omega)]
  field_simp
  ring

theorem sum_Abar {b : ℕ} (hb : 20 ≤ b) : ∑ r ∈ range (b - 1), Abar b r = 1 := by
  have hu := sum_uu (b := b) (by omega)
  have hs := uu_symm (b := b) (by omega)
  have e1 := Finset.sum_range_succ (fun c => uu b c) (b - 1)
  rw [show b - 1 + 1 = b by omega, sum_range_pred_succ (by omega)] at e1
  have hS : ∑ i ∈ range (b - 2), uu b (i + 1) = 1 - 2 * uu b 0 := by
    rw [hu, ← hs] at e1; linarith
  have hbq : (b : ℚ) ≠ 0 := by
    have : (20 : ℚ) ≤ b := by exact_mod_cast hb
    linarith
  have h0 : Abar b 0 = QQ b := by simp [Abar]
  have h1 : ∀ i, Abar b (i + 1) = (5 / b - 3 * uu b (i + 1)) / 2 := by
    intro i; simp [Abar]
  rw [sum_range_pred_succ (by omega), h0, Finset.sum_congr rfl (fun i _ => h1 i), ← Finset.sum_div,
    Finset.sum_sub_distrib, Finset.sum_const, card_range, nsmul_eq_mul, ← Finset.mul_sum, hS,
    cast_b2 (by omega)]
  unfold QQ
  field_simp
  ring

theorem zz_sub_pos {b : ℕ} (hb : 20 ≤ b) : 0 < zz b - 3 / 20 := by
  have hs : 0 < sig b := by unfold sig; positivity
  have he : 0 ≤ eps0 b := by unfold eps0; positivity
  have h4 : (1 : ℚ) ≤ 4 ^ (b - 1) := one_le_pow₀ (by norm_num)
  have hb1 : (1 : ℚ) ≤ ((b - 1 : ℕ) : ℚ) := by exact_mod_cast (by omega : 1 ≤ b - 1)
  unfold zz t0
  nlinarith [mul_nonneg he (sub_nonneg.mpr h4)]

theorem sum_wt {b : ℕ} (hb : 20 ≤ b) : ∑ r ∈ range (b - 1), wt b (r + 1) = 1 := by
  have hz := (zz_sub_pos hb).ne'
  unfold wt
  simp only [Nat.add_sub_cancel]
  rw [← Finset.sum_div, Finset.sum_range_sub (fun j => t0 b j)]
  have h0 : t0 b 0 = 3 / 20 := by simp [t0]
  rw [h0, show t0 b (b - 1) = zz b from rfl]
  exact div_self hz

theorem sum_Aprime {b : ℕ} (hb : 20 ≤ b) : ∑ r ∈ range (b - 1), Aprime b r = 1 := by
  have hz := (zz_sub_pos hb).ne'
  unfold Aprime
  rw [← Finset.sum_div, Finset.sum_sub_distrib, ← Finset.mul_sum, sum_Abar hb, sum_Astar hb,
    div_eq_one_iff_eq hz]
  ring

theorem sum_Al {b l : ℕ} (hb : 20 ≤ b) (hl1 : 1 ≤ l) (hl2 : l ≤ b - 1) :
    ∑ c ∈ range (b - 1), Al b l c = 1 := by
  unfold Al
  rw [Finset.sum_add_distrib, sum_Aprime hb, ← Finset.mul_sum, Finset.sum_sub_distrib, sum_wt hb,
    Finset.sum_ite_eq', if_pos (Finset.mem_range.mpr (by omega))]
  ring

end Strings

/-- **Lemma 4.1** with the consequences used in Lemma 7.3: symbol counts within `p − 2` of `m v`; the difference
histogram is within `ℓ¹`-distance `2p − 1` of `2M₀` copies of every non-zero residue (one deletion, at most
`p − 1` changes) -/
theorem strings_exist {p M₀ : ℕ} (hp : 3 ≤ p) (hM : 1 ≤ M₀) (v : ℕ → ℚ)
    (hv : ∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) (hsum : ∑ r ∈ range p, v r = 1) :
    ∃ a : ℕ → ℕ, (∀ i, a i < p) ∧
      (∀ r < p, |(symCount a (2 * (p - 1) * M₀) r : ℚ) - (2 * (p - 1) * M₀ : ℕ) * v r| < (p : ℚ) - 2) ∧
      (∑ δ ∈ Ico 1 p, |(diffCount p a (2 * (p - 1) * M₀) δ : ℤ) - 2 * M₀|)
        + diffCount p a (2 * (p - 1) * M₀) 0 ≤ 2 * p - 1 := by
  classical
  have hN : Monotone (Strings.Ncum p M₀ v) := Strings.Ncum_mono hp hv
  have hN0 : Strings.Ncum p M₀ v 0 = 0 := Strings.Ncum_zero p M₀ v
  have hNp : Strings.Ncum p M₀ v p = M₀ := Strings.Ncum_p hp hsum
  have hL0 : 0 < 2 * (p - 1) := by omega
  have hblk : ∀ k, Strings.blk p (Strings.Ncum p M₀ v) k < p :=
    fun k => lt_of_le_of_lt (Strings.blk_le p _ k) (by omega)
  have hdm : ∀ k o, o < 2 * (p - 1) → (k * (2 * (p - 1)) + o) / (2 * (p - 1)) = k ∧
      (k * (2 * (p - 1)) + o) % (2 * (p - 1)) = o := by
    intro k o ho
    constructor
    · rw [add_comm, Nat.add_mul_div_right _ _ hL0, Nat.div_eq_of_lt ho, zero_add]
    · rw [add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt ho]
  let A : ℕ → ℕ := fun i =>
    Strings.W (Strings.blk p (Strings.Ncum p M₀ v) (i / (2 * (p - 1)))) (i % (2 * (p - 1)))
  have hWlt : ∀ a' o, a' < p → o < 2 * (p - 1) → Strings.W a' o < p := by
    intro a' o ha' ho
    unfold Strings.W
    split_ifs
    · exact ha'
    · exact Strings.skip_lt ha' (by omega)
  have hA : ∀ i, A i < p := fun i => hWlt _ _ (hblk _) (Nat.mod_lt _ hL0)
  have hAblk : ∀ k o, o < 2 * (p - 1) →
      A (k * (2 * (p - 1)) + o) = Strings.W (Strings.blk p (Strings.Ncum p M₀ v) k) o := by
    intro k o ho
    simp only [A, (hdm k o ho).1, (hdm k o ho).2]
  refine ⟨A, hA, ?_, ?_⟩
  · -- (i) symbol counts
    intro r hr
    have hcount : symCount A (2 * (p - 1) * M₀) r
        = M₀ + (p - 2) * (Strings.Ncum p M₀ v (r + 1) - Strings.Ncum p M₀ v r) := by
      unfold symCount
      rw [Finset.card_filter, Strings.sum_blocks]
      have hb1 : ∀ k ∈ range M₀, ∑ o ∈ range (2 * (p - 1)), (if A (k * (2 * (p - 1)) + o) = r then 1 else 0 : ℕ)
          = 1 + (p - 2) * (if Strings.blk p (Strings.Ncum p M₀ v) k = r then 1 else 0) := by
        intro k _
        rw [Finset.sum_congr rfl (fun o ho => by rw [hAblk k o (Finset.mem_range.mp ho)]),
          Strings.sum_W_eq (by omega) (hblk k) hr]
        split_ifs <;> omega
      rw [Finset.sum_congr rfl hb1, Finset.sum_add_distrib, ← Finset.mul_sum, Strings.count_blk hN hN0 hNp hr]
      simp
    rw [hcount]
    have hle : Strings.Ncum p M₀ v r ≤ Strings.Ncum p M₀ v (r + 1) := hN (Nat.le_succ r)
    have hround := Strings.round_bound (M₀ := M₀) hp hv r
    have hp' : (3 : ℚ) ≤ p := by exact_mod_cast hp
    have hlam : Strings.lam p v r * ((p : ℚ) - 2) = 2 * ((p : ℚ) - 1) * v r - 1 := by
      unfold Strings.lam
      rw [if_pos hr]
      field_simp [show (p : ℚ) - 2 ≠ 0 by linarith]
    push_cast [Nat.cast_sub hle, Nat.cast_sub (by omega : 2 ≤ p), Nat.cast_sub (by omega : 1 ≤ p)]
    have key : (M₀ : ℚ) + ((p : ℚ) - 2) * ((Strings.Ncum p M₀ v (r + 1) : ℚ) - Strings.Ncum p M₀ v r)
        - 2 * ((p : ℚ) - 1) * M₀ * v r
        = ((p : ℚ) - 2) * (((Strings.Ncum p M₀ v (r + 1) : ℚ) - Strings.Ncum p M₀ v r) - M₀ * Strings.lam p v r) := by
      linear_combination (M₀ : ℚ) * hlam
    rw [key, abs_mul, abs_of_pos (by linarith : (0 : ℚ) < (p : ℚ) - 2)]
    exact mul_lt_of_lt_one_right (by linarith) hround
  · -- (ii) the difference histogram
    have hm1 : 1 ≤ 2 * (p - 1) * M₀ := by
      have : 1 ≤ 2 * (p - 1) := by omega
      exact le_trans this (Nat.le_mul_of_pos_right _ hM)
    let d : ℕ → ℕ := fun j => (A j + p - A (j + 1)) % p
    let e : ℕ → ℕ := fun j => (A j + p - Strings.W (Strings.blk p (Strings.Ncum p M₀ v) (j / (2 * (p - 1))))
      ((j % (2 * (p - 1)) + 1) % (2 * (p - 1)))) % p
    have hd : ∀ j, d j < p := fun j => Nat.mod_lt _ (by omega)
    have he : ∀ j, e j < p := fun j => Nat.mod_lt _ (by omega)
    have hl1 := Strings.l1_hist (p := p) (n := 2 * (p - 1) * M₀ - 1) (n' := 2 * (p - 1) * M₀) (by omega) d e hd he
    have hD : ∀ δ, (diffCount p A (2 * (p - 1) * M₀) δ : ℤ)
        = ∑ j ∈ range (2 * (p - 1) * M₀ - 1), (if d j = δ then 1 else 0 : ℤ) := by
      intro δ
      unfold diffCount
      rw [Finset.natCast_card_filter, Finset.sum_Ico_eq_sum_range]
      refine Finset.sum_congr rfl (fun j _ => ?_)
      simp only [d, add_comm 1 j, Nat.add_sub_cancel]
    have hE : ∀ δ < p, ∑ j ∈ range (2 * (p - 1) * M₀), (if e j = δ then 1 else 0 : ℤ)
        = if δ = 0 then 0 else 2 * (M₀ : ℤ) := by
      intro δ hδ
      rw [Strings.sum_blocks]
      have hb1 : ∀ k ∈ range M₀, ∑ o ∈ range (2 * (p - 1)), (if e (k * (2 * (p - 1)) + o) = δ then 1 else 0 : ℤ)
          = if δ = 0 then 0 else 2 := by
        intro k _
        have := Strings.sum_W_dif (by omega) (hblk k) hδ
        have hc : ∑ o ∈ range (2 * (p - 1)), (if e (k * (2 * (p - 1)) + o) = δ then 1 else 0 : ℤ)
            = ((∑ o ∈ range (2 * (p - 1)), (if (Strings.W (Strings.blk p (Strings.Ncum p M₀ v) k) o + p
                - Strings.W (Strings.blk p (Strings.Ncum p M₀ v) k) ((o + 1) % (2 * (p - 1)))) % p = δ
                then 1 else 0 : ℕ) : ℕ) : ℤ) := by
          push_cast
          refine Finset.sum_congr rfl (fun o ho => ?_)
          have ho' := Finset.mem_range.mp ho
          simp only [e, hAblk k o ho', (hdm k o ho').1, (hdm k o ho').2]
        rw [hc, this]
        split_ifs <;> norm_num
      rw [Finset.sum_congr rfl hb1]
      split_ifs <;> simp [mul_comm]
    have hmis : ∑ j ∈ range (2 * (p - 1) * M₀ - 1), (if d j = e j then 0 else 1 : ℤ) ≤ (p : ℤ) - 1 := by
      set B := Strings.blk p (Strings.Ncum p M₀ v) with hB
      have hpt : ∀ j ∈ range (2 * (p - 1) * M₀ - 1), (if d j = e j then 0 else 1 : ℤ)
          ≤ (if j % (2 * (p - 1)) + 1 = 2 * (p - 1) ∧ B (j / (2 * (p - 1)) + 1) ≠ B (j / (2 * (p - 1)))
              then 1 else 0 : ℤ) := by
        intro j _
        by_cases hc : j % (2 * (p - 1)) + 1 = 2 * (p - 1) ∧ B (j / (2 * (p - 1)) + 1) ≠ B (j / (2 * (p - 1)))
        · rw [if_pos hc]; split_ifs <;> norm_num
        · rw [if_neg hc]
          suffices hde : d j = e j by rw [if_pos hde]
          simp only [d, e]
          congr 2
          obtain ⟨hlt, heq⟩ := Strings.divmod_succ (j := j) hL0
          have hjm := Nat.mod_lt j hL0
          by_cases h1 : j % (2 * (p - 1)) + 1 < 2 * (p - 1)
          · obtain ⟨h2, h3⟩ := hlt h1
            simp only [A, h2, h3, Nat.mod_eq_of_lt h1]
          · have h1' : j % (2 * (p - 1)) + 1 = 2 * (p - 1) := by omega
            obtain ⟨h2, h3⟩ := heq h1'
            have hBe : B (j / (2 * (p - 1)) + 1) = B (j / (2 * (p - 1))) := by
              by_contra hne; exact hc ⟨h1', hne⟩
            simp only [A, h2, h3, h1', Nat.mod_self]
            rw [← hB, hBe]
      have hblock : ∀ k ∈ range M₀, ∑ o ∈ range (2 * (p - 1)),
          (if (k * (2 * (p - 1)) + o) % (2 * (p - 1)) + 1 = 2 * (p - 1) ∧
              B ((k * (2 * (p - 1)) + o) / (2 * (p - 1)) + 1) ≠ B ((k * (2 * (p - 1)) + o) / (2 * (p - 1)))
            then 1 else 0 : ℤ) = if B (k + 1) ≠ B k then 1 else 0 := by
        intro k _
        rw [Finset.sum_congr rfl (fun o ho => by
          rw [(hdm k o (Finset.mem_range.mp ho)).1, (hdm k o (Finset.mem_range.mp ho)).2])]
        have : ∀ o ∈ range (2 * (p - 1)), (if o + 1 = 2 * (p - 1) ∧ B (k + 1) ≠ B k then 1 else 0 : ℤ)
            = if o = 2 * (p - 1) - 1 then (if B (k + 1) ≠ B k then 1 else 0) else 0 := by
          intro o ho
          by_cases ho1 : o = 2 * (p - 1) - 1
          · rw [if_pos ho1]; simp only [show o + 1 = 2 * (p - 1) by omega, true_and]
          · rw [if_neg ho1, if_neg (by omega)]
        rw [Finset.sum_congr rfl this, Finset.sum_ite_eq', if_pos (Finset.mem_range.mpr (by omega))]
      calc ∑ j ∈ range (2 * (p - 1) * M₀ - 1), (if d j = e j then 0 else 1 : ℤ)
          ≤ ∑ j ∈ range (2 * (p - 1) * M₀ - 1), (if j % (2 * (p - 1)) + 1 = 2 * (p - 1) ∧
              B (j / (2 * (p - 1)) + 1) ≠ B (j / (2 * (p - 1))) then 1 else 0 : ℤ) := Finset.sum_le_sum hpt
        _ ≤ ∑ j ∈ range (2 * (p - 1) * M₀), (if j % (2 * (p - 1)) + 1 = 2 * (p - 1) ∧
              B (j / (2 * (p - 1)) + 1) ≠ B (j / (2 * (p - 1))) then 1 else 0 : ℤ) :=
            Finset.sum_le_sum_of_subset_of_nonneg
              (fun j hj => Finset.mem_range.mpr (by have := Finset.mem_range.mp hj; omega))
              (fun j _ _ => by split_ifs <;> norm_num)
        _ = ∑ k ∈ range M₀, (if B (k + 1) ≠ B k then 1 else 0 : ℤ) := by
            rw [Strings.sum_blocks]; exact Finset.sum_congr rfl hblock
        _ ≤ ∑ k ∈ range M₀, ((B (k + 1) : ℤ) - B k) := by
            apply Finset.sum_le_sum
            intro k _
            have hmono := Strings.blk_mono p (Strings.Ncum p M₀ v) (Nat.le_succ k)
            rw [← hB] at hmono
            split_ifs with h
            · have : B k < B (k + 1) := lt_of_le_of_ne hmono (Ne.symm h)
              omega
            · omega
        _ = (B M₀ : ℤ) - B 0 := Finset.sum_range_sub (fun k => (B k : ℤ)) M₀
        _ ≤ (p : ℤ) - 1 := by
            have := Strings.blk_le p (Strings.Ncum p M₀ v) M₀
            rw [← hB] at this
            omega
    have hsum_eq : ∑ δ ∈ range p, |(∑ j ∈ range (2 * (p - 1) * M₀ - 1), (if d j = δ then 1 else 0 : ℤ))
          - ∑ j ∈ range (2 * (p - 1) * M₀), (if e j = δ then 1 else 0 : ℤ)|
        = (∑ δ ∈ Ico 1 p, |(diffCount p A (2 * (p - 1) * M₀) δ : ℤ) - 2 * M₀|)
          + diffCount p A (2 * (p - 1) * M₀) 0 := by
      rw [Finset.sum_range_eq_add_Ico _ (by omega : 0 < p), add_comm]
      congr 1
      · refine Finset.sum_congr rfl (fun δ hδ => ?_)
        rw [Finset.mem_Ico] at hδ
        rw [← hD, hE δ hδ.2, if_neg (by omega)]
      · rw [← hD, hE 0 (by omega), if_pos rfl, sub_zero, abs_of_nonneg (by positivity)]
    rw [← hsum_eq]
    refine hl1.trans ?_
    rw [show 2 * (p - 1) * M₀ - (2 * (p - 1) * M₀ - 1) = 1 by omega]
    push_cast
    linarith [hmis]

/-- a chosen string per marginal (`Classical.choose`, defaulting to `0` when the hypotheses fail) -/
noncomputable def strOf (p M₀ : ℕ) (v : ℕ → ℚ) : ℕ → ℕ := by
  classical
  exact if h : 3 ≤ p ∧ 1 ≤ M₀ ∧ (∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) ∧ ∑ r ∈ range p, v r = 1 then
    Classical.choose (strings_exist h.1 h.2.1 v h.2.2.1 h.2.2.2) else fun _ => 0

theorem strOf_spec {p M₀ : ℕ} (hp : 3 ≤ p) (hM : 1 ≤ M₀) (v : ℕ → ℚ)
    (hv : ∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) (hsum : ∑ r ∈ range p, v r = 1) :
    (∀ i, strOf p M₀ v i < p) ∧
      (∀ r < p, |(symCount (strOf p M₀ v) (2 * (p - 1) * M₀) r : ℚ) - (2 * (p - 1) * M₀ : ℕ) * v r|
        < (p : ℚ) - 2) ∧
      (∑ δ ∈ Ico 1 p, |(diffCount p (strOf p M₀ v) (2 * (p - 1) * M₀) δ : ℤ) - 2 * M₀|)
        + diffCount p (strOf p M₀ v) (2 * (p - 1) * M₀) 0 ≤ 2 * p - 1 := by
  classical
  have h : 3 ≤ p ∧ 1 ≤ M₀ ∧ (∀ r < p, 1 / (2 * ((p : ℚ) - 1)) ≤ v r) ∧ ∑ r ∈ range p, v r = 1 :=
    ⟨hp, hM, hv, hsum⟩
  have hdef : strOf p M₀ v = Classical.choose (strings_exist hp hM v hv hsum) := by
    unfold strOf
    rw [dif_pos h]
  rw [hdef]
  exact Classical.choose_spec (strings_exist hp hM v hv hsum)

/-- the design's strings: state `l` uses the marginal `A^{(l)}` (Definition 5.2) -/
noncomputable def designStrs (b M₀ : ℕ) : Strs := fun l => strOf (b - 1) M₀ (Amarg b l)

/-- the marginals are probability vectors under IC -/
theorem Amarg_prob {b : ℕ} (hb : 20 ≤ b) (hic : IC b) (l : ℕ) :
    (∀ r < b - 1, 1 / (2 * (((b - 1 : ℕ) : ℚ) - 1)) ≤ Amarg b l r) ∧ ∑ r ∈ range (b - 1), Amarg b l r = 1 := by
  have hcast : ((b - 1 : ℕ) : ℚ) - 1 = (b : ℚ) - 2 := by
    push_cast [Nat.cast_sub (by omega : 1 ≤ b)]; ring
  rw [hcast]
  constructor
  · intro r hr
    unfold Amarg
    split_ifs with hl
    · exact (hic r hr).1
    · push_neg at hl
      exact (hic r hr).2 l (Finset.mem_Icc.mpr ⟨by omega, by omega⟩)
  · unfold Amarg
    split_ifs with hl
    · exact Strings.sum_Astar hb
    · push_neg at hl
      exact Strings.sum_Al hb (by omega) (by omega)

end Conj5
