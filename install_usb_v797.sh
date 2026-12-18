#!/bin/bash
# SovereignMesh-Pay QPF v797 USB Installer
# Quantum Channel Capacity Multipartite Mutual Information Relative Entropy of Coherence Discord Adaptive Mesh Feedback
# Deployable on commercial Linux in < 30 minutes

set -e

echo "=== SovereignMesh-Pay QPF v797 Installer ==="
echo "QCCMMIRECDAMF + multipartite channel capacity enrichment + QSIL"

if [ "$EUID" -ne 0 ]; then
  echo "Prosím spusťte jako root (sudo)."
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"

# Copy daemon (assumes script is run from USB directory containing the py file)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp "$SCRIPT_DIR/sovereignmesh_firewall_v797.py" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v797.py"

# Systemd service
cat > /etc/systemd/system/sovereignmesh-qpf.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v797 Predictive Security Firewall
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v797.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service
systemctl start sovereignmesh-qpf.service

echo "Instalace dokončena."
echo "Služba sovereignmesh-qpf běží."
echo "Kontrola: systemctl status sovereignmesh-qpf"
echo "Cílová latence detekce: < 50 µs na komerčním hardwaru."
echo "Úřední protokol: SovereignMesh_Pay_QPF_v797_Uredni_Protokol_QTP_QSIL.pdf"
