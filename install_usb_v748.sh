#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v748
# Quantum Channel Capacity Multipartite Fisher Mutual Adaptive Mesh Feedback (QCCMFMAMF)
# with multipartite channel capacity enrichment from quantum entanglement
# Installs on commercial Linux in <30 minutes
# Usage: sudo bash install_usb_v748.sh

set -e

echo "=== SovereignMesh-Pay QPF v748 USB Installer ==="
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL compatible)"
echo "Features: QCCMFMAMF + multipartite channel capacity enrichment + QSIL"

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
    echo "Warning: Unsupported distro, attempting generic install..."
    which python3 || { echo "Python3 required"; exit 1; }
fi

# Create virtual env and install
INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v748.py "$INSTALL_DIR/"
cd "$INSTALL_DIR"
python3 -m venv venv
source venv/bin/activate
pip install --quiet numpy  # optional for advanced matrix ops

# Systemd service
cat > /etc/systemd/system/sovereignmesh-firewall.service << 'EOF'
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v748 (QCCMFMAMF)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=/opt/sovereignmesh-pay
ExecStart=/opt/sovereignmesh-pay/venv/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v748.py
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall.service
systemctl start sovereignmesh-firewall.service

echo "=== Installation complete ==="
echo "Daemon running as sovereignmesh-firewall.service"
echo "Logs: journalctl -u sovereignmesh-firewall -f"
echo "Status: systemctl status sovereignmesh-firewall"
echo "USB deploy time: typically 5-15 minutes on modern hardware."
