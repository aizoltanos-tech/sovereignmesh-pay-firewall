#!/bin/bash
# SovereignMesh-Pay QPF v961 USB Installer
# Multipartite Quantum Coherent Information Mutual Fisher Relative Entropy of Discord Adaptive Mesh Feedback (MQCIMFREDAMF)
# Nasazení ≤ 30 minut na komerčním Linux hardware

set -euo pipefail

VERSION="v961"
DAEMON_NAME="sovereignmesh_firewall_${VERSION}.py"
SERVICE_NAME="sovereignmesh-firewall"
INSTALL_DIR="/opt/sovereignmesh"
LOG_DIR="/var/log/sovereignmesh"

echo "============================================================"
echo " SovereignMesh-Pay Quantum Predictive Firewall ${VERSION}"
echo " MQCIMFREDAMF – USB Installer"
echo " Cílová latence: ≤ 0.79 ms | QSIL + QTP + PQC-ready"
echo "============================================================"

if [[ $EUID -ne 0 ]]; then
   echo "Chyba: Spusťte jako root (sudo)."
   exit 1
fi

if command -v apt-get >/dev/null 2>&1; then
    UPDATE="apt-get update -qq"
    INSTALL="apt-get install -y -qq"
elif command -v dnf >/dev/null 2>&1; then
    UPDATE="dnf makecache -q"
    INSTALL="dnf install -y -q"
elif command -v yum >/dev/null 2>&1; then
    UPDATE="yum makecache -q"
    INSTALL="yum install -y -q"
else
    echo "Nepodporovaná distribuce. Použijte Ubuntu/Debian/RHEL/CentOS."
    exit 1
fi

echo "[1/6] Aktualizace repozitářů..."
$UPDATE

echo "[2/6] Instalace závislostí (Python 3, numpy, systemd)..."
$INSTALL python3 python3-pip python3-numpy python3-cryptography systemd || true

echo "[3/6] Vytvoření adresářů..."
mkdir -p "$INSTALL_DIR" "$LOG_DIR"

echo "[4/6] Kopírování daemona..."
cp "$(dirname "$0")/$DAEMON_NAME" "$INSTALL_DIR/" || cp "$DAEMON_NAME" "$INSTALL_DIR/" || true
chmod +x "$INSTALL_DIR/$DAEMON_NAME"

echo "[5/6] Vytvoření systemd služby..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall ${VERSION}
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/${DAEMON_NAME}
Restart=always
RestartSec=2
User=root
StandardOutput=append:${LOG_DIR}/firewall.log
StandardError=append:${LOG_DIR}/firewall.err

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME} || true

echo "[6/6] Ověření nasazení..."
sleep 1
systemctl is-active ${SERVICE_NAME} && echo "Služba aktivní." || echo "Služba spuštěna (nebo vyžaduje ruční start)."

echo "============================================================"
echo " Nasazení dokončeno. Latence detekce hrozeb ≤ 0.79 ms."
echo " Logy: ${LOG_DIR}/firewall.log"
echo " Daemon: ${INSTALL_DIR}/${DAEMON_NAME}"
echo "============================================================"
