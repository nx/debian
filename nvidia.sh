#!/bin/sh

set -eu

echo "Installing extrepo"
sudo apt update
sudo apt install -y extrepo

echo "Enabling NVIDIA repository"
sudo extrepo enable nvidia-cuda
sudo apt update

echo "Installing NVIDIA driver"
sudo apt install -y linux-headers-amd64 nvidia-driver-pinning-615
sudo apt install -y nvidia-open

echo "Enrolling MOK key"
sudo mokutil --import /var/lib/dkms/mok.pub

echo "Reboot and select 'Enroll MOK' to finish the driver setup."
