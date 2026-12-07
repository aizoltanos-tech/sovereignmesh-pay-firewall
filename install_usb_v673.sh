#!/bin/bash
# SovereignMesh-Pay QPF v673 USB Installer
# Deployment time target: < 30 minutes on commercial Linux hardware
# Requires: Python 3.8+, numpy

set -e
echo "=== SovereignMesh-Pay QPF v673 USB Installer ==="
echo "Multipartite Quantum Mutual Information Channel Capacity Fisher Adaptive Mesh Feedback (MQMICCFAMF)"
echo "with multipartite mutual information enrichment"

if ! command -v python3 &> /dev/null; then
    echo "Installing Python3..."
    if command -v apt-get &> /dev/null; then
        sudo apt-get update && sudo apt-get install -y python3 python3-pip python3-numpy
    elif command -v yum &> /dev/null; then
        sudo yum install -y python3 python3-pip python3-numpy
    else
        echo "Please install Python 3 and numpy manually."
        exit 1
    fi
fi

pip3 install --user numpy || true

INSTALL_DIR="/opt/sovereignmesh-pay"
sudo mkdir -p "$INSTALL_DIR"
sudo cp sovereignmesh_firewall_v673.py "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v673.py"

# Systemd service
sudo tee /etc/systemd/system/sovereignmesh-v673.service > /dev/null << SERVICE
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v673
After=network.target

[Service]
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v673.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable sovereignmesh-v673.service
sudo systemctl start sovereignmesh-v673.service

echo "Installation complete. Daemon running as sovereignmesh-v673.service"
echo "Logs: journalctl -u sovereignmesh-v673 -f"
echo "Status: systemctl status sovereignmesh-v673"
