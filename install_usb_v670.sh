#!/bin/bash
# SovereignMesh-Pay QPF v670 USB Deploy Script
# Quantum Fisher Information Multipartite Mutual Channel Capacity Adaptive Mesh Feedback
# Deployable on commercial Linux in <30 minutes from USB

set -e

echo "=== SovereignMesh-Pay QPF v670 USB Installer ==="
echo "QFIMMCCAMF + Untricenuple+++ Hybrid Purification Loop"
echo "Multipartite Fisher information enrichment active"

INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-qpf"
DAEMON="sovereignmesh_firewall_v670.py"

# Detect USB or current dir
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

sudo mkdir -p "$INSTALL_DIR"
sudo cp "$SCRIPT_DIR/$DAEMON" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v670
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
echo "Low-latency QPF v670 active on commercial Linux hardware with multipartite Fisher enrichment."
