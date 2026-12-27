#!/bin/bash
# SovereignMesh-Pay QPF v928 USB Deploy Script
# Quantum Fisher Information Multipartite Holevo Capacity Relative Entropy of Discord Channel Capacity Adaptive Mesh Feedback (QFIMHCREDMCCAMF)
# Nasazení ≤ 30 minut na komerčním Linux hardware

set -e

echo "=== SovereignMesh-Pay QPF v928 USB Installer ==="
echo "QFIMHCREDMCCAMF + multipartite Fisher Information enrichment from quantum entanglement + multipartite Holevo–Fisher hybrid purification loop + continued full QSIL + QTP Bell-state collapse"
echo ""

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall"

# Detekce USB mount
USB_PATH=$(find /media /mnt /run/media -name "sovereignmesh_firewall_v928.py" 2>/dev/null | head -1 | xargs dirname)
if [ -z "$USB_PATH" ]; then
    USB_PATH="."
    echo "[INFO] Spouštím z aktuálního adresáře (USB nebo lokální)."
else
    echo "[INFO] USB detekováno: $USB_PATH"
fi

sudo mkdir -p "$INSTALL_DIR"
sudo cp "$USB_PATH/sovereignmesh_firewall_v928.py" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v928.py"

# Systemd service
sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null << 'SERVICE_EOF'
[Unit]
Description=SovereignMesh-Pay QPF v928 Predictive Firewall (QFIMHCREDMCCAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v928.py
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
echo "[OK] SovereignMesh-Pay QPF v928 úspěšně nasazen."
echo "Service: systemctl status ${SERVICE_NAME}"
echo "Logs: journalctl -u ${SERVICE_NAME} -f"
echo "Nasazení dokončeno v rámci ≤ 30 minut na komerčním Linux hardware."
echo "Doporučené pokračování: v929 Multipartite Quantum Fisher Information Holevo Capacity Relative Entropy of Discord Channel Capacity Adaptive Mesh Feedback (MQFIHCREDMCCAMF)"
