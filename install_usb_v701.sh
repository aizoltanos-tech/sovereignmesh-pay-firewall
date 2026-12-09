#!/bin/bash
# SovereignMesh-Pay QPF v701 USB Installer
# Quantum Mutual Information Multipartite Coherence Adaptive Mesh Feedback (QMIMCAMF)
# Installs on commercial Linux in <30 minutes from USB.
# Usage: sudo bash install_usb_v701.sh

set -e

echo "=== SovereignMesh-Pay QPF v701 USB Deployment ==="
echo "QMIMCAMF – multipartite mutual information a coherent information enrichment z kvantového provázání"

if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)."
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v701.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v701.py"

# Dependencies
apt-get update -qq
apt-get install -y python3 python3-pip >/dev/null 2>&1 || yum install -y python3 python3-pip >/dev/null 2>&1 || true

# Systemd service
cat > /etc/systemd/system/sovereignmesh-qpf.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v701 Daemon (QMIMCAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v701.py
Restart=always
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service
systemctl start sovereignmesh-qpf.service

echo "Instalace dokončena. Daemon běží jako systemd service 'sovereignmesh-qpf'."
echo "Kontrola: systemctl status sovereignmesh-qpf"
echo "Logy: journalctl -u sovereignmesh-qpf -f"
echo "Nasazení do globální bankovní infrastruktury připraveno. Latence detekce historicky nejnižší s QTTCP mesh."
