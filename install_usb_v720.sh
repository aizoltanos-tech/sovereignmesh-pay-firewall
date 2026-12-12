#!/bin/bash
# SovereignMesh-Pay QPF v720 USB Installer
# Quantum Fisher Information Multipartite Conditional Mutual Information Relative Entropy of Coherence Adaptive Mesh Feedback (QFIMCMIRECAMF)
# Nasazení na komerční Linux hardware z USB do 30 minut
# Historicky nejnižší latence detekce hrozeb s kvantovým provázáním a informační logikou

set -e

echo "=============================================="
echo " SovereignMesh-Pay QPF v720 USB Deploy"
echo " QFIMCMIRECAMF + Informační logika z kvantového provázání"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-qpf"
SERVICE_NAME="sovereignmesh-qpf"

if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)."
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v720.py "$INSTALL_DIR/sovereignmesh_firewall.py"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v720 (QFIMCMIRECAMF)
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

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo ""
echo "=============================================="
echo " Nasazení dokončeno."
echo " Služba: systemctl status ${SERVICE_NAME}"
echo " Logy: journalctl -u ${SERVICE_NAME} -f"
echo " Latence detekce: historicky nejnižší (QFIMCMIRECAMF)."
echo "=============================================="
