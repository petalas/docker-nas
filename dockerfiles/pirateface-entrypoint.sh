#!/bin/sh
set -eu

# Docker can restart us before qBittorrent finishes setting up its VPN firewall.
if ! awk '$2 == "00000000" && $8 == "00000000" {
    if ($1 == "wg0") vpn = 1; else other = 1
} END { exit !(vpn && !other) }' /proc/net/route; then
    echo "Waiting for wg0 to be the only IPv4 default route. Docker will retry." >&2
    exit 1
fi

exec pf work "$@"
