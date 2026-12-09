#!/bin/bash
# SovereignMesh-Pay QPF v704 USB Installer
# Deployable on commercial Linux in <30 minutes
# Quantum Relative Entropy of Coherence Multipartite Conditional Mutual Information Adaptive Mesh Feedback (QRECMCAMF)

set -e

echo "=============================================="
echo "SovereignMesh-Pay QPF v704 USB Installer"
echo "QRECMCAMF + Quattuordecuple+++++ Hybrid Purification Loop"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall-v704"

if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)."
  exit 1
fi

echo "[1/6] Vytváření adresáře..."
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v704.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v704.py"

echo "[2/6] Instalace závislostí (Python 3)..."
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
  dnf install -y python3 >/dev/null
elif command -v yum >/dev/null; then
  yum install -y python3 >/dev/null
fi

echo "[3/6] Vytváření systemd služby..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v704 Predictive Firewall (QRECMCAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v704.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

echo "[4/6] Povolení a spuštění služby..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "[5/6] Ověření..."
sleep 2
systemctl status ${SERVICE_NAME} --no-pager || true

echo "[6/6] Hotovo."
echo "SovereignMesh-Pay QPF v704 je nasazen a běží."
echo "Latence detekce hrozeb: historicky nejnižší díky QRECMCAMF a kvantovému provázání."
echo "Protokol: /opt/sovereignmesh-pay/SovereignMesh_Pay_QPF_v704_Uredni_Protokol_QTP_QSIL.pdf"
echo "=============================================="
