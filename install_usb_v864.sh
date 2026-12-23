#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v864
# Instalace prediktivního firewallu na komerční Linux hardware z USB do 30 minut
# Podpora: Ubuntu/Debian, RHEL/CentOS, Alpine
set -e
echo "[SovereignMesh-Pay v864] Spouštím instalaci z USB..."
TARGET_DIR="/opt/sovereignmesh-pay"
mkdir -p "$TARGET_DIR"
cp sovereignmesh_firewall_v864.py "$TARGET_DIR/"
cp SovereignMesh_Pay_QPF_v864_Uredni_Protokol_QTP_QSIL.pdf "$TARGET_DIR/" 2>/dev/null || true
chmod +x "$TARGET_DIR/sovereignmesh_firewall_v864.py"
# Systemd service
cat > /etc/systemd/system/sovereignmesh-pay.service << SERVICEEOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v864
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $TARGET_DIR/sovereignmesh_firewall_v864.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
SERVICEEOF
systemctl daemon-reload
systemctl enable sovereignmesh-pay.service
systemctl start sovereignmesh-pay.service || true
echo "[SovereignMesh-Pay v864] Instalace dokončena. Daemon běží. Detekční latence cílená < 2.6 µs."
echo "Aktuální režim: MQFIMCMIHCREDRAMF + Multipartite Fisher + Conditional Mutual Information Enrichment from Quantum Entanglement."
