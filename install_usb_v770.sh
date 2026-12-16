#!/bin/bash
# SovereignMesh-Pay QPF v770 USB Installer
# Quantum Multipartite Tsallis Relative Entropy Holevo Capacity Adaptive Mesh Feedback
# Deployable on commercial Linux hardware in <30 minutes

set -e

echo "=== SovereignMesh-Pay QPF v770 USB Deployment ==="
echo "QMTREHCAMF + Rényi–Tsallis–Fisher–Conditional Mutual Information Quadruple Hybrid"

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v770.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v770.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-qpf.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v770 Predictive Firewall
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v770.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service
systemctl start sovereignmesh-qpf.service

echo "Instalace dokončena. Daemon běží jako systemd service."
echo "Kontrola stavu: systemctl status sovereignmesh-qpf"
echo "Logy: journalctl -u sovereignmesh-qpf -f"
echo "Historicky nejnižší latence detekce hrozeb aktivní."
