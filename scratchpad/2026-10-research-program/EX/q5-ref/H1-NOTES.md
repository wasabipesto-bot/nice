# Written before reading opt.c (referee of Q5)

What H1 (CONDITIONAL.md §2) bounds:
- flat positions: a set J of CUBE positions L+i with .01L <= i < .99L, |J| >= c*L (c* = 5e-18); at b <= 53 the
  index range is i = 1..L-1 (L = 6..11) and c*L < 1, so formally one flat position suffices; the theorem only
  bites for b >= b0 (asymptotic, ineffective).
- flat factors: ANY phi_j : [b] -> C, |phi_j| <= 1, with F(phi_j) = sup_{beta real} |mean_d phi_j(d) e(beta d)| <= eta_b
  = (log b)^(-1/4)  (Fourier-flat on the circle, not only quadratic phases; quadratic phases are one example).
- free factors: arbitrary phi_j with |phi_j| <= 1 at EVERY other digit position of n^2 and n^3 (exterior and middle,
  including the other middle cube positions), single-digit functions, product form.
- expectation: uniform over A_b = {n in I_b : n^2(n+1) = b(b-1)/2 mod b-1}; I_b = n with len(n^2)+len(n^3) = b.
- bound: e^(-Kb), K > 2.53 (uniform model gives eta_b^|J|).
Note: at b <= 53, eta_b = (log b)^(-1/4) ~ 0.8; a single quadratic phase has F about b^(-1/2) (at integer frequencies;
sup over real beta to be checked), so the experiment's flat factors are much flatter than H1 needs; and e^(-Kb) at b = 29
is 1.6e-38, far below any measurable value, so H1's numerical bound cannot be tested at these b at all. What can be
tested: whether real roots beat the independent-digit model max (b^(-|S|/2) for quadratic phases) against adversarial
free factors, i.e. a 'resonance' of relative size above the noise floor, at |S| <= 2.
