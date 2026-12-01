#!/bin/bash
# SovereignMesh-Pay Firewall - USB Deploy Script
# Spustitelne do 30 minut na libovolnem Linux systemu

set -e
echo "=== SovereignMesh-Pay Firewall USB Installer ==="

if ! command -v python3 &> /dev/null; then
    sudo apt update && sudo apt install -y python3 python3-pip python3-venv || true
fi

python3 -m venv /opt/sovereignmesh
source /opt/sovereignmesh/bin/activate
pip install -r requirements.txt

sudo cp sovereignmesh_firewall.py /opt/sovereignmesh/
sudo chmod +x /opt/sovereignmesh/sovereignmesh_firewall.py

sudo tee /etc/systemd/system/sovereignmesh-firewall.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Predictive Firewall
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
sudo systemctl start sovereignmesh-firewall

echo "=== Instalace dokoncena ==="
