-- Contributor: Lumen, model GPT-6
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace Lumen.ThreeDyadic

def slopes : List ℤ := [1, 3, 9, 119, 125, 127]
def middle (a c : ℤ) := 9*a^2*(3*c-2*a)
def roots := ((List.range 128).map Int.ofNat).filter fun a =>
  decide (9*a^3 % 128 ∈ slopes)

set_option maxRecDepth 10000
set_option maxHeartbeats 10000000

theorem test : roots.all (fun a => roots.all fun c =>
    decide (middle a c % 128 ∈ slopes → middle c a % 128 ∈ slopes → a = c)) = true := by
  decide +kernel

theorem reduction (a : ℤ) : a % 128 ≡ a [ZMOD 128] := by
  unfold Int.ModEq
  omega

theorem mem (a : ℤ) (h : 9*a^3 % 128 ∈ slopes) : a%128 ∈ roots := by
  refine List.mem_filter.mpr ⟨List.mem_map.mpr ⟨(a%128).toNat, List.mem_range.mpr
    (by omega), Int.toNat_of_nonneg (by omega)⟩, decide_eq_true ?_⟩
  have ht := ((reduction a).pow 3).mul_left 9
  unfold Int.ModEq at ht
  rwa [ht]

theorem mid (a c : ℤ) (h : middle a c % 128 ∈ slopes) :
    middle (a%128) (c%128) % 128 ∈ slopes := by
  have ht : middle (a%128) (c%128) ≡ middle a c [ZMOD 128] :=
    (((reduction a).pow 2).mul_left 9).mul
      (((reduction c).mul_left 3).sub ((reduction a).mul_left 2))
  unfold Int.ModEq at ht
  rwa [ht]

theorem oddCancel (n u : ℤ) (hu : u % 2 = 1) (i : ℕ)
    (h : (2:ℤ)^i ∣ n*u) : (2:ℤ)^i ∣ n := by
  induction i with
  | zero => simp
  | succ j ih =>
    obtain ⟨r,hr⟩ := ih (dvd_trans (pow_dvd_pow 2 (Nat.le_succ _)) h)
    obtain ⟨s,hs⟩ := h
    use s-r*(u/2)
    calc
      _ = n*u-n*(2*(u/2)) := by rw [show 2*(u/2) = u-1 by omega]; ring
      _ = _ := by rw [hs, hr, pow_succ]; ring

def short (i : ℕ) (x : ℤ) :=
  ∃ t : ℤ, t ∈ ([1,-1,3,-3,9,-9] : List ℤ) ∧ x ≡ t [ZMOD (2:ℤ)^i]

theorem project {i : ℕ} (hi : 7 ≤ i) {x : ℤ} (h : short i x) : x%128 ∈ slopes := by
  obtain ⟨t,ht,h⟩ := h
  have hu : x ≡ t [ZMOD 128] := h.of_dvd (show (2:ℤ)^7 ∣ 2^i from pow_dvd_pow _ hi)
  unfold Int.ModEq at hu
  rw [hu]
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl <;> decide

/-- The two end and two interior tests together force equality of the digits. -/
theorem diagonal {i : ℕ} (hi : 7 ≤ i) {a c : ℤ}
    (ha : 0 < a ∧ a < 2^i) (hc : 0 < c ∧ c < 2^i)
    (oa : a%2 = 1) (oc : c%2 = 1)
    (ea : short i (9*a^3)) (ec : short i (9*c^3))
    (h₇ : short i (middle a c)) (h₁ : short i (middle c a)) : a = c := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp test _ (mem a (project hi ea)))
    _ (mem c (project hi ec))
  have he : a ≡ c [ZMOD 128] :=
    of_decide_eq_true h (mid a c (project hi h₇)) (mid c a (project hi h₁))
  obtain ⟨s,hs,es⟩ := ea
  obtain ⟨t,ht,et⟩ := ec
  have hd : (128:ℤ) ∣ 2^i := show (2:ℤ)^7 ∣ 2^i from pow_dvd_pow _ hi
  have st := (es.symm.of_dvd hd).trans (((he.pow 3).mul_left 9).trans (et.of_dvd hd))
  have eq : s = t := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hs ht
    unfold Int.ModEq at st
    omega
  subst t
  have dv := Int.modEq_iff_dvd.mp (es.trans et.symm)
  rw [show 9*c^3-9*a^3 = (c-a)*(9*(c^2+c*a+a^2)) by ring] at dv
  have hu : 9*(c^2+c*a+a^2)%2 = 1 := by
    have aa : a ≡ 1 [ZMOD 2] := oa
    have cc : c ≡ 1 [ZMOD 2] := oc
    exact (((cc.pow 2).add (cc.mul aa)).add (aa.pow 2)).mul_left 9
  have ac : a ≡ c [ZMOD (2:ℤ)^i] := Int.modEq_iff_dvd.mpr (oddCancel _ _ hu i dv)
  unfold Int.ModEq at ac
  rwa [Int.emod_eq_of_lt ha.1.le ha.2, Int.emod_eq_of_lt hc.1.le hc.2] at ac

#print axioms test
#print axioms diagonal
end Lumen.ThreeDyadic
