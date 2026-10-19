#!/bin/bash

# Parameters:
# 1 - BAT number (default: 1);
bn=${1:-1}
dir="/sys/class/power_supply/BAT${bn}"
if [ ! -r "${dir}/capacity" ]; then
  echo '${color grey}N/A'
  exit 0
fi
c=$(cat "${dir}/capacity")
s=$(cat "${dir}/status")
if [ "$s" == 'Full' ]; then
  r='${color medium spring green}Full'
elif [ "$s" == 'Charging' ]; then
  r='${color yellow}Ch'
else
  r='${color orange1}Dis'
fi
echo "${r} ${c}%"
