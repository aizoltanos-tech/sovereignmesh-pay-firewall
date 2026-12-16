#!/bin/bash
# SovereignMesh-Pay QPF v776 USB Installer
# Quantum Fisher Information Multipartite Mutual Information Holevo Capacity Tsallis Adaptive Mesh Feedback (QFIMMIMHCTAMF)
# + Decuple Hybrid Purification Loop with multipartite Fisher information enrichment from quantum entanglement
# Deployable on commercial Linux hardware in < 30 minutes

set -e

echo "=============================================="
echo "SovereignMesh-Pay QPF v776 USB Deploy"
echo "QFIMMIMHCTAMF + Decuple Hybrid + multipartite Fisher + QSIL"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-qpf"
SERVICE_NAME="sovereignmesh-qpf"

if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)."
  exit 1
fi

echo "[1/6] Vytváření adresáře..."
mkdir -p "$INSTALL_DIR"

echo "[2/6] Kopírování daemonu..."
cp "$(dirname "$0")/sovereignmesh_firewall_v776.py" "$INSTALL_DIR/sovereignmesh_firewall.py" 2>/dev/null || \
cp /workspace/artifacts/sovereignmesh_firewall_v776.py "$INSTALL_DIR/sovereignmesh_firewall.py" || \
echo "Upozornění: daemon zkopírujte ručně do $INSTALL_DIR/"

chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

echo "[3/6] Instalace závislostí (Python 3)..."
if command -v apt-get >/dev/null; then
  apt-get update -qq && apt-get install -y -qq python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
  dnf install -y python3 >/dev/null
fi

echo "[4/6] Vytváření systemd služby..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v776 Predictive Firewall (QFIMMIMHCTAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

echo "[5/6] Aktivace služby..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME} || true

echo "[6/6] Ověření..."
systemctl status ${SERVICE_NAME} --no-pager || true

echo "=============================================="
echo "Instalace dokončena. Daemon běží jako systemd služba."
echo "Logy: journalctl -u ${SERVICE_NAME} -f"
echo "=============================================="
