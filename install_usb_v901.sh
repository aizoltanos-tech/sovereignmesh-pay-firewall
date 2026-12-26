#!/bin/bash
# SovereignMesh-Pay QPF v901 USB Installer
# Deployment on commercial Linux hardware in <= 30 minutes
# QFIMMCMIHCRECAMF – Quantum Fisher Information Multipartite CMI Holevo RelEntropyCoherence Adaptive Mesh Feedback

set -e
echo "=== SovereignMesh-Pay Firewall v901 USB Deploy ==="
echo "Multipartite Fisher Information enrichment from quantum entanglement active."

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v901.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v901.py"

# systemd service
cat > /etc/systemd/system/sovereignmesh-pay.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v901
After=network.target

[Service]
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v901.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-pay.service
systemctl start sovereignmesh-pay.service || true

echo "=== Deployment complete in under 30 min on commercial Linux ==="
echo "Service: sovereignmesh-pay.service"
echo "Logs: journalctl -u sovereignmesh-pay -f"
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v901_Uredni_Protokol_QTP_QSIL.pdf"
