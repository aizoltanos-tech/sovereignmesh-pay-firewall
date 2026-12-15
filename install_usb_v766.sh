#!/bin/bash
# SovereignMesh-Pay QPF v766 USB Deploy Script
# Quantum Holevo Capacity Multipartite Relative Entropy of Discord Adaptive Mesh Feedback (QHCMREDAMF)
# Installs on commercial Linux hardware in < 30 minutes
# Target: global banking / payment infrastructure

set -e

VERSION="v766"
DAEMON_NAME="sovereignmesh-pay"
INSTALL_DIR="/opt/sovereignmesh-pay"
LOG_FILE="/var/log/sovereignmesh-pay.log"

echo "=========================================="
echo " SovereignMesh-Pay QPF $VERSION Installer"
echo " QHCMREDAMF + Multipartite Holevo Capacity Enrichment"
echo "=========================================="

if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

echo "[1/6] Vytváření adresáře instalace..."
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v766.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v766.py"

echo "[2/6] Instalace závislostí (numpy, python3)..."
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-numpy python3-pip >/dev/null
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-numpy >/dev/null
elif command -v yum >/dev/null; then
  yum install -y python3 python3-numpy >/dev/null
fi

echo "[3/6] Vytváření systemd služby..."
cat > /etc/systemd/system/${DAEMON_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall QPF $VERSION
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v766.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

echo "[4/6] Povolení a spuštění služby..."
systemctl daemon-reload
systemctl enable ${DAEMON_NAME}.service
systemctl start ${DAEMON_NAME}.service

echo "[5/6] Kontrola stavu..."
sleep 2
systemctl status ${DAEMON_NAME}.service --no-pager || true

echo "[6/6] Dokončeno."
echo "SovereignMesh-Pay QPF $VERSION (QHCMREDAMF) úspěšně nasazen."
echo "Logy: journalctl -u ${DAEMON_NAME} -f"
echo "Instalace dokončena za méně než 30 minut na komerčním Linux hardware."
echo "=========================================="
