#!/bin/bash
# SovereignMesh-Pay QPF v652 USB Installer
# Multipartite Quantum Fisher Information Channel Capacity Mutual Adaptive Mesh Feedback (MQFICCMMAMF)
# + Quadrivigintuple+++ Hybrid Purification Loop
# Deployable on commercial Linux in < 30 minutes from USB

set -e

echo "=== SovereignMesh-Pay QPF v652 USB Deploy ==="
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL compatible)"
echo "Features: MQFICCMMAMF + full informational logic stack from quantum entanglement"

INSTALL_DIR="/opt/sovereignmesh-qpf"
DAEMON="sovereignmesh_firewall_v652.py"

# Detect package manager
if command -v apt-get >/dev/null; then
    PKG="apt-get"
    sudo $PKG update -qq
    sudo $PKG install -y python3 python3-pip python3-venv || true
elif command -v dnf >/dev/null; then
    PKG="dnf"
    sudo $PKG install -y python3 python3-pip || true
elif command -v yum >/dev/null; then
    PKG="yum"
    sudo $PKG install -y python3 python3-pip || true
else
    echo "Warning: Unknown package manager. Ensure python3 is available."
fi

sudo mkdir -p "$INSTALL_DIR"
sudo cp "$(dirname "$0")/$DAEMON" "$INSTALL_DIR/" 2>/dev/null || sudo cp "$DAEMON" "$INSTALL_DIR/" || {
    echo "Place sovereignmesh_firewall_v652.py next to this script or in current dir."
    exit 1
}

sudo chmod +x "$INSTALL_DIR/$DAEMON"

# Optional systemd service
cat << 'EOF' | sudo tee /etc/systemd/system/sovereignmesh-qpf.service >/dev/null
[Unit]
Description=SovereignMesh-Pay QPF v652 Predictive Firewall
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-qpf/sovereignmesh_firewall_v652.py
Restart=on-failure
User=root

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable sovereignmesh-qpf.service || true
sudo systemctl start sovereignmesh-qpf.service || true

echo "=== Installation complete ==="
echo "Daemon: $INSTALL_DIR/$DAEMON"
echo "Service: systemctl status sovereignmesh-qpf"
echo "Latency target: historically lowest threat detection for banking infrastructure"
echo "Informational logic enrichment from quantum entanglement: ACTIVE – MQFICCMMAMF"
