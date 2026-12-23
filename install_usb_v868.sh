#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v868
# Fast deployment of QPF daemon on commercial Linux hardware (< 30 min)
# Supports Ubuntu, Debian, CentOS, RHEL, etc.

set -e

echo "=== SovereignMesh-Pay QPF v868 USB Installer ==="
echo "Multipartite Quantum Relative Entropy of Coherence Conditional Mutual Information Adaptive Mesh Feedback (MQRECCMIAMF)"
echo "Target: Global banking & payment infrastructure – low-latency threat detection"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v868.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v868.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-firewall.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v868 (MQRECCMIAMF + QSIL)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v868.py
Restart=always
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall.service
systemctl start sovereignmesh-firewall.service

echo "Installation complete."
echo "Daemon running as sovereignmesh-firewall.service"
echo "Logs: journalctl -u sovereignmesh-firewall -f"
echo "Status: systemctl status sovereignmesh-firewall"
echo "Deployment time on commercial hardware: typically under 5 minutes after USB mount."
