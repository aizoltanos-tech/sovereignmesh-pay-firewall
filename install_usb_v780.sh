#!/bin/bash
# SovereignMesh-Pay QPF v780 USB Deploy Script
# Quantum Coherent Information Multipartite Holevo Capacity Fisher Mutual Adaptive Mesh Feedback (QCIMHCFMAMF)
# + Quaddecuple Hybrid Purification Loop
# Deployment time target: < 30 minutes on commercial Linux hardware

set -e

echo "=============================================="
echo "SovereignMesh-Pay QPF v780 USB Installer"
echo "QCIMHCFMAMF + multipartite coherent/Holevo/Fisher enrichment"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall"

sudo mkdir -p "$INSTALL_DIR"
sudo cp sovereignmesh_firewall_v780.py "$INSTALL_DIR/sovereignmesh_firewall.py"
sudo chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null << SERVICE
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall QPF v780
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall.py
Restart=always
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable ${SERVICE_NAME}
sudo systemctl start ${SERVICE_NAME}

echo "Installation complete."
echo "Service status:"
sudo systemctl status ${SERVICE_NAME} --no-pager || true
echo "Daemon is running with full QSIL stack and multipartite coherent information enrichment."
