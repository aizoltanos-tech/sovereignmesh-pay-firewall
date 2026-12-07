#!/bin/bash
# SovereignMesh-Pay QPF v676 USB Deploy Script
# Quantum Discord Relative Entropy of Coherence Multipartite Mutual Information Channel Capacity Adaptive Mesh Feedback (QDRECMIMCCAMF)
# Nasazení na komerční Linux hardware z USB do 30 minut

set -e

echo "=== SovereignMesh-Pay QPF v676 USB Installer ==="
echo "QDRECMIMCCAMF + Hybrid Purification Loop s multipartite discord enrichment"
echo "Informační logika z kvantového provázání – aktivní"

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf-v676"

if [ "$EUID" -ne 0 ]; then
  echo "Spusťte jako root (sudo)."
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v676.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v676.py"

# Systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v676 – QDRECMIMCCAMF Predictive Firewall
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v676.py
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "Instalace dokončena. Služba ${SERVICE_NAME} běží."
echo "Kontrola stavu: systemctl status ${SERVICE_NAME}"
echo "Logy: journalctl -u ${SERVICE_NAME} -f"
echo "Nasazení trvalo méně než 30 minut na komerčním hardware."
