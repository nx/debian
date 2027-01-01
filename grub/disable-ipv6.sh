#!/bin/sh
# Disable IPv6 with a kernel parameter set through GRUB.

set -eu

config=$(dirname "$0")/disable-ipv6.cfg
destination=/etc/default/grub.d/disable-ipv6.cfg

[ -f "$config" ] || { echo "Missing: $config" >&2; exit 1; }

mkdir -p "$(dirname "$destination")"
rm -f "$destination"
cp "$config" "$destination"
update-grub

echo "Reboot to apply."
