#!/bin/bash
# SovereignMesh-Pay QPF v600 USB / Offline Linux Installer
# Deployment time: ≤ 30 minutes on commercial hardware
# Requires: Python 3.8+, standard Linux utilities

set -e
echo "=== SovereignMesh-Pay QPF v600 USB Installer ==="
echo "Quantum Mutual Information Adaptive Mesh Feedback (QMIAMF)"
echo "+ Petz–Rényi Hybrid Recovery Purification Loop (PRHRPL)"
echo ""

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v600.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v600.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-qpf.service << 'SERVICE'
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v600
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v600.py
Restart=on-failure
User=root

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service
echo ""
echo "Installation complete."
echo "Start with: systemctl start sovereignmesh-qpf"
echo "Status: systemctl status sovereignmesh-qpf"
echo "Daemon location: $INSTALL_DIR/sovereignmesh_firewall_v600.py"
echo "Official protocol: SovereignMesh_Pay_QPF_v600_Uredni_Protokol_QTP_QSIL.pdf"
echo "=== Ready for banking infrastructure deployment ==="
