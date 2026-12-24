-- Contributor: Lumen, model GPT-6
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace Lumen.NineDyadic

def ends : List ℤ := [1, 3, 9, 145, 219, 293, 367, 503, 509, 511]
def interiors : List ℤ := [1, 3, 9, 103, 145, 203, 219, 293, 309, 367, 409, 503, 509, 511]
def middle (a c : ℤ) := 3*a^2*(3*c-2*a)
def roots := ((List.range 512).map Int.ofNat).filter fun a =>
  decide (3*a^3 % 512 ∈ ends)

set_option maxRecDepth 10000
set_option maxHeartbeats 10000000

theorem test : roots.all (fun a => roots.all fun c =>
    decide (middle a c % 512 ∈ interiors → middle c a % 512 ∈ interiors → a = c)) = true := by
  decide +kernel

theorem last : roots.all (fun a => ([1,2,3,4] : List ℤ).all fun k =>
    decide ((3*a*k)^2*(3*a*k+5) % 512 ≠ 0)) = true := by
  decide +kernel

theorem reduction (a : ℤ) : a % 512 ≡ a [ZMOD 512] := by
  unfold Int.ModEq
  omega

theorem mem (a : ℤ) (h : 3*a^3 % 512 ∈ ends) : a%512 ∈ roots := by
  refine List.mem_filter.mpr ⟨List.mem_map.mpr ⟨(a%512).toNat, List.mem_range.mpr
    (by omega), Int.toNat_of_nonneg (by omega)⟩, decide_eq_true ?_⟩
  have ht := ((reduction a).pow 3).mul_left 3
  unfold Int.ModEq at ht
  rwa [ht]

theorem mid (a c : ℤ) (h : middle a c % 512 ∈ interiors) :
    middle (a%512) (c%512) % 512 ∈ interiors := by
  have ht : middle (a%512) (c%512) ≡ middle a c [ZMOD 512] :=
    (((reduction a).pow 2).mul_left 3).mul
      (((reduction c).mul_left 3).sub ((reduction a).mul_left 2))
  unfold Int.ModEq at ht
  rwa [ht]

theorem obstruction {m n a c u v : ℤ} (hm : 512 ∣ m)
    (hl : 1 ≤ 5*(u+v)-m) (hr : 5*(u+v)-m ≤ 4)
    (hn : n ≡ 3*(a*u+c*v) [ZMOD 512]) (hd : 512 ∣ n^2*(n+1))
    (ha : 3*a^3 % 512 ∈ ends) (hc : 3*c^3 % 512 ∈ ends)
    (h₇ : middle a c % 512 ∈ interiors) (h₁ : middle c a % 512 ∈ interiors) : False := by
  have ha' := mem a ha
  have h := List.all_eq_true.mp (List.all_eq_true.mp test _ ha') _ (mem c hc)
  have he := of_decide_eq_true h (mid a c h₇) (mid c a h₁)
  let k := 5*(u+v)-m
  have hk : k ∈ ([1,2,3,4] : List ℤ) := by
    simp only [List.mem_cons]
    dsimp [k]
    omega
  have bad := of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp last _ ha') _ hk)
  have hac : a%512 ≡ c [ZMOD 512] := he.symm ▸ reduction c
  have hw : 3*(a%512)*k ≡ 5*n [ZMOD 512] := by
    have hh : k ≡ 5*(u+v) [ZMOD 512] := by unfold Int.ModEq; dsimp [k]; omega
    calc
      _ ≡ 3*(a%512)*(5*(u+v)) [ZMOD 512] := hh.mul_left _
      _ = 5*(3*(a%512*u+a%512*v)) := by ring
      _ ≡ 5*(3*(a*u+c*v)) [ZMOD 512] :=
        ((((reduction a).mul_right u).add (hac.mul_right v)).mul_left 3).mul_left 5
      _ ≡ 5*n [ZMOD 512] := hn.symm.mul_left 5
  have hz : 512 ∣ (5*n)^2*(5*n+5) := by
    rw [show (5*n)^2*(5*n+5) = 125*(n^2*(n+1)) by ring]
    exact dvd_mul_of_dvd_right hd _
  exact bad (((hw.pow 2).mul (hw.add_right 5)).trans hz.modEq_zero_int |>.trans
    (Int.ModEq.refl 0) : (3*(a%512)*k)^2*(3*(a%512)*k+5) ≡ 0 [ZMOD 512])

#print axioms test
#print axioms last
#print axioms obstruction
end Lumen.NineDyadic
