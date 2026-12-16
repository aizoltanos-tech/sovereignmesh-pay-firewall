#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v769
# Multipartite Quantum Tsallis Relative Entropy Holevo Capacity Adaptive Mesh Feedback (MQTREHCAMF)
# Installs on commercial Linux in <30 minutes

set -e

VERSION="v769"
DAEMON_NAME="sovereignmesh-pay"
INSTALL_DIR="/opt/sovereignmesh"
SERVICE_FILE="/etc/systemd/system/${DAEMON_NAME}.service"

echo "=========================================="
echo "SovereignMesh-Pay QPF ${VERSION} USB Installer"
echo "MQTREHCAMF + Rényi–Tsallis–CMI Triple Hybrid"
echo "Multipartite Fisher information enrichment"
echo "=========================================="

if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (sudo)"
  exit 1
fi

echo "[1/6] Creating install directory..."
mkdir -p ${INSTALL_DIR}
mkdir -p /var/log

echo "[2/6] Copying daemon..."
cp sovereignmesh_firewall_v769.py ${INSTALL_DIR}/sovereignmesh_firewall.py
chmod +x ${INSTALL_DIR}/sovereignmesh_firewall.py

echo "[3/6] Installing Python dependencies (if needed)..."
if ! command -v python3 &> /dev/null; then
  apt-get update -qq && apt-get install -y python3 || yum install -y python3 || true
fi

echo "[4/6] Creating systemd service..."
cat > ${SERVICE_FILE} << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall ${VERSION}
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall.py
Restart=always
RestartSec=5
User=root
StandardOutput=journal
StandardError=journal
Environment=PYTHONUNBUFFERED=1

[Install]
WantedBy=multi-user.target
EOF

echo "[5/6] Enabling and starting service..."
systemctl daemon-reload
systemctl enable ${DAEMON_NAME}
systemctl restart ${DAEMON_NAME} || systemctl start ${DAEMON_NAME}

echo "[6/6] Verification..."
sleep 2
systemctl status ${DAEMON_NAME} --no-pager || true

echo ""
echo "=========================================="
echo "Installation complete!"
echo "Service: systemctl status ${DAEMON_NAME}"
echo "Logs:    journalctl -u ${DAEMON_NAME} -f"
echo "Config:  ${INSTALL_DIR}/"
echo "Target detection latency: <50 µs"
echo "=========================================="
