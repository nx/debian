#!/bin/sh
# Disable IPv6 with a kernel parameter set through GRUB.

set -eu

config=$(realpath "$(dirname "$0")/disable-ipv6.cfg")
destination=/etc/default/grub.d/disable-ipv6.cfg

mkdir -p "$(dirname "$destination")"
ln -sf "$config" "$destination"
update-grub
