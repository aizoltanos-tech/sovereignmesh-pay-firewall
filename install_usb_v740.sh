#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v740
# Multipartite Quantum Channel Capacity Fisher Mutual Adaptive Mesh Feedback (MQCCFMAMF)
# Installs daemon + dependencies on commercial Linux in <30 minutes
# Usage: sudo bash install_usb_v740.sh

set -e

VERSION="740"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_NAME="sovereignmesh-firewall-v740"
LOG_FILE="/var/log/sovereignmesh_firewall_v740.log"

echo "=== SovereignMesh-Pay QPF v${VERSION} USB Installer ==="
echo "MQCCFMAMF + Untricenuple++++++ Hybrid Purification Loop"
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
cp sovereignmesh_firewall_v740.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v740.py"

# Virtualenv for isolation
python3 -m venv "$INSTALL_DIR/venv"
"$INSTALL_DIR/venv/bin/pip" install --upgrade pip >/dev/null

# Systemd service
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Firewall v${VERSION} (MQCCFMAMF)
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=${INSTALL_DIR}/venv/bin/python ${INSTALL_DIR}/sovereignmesh_firewall_v740.py
Restart=always
RestartSec=2
StandardOutput=append:${LOG_FILE}
StandardError=append:${LOG_FILE}
Environment="SOVEREIGNMESH_NODE_ID=BANK_NODE_PROD"

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo ""
echo "=== Installation complete ==="
echo "Daemon: systemctl status ${SERVICE_NAME}"
echo "Logs:   tail -f ${LOG_FILE}"
echo "Official protocol: SovereignMesh_Pay_QPF_v740_Uredni_Protokol_QTP_QSIL.pdf"
echo "Node ready for banking infrastructure deployment."
echo "Latency target: < 10 µs per packet inspection."
