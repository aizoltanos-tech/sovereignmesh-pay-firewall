#!/bin/bash
# SovereignMesh-Pay QPF v668 USB Deploy Script
# QCCMMFAMF + Untricenuple+++ Hybrid Purification Loop
# Multipartite channel capacity enrichment

set -e
echo "=== SovereignMesh-Pay QPF v668 USB Installer ==="
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-qpf"
DAEMON="sovereignmesh_firewall_v668.py"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
sudo mkdir -p "$INSTALL_DIR"
sudo cp "$SCRIPT_DIR/$DAEMON" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/$DAEMON"
sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v668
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
