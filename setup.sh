#!/bin/sh

sudo apt update
sudo apt upgrade -y
sudo apt install -y zip gzip iputils-ping traceroute htop tmux neovim tcpdump gh wireguard build-essential zip btop pigz jq pv python3-pip

curl -fsSL https://get.docker.com | sh

curl -fsSLo- https://s.id/golang-linux | bash
echo 'export GOROOT="$HOME/go"' >> ~/.bashrc
echo 'export GOPATH="$HOME/go/packages"' >> ~/.bashrc
echo 'export PATH=$PATH:$GOROOT/bin:$GOPATH/bin' >> ~/.bashrc
source ~/.bashrc

mkdir -p ~/.config/pip
echo "[global]" >> ~/.config/pip/pip.conf
echo "break-system-packages = true" >> ~/.config/pip/pip.conf

curl -fsSL https://opencode.ai/v2/install | bash
opencode plugin add opencode-tps-meter@latest
source ~/.bashrc
