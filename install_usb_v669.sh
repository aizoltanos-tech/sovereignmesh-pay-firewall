#!/bin/bash
# SovereignMesh-Pay QPF v669 USB Deploy Script
# Multipartite Quantum Channel Capacity Mutual Fisher Adaptive Mesh Feedback
# Deployable on commercial Linux in <30 minutes from USB

set -e

echo "=== SovereignMesh-Pay QPF v669 USB Installer ==="
echo "MQCCMFAMF + Duovicenuple+++ Hybrid Purification Loop"
echo "Multipartite mutual information enrichment active"

INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-qpf"
DAEMON="sovereignmesh_firewall_v669.py"

# Detect USB or current dir
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

sudo mkdir -p "$INSTALL_DIR"
sudo cp "$SCRIPT_DIR/$DAEMON" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v669
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/$DAEMON
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable ${SERVICE_NAME}
sudo systemctl start ${SERVICE_NAME}

echo "=== Installation complete ==="
echo "Service: $SERVICE_NAME"
echo "Status: sudo systemctl status $SERVICE_NAME"
echo "Logs: journalctl -u $SERVICE_NAME -f"
echo "Low-latency QPF v669 active on commercial Linux hardware with multipartite mutual enrichment."
