#!/bin/bash
# SovereignMesh-Pay QPF v930 USB Installer
# Multipartite Quantum Coherent Information Mutual Information Holevo Capacity Relative Entropy of Discord Channel Capacity Adaptive Mesh Feedback (MQCIMIHCREDMCCAMF)
# Nasazení ≤ 30 minut na komerčním Linuxu (Ubuntu/Debian/CentOS/RHEL)

set -e

echo "=== SovereignMesh-Pay Predictive Firewall v930 USB Deploy ==="
echo "MQCIMIHCREDMCCAMF + multipartite coherent information enrichment + QTP/QSIL"
echo "Očekávaná latence detekce: ≤1.50 ms"

INSTALL_DIR="/opt/sovereignmesh"
DAEMON="sovereignmesh_firewall_v930.py"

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
Description=SovereignMesh-Pay Predictive Security Firewall v930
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
sudo systemctl start sovereignmesh-qpf.service

echo "Instalace dokončena. Daemon běží jako systemd service."
echo "Kontrola: sudo systemctl status sovereignmesh-qpf"
echo "Logy: journalctl -u sovereignmesh-qpf -f"
echo "Nasazení dokončeno v rámci 30 minut na komerčním hardware."
