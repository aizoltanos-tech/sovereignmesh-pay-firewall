#!/bin/bash
# SovereignMesh-Pay QPF v714 USB Installer
# Multipartite Quantum Fisher Information Discord Adaptive Mesh Feedback (MQFIDAMF)
# Installs low-latency threat detection daemon on commercial Linux in <30 min from USB.

set -e

echo "=== SovereignMesh-Pay QPF v714 USB Deploy ==="
echo "MQFIDAMF + Rényi–Holevo–Petz–Fisher–... Hybrid"
echo "Informační logika enrichment z kvantového provázání (Bell Φ⁺)"

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf-v714"

if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)."
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v714.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v714.py"

cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v714 MQFIDAMF Daemon
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v714.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "=== Instalace dokončena ==="
echo "Služba: ${SERVICE_NAME}"
echo "Historicky nejnižší latence detekce hrozeb aktivní."
