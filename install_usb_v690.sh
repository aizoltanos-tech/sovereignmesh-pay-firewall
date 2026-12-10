#!/bin/bash
# SovereignMesh-Pay QPF v690 USB Installer
# Multipartite Quantum Discord Relative Entropy of Coherence Adaptive Mesh Feedback (MQDRECAMF)
# + Rényi–Holevo–Petz–Mutual–Discord–Coherence Sextuple Hybrid Purification Loop
# Deployment on commercial Linux hardware in under 30 minutes

set -e

echo "=== SovereignMesh-Pay QPF v690 USB Deploy ==="
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL compatible)"

# Detect USB or current dir
INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"

# Copy daemon
cp "$(dirname "$0")/sovereignmesh_firewall_v690.py" "$INSTALL_DIR/" || cp sovereignmesh_firewall_v690.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v690.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-qpf-v690.service << SERVICEEOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v690
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v690.py
Restart=always
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
SERVICEEOF

systemctl daemon-reload
systemctl enable sovereignmesh-qpf-v690.service
systemctl start sovereignmesh-qpf-v690.service

echo "Installation complete. Daemon running as sovereignmesh-qpf-v690.service"
echo "Logs: journalctl -u sovereignmesh-qpf-v690 -f"
echo "Status: systemctl status sovereignmesh-qpf-v690"
echo "=== Ready for banking infrastructure deployment ==="
