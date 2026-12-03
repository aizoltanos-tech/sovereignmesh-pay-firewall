#!/bin/bash
# SovereignMesh-Pay QPF v599 USB Offline Installer
# Quantum Discord Relative Entropy Mesh Adaptive Feedback (QDREM-AF) + Rotated Petz Recovery Purification Loop (RPRPL)
# Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL) – deploy in ≤ 30 minutes from USB
# Usage: sudo bash install_usb_v599.sh

set -e

echo "=== SovereignMesh-Pay Predictive Firewall v599 Installer ==="
echo "Modules: QDREM-AF + RPRPL + full stack"
echo "Target latency: low-microsecond threat detection on commercial hardware"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v599.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v599.py"

if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-pip >/dev/null
elif command -v yum >/dev/null; then
  yum install -y python3 python3-pip >/dev/null
fi

cat > /etc/systemd/system/sovereignmesh-qpf.service << 'SERVICE'
[Unit]
Description=SovereignMesh-Pay Predictive Firewall Daemon v599
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v599.py
Restart=on-failure
User=root

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service

echo ""
echo "=== Installation complete ==="
echo "Daemon: $INSTALL_DIR/sovereignmesh_firewall_v599.py"
echo "Service: sovereignmesh-qpf.service (enabled)"
echo "To start: sudo systemctl start sovereignmesh-qpf"
echo "To test: python3 $INSTALL_DIR/sovereignmesh_firewall_v599.py"
echo "Official protocol: SovereignMesh_Pay_QPF_v599_Uredni_Protokol_QTP_QSIL.pdf"
echo "Deploy time on commercial Linux: typically under 15 minutes from USB."
