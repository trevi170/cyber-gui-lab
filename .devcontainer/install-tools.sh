#!/bin/bash

set -e

echo "======================================"
echo " Installing Cyber GUI Lab Tools"
echo "======================================"

sudo apt-get update

sudo DEBIAN_FRONTEND=noninteractive apt-get install -y \
    xterm \
    mousepad \
    thunar \
    nmap \
    net-tools \
    iputils-ping \
    traceroute \
    dnsutils \
    whois \
    curl \
    wget \
    git \
    python3 \
    python3-pip \
    python3-venv \
    netcat-openbsd \
    tcpdump \
    openssh-client \
    unzip \
    zip \
    jq \
    nano \
    vim

echo "Installing Google Chrome..."

wget -q \
    https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
    -O /tmp/google-chrome.deb

sudo DEBIAN_FRONTEND=noninteractive \
    apt-get install -y /tmp/google-chrome.deb

rm -f /tmp/google-chrome.deb

echo "Setting Chrome as default browser..."

xdg-settings set default-web-browser google-chrome.desktop || true

echo
echo "======================================"
echo " Cyber GUI Lab installation complete"
echo "======================================"
