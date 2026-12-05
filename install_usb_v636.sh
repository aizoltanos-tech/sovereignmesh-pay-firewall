#!/bin/bash
# SovereignMesh-Pay QPF v636 USB Deploy Installer
# Quantum Mutual Information Multipartite Fisher Channel Capacity Adaptive Mesh Feedback
# Deployable to commercial Linux hardware in < 30 minutes from USB

set -e

VERSION="v636"
INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-firewall"

echo "============================================================"
echo " SovereignMesh-Pay QPF ${VERSION} USB Installer"
echo " QMIMFCCAMF + Duovigintuple Hybrid Purification Loop"
echo " Target: Global banking / payment infrastructure"
echo "============================================================"

if [ "$(id -u)" -ne 0 ]; then
  echo "Error: Must run as root (sudo)."
  exit 1
fi

echo "[1/6] Creating installation directory..."
mkdir -p "${INSTALL_DIR}"
mkdir -p /var/log/sovereignmesh

echo "[2/6] Copying daemon..."
cp sovereignmesh_firewall_v636.py "${INSTALL_DIR}/sovereignmesh_firewall.py"
chmod +x "${INSTALL_DIR}/sovereignmesh_firewall.py"

echo "[3/6] Installing Python dependencies (if needed)..."
if ! command -v python3 &> /dev/null; then
  apt-get update -qq && apt-get install -y python3 || yum install -y python3 || true
fi

echo "[4/6] Creating systemd service..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF ${VERSION} Predictive Firewall
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall.py
Restart=always
RestartSec=3
User=root
StandardOutput=append:/var/log/sovereignmesh/firewall.log
StandardError=append:/var/log/sovereignmesh/firewall.err

[Install]
WantedBy=multi-user.target
EOF

echo "[5/6] Enabling and starting service..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME} || true

echo "[6/6] Verification..."
sleep 2
if systemctl is-active --quiet ${SERVICE_NAME}; then
  echo "SUCCESS: Daemon is running."
else
  echo "WARNING: Service may require manual start. Check logs."
fi

echo ""
echo "============================================================"
echo " Installation complete."
echo " Daemon: ${INSTALL_DIR}/sovereignmesh_firewall.py"
echo " Logs:   /var/log/sovereignmesh/"
echo " Service: systemctl status ${SERVICE_NAME}"
echo "============================================================"
echo " Ready for production banking infrastructure."
