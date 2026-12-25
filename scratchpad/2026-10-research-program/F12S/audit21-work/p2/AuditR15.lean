import F12S.Remaining11
import R15Check
import R15F9Field

namespace F12S.R15.Aud

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

theorem seg_x1_41 {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 3 * 2 ^ i) (hCm : 3 * C < 3 * 2 ^ i)
    (hd : Nat.digits (3 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (3 * 2 ^ i + 1) n)
    (hEu : E41 (3 * 2 ^ i) ≤ u) (hEv : E41 (3 * 2 ^ i) ≤ v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (3 * 2 ^ i) (3 * A) (E41 (3 * 2 ^ i)) 1 1
        (Fq (3 * 2 ^ i) (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) c₁ (-1) c₀)
        ((v : ℤ) + 4) ((v : ℤ) + ((min u v : ℕ) : ℤ) - 1) := by
  sorry

theorem seg_x7_41 {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 3 * 2 ^ i) (hCm : 3 * C < 3 * 2 ^ i)
    (hd : Nat.digits (3 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (3 * 2 ^ i + 1) n)
    (hEu : E41 (3 * 2 ^ i) ≤ u) (hEv : E41 (3 * 2 ^ i) ≤ v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (3 * 2 ^ i) (3 * A) (E41 (3 * 2 ^ i)) 1 1
        (Fq (3 * 2 ^ i) (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) c₁ (-1) c₀)
        (((u + v + v + max u v : ℕ) : ℤ) + 4) (((2 * (u + v) + v : ℕ) : ℤ) - 1) := by
  sorry

theorem refl_half41 {i m q : ℕ} {X Z H t : ℤ} {lo hi : ℤ} (hi58 : 58 ≤ i) (hm : m = 3 * 2 ^ i) (hX : X = 8 * Z)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k / m) = digit m (Fq m X 0 1 ((X : ℝ) / (m : ℝ) ^ 2) k' / m) →
        k = k')
    (hq : Odd q) (hq47 : q ≤ 47) (ht : Odd t) (ht200 : |t| ≤ 200) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    False := by
  sorry

theorem even_small41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hgrid : ¬ (m / Kg14 d) ∣ h) :
    ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ h‖ < 12 / 10000 := by
  sorry

theorem grid_cert41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ k₀ : ℤ, (1 / 2 : ℝ) ≤ ∑ j ∈ Finset.Icc 1 (2 * Kg14 d - 1),
        2 * Fmin (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ)‖
      + 12 / 10000 * (2 * ((m : ℝ) + 1) / (T41 m : ℝ)) + 8 / ((m : ℝ) + 1) ^ 3 := by
  sorry

theorem odd_rel41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ (q : ℕ) (H t : ℤ), 1 ≤ q ∧ q ≤ 47 ∧ |t| ≤ 200 ∧ Int.gcd H q = 1 ∧ (q : ℤ) * Z = (m : ℤ) * H + t := by
  sorry

theorem w24_le {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 47) :
    min 1 (2 * Fmin ((j : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 j : ℚ) : ℝ) := by
  sorry

theorem seven41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) {q : ℕ} {H t : ℤ} (hq1 : 1 ≤ q) (hq : q ≤ 47) (ht0 : t ≠ 0)
    (ht : |t| ≤ 200) (hco : Int.gcd H q = 1) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    (44 / 100 : ℚ) ≤ S7q d q t.natAbs := by
  sorry

theorem pairs41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi)
    (h8 : d = 8 → c₁ = 0 ∧ η = 1 ∧ c₀ = (X : ℝ) / (m : ℝ) ^ 2) :
    ∃ (q : ℕ) (H t : ℤ), (q : ℤ) * Z = (m : ℤ) * H + t ∧ Int.gcd H q = 1 ∧ (q, t.natAbs) ∈ Tab41 d := by
  sorry

theorem mass41 {k : ℕ} (hk : 20 ≤ k) {s : ℤ} (hs : Odd s)
    (hsep : ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 3000 → 3000 < |v₁ * s - n * 2 ^ k|) (u₀ z₀ h₀ : ℤ) :
    (3 / 1000 : ℝ) * (Scn (2 ^ k) : ℝ) ^ 2 * (Rcn41 (2 ^ k) : ℝ) ≤
      ∑ h ∈ Finset.Ioo (h₀ - Scn (2 ^ k)) (h₀ + Scn (2 ^ k)),
        tri (Scn (2 ^ k)) h₀ h * triP (2 ^ k) (Rcn41 (2 ^ k)) z₀ (u₀ + h * s) := by
  sorry

theorem sep_noncube41 {i d y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hd : d = 1 ∨ d = 8 ∨ d = 3) (hy : Odd y)
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hmem : (q, t.natAbs) ∈ NonCube41 d) :
    ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 3000 →
      3000 < |v₁ * ((wrow d : ℤ) * (y : ℤ) ^ 2) - n * 2 ^ kcnt d i| := by
  sorry

theorem count_setup41 {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube41 d) :
    ∃ (ε A lo hi k₀ p₀ u₀ z₀ U V c : ℤ),
      Window (3 * 2 ^ i) x (E0c d (3 * 2 ^ i)) ε A lo hi ∧
      (Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) ∧
      ∀ j h : ℤ, |j| < (H0c (2 ^ kcnt d i) : ℤ) → |h - ((Scn (2 ^ kcnt d i) : ℤ) + 1)| < (Scn (2 ^ kcnt d i) : ℤ) →
        (U * (j * (j - 1) / 2) + V * j + c - (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2))) %
            ((2 ^ kcnt d i : ℕ) : ℤ) = 0 →
        0 < triP (2 ^ kcnt d i) (Rcn41 (2 ^ kcnt d i)) z₀ (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2)) →
        lo ≤ k₀ + (q : ℤ) * (lamc41 d : ℤ) * j ∧ k₀ + (q : ℤ) * (lamc41 d : ℤ) * j ≤ hi ∧
        A ≤ p₀ + (lstr41 d : ℤ) * h ∧ p₀ + (lstr41 d : ℤ) * h ≤ A + (E0c d (3 * 2 ^ i) : ℤ) - 5 ∧
        digit (3 * 2 ^ i) (phase (3 * 2 ^ i) x (k₀ + (q : ℤ) * (lamc41 d : ℤ) * j) / ((3 * 2 ^ i : ℕ) : ℝ)) =
          square (3 * 2 ^ i) x ε (p₀ + (lstr41 d : ℤ) * h) := by
  sorry

