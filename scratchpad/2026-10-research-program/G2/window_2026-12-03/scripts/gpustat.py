#!/usr/bin/env python3
"""gpustat.py FILE...: per sampler file (smp.sh lines), the number of samples, of busy >= 90 % samples, and over those
the median shader clock (MHz), median power (W), max temperature, and the median host load."""
import re, sys, statistics as st
for p in sys.argv[1:]:
    rows = [dict(re.findall(r"(\w+)=([0-9.]+)", l)) for l in open(p, errors="replace")]
    rows = [r for r in rows if "busy" in r]
    hot = [r for r in rows if float(r["busy"]) >= 90]
    f = lambda k, rs: st.median(float(r[k]) for r in rs) if rs else float("nan")
    print(f"{p.split('/')[-1]:28s} samples {len(rows):5d} busy>=90 {len(hot):5d} sclk {f('sclk', hot):6.0f} MHz pw {f('pw', hot):5.0f} W "
          f"temp_max {max((float(r['temp']) for r in hot), default=float('nan')):4.0f} load_med {f('load', rows):5.2f}")
