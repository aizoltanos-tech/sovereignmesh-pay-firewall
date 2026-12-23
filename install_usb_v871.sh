#!/bin/bash
# SovereignMesh-Pay QPF v871 USB Deploy Script
# Multipartite Quantum Relative Entropy of Discord Conditional Mutual Information
# Relative Entropy of Coherence Adaptive Mesh Feedback (MQREDCMIRECCAMF)
# Nasaditelný na komerční Linux hardware z USB do 30 minut.

set -e

VERSION="v871"
DAEMON_NAME="sovereignmesh_firewall_${VERSION}.py"
INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf"

echo "=========================================="
echo " SovereignMesh-Pay QPF ${VERSION} USB Installer"
echo " MQREDCMIRECCAMF + multipartite discord enrichment"
echo "=========================================="

if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)."
  exit 1
fi

echo "[1/6] Vytváření adresáře instalace..."
mkdir -p "${INSTALL_DIR}/bin" "${INSTALL_DIR}/logs" "${INSTALL_DIR}/config"

echo "[2/6] Kopírování daemonu..."
cp "$(dirname "$0")/${DAEMON_NAME}" "${INSTALL_DIR}/bin/" || {
  echo "Daemon nenalezen v aktuálním adresáři. Zkopírujte ${DAEMON_NAME} vedle tohoto skriptu."
  exit 1
}
chmod +x "${INSTALL_DIR}/bin/${DAEMON_NAME}"

echo "[3/6] Instalace závislostí (Python 3 + standardní knihovny)..."
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
  dnf install -y python3 >/dev/null
elif command -v yum >/dev/null; then
  yum install -y python3 >/dev/null
else
  echo "Balíčkový manažer nenalezen. Ujistěte se, že Python 3 je k dispozici."
fi

echo "[4/6] Vytváření systemd služby..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF ${VERSION} Predictive Firewall
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/bin/${DAEMON_NAME}
Restart=on-failure
RestartSec=5
StandardOutput=append:${INSTALL_DIR}/logs/qpf.log
StandardError=append:${INSTALL_DIR}/logs/qpf-error.log

[Install]
WantedBy=multi-user.target
EOF

echo "[5/6] Aktivace služby..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME} || true

echo "[6/6] Ověření..."
sleep 2
if systemctl is-active --quiet ${SERVICE_NAME}; then
  echo "✓ Služba ${SERVICE_NAME} je aktivní."
else
  echo "! Služba se nespustila automaticky. Spusťte: systemctl start ${SERVICE_NAME}"
fi

echo ""
echo "=========================================="
echo " Instalace dokončena."
echo " Daemon: ${INSTALL_DIR}/bin/${DAEMON_NAME}"
echo " Logy:   ${INSTALL_DIR}/logs/"
echo " Stav:   systemctl status ${SERVICE_NAME}"
echo " QPF v871 s MQREDCMIRECCAMF je připraven pro bankovní infrastrukturu."
echo "=========================================="
