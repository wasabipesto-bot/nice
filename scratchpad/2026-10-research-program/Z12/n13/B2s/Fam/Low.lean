import LowArithmetic
import Low

/-!
# N13 side leg B2s: the low start from one prime-power component (ours)

Lemma N12.2 (the case `a = 1`) and the contributed notes §3 ("Low start using just one whole
component"). Let `p^a` divide `b` and let `q = p^j` be a scale of `PPScale p a j`
(`j = ⌈a/3⌉` for a prime `p ∉ {2, 3}`). Every count is made on blocks of `q` consecutive
first digits, and every congruence modulo `b` is read modulo the component `p^a`:
* first digits: on a block at most three are irregular, at most two share a square and at
  most three a cube modulo `b`, and a regular digit has distinct square and cube;
* next digit: the two new digits are affine in the new digit with slopes `2x₀`, `3x₀²`, and
  injective (also their difference) on a block, so each old or forbidden digit costs at most
  two choices per block and the equality one;
* induction: `q·f₁ ≤ b(3 + 5|F|)`, `q·f_{k+1} ≤ b·q·f_k + b^{k+1}(4k + 1 + 2|F|)`, closed by
  the contributed `Lumen.Retention.start` (and, sharper, by the direct induction).
The scale of the consumers is `Λ = ⌊q/4⌋`: `Λ · failures ≤ 2 · b^k · startCost k |F|`.
-/

namespace Fam
open Finset Niceness Niceness.C3
open scoped Classical

section
variable {p a j b q : ℕ}

/-- A congruence modulo `b` holds modulo every divisor `p^a` of `b`. -/
theorem comp_low_mod {x y : ℕ} (hd : p^a ∣ b) (h : x % b = y % b) : x % p^a = y % p^a := by
  rw [← Nat.mod_mod_of_dvd x hd, h, Nat.mod_mod_of_dvd y hd]

/-- At most two of `q` consecutive integers share a square modulo `b`. -/
theorem comp_low_square (hs : PPScale p a j) (hd : p^a ∣ b) (hq : q = p^j) (t d : ℕ) :
    ((range q).filter fun i => (t+i)^2 % b = d).card ≤ 2 := by
  refine le_trans (card_le_card fun i hi => ?_) (pp_square hs rfl hq t (d % p^a))
  simp only [mem_filter] at hi ⊢
  exact ⟨hi.1, by rw [← hi.2, Nat.mod_mod_of_dvd _ hd]⟩

/-- At most three of `q` consecutive integers share a cube modulo `b`. -/
theorem comp_low_cube (hs : PPScale p a j) (hd : p^a ∣ b) (hq : q = p^j) (t d : ℕ) :
    ((range q).filter fun i => (t+i)^3 % b = d).card ≤ 3 := by
  refine le_trans (card_le_card fun i hi => ?_) (pp_cube hs rfl hq t (d % p^a))
  simp only [mem_filter] at hi ⊢
  exact ⟨hi.1, by rw [← hi.2, Nat.mod_mod_of_dvd _ hd]⟩

/-- A regular first digit has distinct square and cube modulo `b`. -/
theorem comp_low_separate (hs : PPScale p a j) (hd : p^a ∣ b) (hq : q = p^j) {x : ℕ}
    (hr : regular q x) : x^2 % b ≠ x^3 % b := fun h =>
  pp_separate hs rfl hq hr (comp_low_mod hd h)

/-- The slopes of the next digit modulo `b`, read modulo the component. -/
theorem comp_low_slopes (hs : PPScale p a j) (hd : p^a ∣ b) (hq : q = p^j) {x : ℕ}
    (hr : regular q x) (A B t : ℕ) :
    Set.InjOn (fun i => (A+2*x*(t+i))%b) ↑(range q) ∧
    Set.InjOn (fun i => (B+3*x^2*(t+i))%b) ↑(range q) ∧
    ∀ i ∈ range q, ∀ i' ∈ range q,
      (A+2*x*(t+i))%b = (B+3*x^2*(t+i))%b →
      (A+2*x*(t+i'))%b = (B+3*x^2*(t+i'))%b → i=i' := by
  obtain ⟨h1, h2, h3⟩ := pp_slopes hs rfl hq hr A B t
  refine ⟨fun i hi i' hi' h => h1 hi hi' (comp_low_mod hd h),
    fun i hi i' hi' h => h2 hi hi' (comp_low_mod hd h),
    fun i hi i' hi' e e' => h3 i hi i' hi' (comp_low_mod hd e) (comp_low_mod hd e')⟩

