#!/bin/bash
# SovereignMesh-Pay QPF v728 USB Installer
# Quantum Mutual Information Multipartite Channel Capacity Adaptive Mesh Feedback (QMIMCCAMF)
# + Septendecuple++++++ Hybrid Purification Loop
# Deployable on commercial Linux in <30 minutes. No special hardware required.

set -e

echo "=============================================="
echo " SovereignMesh-Pay QPF v728 USB Deploy"
echo " QMIMCCAMF + multipartite mutual information enrichment"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall-v728"

if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v728.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v728.py"

cat > /etc/systemd/system/${SERVICE_NAME}.service << 'EOFSERVICE'
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v728 (QMIMCCAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v728.py
Restart=on-failure
User=root

[Install]
WantedBy=multi-user.target
EOFSERVICE

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}

echo ""
echo "[OK] Instalace dokončena."
echo "Daemon: ${INSTALL_DIR}/sovereignmesh_firewall_v728.py"
echo "Systemd služba: ${SERVICE_NAME}"
echo "Nasazení z USB dokončeno do 30 minut na komerčním Linux hardware."
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v728_Uredni_Protokol_QTP_QSIL.pdf"
echo "=============================================="
