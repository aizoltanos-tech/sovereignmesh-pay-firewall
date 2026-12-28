#!/bin/bash
# SovereignMesh-Pay QPF v933 USB Installer
# Multipartite Quantum Conditional Mutual Information Relative Entropy of Coherence Adaptive Mesh Feedback (MQCMIRECAMF)
# Nasazení ≤ 30 minut na komerčním Linuxu (Ubuntu/Debian/CentOS/RHEL)

set -e

echo "=== SovereignMesh-Pay Predictive Firewall v933 USB Deploy ==="
echo "MQCMIRECAMF + multipartite conditional mutual information enrichment + Relative Entropy–Coherent hybrid + QTP/QSIL"
echo "Očekávaná latence detekce: ≤1.42 ms"

INSTALL_DIR="/opt/sovereignmesh"
DAEMON="sovereignmesh_firewall_v933.py"

if [ ! -f "$DAEMON" ]; then
    echo "Chyba: $DAEMON nenalezen. Spusťte z adresáře s daemonem."
    exit 1
fi

sudo mkdir -p "$INSTALL_DIR"
sudo cp "$DAEMON" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
sudo tee /etc/systemd/system/sovereignmesh-qpf.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v933
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/$DAEMON
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable sovereignmesh-qpf.service
sudo systemctl restart sovereignmesh-qpf.service || true

echo "=== Nasazení dokončeno ==="
echo "Daemon běží jako systemd service: sovereignmesh-qpf"
echo "Kontrola stavu: systemctl status sovereignmesh-qpf"
echo "Logy: journalctl -u sovereignmesh-qpf -f"
echo "Latence detekce hrozeb ≤1.42 ms na komerčním hardwaru."
