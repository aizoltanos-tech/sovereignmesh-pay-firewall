#!/bin/bash
# SovereignMesh-Pay QPF v816 USB Installer
# QMIMHCMREDTRECFICCIMAMF + multipartite mutual information + multipartite Holevo capacity enrichment
set -e
DAEMON_NAME="sovereignmesh_firewall_v816.py"
SERVICE_NAME="sovereignmesh-qpf"
INSTALL_DIR="/opt/sovereignmesh-pay"
echo "=== SovereignMesh-Pay QPF v816 USB Installer ==="
sudo mkdir -p "$INSTALL_DIR"
sudo cp "$DAEMON_NAME" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/$DAEMON_NAME"
sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v816 (QMIMHCMREDTRECFICCIMAMF)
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
echo "Instalace dokončena. Cílová latence: <15 µs."
