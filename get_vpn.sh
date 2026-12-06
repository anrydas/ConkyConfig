#!/bin/bash

# Prints IPv4 addresses of active VPN interfaces as "IP (interface)",
# space separated; prints nothing when no VPN is up.
# A VPN interface is any point-to-point interface that is up
# (WireGuard, OpenVPN tun, PPP/L2TP etc.)

ip -4 -o addr show up 2>/dev/null | while read -r _ dev _ addr _; do
	flags=$(cat "/sys/class/net/${dev}/flags" 2>/dev/null) || continue
	(( flags & 0x10 )) && printf '%s (%s)\n' "${addr%/*}" "${dev}"	# 0x10 = IFF_POINTOPOINT
done | paste -sd' '
