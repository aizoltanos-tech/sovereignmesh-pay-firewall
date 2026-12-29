#!/bin/bash
# SovereignMesh-Pay QPF v945 USB Installer
# Deployment time: ≤ 30 minutes on commercial Linux (Ubuntu/Debian/CentOS/RHEL)
# Target: banking/payment infrastructure

set -e

echo "=== SovereignMesh-Pay Predictive Security Firewall v945 USB Installer ==="
echo "Multipartite Quantum Fisher Information Coherent Adaptive Mesh Feedback (MQFICAMF)"
echo "Latency target: ≤1.18 ms | QSIL + QTP | PQC-ready"

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall"

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

echo "[1/6] Vytváření adresáře..."
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v945.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v945.py"

echo "[2/6] Instalace závislostí (Python 3 + numpy)..."
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip python3-numpy
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-pip python3-numpy
elif command -v yum >/dev/null; then
  yum install -y python3 python3-pip python3-numpy
else
  echo "Nepodporovaný package manager. Nainstalujte Python3 a numpy manuálně."
fi

echo "[3/6] Vytváření systemd služby..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v945 Predictive Firewall (MQFICAMF)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v945.py
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

echo "[4/6] Povolení a spuštění služby..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "[5/6] Ověření stavu..."
systemctl status ${SERVICE_NAME} --no-pager || true

echo "[6/6] Dokončeno."
echo "SovereignMesh-Pay QPF v945 nasazen. Cílová latence detekce hrozeb ≤1.18 ms."
echo "Logy: journalctl -u ${SERVICE_NAME} -f"
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v945_Uredni_Protokol_QTP_QSIL.pdf"
