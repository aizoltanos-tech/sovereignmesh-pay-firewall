#!/bin/bash
# SovereignMesh-Pay QPF v654 USB Deployer
# MQCCFMAMF + Duovicenuple+++ Hybrid Purification Loop with multipartite discord enrichment
# Deployable on commercial Linux in < 30 minutes from USB stick.

set -e

VERSION="v654"
DAEMON="sovereignmesh_firewall_v654.py"
INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-qpf"
LOG_FILE="/var/log/sovereignmesh-qpf.log"

echo "SovereignMesh-Pay QPF ${VERSION} USB Installer - MQCCFMAMF + Duovicenuple+++"

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root"
  exit 1
fi

mkdir -p "${INSTALL_DIR}"
cp "$(dirname "$0")/${DAEMON}" "${INSTALL_DIR}/" || cp "${DAEMON}" "${INSTALL_DIR}/"
chmod +x "${INSTALL_DIR}/${DAEMON}"

cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF ${VERSION} Predictive Firewall
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/${DAEMON}
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "Installation complete. QPF v654 active."
