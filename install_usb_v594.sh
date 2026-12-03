#!/bin/bash
# SovereignMesh-Pay QPF v594 USB Installer
# Deployable on commercial Linux in ≤ 30 minutes
# Includes Quantum Discord Adaptive Mesh Feedback (QDAMF) + Relative Entropy Coherence Purification Loop (RECPL)

set -e
echo "=== SovereignMesh-Pay QPF v594 USB Deploy ==="
echo "Instalace na komerční Linux hardware"
if [ "$EUID" -ne 0 ]; then echo "Spuštěte jako root (sudo)."; exit 1; fi
INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v594.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v594.py"
if command -v apt-get >/dev/null; then apt-get update -qq; apt-get install -y python3 python3-pip; elif command -v dnf >/dev/null; then dnf install -y python3 python3-pip; elif command -v yum >/dev/null; then yum install -y python3 python3-pip; fi
cat > /etc/systemd/system/sovereignmesh-firewall.service << 'EOF'
[Unit]
Description=SovereignMesh-Pay QPF v594 Predictive Firewall (QDAMF + RECPL)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall_v594.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload
systemctl enable sovereignmesh-firewall.service
systemctl start sovereignmesh-firewall.service
echo "Instalace dokončena. USB deploy hotovo do 30 minut. Mesh připraven s QDAMF + RECPL."
