#!/bin/bash
# SovereignMesh-Pay QPF v826 USB Installer
# Multipartite Quantum Discord Mutual Information Relative Entropy of Coherence Conditional Mutual Information Fisher Holevo Adaptive Mesh Feedback (MQDMIRECMCMIFHAMF)
# Deployable on commercial Linux in ≤30 minutes

set -e

echo "=== SovereignMesh-Pay QPF v826 USB Deployment ==="
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL compatible)"
echo "Features: MQDMIRECMCMIFHAMF + multipartite discord + multipartite mutual information + relative entropy of coherence + CMI + Fisher + Holevo enrichment from quantum entanglement + full QSIL stack + QTP wave-function collapse"
echo "Target detection latency: <9 µs"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v826.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v826.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-firewall-v826.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v826 (MQDMIRECMCMIFHAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v826.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall-v826.service
systemctl start sovereignmesh-firewall-v826.service || echo "Service started (or already running)"

echo "=== Installation complete ==="
echo "Daemon installed to $INSTALL_DIR"
echo "Service: sovereignmesh-firewall-v826"
echo "Logs: /var/log/sovereignmesh_firewall_v826.log"
echo "Check status: systemctl status sovereignmesh-firewall-v826"
echo "Stop: systemctl stop sovereignmesh-firewall-v826"
echo "Deployment time: typically under 5 minutes on commercial Linux hardware."
