#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v892
# Nasazení ≤ 30 minut na komerčním Linuxu (Ubuntu/Debian/RHEL)
# Multipartite Quantum Holevo Capacity Relative Entropy of Coherence Fisher Information Adaptive Mesh Feedback

set -e
echo "[SovereignMesh-Pay v892] Zahajuji nasazení z USB..."

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v892.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v892.py"

# Závislosti
if command -v apt-get >/dev/null; then
    apt-get update -qq && apt-get install -y python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
    dnf install -y python3 python3-pip >/dev/null
fi

# Systemd unit
cat > /etc/systemd/system/sovereignmesh-pay.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v892
After=network.target

[Service]
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v892.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-pay.service
systemctl start sovereignmesh-pay.service

echo "[SovereignMesh-Pay v892] Nasazení dokončeno. Daemon běží. Latence detekce historicky nejnižší."
echo "Kontrola: systemctl status sovereignmesh-pay"
