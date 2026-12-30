#!/usr/bin/su root

sed -i '1s/^/# /' /etc/apt/sources.list

apt install sudo -y

apt update && sudo apt upgrade -y && sudo apt autoremove -y

sudo usermod -aG sudo $USER

sudo reboot -h now