theorem count_end41 {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube41 d) :
    False := by
  sorry

theorem cube_shape41 {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab41 d) :
    ∃ (h : ℕ) (e : ℤ), Shape41 q h e ∧
      (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((3 * 2 ^ i : ℕ) : ℤ) + (q : ℤ) * e := by
  sorry

theorem arc_all41 {i q h : ℕ} {e side : ℤ} (hi58 : 58 ≤ i) (hsh : Shape41 q h e) (hside : side = 1 ∨ side = -1) :
    ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK41 (3 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv := by
  sorry

theorem arc_hit41 {i x q h : ℕ} {e side κ16 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool} (hi58 : 58 ≤ i)
    (hsh : Shape41 q h e)
    (hx : (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((3 * 2 ^ i : ℕ) : ℤ) + (q : ℤ) * e)
    (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i) (hok : ArcOK41 (3 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv)
    (hend : (side = 1 ∧ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) ∨
      (side = -1 ∧ JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)))) :
    False := by
  sorry

theorem cube3_digits41 {i x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 3 x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i) (hrel : (q : ℤ) * Zrow41 3 y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hq : q = 1)
    (ht : t.natAbs = 9) :
    x = 3 ∨ x = 3 * 2 ^ i - 3 := by
  sorry

theorem three_end41 {m E : ℕ} (hm : 100 ≤ m) (hE : 11 ≤ E) :
    ¬ KGe (m + 1) 3 E ∧ ¬ JGe (m + 1) 3 E := by
  sorry

theorem mthree_end41 {i : ℕ} (hi58 : 58 ≤ i) :
    ¬ KGe (3 * 2 ^ i + 1) (3 * 2 ^ i - 3) (E41 (3 * 2 ^ i)) ∧
      ¬ JGe (3 * 2 ^ i + 1) (3 * 2 ^ i - 3) (E41 (3 * 2 ^ i)) := by
  sorry

theorem end_tested41 {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tested41 i (3 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow41 d y) x ε A 0 1
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((3 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by
  sorry

theorem tab_complete41 {d q t : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 3) (hadm : Adm41 d q t)
    (h7 : (44 / 100 : ℚ) ≤ S7q d q t) : (q, t) ∈ Tab41 d := by
  sorry

theorem f3_short {i q : ℕ} {Z H t : ℤ} (hrel : (q : ℤ) * Z = ((3 * 2 ^ i : ℕ) : ℤ) * H + t)
    (hmem : (q, t.natAbs) ∈ Tab41 3) : Lumen.ThreeDyadic.short i Z := by
  sorry

theorem end_short41 {i x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row41 3 x y) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) :
    Lumen.ThreeDyadic.short i (9 * (y : ℤ) ^ 3) := by
  sorry

theorem interior41 {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 3 * 2 ^ i) (hCm : 3 * C < 3 * 2 ^ i)
    (hd : Nat.digits (3 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (3 * 2 ^ i + 1) n)
    (hEu : E41 (3 * 2 ^ i) ≤ u) (hEv : E41 (3 * 2 ^ i) ≤ v) :
    Lumen.ThreeDyadic.short i (Lumen.ThreeDyadic.middle (A : ℤ) (C : ℤ)) ∧
      Lumen.ThreeDyadic.short i (Lumen.ThreeDyadic.middle (C : ℤ) (A : ℤ)) := by
  sorry

theorem cube_end41 {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab41 d) : False := by
  sorry

theorem no_end_12_41 {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hd : d = 1 ∨ d = 8) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) : False := by
  sorry

theorem cube3_end41 {i x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 3 x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow41 3 y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hq : q = 1) (ht : t.natAbs = 9) :
    False := by
  sorry

theorem no_end3_41 {i x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row41 3 x y) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41' (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41' (3 * 2 ^ i))) : False := by
  sorry

theorem c12_41b_legs : Half41b := by
  sorry

def Field41t : Prop := ∀ i, 23 ≤ i → NoTwoRun (3 * 2 ^ i + 1)
def Half41bt : Prop := ∀ i, 58 ≤ i → NoTwoRun (3 * 2 ^ i + 1)

end F12S.R15.Aud

open Lean Elab Command Meta

partial def audDiff15 (a b : Expr) : MetaM (Option (Expr × Expr)) := do
  if a == b then return none
  match a, b with
  | .app f x, .app g y => do
      match ← audDiff15 f g with
      | some r => return some r
      | none => audDiff15 x y
  | .forallE _ t c _, .forallE _ u d _ => do
      match ← audDiff15 t u with
      | some r => return some r
      | none => audDiff15 c d
  | .lam _ t c _, .lam _ u d _ => do
      match ← audDiff15 t u with
      | some r => return some r
      | none => audDiff15 c d
  | _, _ => return some (a, b)

partial def powGo15 (e : Expr) (acc : Array Expr) : Array Expr :=
  let acc := if e.isAppOfArity ``HPow.hPow 6 then (if acc.contains (e.getArg! 3) then acc else acc.push (e.getArg! 3)) else acc
  match e with
  | .app f x => powGo15 x (powGo15 f acc)
  | .forallE _ t b _ => powGo15 b (powGo15 t acc)
  | .lam _ t b _ => powGo15 b (powGo15 t acc)
  | .letE _ t v b _ => powGo15 b (powGo15 v (powGo15 t acc))
  | .mdata _ b => powGo15 b acc
  | .proj _ _ b => powGo15 b acc
  | _ => acc

run_cmd liftTermElabM do
  let env ← getEnv
  let mut nAlpha : Nat := 0
  let mut nStrict : Nat := 0
  let mut core : Array Name := #[]
  for n in [`seg_x1_41, `seg_x7_41, `refl_half41, `even_small41, `grid_cert41, `odd_rel41, `w24_le, `seven41, `pairs41, `mass41, `sep_noncube41, `count_setup41, `count_end41, `cube_shape41, `arc_all41, `arc_hit41, `cube3_digits41, `three_end41, `mthree_end41, `end_tested41, `tab_complete41, `f3_short, `end_short41, `interior41, `cube_end41, `no_end_12_41, `cube3_end41, `no_end3_41, `c12_41b_legs] do
    let a := (env.find? (`F12S.R15.Aud ++ n)).get!
    let b := (env.find? (`F12S.R15 ++ n)).get!
    let de ← withTransparency .all <| isDefEq a.type b.type
    if a.type == b.type then nAlpha := nAlpha + 1
    if a.type.equal b.type then nStrict := nStrict + 1
    let d ← audDiff15 a.type b.type
    let dm := match d with | some (x, y) => m!"first difference: frozen {x} | compiled {y}" | none => m!"no structural difference"
    let insts := powGo15 b.type #[]
    let cs := insts.foldl (fun acc i => acc ++ i.getUsedConstants) #[]
    if cs.contains ``instPowNat then core := core.push n
    logInfo m!"STMT {n}: alpha {a.type == b.type} strict {a.type.equal b.type} levels {a.levelParams == b.levelParams} defeq {de}; {dm}; pow instances {insts.size} instPowNat {cs.contains ``instPowNat} consts {cs.toList.eraseDups}"
  logInfo m!"STATEMENTS 29: alpha {nAlpha} strict {nStrict}; with core instPowNat: {core}"
  let fld := (env.find? `F12S.Remaining11.c12_41).get!.type
  let d := (env.find? `F12S.R14.Field41).get!.value!
  let dt := (env.find? `F12S.R15.Aud.Field41t).get!.value!
  match fld with
  | .forallE _ _ body _ => logInfo m!"FIELD R11 closed {!body.hasLooseBVars} vs Field41 alpha {body == d} strict {body.equal d}; Field41 vs frozen text alpha {d == dt} strict {d.equal dt}"
  | _ => logInfo m!"FIELD unexpected"
  let hb := (env.find? `F12S.R14.Half41b).get!.value!
  let hbt := (env.find? `F12S.R15.Aud.Half41bt).get!.value!
  logInfo m!"HALF Half41b vs frozen text alpha {hb == hbt} strict {hb.equal hbt}"
  let t2 := (env.find? `F12S.R14.c12_41_R15).get!.type
  let t3 := (env.find? `F12S.R14.c12_41b_R15).get!.type
  let t1 := (env.find? `F12S.R14.c12_41a_R14).get!.type
  logInfo m!"TOP c12_41a_R14 : Half41a {t1 == .const `F12S.R14.Half41a []}; c12_41_R15 : Field41 {t2 == .const `F12S.R14.Field41 []}; c12_41b_R15 : Half41b {t3 == .const `F12S.R14.Half41b []}"

example (R : F12S.Remaining11) : F12S.R14.Field41 := R.c12_41
example : ∀ i, 23 ≤ i → F12S.NoTwoRun (3 * 2 ^ i + 1) := F12S.R14.c12_41_R15
example : ∀ i, 58 ≤ i → F12S.NoTwoRun (3 * 2 ^ i + 1) := F12S.R14.c12_41b_R15

#print axioms F12S.R15.seg_x1_41
#print axioms F12S.R15.seg_x7_41
#print axioms F12S.R15.refl_half41
#print axioms F12S.R15.even_small41
#print axioms F12S.R15.grid_cert41
#print axioms F12S.R15.odd_rel41
#print axioms F12S.R15.w24_le
#print axioms F12S.R15.seven41
#print axioms F12S.R15.pairs41
#print axioms F12S.R15.mass41
#print axioms F12S.R15.sep_noncube41
#print axioms F12S.R15.count_setup41
#print axioms F12S.R15.count_end41
#print axioms F12S.R15.cube_shape41
#print axioms F12S.R15.arc_all41
#print axioms F12S.R15.arc_hit41
#print axioms F12S.R15.cube3_digits41
#print axioms F12S.R15.three_end41
#print axioms F12S.R15.mthree_end41
#print axioms F12S.R15.end_tested41
#print axioms F12S.R15.tab_complete41
#print axioms F12S.R15.f3_short
#print axioms F12S.R15.end_short41
#print axioms F12S.R15.interior41
#print axioms F12S.R15.cube_end41
#print axioms F12S.R15.no_end_12_41
#print axioms F12S.R15.cube3_end41
#print axioms F12S.R15.no_end3_41
#print axioms F12S.R15.c12_41b_legs
#print axioms F12S.R14.c12_41a_R14
#print axioms F12S.R14.c12_41_of_halves
#print axioms F12S.R14.c12_41b_R15
#print axioms F12S.R14.c12_41_R15
