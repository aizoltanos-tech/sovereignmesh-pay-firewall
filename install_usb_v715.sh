#!/bin/bash
# SovereignMesh-Pay QPF v715 USB Installer
# Multipartite Quantum Relative Entropy of Discord Adaptive Mesh Feedback (MQREDAMF)
# Nasazení na komerční Linux hardware z USB do 30 minut
# Historicky nejnižší latence detekce hrozeb s kvantovým provázáním a informační logikou

set -e

echo "=============================================="
echo " SovereignMesh-Pay QPF v715 USB Deploy"
echo " MQREDAMF + Informační logika z kvantového provázání"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-qpf"
SERVICE_NAME="sovereignmesh-qpf"

if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)."
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v715.py "$INSTALL_DIR/sovereignmesh_firewall.py"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

# systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v715 (MQREDAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo ""
echo "[OK] QPF v715 nasazeno."
echo "Kontrola: systemctl status ${SERVICE_NAME}"
echo "Logy: journalctl -u ${SERVICE_NAME} -f"
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v715_Uredni_Protokol_QTP_QSIL.pdf"
echo "=============================================="
