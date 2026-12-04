#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v615
# Quantum Fisher Information Multipartite Holevo Adaptive Mesh Feedback (QFIMHAMF)
# + Rényi–Holevo–Petz Triple Hybrid Purification Loop (RHPTHPL)
# Fast deploy < 30 min on commercial Linux

set -e
echo "=== SovereignMesh-Pay Firewall v615 USB Installer ==="
echo "QFIMHAMF + RHPTHPL | Informational Logic Stack | Target latency < 22 μs"

if [ "$EUID" -ne 0 ]; then
  echo "Run as root: sudo bash install_usb_v615.sh"
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v615.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v615.py"

# Systemd service
cat > /etc/systemd/system/sovereignmesh-firewall.service << 'SERVICE'
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v615
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall_v615.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable sovereignmesh-firewall.service
systemctl start sovereignmesh-firewall.service

echo "v615 deployed successfully to $INSTALL_DIR"
echo "Service status:"
systemctl status sovereignmesh-firewall.service --no-pager || true
echo "Logs: journalctl -u sovereignmesh-firewall -f"
