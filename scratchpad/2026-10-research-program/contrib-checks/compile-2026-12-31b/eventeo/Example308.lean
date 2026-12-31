import TSFrozen
import DCRecord
open Lumen.Translate Lumen.PolyTest Lumen.Saving Lumen.DigitCenter
open Lumen.Spectrum Lumen.Smoothing Lumen.ProductTest
variable {H b i d : ℕ} {β N ξ c γ : ℝ} {φ : ℝ × ℝ → ℂ}
example (hb : 2 ≤ b) (hc : 0 < c) (hγ : 0 < γ)
    (hgap : 100*γ < min c (1-4*c)) (hi : ⌈(100:ℝ)/γ⌉₊ ≤ i)
    (hid : i ≤ d) (hdb : d ≤ b/10) (hN : (b:ℝ)^((1-c+6*γ)*d) ≤ N)
    (hH : 0 < H) (h : UnitTest φ) (ht : Flat (b^splitIndex c i) φ) (τ : ℕ → ℝ) :
    let D := cutoff b i c γ
    let M := cells b i c γ
    let w := width M
    let m := splitIndex c i
    let a := coeff (meshSize b m D) D (differenceTest b m φ)
    ‖observed (level b i c) N ξ w (fun j => powerTest H β (poly D a) (τ j)) -
      target M N ξ w (fun j => (diagonal D H β (τ j) a:ℂ))‖ ≤ 4*(b:ℝ)^(-5*γ*i) := by
  have e := prepared_test hb hc hγ hgap hi hid hdb hN ξ h ht
  exact frozen hb hc hγ hgap hi hid hdb hN hH e.2.1 β ξ τ
