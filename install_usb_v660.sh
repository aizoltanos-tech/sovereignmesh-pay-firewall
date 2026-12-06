#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v660
# Installs low-latency predictive firewall on commercial Linux (Ubuntu/Debian/CentOS)
# Target: under 30 minutes from USB stick
# Requires: root, Python 3.8+

set -e
echo "=== SovereignMesh-Pay Firewall v660 USB Installer ==="
echo "QMIMCCAMF + Tricenuple+++ Hybrid Purification Loop"
echo "Official protocol: SovereignMesh_Pay_QPF_v660_Uredni_Protokol_QTP_QSIL.pdf"

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v660.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v660.py"

# Create systemd service
cat > /etc/systemd/system/sovereignmesh-firewall.service << 'EOF'
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v660
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall_v660.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall.service
systemctl start sovereignmesh-firewall.service

echo "Installation complete. Firewall running as systemd service."
echo "Check status: systemctl status sovereignmesh-firewall"
echo "Logs: journalctl -u sovereignmesh-firewall -f"
echo "USB deploy time: typically 5-15 minutes on modern hardware."
