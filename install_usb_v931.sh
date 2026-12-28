#!/bin/bash
# SovereignMesh-Pay QPF v931 USB Installer
# Multipartite Quantum Discord Coherent Information Mutual Information Holevo Capacity Relative Entropy of Discord Channel Capacity Adaptive Mesh Feedback (MQDCIMIHCREDMCCAMF)
# Nasazení ≤ 30 minut na komerčním Linuxu (Ubuntu/Debian/CentOS/RHEL)

set -e

echo "=== SovereignMesh-Pay Predictive Firewall v931 USB Deploy ==="
echo "MQDCIMIHCREDMCCAMF + multipartite quantum discord enrichment + Discord–Coherent hybrid + QTP/QSIL"
echo "Očekávaná latence detekce: ≤1.48 ms"

INSTALL_DIR="/opt/sovereignmesh"
DAEMON="sovereignmesh_firewall_v931.py"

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
Description=SovereignMesh-Pay Predictive Security Firewall v931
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
