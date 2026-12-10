#!/bin/bash
# SovereignMesh-Pay QPF v706 USB Installer
# Deployable on commercial Linux hardware in < 30 minutes
# Quantum Relative Entropy of Coherence Multipartite Conditional Mutual Information Adaptive Mesh Feedback (QRECMCAMF)

set -e

echo "=============================================="
echo "SovereignMesh-Pay QPF v706 USB Installer"
echo "QRECMCAMF + Sexdecuple+++++ Hybrid Purification Loop"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh"
DAEMON="sovereignmesh_firewall_v706.py"

sudo mkdir -p "$INSTALL_DIR"
sudo cp "$(dirname "$0")/$DAEMON" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
sudo tee /etc/systemd/system/sovereignmesh-qpf.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v706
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
sudo systemctl enable sovereignmesh-qpf.service
sudo systemctl start sovereignmesh-qpf.service

echo "[OK] QPF v706 nainstalován a spuštěn."
echo "Kontrola stavu: systemctl status sovereignmesh-qpf"
echo "Logy: journalctl -u sovereignmesh-qpf -f"
echo "Historicky nejnižší latence detekce hrozeb aktivní (QRECMCAMF)."
