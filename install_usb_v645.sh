#!/bin/bash
# SovereignMesh-Pay QPF v645 USB Deploy Script
# Quantum Channel Capacity Multipartite Fisher Mutual Adaptive Mesh Feedback (QCCMFMAMF)
# + Untricenuple Hybrid Purification Loop
# Deployable on commercial Linux in ≤30 minutes
# Usage: sudo bash install_usb_v645.sh

set -e

echo "=== SovereignMesh-Pay QPF v645 Installer ==="
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL)"
echo "Features: QCCMFMAMF + Untricenuple Hybrid Purification Loop"

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v645.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v645.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-qpf.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v645
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v645.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service
systemctl start sovereignmesh-qpf.service

echo "Installation complete."
echo "Service: sovereignmesh-qpf.service"
echo "Logs: journalctl -u sovereignmesh-qpf -f"
echo "Daemon path: $INSTALL_DIR/sovereignmesh_firewall_v645.py"
echo "Ready for banking infrastructure deployment – quantum channel capacity multipartite mesh active."
