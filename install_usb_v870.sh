#!/bin/bash
# SovereignMesh-Pay QPF v870 USB Installer
# Deployable on commercial Linux hardware in under 30 minutes
# Multipartite Quantum Conditional Mutual Information Relative Entropy of Coherence Adaptive Mesh Feedback (MQCMIRECCAMF)

set -e

echo "=== SovereignMesh-Pay QPF v870 USB Deployment ==="
echo "Installing predictive firewall daemon with MQCMIRECCAMF + multipartite CMI enrichment..."

# Detect USB or current directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DAEMON_SRC="$SCRIPT_DIR/sovereignmesh_firewall_v870.py"

if [ ! -f "$DAEMON_SRC" ]; then
    echo "Error: Daemon not found at $DAEMON_SRC"
    exit 1
fi

# Install dependencies (Python3 is standard on commercial Linux)
if ! command -v python3 &> /dev/null; then
    echo "Installing Python3..."
    if command -v apt-get &> /dev/null; then
        sudo apt-get update && sudo apt-get install -y python3
    elif command -v yum &> /dev/null; then
        sudo yum install -y python3
    else
        echo "Please install Python3 manually."
        exit 1
    fi
fi

# Deploy to /opt
sudo mkdir -p /opt/sovereignmesh
sudo cp "$DAEMON_SRC" /opt/sovereignmesh/sovereignmesh_firewall.py
sudo chmod +x /opt/sovereignmesh/sovereignmesh_firewall.py

# Create systemd service
sudo tee /etc/systemd/system/sovereignmesh-firewall.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay QPF v870 Firewall Daemon
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall.py
Restart=always
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable sovereignmesh-firewall.service
sudo systemctl start sovereignmesh-firewall.service

echo "=== Installation complete ==="
echo "Daemon running as sovereignmesh-firewall.service"
echo "Check status: systemctl status sovereignmesh-firewall"
echo "Logs: journalctl -u sovereignmesh-firewall -f"
echo "Target latency: < 8 ms | QSIL + MQCMIRECCAMF active"
echo "Official protocol: SovereignMesh_Pay_QPF_v870_Uredni_Protokol_QTP_QSIL.pdf"
