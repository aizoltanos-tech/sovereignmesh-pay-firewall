#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v831
# QFIMCCTAMF – Quantum Fisher Information Multipartite Channel Capacity Tsallis Adaptive Mesh Feedback
# Nasazení ≤ 30 minut na komerčním Linux hardware (Ubuntu/Debian/RHEL/Rocky)
# Použití: sudo bash install_usb_v831.sh

set -e

echo "=== SovereignMesh-Pay QPF v831 USB Installer ==="
echo "Target: low-latency predictive firewall for banking infrastructure"
echo "Features: QFIMCCTAMF + multipartite Fisher enrichment + QSIL + QTP collapse"

if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v831.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v831.py"

# systemd service
cat > /etc/systemd/system/sovereignmesh-firewall-v831.service << 'EOF'
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v831 (QFIMCCTAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v831.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall-v831.service
systemctl start sovereignmesh-firewall-v831.service

echo "Instalace dokončena."
echo "Status: systemctl status sovereignmesh-firewall-v831"
echo "Logy: journalctl -u sovereignmesh-firewall-v831 -f"
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v831_Uredni_Protokol_QTP_QSIL.pdf"
echo "Cílová latence detekce: < 7.5 µs (konceptuální na komerčním hardware)."
echo "© 2026 Martin Dudek / Zoltan OS"
