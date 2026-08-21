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


echo "Creating Codespaces-compatible Chrome launcher..."

sudo tee /usr/local/bin/www-browser > /dev/null <<'EOF'
#!/bin/bash

exec /usr/bin/google-chrome \
    --no-sandbox \
    --disable-gpu \
    --disable-dev-shm-usage \
    "$@"
EOF

sudo chmod +x /usr/local/bin/www-browser


echo "Creating Chrome helper command..."

sudo tee /usr/local/bin/chrome > /dev/null <<'EOF'
#!/bin/bash

exec /usr/bin/google-chrome \
    --no-sandbox \
    --disable-gpu \
    --disable-dev-shm-usage \
    "$@"
EOF

sudo chmod +x /usr/local/bin/chrome


echo "Cleaning installation files..."

sudo apt-get clean
sudo rm -rf /var/lib/apt/lists/*
sudo rm -rf /tmp/*


echo
echo "======================================"
echo " Cyber GUI Lab installation complete"
echo "======================================"
echo
echo "Installed:"
echo "  Chrome"
echo "  Nmap"
echo "  Netcat"
echo "  tcpdump"
echo "  Python 3"
echo "  Git"
echo "  Mousepad"
echo "  Thunar"
echo
echo "Chrome command: chrome"
echo "Linux Desktop: Port 6080"
echo "======================================"
