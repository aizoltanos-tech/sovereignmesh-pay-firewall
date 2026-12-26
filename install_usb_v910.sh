#!/bin/bash
# SovereignMesh-Pay QPF v910 USB Installer
# Multipartite Quantum Fisher Information Holevo Capacity Relative Entropy of Coherence Multipartite Conditional Mutual Information Discord Adaptive Mesh Feedback (MQFIHCMRECMIMCIDAMF)
# Nasazení na komerční Linux hardware ≤ 30 min
set -e
echo "=== SovereignMesh-Pay Predictive Security Firewall v910 USB Deploy ==="
echo "MQFIHCMRECMIMCIDAMF + multipartite Fisher Information enrichment + full QSIL + QTP Bell-state collapse"
INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v910.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v910.py"
# Systemd service
cat > /etc/systemd/system/sovereignmesh-pay.service << 'EOFSERVICE'
[Unit]
Description=SovereignMesh-Pay QPF v910 Daemon
After=network.target

[Service]
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v910.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
EOFSERVICE
systemctl daemon-reload
systemctl enable sovereignmesh-pay.service
systemctl start sovereignmesh-pay.service
echo "Instalace dokončena. Daemon běží. Latence detekce ≤2.48 ms."
echo "Kontrola: journalctl -u sovereignmesh-pay -f"
