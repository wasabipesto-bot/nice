import SevenCheck

/- Referee A of PR 140: certificate for the six digits r in {1,3,5}, d = +-3, written by my own
   generator (gen_cert.py) from the package definitions. Not the contributed OddCert. -/
namespace Lumen.FourThree
open F12S Lumen.Dyadic
set_option maxHeartbeats 4000000

theorem r1n (t : ℤ) (ht : 9000 ≤ t) :
    ∃ w, Seven.hit (972 + 1944*t) (159 + 324*t) w := by
  have c0 : cu (972 + 1944*t) (159 + 324*t) ((-1) + (12)*t) = ((-757) + (63)*t) := by
    unfold cu F12S.C70.lab Lumen.Wall.digit
    apply digit_cert _ _ _ ((4132) + (-57388)*t + (9180)*t^2 + (909792)*t^3 + (1259712)*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
      ring_nf
      positivity
  have s0 : Lumen.Dyadic.sq (972 + 1944*t) (159 + 324*t) 1 ((-87) + (1)*t) = ((-757) + (63)*t) := by
    unfold Lumen.Dyadic.sq
    apply digit_cert _ _ _ ((-2262) + (-4672)*t + (54)*t^2) _ (by positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      ring_nf
      positivity
  have c1 : cu (972 + 1944*t) (159 + 324*t) ((-1) + (-72)*t) = ((-15335) + (1143)*t) := by
    unfold cu F12S.C70.lab Lumen.Wall.digit
    apply digit_cert _ _ _ ((4147) + (463293)*t + (12573144)*t^2 + (45979488)*t^3 + (45349632)*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
      ring_nf
      positivity
  have s1 : Lumen.Dyadic.sq (972 + 1944*t) (159 + 324*t) (-1) ((-1701) + (133)*t) = ((-15335) + (1143)*t) := by
    unfold Lumen.Dyadic.sq
    apply digit_cert _ _ _ ((-44226) + (-88396)*t + (7182)*t^2) _ (by positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      ring_nf
      positivity
  refine ⟨(((-87) + (1)*t), ((-1) + (12)*t), ((-1701) + (133)*t), ((-1) + (-72)*t)), Or.inl ?_, Or.inl ?_⟩
  · dsimp only
    exact ⟨by omega, by omega, by omega, by omega, c0.trans s0.symm⟩
  · dsimp only
    exact ⟨by omega, by omega, by omega, by omega, c1.trans s1.symm⟩

#print axioms r1n

theorem r1p (t : ℤ) (ht : 9000 ≤ t) :
    ∃ w, Seven.hit (972 + 1944*t) (165 + 324*t) w := by
  have c0 : cu (972 + 1944*t) (165 + 324*t) ((1) + (36)*t) = ((4627) + (1143)*t) := by
    unfold cu F12S.C70.lab Lumen.Wall.digit
    apply digit_cert _ _ _ ((83376)*t + (3318732)*t^2 + (11967264)*t^3 + (11337408)*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
      ring_nf
      positivity
  have s0 : Lumen.Dyadic.sq (972 + 1944*t) (165 + 324*t) 1 ((511) + (121)*t) = ((4627) + (1143)*t) := by
    unfold Lumen.Dyadic.sq
    apply digit_cert _ _ _ ((14308) + (30982)*t + (6534)*t^2) _ (by positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      ring_nf
      positivity
  have c1 : cu (972 + 1944*t) (165 + 324*t) ((1) + (-48)*t) = ((8513) + (603)*t) := by
    unfold cu F12S.C70.lab Lumen.Wall.digit
    apply digit_cert _ _ _ ((-4) + (-111119)*t + (4891968)*t^2 + (20295360)*t^3 + (20155392)*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
      ring_nf
      positivity
  have s1 : Lumen.Dyadic.sq (972 + 1944*t) (165 + 324*t) (-1) ((949) + (73)*t) = ((8513) + (603)*t) := by
    unfold Lumen.Dyadic.sq
    apply digit_cert _ _ _ ((26572) + (53290)*t + (3942)*t^2) _ (by positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      ring_nf
      positivity
  refine ⟨(((511) + (121)*t), ((1) + (36)*t), ((949) + (73)*t), ((1) + (-48)*t)), Or.inl ?_, Or.inl ?_⟩
  · dsimp only
    exact ⟨by omega, by omega, by omega, by omega, c0.trans s0.symm⟩
  · dsimp only
    exact ⟨by omega, by omega, by omega, by omega, c1.trans s1.symm⟩

#print axioms r1p

theorem r3n (t : ℤ) (ht : 9000 ≤ t) :
    ∃ w, Seven.hit (972 + 1944*t) (483 + 972*t) w := by
  have c0 : cu (972 + 1944*t) (483 + 972*t) ((1) + (24)*t) = ((-1569) + (729)*t) := by
    unfold cu F12S.C70.lab Lumen.Wall.digit
    apply digit_cert _ _ _ ((121) + (1394195)*t + (39008304)*t^2 + (140457888)*t^3 + (136048896)*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
      ring_nf
      positivity
  have s0 : Lumen.Dyadic.sq (972 + 1944*t) (483 + 972*t) 1 ((-201) + (27)*t) = ((-1569) + (729)*t) := by
    unfold Lumen.Dyadic.sq
    apply digit_cert _ _ _ ((-48240) + (-91206)*t + (13122)*t^2) _ (by positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      ring_nf
      positivity
  have c1 : cu (972 + 1944*t) (483 + 972*t) ((-24)*t) = ((-852) + (1539)*t) := by
    unfold cu F12S.C70.lab Lumen.Wall.digit
    apply digit_cert _ _ _ ((1) + (1388228)*t + (38996640)*t^2 + (140457888)*t^3 + (136048896)*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
      ring_nf
      positivity
  have s1 : Lumen.Dyadic.sq (972 + 1944*t) (483 + 972*t) (-1) ((-176) + (9)*t) = ((-852) + (1539)*t) := by
    unfold Lumen.Dyadic.sq
    apply digit_cert _ _ _ ((-42241) + (-83376)*t + (4374)*t^2) _ (by positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      ring_nf
      positivity
  refine ⟨(((-201) + (27)*t), ((1) + (24)*t), ((-176) + (9)*t), ((-24)*t)), Or.inl ?_, Or.inl ?_⟩
  · dsimp only
    exact ⟨by omega, by omega, by omega, by omega, c0.trans s0.symm⟩
  · dsimp only
    exact ⟨by omega, by omega, by omega, by omega, c1.trans s1.symm⟩

#print axioms r3n

theorem r3p (t : ℤ) (ht : 9000 ≤ t) :
    ∃ w, Seven.hit (972 + 1944*t) (489 + 972*t) w := by
  have c0 : cu (972 + 1944*t) (489 + 972*t) ((-1) + (24)*t) = ((2811) + (1053)*t) := by
    unfold cu F12S.C70.lab Lumen.Wall.digit
    apply digit_cert _ _ _ ((120172) + (-3851249)*t + (17960616)*t^2 + (120302496)*t^3 + (136048896)*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
      ring_nf
      positivity
  have s0 : Lumen.Dyadic.sq (972 + 1944*t) (489 + 972*t) 1 ((285) + (63)*t) = ((2811) + (1053)*t) := by
    unfold Lumen.Dyadic.sq
    apply digit_cert _ _ _ ((70110) + (154008)*t + (30618)*t^2) _ (by positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      ring_nf
      positivity
  have c1 : cu (972 + 1944*t) (489 + 972*t) ((-24)*t) = ((2067) + (243)*t) := by
    unfold cu F12S.C70.lab Lumen.Wall.digit
    apply digit_cert _ _ _ ((-2) + (1440616)*t + (40361328)*t^2 + (142977312)*t^3 + (136048896)*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
      ring_nf
      positivity
  have s1 : Lumen.Dyadic.sq (972 + 1944*t) (489 + 972*t) (-1) ((257) + (81)*t) = ((2067) + (243)*t) := by
    unfold Lumen.Dyadic.sq
    apply digit_cert _ _ _ ((63222) + (144828)*t + (39366)*t^2) _ (by positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      ring_nf
      positivity
  refine ⟨(((285) + (63)*t), ((-1) + (24)*t), ((257) + (81)*t), ((-24)*t)), Or.inl ?_, Or.inl ?_⟩
  · dsimp only
    exact ⟨by omega, by omega, by omega, by omega, c0.trans s0.symm⟩
  · dsimp only
    exact ⟨by omega, by omega, by omega, by omega, c1.trans s1.symm⟩

#print axioms r3p

theorem r5n (t : ℤ) (ht : 9000 ≤ t) :
    ∃ w, Seven.hit (972 + 1944*t) (807 + 1620*t) w := by
  have c0 : cu (972 + 1944*t) (807 + 1620*t) ((192)*t) = ((-127751) + (261)*t) := by
    unfold cu F12S.C70.lab Lumen.Wall.digit
    apply digit_cert _ _ _ ((132) + (-51800416)*t + (9757566720)*t^2 + (39876883200)*t^3 + (40310784000)*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
      ring_nf
      positivity
  have s0 : Lumen.Dyadic.sq (972 + 1944*t) (807 + 1620*t) 1 ((-14161) + (95)*t) = ((-127751) + (261)*t) := by
    unfold Lumen.Dyadic.sq
    apply digit_cert _ _ _ ((-9487869) + (-19053700)*t + (128250)*t^2) _ (by positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      ring_nf
      positivity
  have c1 : cu (972 + 1944*t) (807 + 1620*t) ((-1) + (-108)*t) = ((-35212) + (1611)*t) := by
    unfold cu F12S.C70.lab Lumen.Wall.digit
    apply digit_cert _ _ _ ((540178) + (89706564)*t + (3507739020)*t^2 + (13038019200)*t^3 + (12754584000)*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
      ring_nf
      positivity
  have s1 : Lumen.Dyadic.sq (972 + 1944*t) (807 + 1620*t) (-1) ((-3946) + (113)*t) = ((-35212) + (1611)*t) := by
    unfold Lumen.Dyadic.sq
    apply digit_cert _ _ _ ((-2643821) + (-5251390)*t + (152550)*t^2) _ (by positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      ring_nf
      positivity
  refine ⟨(((-14161) + (95)*t), ((192)*t), ((-3946) + (113)*t), ((-1) + (-108)*t)), Or.inl ?_, Or.inl ?_⟩
  · dsimp only
    exact ⟨by omega, by omega, by omega, by omega, c0.trans s0.symm⟩
  · dsimp only
    exact ⟨by omega, by omega, by omega, by omega, c1.trans s1.symm⟩

#print axioms r5n

theorem r5p (t : ℤ) (ht : 9000 ≤ t) :
    ∃ w, Seven.hit (972 + 1944*t) (813 + 1620*t) w := by
  have c0 : cu (972 + 1944*t) (813 + 1620*t) ((180)*t) = ((109436) + (1773)*t) := by
    unfold cu F12S.C70.lab Lumen.Wall.digit
    apply digit_cert _ _ _ ((-112) + (-49653675)*t + (8758408500)*t^2 + (35429400000)*t^3 + (35429400000)*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
      ring_nf
      positivity
  have s0 : Lumen.Dyadic.sq (972 + 1944*t) (813 + 1620*t) 1 ((12084) + (47)*t) = ((109436) + (1773)*t) := by
    unfold Lumen.Dyadic.sq
    apply digit_cert _ _ _ ((8217120) + (16345360)*t + (63450)*t^2) _ (by positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      ring_nf
      positivity
  have c1 : cu (972 + 1944*t) (813 + 1620*t) ((1) + (-120)*t) = ((50890) + (207)*t) := by
    unfold cu F12S.C70.lab Lumen.Wall.digit
    apply digit_cert _ _ _ ((517) + (-33237875)*t + (3848418000)*t^2 + (15702660000)*t^3 + (15746400000)*t^4) _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale
      ring_nf
      positivity
  have s1 : Lumen.Dyadic.sq (972 + 1944*t) (813 + 1620*t) (-1) ((5730) + (173)*t) = ((50890) + (207)*t) := by
    unfold Lumen.Dyadic.sq
    apply digit_cert _ _ _ ((3896400) + (7853140)*t + (233550)*t^2) _ (by positivity) (by omega) (by omega)
    all_goals
      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩
      ring_nf
      positivity
  refine ⟨(((12084) + (47)*t), ((180)*t), ((5730) + (173)*t), ((1) + (-120)*t)), Or.inl ?_, Or.inl ?_⟩
  · dsimp only
    exact ⟨by omega, by omega, by omega, by omega, c0.trans s0.symm⟩
  · dsimp only
    exact ⟨by omega, by omega, by omega, by omega, c1.trans s1.symm⟩

#print axioms r5p

end Lumen.FourThree
