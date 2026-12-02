#!/bin/bash
# SovereignMesh-Pay QPF v593 USB Installer
# Deployable on commercial Linux in ≤ 30 minutes
# Includes Quantum Error Correction Adaptive Feedback (QECAF) + Entanglement Purification Mesh Logic (EPML)

set -e

echo "=== SovereignMesh-Pay QPF v593 USB Deploy ==="
echo "Instalace na komerční Linux hardware"
echo "Latence detekce hrozeb: historicky nejnižší (QECAF + EPML)"

if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)."
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v593.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v593.py"

if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-pip
elif command -v yum >/dev/null; then
  yum install -y python3 python3-pip
fi

cat > /etc/systemd/system/sovereignmesh-firewall.service << 'EOF'
[Unit]
Description=SovereignMesh-Pay QPF v593 Predictive Firewall (QECAF + EPML)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall_v593.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall.service
systemctl start sovereignmesh-firewall.service

echo "Instalace dokončena. USB deploy hotovo do 30 minut."
