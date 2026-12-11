#!/bin/bash
# SovereignMesh-Pay QPF v713 USB Installer
# Deployable on commercial Linux in <30 minutes
# Quantum Fisher Information Multipartite Discord Adaptive Mesh Feedback (QFIMDAMF)

set -e

echo "=============================================="
echo "SovereignMesh-Pay QPF v713 USB Installer"
echo "QFIMDAMF + Full Informational Logic Stack"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf"

if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

echo "[1/5] Vytváření adresáře..."
mkdir -p "$INSTALL_DIR"

echo "[2/5] Kopírování daemona..."
cp sovereignmesh_firewall_v713.py "$INSTALL_DIR/sovereignmesh_firewall.py"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

echo "[3/5] Vytváření systemd služby..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v713 (QFIMDAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall.py
Restart=always
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
EOF

echo "[4/5] Aktivace služby..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "[5/5] Instalace dokončena."
echo "SovereignMesh-Pay QPF v713 běží. Historicky nejnižší latence detekce hrozeb aktivní."
echo "Informační logika z kvantového provázání (multipartite Fisher information) implementována."
