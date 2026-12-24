import math
w=[999,988,960,910,835,738,624,501,377,263,166,91,41,13,2]
for j in range(1,16):
    s=math.sin(j*math.pi/8)
    v=(2-j/8+s/math.pi)/2
    d=2*15/(8*16000001)
    print(j, round(s,7), v, w[j-1]/1000 - v, w[j-1]/1000-(v+d/2*2))
