#!/bin/bash
# SovereignMesh-Pay QPF v809 USB Installer
# Multipartite Quantum Fisher Information Conditional Mutual Information Relative Entropy of Coherence Adaptive Mesh Feedback (MQFICMIRECAMF)
# Nasazení na komerční Linux hardware za < 30 minut

set -e

echo "=== SovereignMesh-Pay QPF v809 USB Deploy ==="
echo "MQFICMIRECAMF + multipartite Fisher + multipartite CMI enrichment"

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf"

mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v809.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v809.py"

# systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v809 Predictive Firewall (MQFICMIRECAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v809.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "Instalace dokončena. Služba ${SERVICE_NAME} běží."
echo "Cílová latence detekce: < 30 µs"
echo "Úřední protokol: SovereignMesh_Pay_QPF_v809_Uredni_Protokol_QTP_QSIL.pdf"
echo "Doporučené pokračování: v810 Quantum Holevo Capacity Multipartite Fisher Conditional Mutual Information Adaptive Mesh Feedback (QHCMFICMIAMF)"
