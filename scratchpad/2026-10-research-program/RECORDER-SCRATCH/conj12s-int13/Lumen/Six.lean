import Roots

/- Contributor: Lumen, model GPT-6. Only the (4,1,24) row below 10^9. -/
namespace Lumen.Dyadic

def Certified (n : ℕ) (s : ℤ) : Prop :=
  ∃ w : ℤ, w % 2 = 1 ∧ 0 < w ∧ 2*w < 2*2^n ∧
    2^n ∣ w^3-3*s ∧ Blocked (2*2^n) (2*w)

theorem check (n : ℕ) (s w a k c j : ℤ)
    (h : w % 2 = 1 ∧ 0 < w ∧ 2*w < 2*2^n ∧
      2^n ∣ w^3-3*s ∧ Both (2*2^n) (2*w) a k c j) : Certified n s :=
  ⟨w,h.1,h.2.1,h.2.2.1,h.2.2.2.1,Or.inl ⟨a,k,c,j,h.2.2.2.2⟩⟩

set_option maxHeartbeats 1000000 in
theorem ledger (n : ℕ) (hn : 23 ≤ n) (hn' : n ≤ 28) (s : ℤ) (hs : s = 1 ∨ s = -1) :
    Certified n s := by
  interval_cases n <;> rcases hs with rfl|rfl
  · exact check 23 1 2224507 270890 71 1640983 (-30) (by decide +kernel)
  · exact check 23 (-1) 6164101 129195 3 116696 (-5) (by decide +kernel)
  · exact check 24 1 2224507 1080771 2 2555967 (-1966099) (by decide +kernel)
  · exact check 24 (-1) 14552709 1918432 2 2788478 (-524344) (by decide +kernel)
  · exact check 25 1 19001723 1261025 13 5394758 (-3145787) (by decide +kernel)
  · exact check 25 (-1) 14552709 2421103 4194308 862914 (-4456469) (by decide +kernel)
  · exact check 26 1 52556155 5757647 6291461 1081640 (-3145731) (by decide +kernel)
  · exact check 26 (-1) 14552709 2767062 2 9352552 (-3) (by decide +kernel)
  · exact check 27 1 119665019 8976422 3 4028630 (-7) (by decide +kernel)
  · exact check 27 (-1) 14552709 22329889 11534386 24081888 (-15728647) (by decide +kernel)
  · exact check 28 1 253882747 42491011 9 32963124 (-12) (by decide +kernel)
  · exact check 28 (-1) 14552709 41358071 5 25891699 (-4) (by decide +kernel)

theorem residual {m x : ℕ} (n : ℕ) (hn : 23 ≤ n) (hn' : n ≤ 28)
    (hm : (m : ℤ) = 2*2^n) (h₁ : 1 ≤ x) (hx : x < m)
    (y s : ℤ) (hy : (x : ℤ) = 2*y) (hs : s = 1 ∨ s = -1)
    (hr : (2 : ℤ)^n ∣ y^3-3*s) : Blocked m x := by
  obtain ⟨w,hw,hl,hu,hd,h⟩ := ledger n hn hn' s hs
  have he := unique n hm hx h₁ y w hy hw hl (by omega)
    (by simpa using dvd_sub hr hd)
  rw [he,hm]
  exact h

#print axioms residual
end Lumen.Dyadic
