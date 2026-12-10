#!/bin/bash
# SovereignMesh-Pay QPF v708 USB Installer
# Deployable on commercial Linux in <30 minutes
# Multipartite Quantum Conditional Mutual Information Relative Entropy of Coherence Adaptive Mesh Feedback (MQCMIMRECAMF)

set -e

echo "=============================================="
echo "SovereignMesh-Pay QPF v708 USB Installer"
echo "MQCMIMRECAMF + Full Informational Logic Stack"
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
cp sovereignmesh_firewall_v708.py "$INSTALL_DIR/sovereignmesh_firewall.py"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

echo "[3/5] Vytváření systemd služby..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v708 (MQCMIMRECAMF)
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
echo "Daemon běží. Stav: systemctl status ${SERVICE_NAME}"
echo "Logy: journalctl -u ${SERVICE_NAME} -f"
echo ""
echo "MQCMIMRECAMF aktivní. Historicky nejnižší latence detekce hrozeb."
echo "Kvantové provázání |Φ⁺⟩ + informační logika online."
