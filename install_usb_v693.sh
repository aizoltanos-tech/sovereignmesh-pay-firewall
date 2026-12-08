#!/bin/bash
# SovereignMesh-Pay QPF v693 USB Installer
# Quantum Relative Entropy of Coherence Multipartite Holevo Adaptive Mesh Feedback (QRECMHAMF)
# + Rényi–Holevo–Petz–Fisher–Coherent–Mutual–Discord–Relative–Conditional–Holevo–Multipartite Hybrid Purification Loop
# Deployment on commercial Linux hardware in ≤ 30 minutes

set -e

echo "=== SovereignMesh-Pay QPF v693 USB Deploy ==="
echo "QRECMHAMF + multipartite relative entropy of coherence + Holevo information enrichment"

# Check for root or sudo
if [ "$EUID" -ne 0 ]; then
  echo "Please run with sudo"
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"

# Copy daemon
cp sovereignmesh_firewall_v693.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v693.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-qpf.service << 'SERVICE'
[Unit]
Description=SovereignMesh-Pay QPF v693 Predictive Firewall
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v693.py
Restart=always
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service
systemctl start sovereignmesh-qpf.service

echo "Installation complete. Daemon running as systemd service."
echo "Check status: systemctl status sovereignmesh-qpf"
echo "Logs: journalctl -u sovereignmesh-qpf -f"
echo "QPF v693: QRECMHAMF aktivní – multipartite relative entropy of coherence + Holevo enrichment"
