import R11M2Cross

/-! Leg L7 check: M2 `cross_windows` against its frozen statement (`sketch/round11/R11Layer.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {m n u v a c : ℕ} (hm : 16000000 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (m + 1) n)
    (hac : a ≠ c) (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m) (hu : 8 ≤ u) (hv : 8 ≤ v),
    CrossWin m a u 1 1 (phase m c) (-(v : ℤ)) (-1) ∧
    CrossWin m c v (-1) 3 (phase m a) 2 ((u : ℤ) - 5) ∧
    (¬ (m : ℤ) ∣ X1 a c →
      CrossWin m a u 1 1 (Fcut m a c u v v) ((v : ℤ) + 4) ((v : ℤ) + min u v - 1) ∧
      CrossWin m c v (-1) 3 (Fcut m a c u v v) ((v : ℤ) + 4) ((v : ℤ) + min u v - 1)) ∧
    (¬ (m : ℤ) ∣ X7 a c →
      CrossWin m a u 1 1 (Fcut m a c u v (cut7 u v)) ((cut7 u v : ℤ) + 4) ((cut7 u v : ℤ) + min u v - 1) ∧
      CrossWin m c v (-1) 3 (Fcut m a c u v (cut7 u v)) ((cut7 u v : ℤ) + 4)
        ((cut7 u v : ℤ) + min u v - 1)) :=
  @cross_windows

end F12S.R11

#print axioms F12S.R11.cross_windows
