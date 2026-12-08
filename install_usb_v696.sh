#!/bin/bash
# SovereignMesh-Pay QPF v696 USB Installer
# Deployable on commercial Linux in ≤30 minutes
# Multipartite Quantum Fisher Information Conditional Mutual Information Adaptive Mesh Feedback (MQFIMMCIAMF)

set -e
echo "=== SovereignMesh-Pay QPF v696 USB Deployment ==="
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL compatible)"

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v696.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v696.py"

# Create systemd service for low-latency daemon
cat > /etc/systemd/system/sovereignmesh-qpf.service << 'SERVICE'
[Unit]
Description=SovereignMesh-Pay QPF v696 Predictive Firewall (MQFIMMCIAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v696.py
Restart=always
RestartSec=2
User=root
Nice=-10

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service
systemctl start sovereignmesh-qpf.service

echo "Installation complete. Daemon active."
echo "Check status: systemctl status sovereignmesh-qpf"
echo "Logs: journalctl -u sovereignmesh-qpf -f"
echo "Official protocol: SovereignMesh_Pay_QPF_v696_Uredni_Protokol_QTP_QSIL.pdf"
echo "Deployment time on commercial hardware: < 30 min"
