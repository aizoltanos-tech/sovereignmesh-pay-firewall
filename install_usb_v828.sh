#!/bin/bash
# SovereignMesh-Pay QPF v828 USB Installer
# Multipartite Quantum Tsallis Relative Entropy of Coherent Information Adaptive Mesh Feedback (MQTRECIAMF)
# Deployable on commercial Linux in ≤30 minutes. Requires root.

set -e

echo "=== SovereignMesh-Pay Predictive Security Firewall v828 USB Deploy ==="
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL compatible)"
echo "Features: MQTRECIAMF + multipartite Tsallis relative entropy of coherent information + full QSIL + QTP collapse"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo ./install_usb_v828.sh)"
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v828.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v828.py"

if command -v apt-get >/dev/null; then
  apt-get update -qq && apt-get install -y python3 >/dev/null || true
elif command -v yum >/dev/null; then
  yum install -y python3 || true
fi

cat > /etc/systemd/system/sovereignmesh-firewall-v828.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v828 Firewall Daemon
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 $INSTALL_DIR/sovereignmesh_firewall_v828.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable sovereignmesh-firewall-v828.service
systemctl start sovereignmesh-firewall-v828.service

echo "Installation complete. Daemon active."
echo "Logs: journalctl -u sovereignmesh-firewall-v828.service -f"
echo "Or: tail -f /var/log/sovereignmesh_firewall_v828.log"
echo "Target conceptual detection latency < 8.2 µs"
echo "Official protocol: SovereignMesh_Pay_QPF_v828_Uredni_Protokol_QTP_QSIL.pdf"
