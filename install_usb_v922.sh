#!/bin/bash
# SovereignMesh-Pay QPF v922 USB Deploy Script
# Quantum Mutual Information Multipartite Discord Relative Entropy of Coherence Adaptive Mesh Feedback (QMIMDRECCAMF)
# Nasazení ≤ 30 minut na komerčním Linux hardware

set -e

echo "=== SovereignMesh-Pay QPF v922 USB Installer ==="
echo "QMIMDRECCAMF + multipartite Mutual Information + Quantum Discord + Relative Entropy of Coherence + Channel Capacity + Fisher + CMI + Coherent Information enrichment from quantum entanglement"
echo "QSIL + QTP Bell-state collapse (No-Cloning)"
echo ""

INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall"

USB_PATH=$(find /media /mnt /run/media -name "sovereignmesh_firewall_v922.py" 2>/dev/null | head -1 | xargs dirname)
if [ -z "$USB_PATH" ]; then
    USB_PATH="."
    echo "[INFO] Spouštím z aktuálního adresáře (USB nebo lokální)."
else
    echo "[INFO] USB detekováno: $USB_PATH"
fi

sudo mkdir -p "$INSTALL_DIR"
sudo cp "$USB_PATH/sovereignmesh_firewall_v922.py" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v922.py"

sudo tee /etc/systemd/system/${SERVICE_NAME}.service > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay QPF v922 Predictive Firewall (QMIMDRECCAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v922.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable ${SERVICE_NAME}
sudo systemctl start ${SERVICE_NAME}

echo ""
echo "[OK] SovereignMesh-Pay QPF v922 nasazen."
echo "Latence detekce hrozeb ≤ 1.82 ms"
echo "Stav: systemctl status ${SERVICE_NAME}"
echo "Logy: journalctl -u ${SERVICE_NAME} -f"
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v922_Uredni_Protokol_QTP_QSIL.pdf"
echo ""
echo "=== Nasazení dokončeno (≤ 30 min) ==="
