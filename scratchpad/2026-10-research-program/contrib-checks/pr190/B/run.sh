cd "$(dirname "$0")"
ulimit -v 3000000 2>/dev/null
timeout 3000 /opt/homebrew/bin/python3 -I -B tests.py > tests.out 2> tests.err
echo "exit $?" > DONE
