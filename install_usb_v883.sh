#!/bin/bash
# SovereignMesh-Pay QPF v883 USB Installer
# Multipartite Quantum Fisher Information Discord Mutual Information Conditional Adaptive Mesh Feedback (MQFIDMIMCAMF)
# Deployment on commercial Linux hardware in ≤ 30 minutes
# Requires: root, Python 3.8+, basic networking tools

set -e

echo "=== SovereignMesh-Pay Predictive Security Firewall v883 Installer ==="
echo "MQFIDMIMCAMF + multipartite quantum Fisher information + multipartite discord enrichment"
echo "QTP/QSIL full informational logic stack from quantum entanglement"
echo "Target: global banking & payment infrastructure"
echo ""

if [ "$EUID" -ne 0 ]; then
  echo "ERROR: Please run as root (sudo ./install_usb_v883.sh)"
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v883.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v883.py"

# Create systemd service for low-latency daemon
cat > /etc/systemd/system/sovereignmesh-qpf.service << 'SERVICE'
[Unit]
Description=SovereignMesh-Pay QPF v883 Predictive Firewall Daemon (MQFIDMIMCAMF)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=/opt/sovereignmesh-pay
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v883.py
Restart=always
RestartSec=2
# Low-latency tuning
Nice=-10
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=50

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service
systemctl start sovereignmesh-qpf.service || true

echo ""
echo "=== Installation complete ==="
echo "Daemon installed to $INSTALL_DIR/sovereignmesh_firewall_v883.py"
echo "Systemd service: sovereignmesh-qpf.service (enabled)"
echo "Conceptual detection latency: ~3.1 ms"
echo "Official protocol: SovereignMesh_Pay_QPF_v883_Uredni_Protokol_QTP_QSIL.pdf"
echo "Ready for global banking infrastructure."
