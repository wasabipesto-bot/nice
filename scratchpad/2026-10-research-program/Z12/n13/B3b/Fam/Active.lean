import Fam.Tau
import LowFourier

/-!
N13 leg B3a (ours, new): the count hypothesis of the B0 reading for a composite base, by the
per-component reduction (N12.3 (c′); contributed notes §4 "Surviving modes") and the package's
`pp_active_count` at one whole prime-power component q^e of b, with moduli q^(e(k+1)) and q^(ek).
Also: (T1) in the package's form (`divisorsOf`), and the saving and rate for bases whose every
whole component q^e satisfies b ≤ (q^e)^10.
-/

namespace Fam
open Finset Niceness.C3

/-- The package's `divisorsOf` is Mathlib's `Nat.divisors` away from 0. -/
theorem divisorsOf_eq {P : ℕ} (hP : P ≠ 0) : divisorsOf P = P.divisors := by
  ext d
  simp only [divisorsOf, mem_filter, mem_range, Nat.mem_divisors]
  constructor
  · rintro ⟨-, h⟩
    exact ⟨h, hP⟩
  · rintro ⟨h, -⟩
    exact ⟨Nat.lt_succ_of_le (Nat.le_of_dvd (Nat.pos_of_ne_zero hP) h), h⟩

/-- (T1) in the call shape of `pp_block_divisors`: τ(b^r) ≤ b^u, every b ≥ 1. -/
theorem comp_block_divisorsOf {b u r : ℕ} (hb : 0 < b) (hu : 12 ≤ u) (hr : r ≤ 192*u) :
    (divisorsOf (b^r)).card ≤ b^u := by
  rw [divisorsOf_eq (pow_ne_zero _ hb.ne')]
  exact comp_block_divisors hb hu hr

/-- b divides n as soon as every whole prime-power component of b does. -/
theorem dvd_of_components {b n : ℕ} (hb : 0 < b)
    (H : ∀ q ∈ b.primeFactors, q ^ b.factorization q ∣ n) : b ∣ n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact dvd_zero b
  refine (Nat.factorization_prime_le_iff_dvd hb.ne' hn.ne').mp ?_
  intro q hq
  by_cases hm : q ∈ b.primeFactors
  · exact (hq.pow_dvd_iff_le_factorization hn.ne').mp (H q hm)
  · have h0 : b.factorization q = 0 := by
      by_contra hne
      exact hm (by rw [← Nat.support_factorization]; exact Finsupp.mem_support_iff.mpr hne)
    rw [h0]
    exact Nat.zero_le _

/-- Counting a predicate of period Q over Q·M consecutive values. -/
theorem count_periodic {Q : ℕ} (P : ℕ → Prop) [DecidablePred P]
    (hP : ∀ x, P (x + Q) ↔ P x) (M : ℕ) :
    ((range (Q*M)).filter P).card = M * ((range Q).filter P).card := by
  have hPer : ∀ M x, P (Q*M + x) ↔ P x := by
    intro M
    induction M with
    | zero => intro x; simp
    | succ M ih =>
      intro x
      rw [show Q*(M+1) + x = (Q*M + x) + Q by ring, hP]
      exact ih x
  induction M with
  | zero => simp
  | succ M ih =>
    simp only [card_filter] at ih ⊢
    rw [show Q*(M+1) = Q*M + Q by ring, sum_range_add, ih]
    simp only [hPer]
    ring

theorem speed_periodic (p : ℕ × ℕ) (Q x : ℕ) :
    Q ∣ speed p (x + Q) ↔ Q ∣ speed p x := by
  have h : speed p (x + Q) = speed p x + Q*(2*p.1+3*p.2*(2*x+Q)) := by
    unfold speed; ring
  rw [h]
  exact Nat.dvd_add_left (dvd_mul_right Q _)

/-- The count hypothesis for a composite base (per-component reduction to `pp_active_count`):
for B = b^(k+1), K = b^k, every frequency pair p that is not killed (not B ∣ p.1·K and B ∣ p.2·K),
and every S at most the saving q^⌊(e·k−1)/2⌋ of each whole component q^e ∥ b,
S · #{x < B : B ∣ speed p x} ≤ 2·B. -/
theorem comp_active_count {b k S : ℕ} (hb : 0 < b) (hk : 1 ≤ k)
    (hS : ∀ q ∈ b.primeFactors, S ≤ q ^ ((b.factorization q * k - 1) / 2))
    (p : ℕ × ℕ) (h : ¬ (b^(k+1) ∣ p.1*b^k ∧ b^(k+1) ∣ p.2*b^k)) :
    S * ((range (b^(k+1))).filter (fun x => b^(k+1) ∣ speed p x)).card ≤ b^(k+1)*2 := by
  have hbk : 0 < b^k := pow_pos hb k
  -- some whole component q^e does not divide both coordinates
  obtain ⟨q, hq, hnq⟩ : ∃ q ∈ b.primeFactors,
      ¬ (q ^ b.factorization q ∣ p.1 ∧ q ^ b.factorization q ∣ p.2) := by
    by_contra hall
    push Not at hall
    apply h
    have h1 : b ∣ p.1 := dvd_of_components hb (fun q hq => (hall q hq).1)
    have h2 : b ∣ p.2 := dvd_of_components hb (fun q hq => (hall q hq).2)
    rw [pow_succ, mul_comm p.1, mul_comm p.2]
    exact ⟨Nat.mul_dvd_mul_left _ h1, Nat.mul_dvd_mul_left _ h2⟩
  have hqp : q.Prime := Nat.prime_of_mem_primeFactors hq
  set e := b.factorization q with he_def
  have he : 1 ≤ e := hqp.factorization_pos_of_dvd hb.ne' (Nat.dvd_of_mem_primeFactors hq)
  have hqk : 0 < q^(e*k) := pow_pos hqp.pos _
  have hsplit : q^(e*(k+1)) = q^e * q^(e*k) := by ring
  have h' : ¬ (q^(e*(k+1)) ∣ p.1*q^(e*k) ∧ q^(e*(k+1)) ∣ p.2*q^(e*k)) := by
    rintro ⟨h1, h2⟩
    rw [hsplit] at h1 h2
    exact hnq ⟨Nat.dvd_of_mul_dvd_mul_right hqk h1, Nat.dvd_of_mul_dvd_mul_right hqk h2⟩
  -- the saving at this component
  obtain ⟨a, ha_def⟩ : ∃ a, a = (e*k - 1)/2 := ⟨_, rfl⟩
  have hek : 1 ≤ e*k := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
  have ha : 2*a+1 ≤ e*k := by
    rw [ha_def]
    generalize e*k = n at hek ⊢
    omega
  have hcount := pp_active_count hqp ha p h'
  -- the component's modulus divides B
  set Q := q^(e*(k+1)) with hQ_def
  have hQB : Q ∣ b^(k+1) := by
    rw [hQ_def, pow_mul]
    exact pow_dvd_pow_of_dvd (Nat.ordProj_dvd b q) _
  obtain ⟨M, hM⟩ := hQB
  have hsub : ((range (b^(k+1))).filter (fun x => b^(k+1) ∣ speed p x)).card ≤
      ((range (b^(k+1))).filter (fun x => Q ∣ speed p x)).card := by
    apply card_le_card
    intro x hx
    rw [mem_filter] at hx ⊢
    refine ⟨hx.1, ?_⟩
    rw [hM] at hx
    exact (dvd_mul_right Q M).trans hx.2
  have hper : ((range (b^(k+1))).filter (fun x => Q ∣ speed p x)).card =
      M * ((range Q).filter (fun x => Q ∣ speed p x)).card := by
    rw [hM]
    exact count_periodic _ (fun x => speed_periodic p Q x) M
  have hSq : S ≤ q^a := by rw [ha_def]; exact hS q hq
  calc S * ((range (b^(k+1))).filter (fun x => b^(k+1) ∣ speed p x)).card
      ≤ S * (M * ((range Q).filter (fun x => Q ∣ speed p x)).card) := by
        rw [← hper]; exact Nat.mul_le_mul_left _ hsub
    _ = M * (S * ((range Q).filter (fun x => Q ∣ speed p x)).card) := by ring
    _ ≤ M * (q^a * ((range Q).filter (fun x => Q ∣ speed p x)).card) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hSq)
    _ ≤ M * (Q * 2) := Nat.mul_le_mul_left _ hcount
    _ = b^(k+1)*2 := by rw [hM]; ring

/-- N13 leg B3b: `comp_active_count` as the count hypothesis `ActiveCount` of `LowFourier`
(top modulus b^(k+1), fibre modulus b^k). -/
theorem comp_activeCount {b k S : ℕ} (hb : 0 < b) (hk : 1 ≤ k)
    (hS : ∀ q ∈ b.primeFactors, S ≤ q ^ ((b.factorization q * k - 1) / 2)) :
    ActiveCount (b^(k+1)) (b^k) S :=
  comp_active_count hb hk hS

/-- The saving of one component is large when the component is: if b ≤ (q^e)^10 and k ≥ 2,
then b^(k−2) ≤ (q^⌊(e·k−1)/2⌋)^20. -/
theorem component_saving {b q e k : ℕ} (hq : 2 ≤ q) (he : 1 ≤ e) (hk : 2 ≤ k)
    (hc : b ≤ (q^e)^10) : b^(k-2) ≤ (q^((e*k-1)/2))^20 := by
  obtain ⟨c, hc_def⟩ : ∃ c, c = q^e := ⟨_, rfl⟩
  obtain ⟨a, ha_def⟩ : ∃ a, a = (e*k-1)/2 := ⟨_, rfl⟩
  rw [← hc_def] at hc
  rw [← ha_def]
  have hq0 : 0 < q := by omega
  have hc0 : 0 < c := hc_def ▸ pow_pos hq0 e
  have hek : e*k ≤ 2*a+2 := by
    have : 1 ≤ e*k := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
    rw [ha_def]
    generalize e*k = n at this ⊢
    omega
  have hqc : q ≤ c := by
    calc q = q^1 := (pow_one q).symm
      _ ≤ q^e := Nat.pow_le_pow_right hq0 he
      _ = c := hc_def.symm
  -- c^(k-2) ≤ (q^a)^2
  have h1 : c^(k-2) * c^2 ≤ (q^a)^2 * c^2 := by
    calc c^(k-2) * c^2 = c^k := by rw [← pow_add, Nat.sub_add_cancel hk]
      _ = q^(e*k) := by rw [hc_def, ← pow_mul]
      _ ≤ q^(2*a+2) := Nat.pow_le_pow_right hq0 hek
      _ = (q^a)^2 * q^2 := by ring
      _ ≤ (q^a)^2 * c^2 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hqc 2)
  have h2 : c^(k-2) ≤ (q^a)^2 := Nat.le_of_mul_le_mul_right h1 (pow_pos hc0 2)
  calc b^(k-2) ≤ (c^10)^(k-2) := Nat.pow_le_pow_left hc _
    _ = (c^(k-2))^10 := pow_right_comm _ _ _
    _ ≤ ((q^a)^2)^10 := Nat.pow_le_pow_left h2 _
    _ = (q^a)^20 := by ring

/-- The count hypothesis with a saving stated through b alone, when every whole component q^e of b
satisfies b ≤ (q^e)^10 (b < (q^e)^10 in F3, F16 implies it): every S with S^20 ≤ b^(k−2) will do. -/
theorem comp_active_count_large {b k S : ℕ} (hb : 0 < b) (hk : 2 ≤ k)
    (hc : ∀ q ∈ b.primeFactors, b ≤ (q ^ b.factorization q)^10)
    (hS : S^20 ≤ b^(k-2))
    (p : ℕ × ℕ) (h : ¬ (b^(k+1) ∣ p.1*b^k ∧ b^(k+1) ∣ p.2*b^k)) :
    S * ((range (b^(k+1))).filter (fun x => b^(k+1) ∣ speed p x)).card ≤ b^(k+1)*2 := by
  refine comp_active_count hb (by omega) ?_ p h
  intro q hq
  have hqp : q.Prime := Nat.prime_of_mem_primeFactors hq
  have he : 1 ≤ b.factorization q :=
    hqp.factorization_pos_of_dvd hb.ne' (Nat.dvd_of_mem_primeFactors hq)
  have h20 := hS.trans (component_saving hqp.two_le he hk (hc q hq))
  exact (Nat.pow_le_pow_iff_left (by norm_num)).mp h20

/-- N13 leg B3b: `comp_active_count_large` as the count hypothesis `ActiveCount`. -/
theorem comp_activeCount_large {b k S : ℕ} (hb : 0 < b) (hk : 2 ≤ k)
    (hc : ∀ q ∈ b.primeFactors, b ≤ (q ^ b.factorization q)^10)
    (hS : S^20 ≤ b^(k-2)) :
    ActiveCount (b^(k+1)) (b^k) S :=
  comp_active_count_large hb hk hc hS

/-- (T3) for the saving S = b^⌊(16u−3)/20⌋: 111·20^(4d)·b^6 ≤ S for every d ≤ 192u, u ≥ 12,
when 2^s ≤ b and s ≥ 14000 (the exact threshold of this S at u = 12 is s ≥ 13280). -/
theorem comp_saving_rate {b s u d : ℕ} (hs : 14000 ≤ s) (hsb : 2^s ≤ b) (hu : 12 ≤ u)
    (hd : d ≤ 192*u) : 111*20^(4*d)*b^6 ≤ b^((16*u-3)/20) := by
  obtain ⟨v, hv_def⟩ : ∃ v, v = (16*u-3)/20 := ⟨_, rfl⟩
  rw [← hv_def]
  have hv : 6 ≤ v := by omega
  have hlin : 3456*u+7 ≤ 14000*(v-6) := by
    rcases Nat.lt_or_ge u 13 with h12 | h13
    · have hu12 : u = 12 := by omega
      subst hu12
      omega
    · have h20v : 16*u - 22 ≤ 20*v := by omega
      omega
  have h20 : 111*20^(4*d) ≤ 2^(3456*u+7) := by
    have h4 : 20^(4*d) ≤ 2^(18*d) := by
      rw [pow_mul, pow_mul]
      exact Nat.pow_le_pow_left (by norm_num) d
    calc 111*20^(4*d) ≤ 2^7 * 2^(18*d) := Nat.mul_le_mul (by norm_num) h4
      _ = 2^(18*d+7) := by rw [← pow_add, add_comm]
      _ ≤ 2^(3456*u+7) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hbig : 2^(3456*u+7) ≤ b^(v-6) := by
    calc 2^(3456*u+7) ≤ 2^(s*(v-6)) :=
          Nat.pow_le_pow_right (by norm_num) (hlin.trans (Nat.mul_le_mul_right _ hs))
      _ = (2^s)^(v-6) := by rw [pow_mul]
      _ ≤ b^(v-6) := Nat.pow_le_pow_left hsb _
  calc 111*20^(4*d)*b^6 ≤ b^(v-6) * b^6 := Nat.mul_le_mul_right _ (h20.trans hbig)
    _ = b^v := by rw [← pow_add, Nat.sub_add_cancel hv]

/-- The form the wiring legs consume at k + 1 = 16u: under b ≤ (q^e)^10 for every whole
component, the count hypothesis holds with S = b^⌊(16u−3)/20⌋, and S ≤ b^u (the cap X = b^u). -/
theorem comp_active_count_block {b u k : ℕ} (hb : 0 < b) (hu : 1 ≤ u) (hk : k+1 = 16*u)
    (hc : ∀ q ∈ b.primeFactors, b ≤ (q ^ b.factorization q)^10)
    (p : ℕ × ℕ) (h : ¬ (b^(k+1) ∣ p.1*b^k ∧ b^(k+1) ∣ p.2*b^k)) :
    b^((16*u-3)/20) ≤ b^u ∧
    b^((16*u-3)/20) * ((range (b^(k+1))).filter (fun x => b^(k+1) ∣ speed p x)).card
      ≤ b^(k+1)*2 := by
  refine ⟨Nat.pow_le_pow_right hb (by omega), ?_⟩
  refine comp_active_count_large hb (by omega) hc ?_ p h
  rw [← pow_mul]
  exact Nat.pow_le_pow_right hb (by omega)

end Fam
