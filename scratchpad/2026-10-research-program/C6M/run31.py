# prints the bitmap31 argument line for each k given (parameters of n_k, c6m_lib.params)
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6m_lib import params
for k in map(int, sys.argv[1:]):
    P = params(k)
    print(k, P['p'], P['h'], P['d'], P['E'], P['J'], P['T'], P['N'], P['M'])
