#!/bin/bash
# SovereignMesh-Pay QPF v842 USB Installer
# Multipartite Quantum Fisher Information Conditional Mutual Information Channel Capacity Relative Entropy of Coherence Adaptive Mesh Feedback (MQFIMCMICC RECAMF)
# + Multipartite Holevo Capacity Enrichment from Quantum Entanglement
# Nasazení na komerční Linux hardware ≤ 30 minut

set -e

echo "=== SovereignMesh-Pay QPF v842 USB Deploy ==="
echo "MQFIMCMICC RECAMF + Multipartite Holevo Capacity + QSIL + QTP"

INSTALL_DIR="/opt/sovereignmesh"
DAEMON="sovereignmesh_firewall_v842.py"
SERVICE="sovereignmesh-qpf.service"

if [ ! -f "./$DAEMON" ]; then
    echo "Chyba: $DAEMON nenalezen v aktuálním adresáři. Zkopírujte z USB."
    exit 1
fi

sudo mkdir -p "$INSTALL_DIR"
sudo cp "./$DAEMON" "$INSTALL_DIR/"
sudo chmod +x "$INSTALL_DIR/$DAEMON"

# Systemd service
sudo tee /etc/systemd/system/$SERVICE > /dev/null <<EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v842 (MQFIMCMICC RECAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/$DAEMON
Restart=on-failure
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable $SERVICE
sudo systemctl start $SERVICE

echo "Nasazení dokončeno. Stav: $(sudo systemctl is-active $SERVICE)"
echo "Logy: journalctl -u $SERVICE -f"
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v842_Uredni_Protokol_QTP_QSIL.pdf"
echo "Cílová latence detekce: < 5.0 µs (konceptuální na komerčním hardware)"
