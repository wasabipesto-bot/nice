"""Referee: where is SMK_>=(delta) vacuous?  A range-free SM input lies in one suffix residue
class mod b-1 and one prefix residue class, so min(|X|,|Y|) <= ceil(B/(b-1)) (rigorous).
SMK_>= is vacuous at b whenever ceil(B/(b-1)) < tau_b = (b 2^b)^(1-2 delta).
Second column (MODEL, not proved): average size of a one-key suffix class,
B * Palive / ((b-1) * C(b, 2s)), Palive = prod_{i<2s} (1 - i/b) (uniform digits); SMK_>= has
inputs (by pigeonhole on keys, if the model's alive count is right, and ignoring the
compatibility of the prefix side) once this exceeds tau_b."""
import math


def lg(b, delta):
    L = (b + 3) // 5
    s = L // 2
    lb = math.log(b)
    tau = (1 - 2 * delta) * (lb + b * math.log(2))
    up = math.log(-(-b ** s // (b - 1))) if s <= 40 else (s * lb - math.log(b - 1))
    palive = math.lgamma(b + 1) - math.lgamma(b - 2 * s + 1) - 2 * s * lb
    lbin = math.lgamma(b + 1) - math.lgamma(2 * s + 1) - math.lgamma(b - 2 * s + 1)
    avg = s * lb + palive - math.log(b - 1) - lbin
    return up - tau, avg - tau


for delta in (0.05, 0.1, 0.25, 0.4, 0.45):
    last_vac = None
    first_model = None
    for b in range(7, 200001):
        u, a = lg(b, delta)
        if u < 0:
            last_vac = b
        if a >= 0 and first_model is None:
            first_model = b
    print(f"delta={delta}: SMK_>= provably vacuous at every b <= {last_vac} where the residue bound fails "
          f"(last such b = {last_vac}); model average one-key suffix class first reaches tau_b at b = {first_model}")