/-- The cost of one block at the next digit: each digit of `D` twice, and the equality once. -/
theorem comp_low_cost (hs : PPScale p a j) (hd : p^a ∣ b) (hq : q = p^j) {x : ℕ}
    (hr : regular q x) (A B t : ℕ) (D : Finset ℕ) :
    ((range q).filter fun i => (A+2*x*(t+i))%b ∈ D ∨
      (B+3*x^2*(t+i))%b ∈ D ∨ (A+2*x*(t+i))%b = (B+3*x^2*(t+i))%b).card
      ≤ D.card + D.card + 1 := by
  obtain ⟨hf, hg, he⟩ := comp_low_slopes hs hd hq hr A B t
  refine count_three (range q) (fun i => (A+2*x*(t+i))%b ∈ D)
    (fun i => (B+3*x^2*(t+i))%b ∈ D) (fun i => (A+2*x*(t+i))%b = (B+3*x^2*(t+i))%b)
    (filter_injective _ D _ hf) (filter_injective _ D _ hg) ?_
  refine card_le_one.mpr fun i hi i' hi' => ?_
  simp only [mem_filter] at hi hi'
  exact he i hi.1 i' hi'.1 hi.2 hi'.2

/-- First digits: `q · f₁ ≤ b · (3 + 5|F|)`. -/
theorem comp_low_first (hs : PPScale p a j) (hd : p^a ∣ b) (hq : q = p^j) (F : Finset ℕ) :
    q * failures b (ppClean b q F 1) ≤ b * (3 + 5 * F.card) := by
  have hqb : q ∣ b := by rw [hq]; exact (Nat.pow_dvd_pow p hs.le).trans hd
  refine block_bound hqb _ fun t => ?_
  have h2 : ((range q).filter fun i => (t+i)^2 % b ∈ F).card ≤ F.card * 2 := by
    rw [← sum_card_fiberwise_eq_card_filter (range q) F (fun i => (t+i)^2 % b)]
    exact (sum_le_sum fun d _ => comp_low_square hs hd hq t d).trans (by simp)
  have h3 : ((range q).filter fun i => (t+i)^3 % b ∈ F).card ≤ F.card * 3 := by
    rw [← sum_card_fiberwise_eq_card_filter (range q) F (fun i => (t+i)^3 % b)]
    exact (sum_le_sum fun d _ => comp_low_cube hs hd hq t d).trans (by simp)
  have h := count_three (range q) (fun i => ¬ regular q (t+i))
    (fun i => (t+i)^2 % b ∈ F) (fun i => (t+i)^3 % b ∈ F) (regular_cost hs.prime hq t) h2 h3
  apply le_trans _ (h.trans (by omega))
  apply card_le_card
  intro i hi
  simp only [mem_filter] at hi ⊢
  refine ⟨hi.1, ?_⟩
  have hc : ¬ ppClean b q F 1 (t+i) := hi.2
  by_contra hn
  push Not at hn
  exact hc ⟨hn.1, by simp [bottom, dig, comp_low_separate hs hd hq hn.1, hn.2.1, hn.2.2]⟩

