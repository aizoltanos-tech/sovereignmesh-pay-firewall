#!/bin/bash
# SovereignMesh-Pay QPF v900 USB Deploy Script
# Rapid deployment (<=30 min) on commercial Linux (Ubuntu/Debian/CentOS/RHEL)
# Multipartite Quantum Coherent Information Mutual Information Conditional Fisher Holevo Relative Entropy of Coherence Adaptive Mesh Feedback

set -e

echo "=== SovereignMesh-Pay QPF v900 USB Installer ==="
echo "Target: Global banking/payment infrastructure – low-latency threat detection"
echo "Features: MQCIMMICFHRAMF + multipartite Coherent Information enrichment + QSIL + QTP Bell-state collapse"

if [ "$EUID" -ne 0 ]; then
  echo "Spuštěte jako root (sudo)."
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v900.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v900.py"

# Python dependencies (minimal)
if command -v apt-get >/dev/null; then
  apt-get update -qq && apt-get install -y python3 python3-pip >/dev/null
elif command -v yum >/dev/null; then
  yum install -y python3 python3-pip >/dev/null
fi

# Systemd service
cat > /etc/systemd/system/sovereignmesh-qpf-v900.service << SERVICEEOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall Daemon v900
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v900.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
SERVICEEOF

systemctl daemon-reload
systemctl enable sovereignmesh-qpf-v900.service
systemctl start sovereignmesh-qpf-v900.service

echo "Instalace dokončena. Daemon běží jako systemd service."
echo "Kontrola stavu: systemctl status sovereignmesh-qpf-v900"
echo "Logy: journalctl -u sovereignmesh-qpf-v900 -f"
echo "Historicky nejnižší latence detekce hrozeb aktivní."
