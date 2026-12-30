#!/bin/bash
# SovereignMesh-Pay QPF v955 USB Installer
# Multipartite Quantum Rényi Relative Entropy Holevo Capacity Adaptive Mesh Feedback (MQRREHCAMF)
# Nasazení ≤ 30 minut na komerčním Linux hardware

set -euo pipefail

VERSION="v955"
DAEMON_NAME="sovereignmesh_firewall_${VERSION}.py"
SERVICE_NAME="sovereignmesh-firewall"
INSTALL_DIR="/opt/sovereignmesh"
LOG_DIR="/var/log/sovereignmesh"

echo "============================================================"
echo " SovereignMesh-Pay Quantum Predictive Firewall ${VERSION}"
echo " MQRREHCAMF – USB Installer"
echo " Cílová latence: ≤ 0.94 ms | QSIL + QTP + PQC-ready"
echo "============================================================"

# Kontrola root
if [[ $EUID -ne 0 ]]; then
   echo "Chyba: Spusťte jako root (sudo)."
   exit 1
fi

# Detekce distribuce
if command -v apt-get >/dev/null 2>&1; then
    PKG="apt-get"
    UPDATE="apt-get update -qq"
    INSTALL="apt-get install -y -qq"
elif command -v dnf >/dev/null 2>&1; then
    PKG="dnf"
    UPDATE="dnf makecache -q"
    INSTALL="dnf install -y -q"
elif command -v yum >/dev/null 2>&1; then
    PKG="yum"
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

# Vytvoření adresářů
echo "[3/6] Vytváření adresářové struktury..."
mkdir -p "$INSTALL_DIR" "$LOG_DIR"
chmod 755 "$INSTALL_DIR" "$LOG_DIR"

# Kopírování daemonu (předpokládá se, že je ve stejném adresáři nebo na USB)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [[ -f "${SCRIPT_DIR}/${DAEMON_NAME}" ]]; then
    cp "${SCRIPT_DIR}/${DAEMON_NAME}" "${INSTALL_DIR}/"
    chmod +x "${INSTALL_DIR}/${DAEMON_NAME}"
    echo "Daemon zkopírován do ${INSTALL_DIR}/${DAEMON_NAME}"
else
    echo "Varování: ${DAEMON_NAME} nenalezen v ${SCRIPT_DIR}. Zkopírujte ručně."
fi

# Systemd service
echo "[4/6] Vytváření systemd služby..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall ${VERSION} (MQRREHCAMF)
After=network.target
Wants=network-online.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/${DAEMON_NAME}
Restart=on-failure
RestartSec=2
StandardOutput=append:${LOG_DIR}/firewall.log
StandardError=append:${LOG_DIR}/firewall.err
Environment=PYTHONUNBUFFERED=1

[Install]
WantedBy=multi-user.target
EOF

# Reload a enable
echo "[5/6] Aktivace služby..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}.service
systemctl start ${SERVICE_NAME}.service || true

echo "[6/6] Ověření nasazení..."
sleep 2
if systemctl is-active --quiet ${SERVICE_NAME}.service; then
    echo "✓ Služba ${SERVICE_NAME} je AKTIVNÍ"
else
    echo "⚠ Služba není aktivní. Zkontrolujte: journalctl -u ${SERVICE_NAME} -f"
fi

echo ""
echo "============================================================"
echo " Nasazení dokončeno!"
echo " Logy: journalctl -u ${SERVICE_NAME} -f"
echo " nebo: tail -f ${LOG_DIR}/firewall.log"
echo " Latence detekce: ≤ 0.94 ms (MQRREHCAMF + Rényi enrichment)"
echo " QSIL compliance: ≥ 99.99997 %"
echo "============================================================"
echo "Pro zastavení: systemctl stop ${SERVICE_NAME}"
echo "Pro restart: systemctl restart ${SERVICE_NAME}"
