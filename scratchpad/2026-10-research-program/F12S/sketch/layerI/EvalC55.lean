import C55sProbe
open LayerI.C55s
-- interior: d=7, Q=1, dmin=7, (w,h,p,c) = (.50,.09,.43,.05), f = .00002; script: margin 70000, cost 21368
#eval ppm 7 1 7 50 100 9 100 43 100 5 100 2 100000
-- cross: Q=8, f=.00002, (w,h,p,c) = (.06,.024,.03,.02); script: margin 30000, cost 22542
#eval ppm 7 8 7 6 100 24 1000 3 100 2 100 2 100000