/-- Next digit after a clean prefix: `q · #{z < b bad} ≤ b · (4k + 1 + 2|F|)`. -/
theorem comp_low_prefix (hs : PPScale p a j) (hd : p^a ∣ b) (hq : q = p^j) (hb : 0 < b)
    (F : Finset ℕ) {k x : ℕ} (hk : 0 < k) (hx : ppClean b q F k x) :
    q * failures b (fun z => ppClean b q F (k+1) (x+b^k*z)) ≤ b*(4*k+1+2*F.card) := by
  have hqb : q ∣ b := by rw [hq]; exact (Nat.pow_dvd_pow p hs.le).trans hd
  have hbk : b ∣ b^k := dvd_pow_self b hk.ne'
  refine block_bound hqb _ fun t => ?_
  have hDc : ((bottom b x k).toFinset ∪ F).card ≤ 2*k + F.card :=
    (card_union_le _ _).trans (by rw [List.toFinset_card_of_nodup hx.2.1, bottom_length])
  refine le_trans (card_le_card fun i hi => ?_)
    ((comp_low_cost hs hd hq hx.1 (x^2/b^k) (x^3/b^k) t ((bottom b x k).toFinset ∪ F)).trans
      (by omega))
  simp only [mem_filter] at hi ⊢
  refine ⟨hi.1, ?_⟩
  have hc : ¬ ppClean b q F (k+1) (x+b^k*(t+i)) := hi.2
  by_contra hn
  simp only [mem_union, List.mem_toFinset, not_or] at hn
  obtain ⟨⟨h1L, h1F⟩, ⟨h2L, h2F⟩, h12⟩ := hn
  apply hc
  refine ⟨regular_lift hx.1 (hqb.trans hbk) _, ?_⟩
  rw [bottom, bottom_shift hb]
  unfold dig
  rw [square_lift (pow_pos hb k) hbk, cube_lift (pow_pos hb k) hbk]
  refine ⟨List.nodup_cons.mpr ⟨?_, List.nodup_cons.mpr ⟨h2L, hx.2.1⟩⟩, ?_⟩
  · simp only [List.mem_cons, not_or]
    exact ⟨h12, h1L⟩
  · intro d hd'
    simp only [List.mem_cons] at hd'
    rcases hd' with rfl | rfl | hd'
    · exact h1F
    · exact h2F
    · exact hx.2.2 d hd'

/-- One step of the induction: `q f_{k+1} ≤ b · q f_k + b^{k+1} (4k + 1 + 2|F|)`. -/
theorem comp_low_step (hs : PPScale p a j) (hd : p^a ∣ b) (hq : q = p^j) (hb : 0 < b)
    (F : Finset ℕ) {k : ℕ} (hk : 0 < k) :
    q * failures (b^(k+1)) (ppClean b q F (k+1)) ≤
      b * (q * failures (b^k) (ppClean b q F k)) + b^(k+1)*(4*k+1+2*F.card) := by
  have key : ∀ x ∈ range (b^k), q * failures b (fun z => ppClean b q F (k+1) (x+b^k*z)) ≤
      b * (q * (if ¬ ppClean b q F k x then 1 else 0)) + b*(4*k+1+2*F.card) := by
    intro x _
    by_cases h : ppClean b q F k x
    · rw [ite_eq_right (not_not.mpr h), mul_zero, mul_zero, zero_add]
      exact comp_low_prefix hs hd hq hb F hk h
    · rw [ite_eq_left h, mul_one]
      have hf : failures b (fun z => ppClean b q F (k+1) (x+b^k*z)) ≤ b :=
        (card_filter_le _ _).trans (card_range b).le
      calc q * failures b (fun z => ppClean b q F (k+1) (x+b^k*z)) ≤ q * b :=
            Nat.mul_le_mul_left q hf
        _ = b * q := Nat.mul_comm q b
        _ ≤ b * q + b*(4*k+1+2*F.card) := Nat.le_add_right _ _
  calc q * failures (b^(k+1)) (ppClean b q F (k+1))
      = ∑ x ∈ range (b^k), q * failures b (fun z => ppClean b q F (k+1) (x+b^k*z)) := by
        rw [pow_succ, failures_columns, mul_sum]
    _ ≤ ∑ x ∈ range (b^k),
          (b * (q * (if ¬ ppClean b q F k x then 1 else 0)) + b*(4*k+1+2*F.card)) :=
        sum_le_sum key
    _ = b * (q * failures (b^k) (ppClean b q F k)) + b^(k+1)*(4*k+1+2*F.card) := by
        rw [sum_add_distrib, sum_const, card_range, smul_eq_mul, failures_sum, mul_sum, mul_sum,
          pow_succ, mul_assoc]

/-- The induction with constant one: `q · f_k ≤ b^k · (2k² + k + (2k+3)|F|)`. -/
theorem comp_low_bound (hs : PPScale p a j) (hd : p^a ∣ b) (hq : q = p^j) (hb : 0 < b)
    (F : Finset ℕ) (k : ℕ) (hk : 0 < k) :
    q * failures (b^k) (ppClean b q F k) ≤ b^k * (2*k^2 + k + (2*k+3)*F.card) := by
  induction k, hk using Nat.le_induction with
  | base => simpa using comp_low_first hs hd hq F
  | succ k hk ih =>
    have hS : (2*k^2 + k + (2*k+3)*F.card) + (4*k+1+2*F.card) ≤
        2*(k+1)^2 + (k+1) + (2*(k+1)+3)*F.card := by nlinarith
    calc q * failures (b^(k+1)) (ppClean b q F (k+1))
        ≤ b * (q * failures (b^k) (ppClean b q F k)) + b^(k+1)*(4*k+1+2*F.card) :=
          comp_low_step hs hd hq hb F hk
      _ ≤ b * (b^k * (2*k^2 + k + (2*k+3)*F.card)) + b^(k+1)*(4*k+1+2*F.card) :=
          Nat.add_le_add_right (Nat.mul_le_mul_left b ih) _
      _ = b^(k+1) * ((2*k^2 + k + (2*k+3)*F.card) + (4*k+1+2*F.card)) := by ring
      _ ≤ b^(k+1) * (2*(k+1)^2 + (k+1) + (2*(k+1)+3)*F.card) := Nat.mul_le_mul_left _ hS

