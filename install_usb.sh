#!/bin/bash
# SovereignMesh-Pay Firewall QPF v574 - USB Deploy Script
# Spustitelne do 30 minut na libovolnem modernim Linux systemu

set -e
echo "=== SovereignMesh-Pay QPF v574 Firewall USB Installer ==="
echo "QTP Quantum Telemetry Protocol + QSIL aktivni"

if ! command -v python3 &> /dev/null; then
    if command -v apt &> /dev/null; then
        sudo apt update && sudo apt install -y python3 python3-pip python3-venv || true
    fi
fi

sudo mkdir -p /opt/sovereignmesh
python3 -m venv /opt/sovereignmesh
source /opt/sovereignmesh/bin/activate
pip install numpy || true

sudo cp sovereignmesh_firewall.py /opt/sovereignmesh/
sudo chmod +x /opt/sovereignmesh/sovereignmesh_firewall.py

sudo tee /etc/systemd/system/sovereignmesh-firewall.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Predictive Firewall QPF v574 (QTP+QSIL)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=/opt/sovereignmesh
ExecStart=/opt/sovereignmesh/bin/python /opt/sovereignmesh/sovereignmesh_firewall.py
Restart=always

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable sovereignmesh-firewall
sudo systemctl restart sovereignmesh-firewall

echo "=== Instalace QPF v574 dokoncena ==="
