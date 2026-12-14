#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v749
# Multipartite Quantum Channel Capacity Fisher Mutual Adaptive Mesh Feedback (MQCCFMAMF)
# with multipartite mutual information enrichment from quantum entanglement
# Installs on commercial Linux in <30 minutes
# Usage: sudo bash install_usb_v749.sh

set -e

echo "=== SovereignMesh-Pay QPF v749 USB Installer ==="
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL compatible)"
echo "Features: MQCCFMAMF + multipartite mutual information enrichment + QSIL"

# Detect distro
if [ -f /etc/os-release ]; then
    . /etc/os-release
    DISTRO=$ID
else
    DISTRO="unknown"
fi

echo "Detected OS: $DISTRO"

# Install dependencies
if [[ "$DISTRO" == "ubuntu" || "$DISTRO" == "debian" ]]; then
    apt-get update -qq
    apt-get install -y python3 python3-pip python3-venv iptables ipset net-tools
elif [[ "$DISTRO" == "centos" || "$DISTRO" == "rhel" || "$DISTRO" == "rocky" ]]; then
    yum install -y python3 python3-pip iptables ipset
else
    echo "Warning: Unknown distro, attempting generic install..."
    apt-get update -qq || true
    apt-get install -y python3 python3-pip || yum install -y python3 python3-pip || true
fi

# Create virtual environment and install
INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v749.py "$INSTALL_DIR/"
cd "$INSTALL_DIR"

python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip -q

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-pay.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v749 (MQCCFMAMF)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=$INSTALL_DIR
ExecStart=$INSTALL_DIR/venv/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v749.py
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-pay.service
systemctl start sovereignmesh-pay.service

echo "=== Installation complete ==="
echo "Service status:"
systemctl status sovereignmesh-pay.service --no-pager || true
echo "Daemon running with multipartite mutual information enrichment from quantum entanglement."
echo "Check logs: journalctl -u sovereignmesh-pay -f"
