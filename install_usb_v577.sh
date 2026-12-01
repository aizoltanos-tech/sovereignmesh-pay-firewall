#!/bin/bash
# SovereignMesh-Pay Firewall QPF v577 - USB Deploy Script
# Spustitelné do 30 minut na libovolném moderním Linux systému (Debian/Ubuntu/RHEL)
# Integrace QTP + QSIL Informační logika + Enhanced Multi-Horizon Predictive (horizon 11) + HoL Isolation

set -e
echo "=== SovereignMesh-Pay QPF v577 Firewall USB Installer ==="
echo "QTP Quantum Telemetry Protocol + QSIL-InfoLogic + Multi-Horizon 11 + HoL aktivní"

if ! command -v python3 &> /dev/null; then
    echo "Instaluji python3..."
    if command -v apt &> /dev/null; then
        sudo apt update && sudo apt install -y python3 python3-pip python3-venv || true
    elif command -v dnf &> /dev/null; then
        sudo dnf install -y python3 python3-pip || true
    fi
fi

sudo mkdir -p /opt/sovereignmesh
python3 -m venv /opt/sovereignmesh
source /opt/sovereignmesh/bin/activate
pip install --upgrade pip
pip install numpy || true

# Kopírování daemonu
sudo cp sovereignmesh_firewall_v577.py /opt/sovereignmesh/sovereignmesh_firewall.py 2>/dev/null || \
sudo cp sovereignmesh_firewall.py /opt/sovereignmesh/sovereignmesh_firewall.py
sudo chmod +x /opt/sovereignmesh/sovereignmesh_firewall.py

sudo tee /etc/systemd/system/sovereignmesh-firewall.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Predictive Firewall QPF v577 (QTP+QSIL-InfoLogic+Horizon11+HoL)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=/opt/sovereignmesh
ExecStart=/opt/sovereignmesh/bin/python /opt/sovereignmesh/sovereignmesh_firewall.py
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable sovereignmesh-firewall
sudo systemctl restart sovereignmesh-firewall

echo "=== Instalace QPF v577 dokončena ==="
echo "Status: sudo systemctl status sovereignmesh-firewall"
echo "Logy: journalctl -u sovereignmesh-firewall -f"
