#!/bin/bash
# SovereignMesh-Pay QPF v986 USB Installer
# Quantum Channel Capacity Multipartite Mutual Information Holevo Capacity Tsallis Relative Entropy of Coherence Adaptive Mesh Feedback (QCCMMIMHCTRECAMF)
# Nasazení ≤ 30 min na komerčním Linux hardware

set -e

echo "=== SovereignMesh-Pay QPF v986 USB Installer ==="
echo "QCCMMIMHCTRECAMF + multipartite channel capacity + mutual information enrichment from quantum entanglement"

INSTALL_DIR="/opt/sovereignmesh"
DAEMON="sovereignmesh_firewall_v986.py"

if [ ! -f "$DAEMON" ]; then
    echo "Chyba: $DAEMON nenalezen v aktuálním adresáři"
    exit 1
fi

sudo mkdir -p "$INSTALL_DIR"
sudo cp "$DAEMON" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
sudo tee /etc/systemd/system/sovereignmesh-qpf.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v986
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

echo "Instalace dokončena. Daemon běží. Latence detekce cílená ≤ 0.42 ms"
echo "Stav: systemctl status sovereignmesh-qpf"
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v986_Uredni_Protokol_QTP_QSIL.pdf"
