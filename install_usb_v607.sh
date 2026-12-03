#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v607
# Quantum Channel Capacity Discord Hybrid Adaptive Mesh Feedback (QCCDHAMF) + Holevo–Rényi Petz Recovery Purification Loop (HRPRPL)
# Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL) – deploy in ≤ 30 minutes from USB

set -e

VERSION="v607"
INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall"
LOG_DIR="/var/log"

echo "=========================================="
echo " SovereignMesh-Pay Firewall Deploy $VERSION"
echo " QCCDHAMF + HRPRPL – Ultra-Low Latency Threat Detection (Entanglement-Enriched)"
echo "=========================================="

if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

echo "[1/6] Vytváření adresářů..."
mkdir -p "$INSTALL_DIR"
mkdir -p "$LOG_DIR"

echo "[2/6] Kopírování daemonu..."
cp sovereignmesh_firewall_v607.py "$INSTALL_DIR/sovereignmesh_firewall.py"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

echo "[3/6] Instalace závislostí (minimální)..."
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip >/dev/null 2>&1 || true
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-pip >/dev/null 2>&1 || true
elif command -v yum >/dev/null; then
  yum install -y python3 python3-pip >/dev/null 2>&1 || true
fi

echo "[4/6] Vytváření systemd služby..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall $VERSION
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall.py
Restart=always
RestartSec=2
User=root
StandardOutput=append:/var/log/sovereignmesh-firewall.log
StandardError=append:/var/log/sovereignmesh-firewall.log

[Install]
WantedBy=multi-user.target
EOF

echo "[5/6] Aktivace služby..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "[6/6] Ověření..."
sleep 2
systemctl status ${SERVICE_NAME} --no-pager || true

echo ""
echo "=========================================="
echo " NASADENÍ DOKONČENO – $VERSION"
echo " Log: /var/log/sovereignmesh-firewall.log"
echo " Služba: systemctl status $SERVICE_NAME"
echo " Odhadovaná doba nasazení: < 15 minut"
echo "=========================================="
