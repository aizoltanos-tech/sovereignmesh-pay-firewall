#!/bin/bash
# SovereignMesh-Pay QPF v683 USB Deploy Script
# Fast deployment ≤ 30 min on commercial Linux (Ubuntu/Debian/RHEL)
# Installs daemon + systemd service

set -e

VERSION="v683"
DAEMON_NAME="sovereignmesh-firewall"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_FILE="/etc/systemd/system/${DAEMON_NAME}.service"

echo "=== SovereignMesh-Pay QPF ${VERSION} USB Installer ==="
echo "Quantum Relative Entropy of Coherence Multipartite Conditional Discord Adaptive Mesh Feedback"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v683.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v683.py"

# Python dependencies (minimal)
if command -v apt-get >/dev/null; then
  apt-get update -qq
  apt-get install -y python3 python3-pip >/dev/null
elif command -v dnf >/dev/null; then
  dnf install -y python3 python3-pip
elif command -v yum >/dev/null; then
  yum install -y python3 python3-pip
fi

# Systemd service
cat > "$SERVICE_FILE" << EOF
[Unit]
Description=SovereignMesh-Pay QPF ${VERSION} Predictive Firewall
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v683.py
Restart=always
RestartSec=2
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${DAEMON_NAME}
systemctl start ${DAEMON_NAME}

echo "=== Installation complete ==="
echo "Daemon: systemctl status ${DAEMON_NAME}"
echo "Logs: journalctl -u ${DAEMON_NAME} -f"
echo "Status endpoint simulated via logs. Low-latency entropy + deontic + coherence mesh active."
echo "Official protocol: SovereignMesh_Pay_QPF_v683_Uredni_Protokol_QTP_QSIL.pdf"
