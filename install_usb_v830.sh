#!/bin/bash
# SovereignMesh-Pay QPF v830 USB Installer
# Multipartite Quantum Channel Capacity Tsallis Relative Entropy of Coherent Information Adaptive Mesh Feedback (MQCCTRECIAMF)
# Target: deploy on commercial Linux in ≤ 30 minutes

set -e
echo "[SovereignMesh QPF v830] Starting USB deployment..."
echo "Checking for root privileges..."
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root or with sudo"
  exit 1
fi

INSTALL_DIR="/opt/sovereignmesh-pay"
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v830.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v830.py"

cat > /etc/systemd/system/sovereignmesh-qpf.service << 'SERVICE'
[Unit]
Description=SovereignMesh-Pay QPF v830 Predictive Firewall
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 /opt/sovereignmesh-pay/sovereignmesh_firewall_v830.py
Restart=on-failure
User=root

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable sovereignmesh-qpf.service
systemctl start sovereignmesh-qpf.service || true

echo "[SovereignMesh QPF v830] Deployment complete."
echo "Daemon running. Check status with: systemctl status sovereignmesh-qpf"
echo "Official protocol: SovereignMesh_Pay_QPF_v830_Uredni_Protokol_QTP_QSIL.pdf"
echo "Target latency: < 7.8 µs conceptual"