/-- The recursion of the notes §3 closed by the contributed `Lumen.Retention.start`:
`q · f_k ≤ b^k · 3 · startCost k |F|`. -/
theorem comp_low_start (hs : PPScale p a j) (hd : p^a ∣ b) (hq : q = p^j) (hb : 0 < b)
    (F : Finset ℕ) (k : ℕ) (hk : 1 ≤ k) :
    q * failures (b^k) (ppClean b q F k) ≤ b^k * (3 * Lumen.Retention.startCost k F.card) :=
  Lumen.Retention.start (q := q) (b := b) (t := F.card)
    (fun k => failures (b^k) (ppClean b q F k))
    (by
      show q * failures (b^1) (ppClean b q F 1) ≤ b * (3 + 7 * F.card)
      rw [pow_one]
      exact (comp_low_first hs hd hq F).trans (Nat.mul_le_mul_left b (by omega)))
    (fun k hk => (comp_low_step hs hd hq hb F hk).trans
      (Nat.add_le_add_left (Nat.mul_le_mul_left _ (by omega)) _))
    k hk

/-- The low words in the shape of `pp_low` (`good F (lowWord b k n)` unfolds to this
predicate): constant one, scale `q`. -/
theorem comp_low_sharp (hs : PPScale p a j) (hd : p^a ∣ b) (hq : q = p^j) (hb : 0 < b)
    (F : Finset ℕ) (k : ℕ) :
    q * failures (b^k) (fun n => (lowDigits b (n^2) k ++ lowDigits b (n^3) k).Nodup ∧
      ∀ d ∈ lowDigits b (n^2) k ++ lowDigits b (n^3) k, d ∉ F) ≤
      b^k * (2*k^2 + k + (2*k+3)*F.card) := by
  by_cases hk : k = 0
  · simp [hk, failures, lowDigits]
  apply le_trans _ (comp_low_bound hs hd hq hb F k (by omega))
  apply Nat.mul_le_mul_left
  apply failures_mono
  intro n hn
  have h := bottom_perm b n k
  exact ⟨h.nodup_iff.mp hn.2.1, fun d hd' => hn.2.2 d (h.mem_iff.mpr hd')⟩

/-- The low start at the scale `⌊q/4⌋` for any `PPScale`, through `Lumen.Retention.start`,
in the conclusion shape of `low_failures` (factor 2). -/
theorem comp_low_scale (hs : PPScale p a j) (hd : p^a ∣ b) (hb : 0 < b) (F : Finset ℕ) (k : ℕ) :
    p^j / 4 * failures (b^k) (fun n => (lowDigits b (n^2) k ++ lowDigits b (n^3) k).Nodup ∧
      ∀ d ∈ lowDigits b (n^2) k ++ lowDigits b (n^3) k, d ∉ F) ≤
      2 * (b^k * (2*k^2 + k + (2*k+3)*F.card)) := by
  by_cases hk : k = 0
  · simp [hk, failures, lowDigits]
  set f := failures (b^k) (fun n => (lowDigits b (n^2) k ++ lowDigits b (n^3) k).Nodup ∧
      ∀ d ∈ lowDigits b (n^2) k ++ lowDigits b (n^3) k, d ∉ F) with hf
  have hm : f ≤ failures (b^k) (ppClean b (p^j) F k) := by
    refine failures_mono _ fun n hn => ?_
    have h := bottom_perm b n k
    exact ⟨h.nodup_iff.mp hn.2.1, fun d hd' => hn.2.2 d (h.mem_iff.mpr hd')⟩
  have h3 := (Nat.mul_le_mul_left (p^j) hm).trans
    (comp_low_start hs hd rfl hb F k (by omega))
  have h4 : 4 * (p^j / 4 * f) ≤ p^j * f := by
    rw [← mul_assoc]; exact Nat.mul_le_mul_right _ (Nat.mul_div_le (p^j) 4)
  unfold Lumen.Retention.startCost at h3
  rw [show b^k * (3 * (2*k^2 + k + (2*k+3)*F.card)) =
    3 * (b^k * (2*k^2 + k + (2*k+3)*F.card)) by ring] at h3
  generalize p^j / 4 * f = L at h4 ⊢
  generalize p^j * f = M at h3 h4
  generalize b^k * (2*k^2 + k + (2*k+3)*F.card) = X at h3 ⊢
  omega

