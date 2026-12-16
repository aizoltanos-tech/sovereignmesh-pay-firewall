#!/bin/bash
# SovereignMesh-Pay QPF v771 USB Installer
# Multipartite Quantum Tsallis Relative Entropy Holevo Capacity Adaptive Mesh Feedback (MQTREHCAMF)
# + Rényi–Tsallis–Fisher–Conditional Mutual Information–Holevo Quintuple Hybrid Purification Loop
# with multipartite Fisher information enrichment from quantum entanglement + full QSIL stack
# Deployable on commercial Linux hardware in <30 minutes

set -e

echo "=== SovereignMesh-Pay QPF v771 USB Deployment ==="
echo "MQTREHCAMF + Quintuple Hybrid Purification + multipartite Fisher + QSIL informational logic"

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v771.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v771.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-qpf.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v771 Predictive Firewall (MQTREHCAMF + QSIL)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v771.py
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
echo "Historicky nejnižší latence detekce hrozeb aktivní s multipartite Fisher enrichment."
