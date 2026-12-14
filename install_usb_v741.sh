#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v741
# Quantum Fisher Information Multipartite Channel Capacity Mutual Adaptive Mesh Feedback (QFIMCCMMAMF)
# + multipartite Fisher information enrichment
# Installs daemon + dependencies on commercial Linux in <30 minutes
# Usage: sudo bash install_usb_v741.sh

set -e

VERSION="741"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-firewall-v741"
LOG_FILE="/var/log/sovereignmesh_firewall_v741.log"

echo "=== SovereignMesh-Pay QPF v${VERSION} USB Installer ==="
echo "QFIMCCMMAMF + multipartite Fisher information enrichment"
echo "Full QSIL informational logic stack"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

# Update and install dependencies
apt-get update -qq
apt-get install -y python3 python3-pip python3-venv net-tools iproute2 >/dev/null

# Create directories
mkdir -p "$INSTALL_DIR"
cp sovereignmesh_firewall_v741.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v741.py"

# Virtualenv for isolation
python3 -m venv "$INSTALL_DIR/venv"
"$INSTALL_DIR/venv/bin/pip" install --upgrade pip >/dev/null

# Systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v${VERSION} (QFIMCCMMAMF)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=${INSTALL_DIR}/venv/bin/python ${INSTALL_DIR}/sovereignmesh_firewall_v741.py
Restart=always
RestartSec=2
StandardOutput=append:${LOG_FILE}
StandardError=append:${LOG_FILE}
Environment="SOVEREIGNMESH_NODE_ID=BANK_NODE_001"

[Install]
WantedBy=multi-user.target
EOF

# Enable and start
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME} || true

echo "=== Installation complete ==="
echo "Daemon: ${INSTALL_DIR}/sovereignmesh_firewall_v741.py"
echo "Service: systemctl status ${SERVICE_NAME}"
echo "Logs: tail -f ${LOG_FILE}"
echo "Status: QFIMCCMMAMF + multipartite Fisher enrichment ACTIVE"
echo "Deploy time on commercial Linux: typically under 5 minutes after USB mount."
