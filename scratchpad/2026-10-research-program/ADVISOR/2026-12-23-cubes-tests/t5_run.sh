#!/bin/sh
nice -n 19 timeout 1500 python3 -I t5_walsh.py lin
nice -n 19 timeout 1500 python3 -I t5_walsh.py quad
echo done
