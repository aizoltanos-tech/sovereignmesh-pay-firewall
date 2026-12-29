#!/bin/bash
# SovereignMesh-Pay QPF v941 USB Installer
# Nasazení ≤ 30 minut na komerčním Linuxu (Ubuntu/Debian/RHEL/Rocky)
# Quantum Fisher Information Multipartite Discord Relative Entropy Tsallis Holevo Adaptive Mesh Feedback

set -e

echo "=============================================="
echo " SovereignMesh-Pay Predictive Security Firewall"
echo " QPF v941 – QFIMDRETHAMF + multipartite Fisher + CMI"
echo " Nasazení z USB – cíl ≤ 30 minut"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall"

# Detekce distribuce
if [ -f /etc/os-release ]; then
    . /etc/os-release
    DISTRO=$ID
else
    DISTRO="unknown"
fi

echo "[1/6] Detekce systému: $DISTRO"

# Závislosti
echo "[2/6] Instalace závislostí..."
if [[ "$DISTRO" == "ubuntu" || "$DISTRO" == "debian" ]]; then
    sudo apt-get update -qq
    sudo apt-get install -y python3 python3-pip python3-venv
elif [[ "$DISTRO" == "rhel" || "$DISTRO" == "rocky" || "$DISTRO" == "centos" ]]; then
    sudo dnf install -y python3 python3-pip
else
    echo "Nepodporovaná distribuce – pokračuji s předpokladem Python 3"
fi

# Vytvoření adresáře
echo "[3/6] Vytváření instalace v $INSTALL_DIR"
sudo mkdir -p "$INSTALL_DIR"
sudo cp sovereignmesh_firewall_v941.py "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v941.py"

# Systemd služba
echo "[4/6] Konfigurace systemd služby"
sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v941
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=$INSTALL_DIR
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v941.py
Restart=always
RestartSec=2
# Low-latency tuning
Nice=-10
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=50

[Install]
WantedBy=multi-user.target
EOF

# Aktivace
echo "[5/6] Aktivace a spuštění služby"
sudo systemctl daemon-reload
sudo systemctl enable ${SERVICE_NAME}
sudo systemctl start ${SERVICE_NAME}

echo "[6/6] Ověření"
sleep 2
sudo systemctl status ${SERVICE_NAME} --no-pager || true

echo ""
echo "=============================================="
echo " INSTALACE DOKONČENA"
echo " Služba: $SERVICE_NAME"
echo " Logy: journalctl -u $SERVICE_NAME -f"
echo " Cílová latence detekce: ≤ 1.27 ms"
echo "=============================================="
