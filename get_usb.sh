#!/bin/bash

# Parameters:
# 1 - device (e.g. /dev/sdb)

df -H "${1}"? 2>/dev/null | tail -n +2 | awk '{printf "[%15s]%12s%8s%9s\n", a[split($6,a,"/")], "("$1")", $2, $5" used"}'
