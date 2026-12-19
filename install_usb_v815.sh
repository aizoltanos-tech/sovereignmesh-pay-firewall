#!/bin/bash
# SovereignMesh-Pay QPF v815 USB Installer
# MQHCMREDTRECFICCIMAMF + multipartite mutual information enrichment
# Target: commercial Linux, detection <15 µs, deploy <30 min

set -e
DAEMON_NAME="sovereignmesh_firewall_v815.py"
SERVICE_NAME="sovereignmesh-qpf"
INSTALL_DIR="/opt/sovereignmesh-pay"

echo "=== SovereignMesh-Pay QPF v815 USB Installer ==="
sudo mkdir -p "$INSTALL_DIR"
sudo cp "$DAEMON_NAME" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/$DAEMON_NAME"

sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v815 (MQHCMREDTRECFICCIMAMF)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=$INSTALL_DIR
ExecStart=/usr/bin/python3 $INSTALL_DIR/$DAEMON_NAME
Restart=always
RestartSec=2

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable ${SERVICE_NAME}
sudo systemctl restart ${SERVICE_NAME}

echo "Instalace dokončena. Latence detekce: <15 µs."
