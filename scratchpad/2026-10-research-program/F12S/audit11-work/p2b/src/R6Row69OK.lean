import R6Check69SoundL
import R6Check69SoundN4
import R6Check69SoundT2
import R6Tab69OK_0

/-!
# Round 6, leg 12 (builder D): one concrete row from its eight kernel-checked pieces

All shared facts are discharged: `pp69_facts` (B), `cls69_cert` via `classes_sound69` (C), `tail_sound` (B),
`sq69_ok`, `sq64_ok` (kernel, `R6Tab69OK_0`), the length of `cls69`.
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc

theorem cls69_len : cls69.length = pp69.length := by decide +kernel

theorem row69_ok_of (r : Row69) (tx ty : Tab69) (htx : tabOK sq69 tx = true) (hty : tabOK sq69 ty = true)
    (htm : tabsMatch tx ty r = true) (hd : dirsEq r.dirs (primAll 32) = true) (h12 : n12OK r = true)
    (h3 : n3OK sq64 tx ty r = true) (h4 : n4OK cls69 r = true) (h5 : n5OK sq69 pp69 tx ty r = true)
    (h6 : n6OK sq64 tx ty r = true) (h7 : n7OK r = true) : (decode pp69 r).OK r.surv := by
  have N := n12_sound pp69 r h12
  obtain ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := N.pos
  have hm' := htm
  unfold tabsMatch at hm'
  simp only [Bool.and_eq_true, Nat.beq_eq] at hm'
  obtain ⟨⟨⟨hxw, hxwd⟩, hxh, hxhd⟩, ⟨hyw, hywd⟩, hyh, hyhd⟩ := hm'
  have fx := tabOK_sound sq69 tx (by rw [hxwd]; exact hwd) (by rw [hxh]; exact hhn) (by rw [hxhd]; exact hhd) htx
  have fy := tabOK_sound sq69 ty (by rw [hywd]; exact hpd) (by rw [hyh]; exact hcn) (by rw [hyhd]; exact hcd) hty
  exact row_ok_of_pieces' pp69 sq69 sq64 cls69 tx ty r pp69_facts cls69_len sq69_ok sq64_ok htx hty htm hd h12 h3 h4
    h5 h6 h7 (fun hC h4 => classes_sound69 r hd hC h4)
    (fun gx gy ht => tail_sound pp69 sq69 r tx ty fx fy gx gy sq69_ok htm N ht)

end F12S.R6.C69
