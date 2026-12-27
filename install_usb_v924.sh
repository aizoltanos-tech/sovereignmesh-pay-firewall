#!/bin/bash
# SovereignMesh-Pay QPF v924 USB Deploy Script
# Multipartite Quantum Channel Capacity Mutual Information Discord Relative Entropy of Coherence Adaptive Mesh Feedback (MQCCMIDRECCAMF)
# Nasazení ≤ 30 minut na komerčním Linux hardware

set -e

echo "=== SovereignMesh-Pay QPF v924 USB Installer ==="
echo "MQCCMIDRECCAMF + multipartite Channel Capacity + Mutual Information + Quantum Discord + Relative Entropy of Coherence + Fisher + CMI + Coherent Information + Holevo capacity adaptive feedback + multipartite coherent information purification loop enrichment from quantum entanglement"
echo "QSIL + QTP Bell-state collapse (No-Cloning)"
echo ""

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall"

# Detekce USB mount
USB_PATH=$(find /media /mnt /run/media -name "sovereignmesh_firewall_v924.py" 2>/dev/null | head -1 | xargs dirname)
if [ -z "$USB_PATH" ]; then
    USB_PATH="."
    echo "[INFO] Spouštím z aktuálního adresáře (USB nebo lokální)."
else
    echo "[INFO] USB detekováno: $USB_PATH"
fi

sudo mkdir -p "$INSTALL_DIR"
sudo cp "$USB_PATH/sovereignmesh_firewall_v924.py" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v924.py"

# Systemd service
sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null << 'SERVICE_EOF'
[Unit]
Description=SovereignMesh-Pay QPF v924 Predictive Firewall (MQCCMIDRECCAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v924.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
SERVICE_EOF

sudo systemctl daemon-reload
sudo systemctl enable ${SERVICE_NAME}
sudo systemctl start ${SERVICE_NAME}

echo ""
echo "[OK] SovereignMesh-Pay QPF v924 nainstalován a spuštěn."
echo "Kontrola stavu: sudo systemctl status $SERVICE_NAME"
echo "Logy: journalctl -u $SERVICE_NAME -f"
echo "Nasazení dokončeno v rámci 30 minut na komerčním Linuxu."
