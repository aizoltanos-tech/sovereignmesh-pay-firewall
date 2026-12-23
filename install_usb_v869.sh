#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v869
# Fast deployment of QPF daemon on commercial Linux hardware (< 30 min)
# Supports Ubuntu, Debian, CentOS, RHEL, etc.

set -e

echo "=== SovereignMesh-Pay QPF v869 USB Installer ==="
echo "Quantum Fisher Information Multipartite Relative Entropy of Coherence Adaptive Mesh Feedback (QFIMRECCAMF)"
echo "Target: Global banking & payment infrastructure – low-latency threat detection"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v869.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v869.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-firewall.service << 'SERVICEEOF'
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v869 (QFIMRECCAMF + QSIL)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall_v869.py
Restart=always
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
SERVICEEOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall.service
systemctl start sovereignmesh-firewall.service

echo "Installation complete."
echo "Daemon running as sovereignmesh-firewall.service"
echo "Logs: journalctl -u sovereignmesh-firewall -f"
echo "Status: systemctl status sovereignmesh-firewall"
echo "Deployment time on commercial hardware: typically under 5 minutes after USB mount."
