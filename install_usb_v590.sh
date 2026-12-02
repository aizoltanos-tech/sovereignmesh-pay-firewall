#!/bin/bash
# SovereignMesh-Pay QPF v590 USB Installer
# Deployable on commercial Linux in ≤ 30 minutes
# Includes Quantum Entanglement Adaptive Informational Logic (QE-AIL) + Coherence Stabilization Feedback + Predictive Informational Logic Enrichment

set -e

echo "=== SovereignMesh-Pay QPF v590 USB Deploy ==="
echo "Instalace na komerční Linux hardware (Ubuntu/Debian/CentOS/RHEL/Fedora)"
echo "Latence detekce hrozeb: historicky nejnižší (kvantově inspirovaná informační logika s QE-AIL)"

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)."
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v590.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v590.py"

# Dependencies
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-pip
elif command -v yum >/dev/null; then
  yum install -y python3 python3-pip
fi

# Systemd service
cat > /etc/systemd/system/sovereignmesh-firewall.service << 'EOF'
[Unit]
Description=SovereignMesh-Pay QPF v590 Predictive Firewall
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh/sovereignmesh_firewall_v590.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall.service
systemctl start sovereignmesh-firewall.service

echo "Instalace dokončena."
echo "Status: systemctl status sovereignmesh-firewall"
echo "Logy: journalctl -u sovereignmesh-firewall -f"
echo "Oficiální protokol: SovereignMesh_Pay_QPF_v590_Uredni_Protokol_QTP_QSIL.pdf"
echo "USB deploy hotovo do 30 minut. Mesh připraven."
