#!/bin/bash
# SovereignMesh-Pay QPF v865 USB Installer
# Nasazení na komerční Linux hardware ≤ 30 minut
# QCMIMFIHCREDRAMF + Multipartite CMI/Fisher enrichment + QSIL + QTP

set -e
echo "[SovereignMesh-Pay] Instalace QPF v865..."
echo "Cílová latence detekce: < 2.5 µs (konceptuální)"

# Detekce systému
if [ -f /etc/os-release ]; then
    . /etc/os-release
    echo "OS: $PRETTY_NAME"
else
    echo "Varování: Nelze detekovat OS, pokračuji..."
fi

# Instalace závislostí (minimální)
if command -v apt-get >/dev/null; then
    sudo apt-get update -qq
    sudo apt-get install -y python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
    sudo dnf install -y python3 python3-pip >/dev/null
elif command -v yum >/dev/null; then
    sudo yum install -y python3 python3-pip >/dev/null
fi

# Kopírování daemona
INSTALL_DIR="/opt/sovereignmesh"
sudo mkdir -p "$INSTALL_DIR"
sudo cp "$(dirname "$0")/sovereignmesh_firewall_v865.py" "$INSTALL_DIR/" 2>/dev/null || \
    sudo cp sovereignmesh_firewall_v865.py "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v865.py"

# Systemd service
sudo tee /etc/systemd/system/sovereignmesh-qpf.service > /dev/null << 'SERVICE'
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v865
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall_v865.py
Restart=on-failure
RestartSec=5
User=root

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable sovereignmesh-qpf.service
sudo systemctl start sovereignmesh-qpf.service || true

echo "[OK] SovereignMesh-Pay QPF v865 nasazen."
echo "Status: sudo systemctl status sovereignmesh-qpf"
echo "Logy: journalctl -u sovereignmesh-qpf -f"
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v865_Uredni_Protokol_QTP_QSIL.pdf"
