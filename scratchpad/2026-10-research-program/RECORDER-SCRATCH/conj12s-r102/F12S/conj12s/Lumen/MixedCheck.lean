import SevenCheck

/- Contributor: Lumen, model GPT-6. The finite rows will only need this predicate. -/
namespace Lumen.Mixed
open Lumen.Seven

def offsets (i : ℕ) : List ℤ :=
  if i = 3 then [2,-2,3,-3,4,-4] else [2,-2,3,-3]

def candidate (m : ℤ) (r : ℕ) (d : ℤ) : ℤ := m/6*r+d

def Good (i j : ℕ) : Prop :=
  ∀ d ∈ offsets i, ∀ r ∈ List.range 7,
    let m : ℤ := 2^i*3^j
    let x := candidate m r d
    0 < x → x < m → ∃ t, hit m x t

abbrev check (m : ℤ) (d : ℤ) (l : List Cert) : Prop :=
  ∀ r ∈ List.range 7, 0 < candidate m r d → candidate m r d < m →
    hit m (candidate m r d) (l.getD r (0,0,0,0))

theorem give {i j : ℕ} (l : ℤ → List Cert)
    (h : ∀ d ∈ offsets i, check (2^i*3^j) d (l d)) :
    Good i j := by
  intro d hd r hr m x hl hu
  exact ⟨_,h d hd r hr hl hu⟩

theorem span {i j lo hi : ℕ}
    (hj : 3 ≤ j) (hl : lo = 3 ∨ 2^i*3^(lo-1) ≤ 16000000) (hu : 10^16 ≤ 2^i*3^(hi+1))
    (h : 16000000 < 2^i*3^j) (h' : 2^i*3^j < 10^16) : lo ≤ j ∧ j ≤ hi := by
  constructor
  · by_contra! hn
    have := Nat.mul_le_mul_left (2^i)
      (Nat.pow_le_pow_right (by decide : 0 < 3) (show j ≤ lo-1 by omega))
    omega
  · by_contra! hn
    have := Nat.mul_le_mul_left (2^i)
      (Nat.pow_le_pow_right (by decide : 0 < 3) (show hi+1 ≤ j by omega))
    omega

end Lumen.Mixed
