import json, sys
for fn in sys.argv[1:]:
  for l in open(fn):
    if l.startswith('{'):
        R=json.loads(l)
        print(R['k'],R['j'],R['canonical'],R['ell0'],R['a'],R['c'],'m',R['m'],'s',R['s'],'Ib',R['in_I_b'],'D %d D/b %.5f ext %d ext/b %.5f ext/extpos %.5f'%(R['D'],R['D_over_b'],R['ext'],R['ext_over_b'],R['ext']/R['ext_positions']),'A2bound %.1f (%.4f) A1bound %d (%.4f)'%(R['boundA2'],R['boundA2_frac'],R['boundA1'],R['boundA1_frac']), 'lossD/b23 %.1f lossExt/b23 %.1f'%(R['loss_D_over_b23'],R['loss_ext_over_b23']), 'toolong',R.get('arc_too_long'),'rss',int(R['maxrss_MB']))
        print('   inside/copies',{n:(round(f['frac_inside'],6),f['copies']) for n,f in R['families'].items() if 'frac_inside' in f})
        print('   arcs_U',{n:[round(x,3) for x in f['arc_U']] for n,f in R['families'].items() if 'arc_U' in f})
        print('   distinct',R['family_distinct'],'inter',{x:v for x,v in R['intersections'].items() if v}, 'union4',R['union4'], 'T1Jnew',R.get('T1J_new'), 'T1*bound',R.get('T1star_bound'))
