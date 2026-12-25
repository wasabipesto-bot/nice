import R12V2Per

/-!
# Round 12, leg L23 (V2), builder 4: the 108 certificates at `i = 61`, side `1` (`R12V2T61p`)

Data `(q, h, e, κ16, k₀, a₀, c₀, mv)`: the first certificate found by `F12S/design12-work/arc.py` (`arc.json`).
-/

namespace F12S.R12

def v2_L61p : List (ℕ × ℕ × ℤ × ℤ × ℕ × Bool × Bool × Bool) := [
    (1, 0, 1, 0, 0, false, false, false), (1, 1, 1, 0, 0, true, false, false), (1, 2, 1, 0, 1, false, false, false), (4, 1, 1, 0, 2, false, false, false),
    (4, 3, 1, 0, 0, false, false, false), (4, 5, 1, 0, 0, true, true, false), (4, 7, 1, 0, 0, false, false, false), (4, 9, 1, 0, 0, true, true, false),
    (4, 11, 1, 0, 0, true, true, false), (1, 1, -1, 0, 0, true, true, false), (1, 2, -1, 0, 0, false, false, false), (1, 3, -1, 0, 0, false, false, false),
    (4, 1, -1, 0, 0, true, false, false), (4, 3, -1, 0, 0, false, false, false), (4, 5, -1, 0, 1, false, false, false), (4, 7, -1, 0, 0, true, true, false),
    (4, 9, -1, 0, 1, true, true, false), (4, 11, -1, 0, 0, false, false, false), (4, 1, 2, 0, 0, true, false, false), (4, 3, 2, 0, 0, false, true, false),
    (4, 5, 2, 0, 2, false, true, false), (8, 1, 2, 0, 1, false, true, false), (8, 3, 2, 0, 3, false, false, false), (8, 5, 2, 0, 0, true, false, false),
    (8, 7, 2, 0, 2, false, false, false), (8, 9, 2, 0, 0, false, false, false), (8, 11, 2, 0, 2, true, false, false), (16, 1, 2, 0, 5, false, true, false),
    (16, 3, 2, 0, 0, false, false, false), (16, 5, 2, 0, 1, true, false, false), (16, 7, 2, 0, 0, false, false, true), (16, 9, 2, 0, 0, false, true, false),
    (16, 11, 2, 0, 1, true, true, false), (16, 13, 2, 0, 1, false, true, false), (16, 15, 2, 0, 0, false, false, false), (16, 17, 2, 0, 1, false, false, true),
    (16, 19, 2, 0, 2, true, false, false), (16, 21, 2, 0, 1, false, false, false), (16, 23, 2, 0, 0, true, false, false), (32, 1, 2, 0, 3, false, true, false),
    (32, 3, 2, 0, 0, false, false, false), (32, 5, 2, 0, 2, false, true, false), (32, 7, 2, 0, 1, false, false, true), (32, 9, 2, 0, 0, false, false, false),
    (32, 11, 2, 0, 1, true, true, false), (32, 13, 2, 0, 2, true, true, false), (32, 15, 2, 0, 0, false, true, false), (32, 17, 2, 0, 1, true, false, false),
    (32, 19, 2, 0, 2, false, false, false), (32, 21, 2, 0, 0, false, false, false), (32, 23, 2, 0, 0, true, false, true), (32, 25, 2, 0, 1, true, true, false),
    (32, 27, 2, 0, 0, false, true, false), (32, 29, 2, 0, 1, true, true, false), (32, 31, 2, 0, 7, true, false, false), (32, 33, 2, 0, 0, true, true, false),
    (32, 35, 2, 0, 3, false, false, false), (32, 37, 2, 0, 0, false, true, false), (32, 39, 2, 0, 0, false, false, true), (32, 41, 2, 0, 4, false, true, false),
    (32, 43, 2, 0, 0, true, true, false), (32, 45, 2, 0, 1, true, false, false), (32, 47, 2, 0, 11, true, false, false), (4, 1, -2, 0, 1, false, false, false),
    (4, 3, -2, 0, 0, false, false, false), (4, 5, -2, 0, 1, false, false, false), (8, 1, -2, 0, 1, false, false, false), (8, 3, -2, 0, 0, false, false, false),
    (8, 5, -2, 0, 2, false, false, false), (8, 7, -2, 0, 2, true, false, false), (8, 9, -2, 0, 0, false, true, false), (8, 11, -2, 0, 0, false, false, false),
    (16, 1, -2, 0, 4, false, false, false), (16, 3, -2, 0, 0, false, false, false), (16, 5, -2, 0, 0, false, true, false), (16, 7, -2, 0, 4, true, true, false),
    (16, 9, -2, 0, 5, false, true, false), (16, 11, -2, 0, 0, false, true, false), (16, 13, -2, 0, 1, true, false, false), (16, 15, -2, 0, 0, true, true, false),
    (16, 17, -2, 0, 2, false, true, false), (16, 19, -2, 0, 2, true, true, false), (16, 21, -2, 0, 2, false, false, false), (16, 23, -2, 0, 1, false, false, true),
    (32, 1, -2, 0, 2, false, false, true), (32, 3, -2, 0, 0, false, false, false), (32, 5, -2, 0, 2, true, true, false), (32, 7, -2, 0, 0, false, true, false),
    (32, 9, -2, 0, 0, false, false, false), (32, 11, -2, 0, 2, false, true, false), (32, 13, -2, 0, 0, false, false, true), (32, 15, -2, 0, 0, true, false, false),
    (32, 17, -2, 0, 5, false, true, true), (32, 19, -2, 0, 0, false, true, false), (32, 21, -2, 0, 2, false, true, false), (32, 23, -2, 0, 1, false, true, false),
    (32, 25, -2, 0, 0, false, false, false), (32, 27, -2, 0, 0, true, false, false), (32, 29, -2, 0, 1, true, false, false), (32, 31, -2, 0, 8, true, false, false),
    (32, 33, -2, 0, 0, false, false, false), (32, 35, -2, 0, 4, false, false, false), (32, 37, -2, 0, 2, true, false, false), (32, 39, -2, 0, 0, false, false, true),
    (32, 41, -2, 0, 0, true, true, false), (32, 43, -2, 0, 1, false, false, true), (32, 45, -2, 0, 2, true, false, false), (32, 47, -2, 0, 0, false, true, false)]

theorem v2_T61p : ∀ c ∈ v2_L61p, ArcOK (9 * 2 ^ 61) c.1 c.2.1 c.2.2.1 (1) c.2.2.2.1 c.2.2.2.2.1
    c.2.2.2.2.2.1 c.2.2.2.2.2.2.1 c.2.2.2.2.2.2.2 := by
  decide +kernel

theorem v2_P61p : v2_L61p.map (fun c => (c.1, c.2.1, c.2.2.1)) = v2_shapes := by
  rfl

end F12S.R12
