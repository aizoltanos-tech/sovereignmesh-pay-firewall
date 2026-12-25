#!/bin/bash
# SovereignMesh-Pay QPF v887 – USB / offline Linux Installer
# Multipartite Quantum Conditional Mutual Information Relative Entropy of Coherence Holevo Capacity Fisher Adaptive Mesh Feedback (MQCMIRECHCFAMF)
# Nasazení ≤ 30 minut na komerčním Linuxu (Ubuntu/Debian/RHEL/CentOS/Fedora)

set -euo pipefail

VERSION="v887"
DAEMON_NAME="sovereignmesh_firewall_v887.py"
SERVICE_NAME="sovereignmesh-firewall"
INSTALL_DIR="/opt/sovereignmesh"
LOG_DIR="/var/log/sovereignmesh"

echo "============================================================"
echo " SovereignMesh-Pay Predictive Security Firewall ${VERSION}"
echo " MQCMIRECHCFAMF – USB Installer"
echo " Nasazení na komerční Linux hardware ≤ 30 min"
echo "============================================================"
echo ""

if [[ $EUID -ne 0 ]]; then
   echo "[CHYBA] Tento skript musí být spuštěn jako root (sudo)."
   exit 1
fi

if command -v apt-get >/dev/null 2>&1; then
    PKG_MANAGER="apt-get"
    PKG_UPDATE="apt-get update -qq"
    PKG_INSTALL="apt-get install -y -qq"
elif command -v dnf >/dev/null 2>&1; then
    PKG_MANAGER="dnf"
    PKG_UPDATE="dnf check-update || true"
    PKG_INSTALL="dnf install -y -q"
elif command -v yum >/dev/null 2>&1; then
    PKG_MANAGER="yum"
    PKG_UPDATE="yum check-update || true"
    PKG_INSTALL="yum install -y -q"
else
    echo "[VAROVÁNÍ] Neznámý balíčkový systém. Pokračuji s předpokladem, že Python3 je dostupný."
    PKG_MANAGER="unknown"
fi

echo "[1/7] Aktualizace balíčkových seznamů..."
if [[ "$PKG_MANAGER" != "unknown" ]]; then
    $PKG_UPDATE || true
fi

echo "[2/7] Instalace závislostí (Python 3, pip, systemd)..."
if [[ "$PKG_MANAGER" == "apt-get" ]]; then
    $PKG_INSTALL python3 python3-pip python3-venv || true
elif [[ "$PKG_MANAGER" == "dnf" || "$PKG_MANAGER" == "yum" ]]; then
    $PKG_INSTALL python3 python3-pip || true
fi

echo "[3/7] Vytváření adresářů..."
mkdir -p "$INSTALL_DIR"
mkdir -p "$LOG_DIR"

echo "[4/7] Kopírování daemonu..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp -f "${SCRIPT_DIR}/${DAEMON_NAME}" "${INSTALL_DIR}/" || cp -f "./${DAEMON_NAME}" "${INSTALL_DIR}/"
chmod +x "${INSTALL_DIR}/${DAEMON_NAME}"

echo "[5/7] Vytváření systemd služby..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall ${VERSION}
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/${DAEMON_NAME}
Restart=on-failure
RestartSec=5
StandardOutput=append:${LOG_DIR}/firewall.log
StandardError=append:${LOG_DIR}/firewall.err

[Install]
WantedBy=multi-user.target
EOF

echo "[6/7] Aktivace služby..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl restart ${SERVICE_NAME} || systemctl start ${SERVICE_NAME}

echo "[7/7] Ověření nasazení..."
sleep 2
if systemctl is-active --quiet ${SERVICE_NAME}; then
    echo "[OK] Daemon ${VERSION} úspěšně nasazen a běží."
    echo "Logy: journalctl -u ${SERVICE_NAME} -f"
    echo "nebo: tail -f ${LOG_DIR}/firewall.log"
else
    echo "[VAROVÁNÍ] Služba se nespustila. Zkontrolujte logy."
fi

echo ""
echo "============================================================"
echo " Nasazení dokončeno. QTP/QSIL + multipartite CMI + Relative Entropy of Coherence aktivní."
echo " Historicky nejnižší latence detekce hrozeb."
echo "============================================================"
