#!/bin/sh

set -eu

sudo apt update
sudo apt install -y extrepo
sudo extrepo enable nvidia-cuda
sudo apt update
sudo apt install -y linux-headers-amd64 nvidia-driver-pinning-615
sudo apt install -y nvidia-open
sudo mokutil --import /var/lib/dkms/mok.pub

echo "Reboot and select 'Enroll MOK' to finish the driver setup."
