#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v618
# Quantum Coherent Information Multipartite Adaptive Mesh Feedback (QCIMAMF) + RHPFCHPL
# Instalace do 30 minut na komerčním Linux hardware

set -e

echo "=== SovereignMesh-Pay Firewall v618 USB Installer ==="
echo "QCIMAMF + Rényi–Holevo–Petz–Fisher–Coherent Quintuple Hybrid Purification Loop"
echo "Plná informační logika z kvantového provázání"

if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)."
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh-firewall"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v618.py "$INSTALL_DIR/sovereignmesh_firewall.py"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall.py"

# systemd service
cat > /etc/systemd/system/sovereignmesh-firewall.service << 'EOF'
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall v618 (QCIMAMF + RHPFCHPL)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-firewall/sovereignmesh_firewall.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall.service
systemctl start sovereignmesh-firewall.service

echo "Instalace dokončena. Daemon běží. Logy: /var/log/sovereignmesh-firewall.log"
echo "Latence detekce cílená < 14 μs na komerčním hardware."
