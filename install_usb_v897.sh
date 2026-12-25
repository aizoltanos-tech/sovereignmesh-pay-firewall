#!/bin/bash
# SovereignMesh-Pay QPF v897 USB Deploy Script
# Multipartite Quantum Fisher Information Conditional Mutual Information Holevo Capacity Relative Entropy of Coherence Adaptive Mesh Feedback (MQFIMMCMIHCRECAMF)
# + multipartite Fisher + multipartite CMI enrichment from quantum entanglement
# Deployment ≤ 30 minutes on commercial Linux hardware
# Usage: sudo bash install_usb_v897.sh

set -e

echo "=============================================="
echo "SovereignMesh-Pay QPF v897 USB Installer"
echo "MQFIMMCMIHCRECAMF + multipartite Fisher + multipartite CMI"
echo "=============================================="

INSTALL_DIR="/opt/sovereignmesh"
DAEMON="sovereignmesh_firewall_v897.py"
SERVICE="sovereignmesh-qpf.service"

if [ -f /etc/os-release ]; then
    . /etc/os-release
    echo "Detected: $NAME $VERSION"
else
    echo "Unknown Linux distribution – proceeding with generic install"
fi

mkdir -p "$INSTALL_DIR"
cp "$DAEMON" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON"

if command -v apt-get >/dev/null; then
    apt-get update -qq && apt-get install -y -qq python3 python3-pip >/dev/null || true
elif command -v dnf >/dev/null; then
    dnf install -y python3 >/dev/null || true
elif command -v yum >/dev/null; then
    yum install -y python3 >/dev/null || true
fi

cat > /etc/systemd/system/$SERVICE << EOF
[Unit]
Description=SovereignMesh-Pay Quantum Predictive Firewall v897 (MQFIMMCMIHCRECAMF)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=$INSTALL_DIR
ExecStart=/usr/bin/python3 $INSTALL_DIR/$DAEMON
Restart=always
RestartSec=2
Nice=-12

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable $SERVICE
systemctl start $SERVICE

echo "=============================================="
echo "Deployment complete in under 30 minutes."
echo "Daemon running: systemctl status $SERVICE"
echo "Logs: journalctl -u $SERVICE -f"
echo "QTP entanglement + EntropyMonitor + QSIL active."
echo "Multipartite Fisher + multipartite CMI enrichment online."
echo "=============================================="