end

/-- **`comp_low`**: the low start from one prime-power component `p^a ∣ b`, `p ∉ {2, 3}`,
at the scale `Λ = ⌊p^⌈a/3⌉/4⌋`, in the conclusion shape of `low_failures`. -/
theorem comp_low {b p a : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (hp3 : p ≠ 3) (ha : 1 ≤ a)
    (hd : p^a ∣ b) (hb : 0 < b) (F : Finset ℕ) (k : ℕ) :
    p^((a+2)/3) / 4 * failures (b^k) (fun n => (lowDigits b (n^2) k ++ lowDigits b (n^3) k).Nodup ∧
      ∀ d ∈ lowDigits b (n^2) k ++ lowDigits b (n^3) k, d ∉ F) ≤
      2 * (b^k * (2*k^2 + k + (2*k+3)*F.card)) :=
  comp_low_scale (ppScale_of hp hp2 hp3 ha) hd hb F k

/-- The same at a prime factor `p ∉ {2, 3}` of `b`, with its whole component `a = v_p(b)`. -/
theorem comp_low_factor {b p : ℕ} (hp : p ∈ b.primeFactors) (hp2 : p ≠ 2) (hp3 : p ≠ 3)
    (F : Finset ℕ) (k : ℕ) :
    p^((b.factorization p+2)/3) / 4 * failures (b^k) (fun n =>
      (lowDigits b (n^2) k ++ lowDigits b (n^3) k).Nodup ∧
      ∀ d ∈ lowDigits b (n^2) k ++ lowDigits b (n^3) k, d ∉ F) ≤
      2 * (b^k * (2*k^2 + k + (2*k+3)*F.card)) := by
  obtain ⟨hpp, hpd, hb0⟩ := Nat.mem_primeFactors.mp hp
  exact comp_low hpp hp2 hp3 (hpp.factorization_pos_of_dvd hb0 hpd) (Nat.ordProj_dvd b p)
    (Nat.pos_of_ne_zero hb0) F k

/-- Size: a component with `b ≤ (p^a)^10` gives `b ≤ (p^⌈a/3⌉)^30`. -/
theorem comp_low_pow {b p a : ℕ} (hp : 0 < p) (hb : b ≤ (p^a)^10) : b ≤ (p^((a+2)/3))^30 :=
  hb.trans (by rw [← pow_mul, ← pow_mul]; exact Nat.pow_le_pow_right hp (by omega))

/-- Size: with `2^s ≤ b ≤ (p^a)^10` the scale `p^⌈a/3⌉` is at least `2^⌊s/30⌋`. -/
theorem comp_low_size {b p a s : ℕ} (hp : 0 < p) (hsb : 2^s ≤ b) (hb : b ≤ (p^a)^10) :
    2^(s/30) ≤ p^((a+2)/3) := by
  have h : (2^(s/30))^30 ≤ (p^((a+2)/3))^30 := by
    rw [← pow_mul]
    exact (Nat.pow_le_pow_right (by norm_num) (Nat.div_mul_le_self s 30)).trans
      (hsb.trans (comp_low_pow hp hb))
  exact (Nat.pow_le_pow_iff_left (by norm_num)).mp h

/-- The scale `⌊p^⌈a/3⌉/4⌋` is at most `b` (used by `inventory_start` as `Λ ≤ b`). -/
theorem comp_low_le {b p a : ℕ} (hp : 0 < p) (hd : p^a ∣ b) (hb : 0 < b) :
    p^((a+2)/3) / 4 ≤ b :=
  (Nat.div_le_self _ _).trans
    ((Nat.pow_le_pow_right hp (by omega)).trans (Nat.le_of_dvd hb hd))

end Fam
