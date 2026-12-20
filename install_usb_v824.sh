#!/bin/bash
# SovereignMesh-Pay QPF v824 USB Installer
# Multipartite Quantum Relative Entropy of Coherence Conditional Mutual Information Fisher Holevo Adaptive Mesh Feedback (MQRECMCMIFHAMF)
# Deployable on commercial Linux in ≤30 minutes

set -e

echo "=== SovereignMesh-Pay QPF v824 USB Deployment ==="
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL compatible)"
echo "Features: MQRECMCMIFHAMF + multipartite relative entropy of coherence + CMI + Fisher + Holevo enrichment from quantum entanglement + full QSIL stack"
echo "Target detection latency: <12 µs"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v824.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v824.py"

cat > /etc/systemd/system/sovereignmesh-firewall-v824.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v824 (MQRECMCMIFHAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v824.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall-v824.service
systemctl start sovereignmesh-firewall-v824.service

echo "Installation complete."
echo "Status: systemctl status sovereignmesh-firewall-v824"
echo "Logs: journalctl -u sovereignmesh-firewall-v824 -f"
echo "Official protocol: SovereignMesh_Pay_QPF_v824_Uredni_Protokol_QTP_QSIL.pdf"
echo "Deployment time on commercial hardware: ≤30 minutes from USB."
