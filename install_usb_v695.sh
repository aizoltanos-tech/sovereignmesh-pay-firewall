#!/bin/bash
# SovereignMesh-Pay QPF v695 USB Installer
# Quantum Fisher Information Multipartite Conditional Mutual Information Adaptive Mesh Feedback
# Deployable on commercial Linux (Ubuntu/Debian/RHEL) in ≤30 minutes from USB stick
# Author: SovereignMesh-Pay Project | 2026

set -e

VERSION="v695"
DAEMON_NAME="sovereignmesh_firewall_v695.py"
INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_NAME="sovereignmesh-pay-firewall"
LOG_FILE="/var/log/sovereignmesh-pay.log"

echo "=========================================="
echo " SovereignMesh-Pay QPF ${VERSION} Installer"
echo " QFIMMCIAMF + Hybrid Purification Loop"
echo "=========================================="

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "ERROR: Please run as root (sudo ./install_usb_v695.sh)"
  exit 1
fi

# Detect distro
if [ -f /etc/os-release ]; then
  . /etc/os-release
  DISTRO=$ID
else
  DISTRO="unknown"
fi

echo "[1/6] Installing system dependencies..."
case $DISTRO in
  ubuntu|debian)
    apt-get update -qq
    apt-get install -y python3 python3-pip python3-venv net-tools iproute2 >/dev/null
    ;;
  rhel|centos|fedora|rocky|almalinux)
    dnf install -y python3 python3-pip net-tools iproute >/dev/null || yum install -y python3 python3-pip net-tools iproute
    ;;
  *)
    echo "Warning: Unknown distro. Ensuring python3 is present."
    ;;
esac

echo "[2/6] Creating installation directory..."
mkdir -p "$INSTALL_DIR"
cp "$DAEMON_NAME" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/$DAEMON_NAME"

echo "[3/6] Setting up Python virtual environment..."
python3 -m venv "$INSTALL_DIR/venv"
"$INSTALL_DIR/venv/bin/pip" install --upgrade pip >/dev/null
# Core scientific stack for informational metrics
"$INSTALL_DIR/venv/bin/pip" install numpy >/dev/null || true

echo "[4/6] Creating systemd service..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF ${VERSION} Predictive Firewall
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=${INSTALL_DIR}/venv/bin/python ${INSTALL_DIR}/${DAEMON_NAME}
Restart=always
RestartSec=5
StandardOutput=append:${LOG_FILE}
StandardError=append:${LOG_FILE}

[Install]
WantedBy=multi-user.target
EOF

echo "[5/6] Enabling and starting service..."
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl start ${SERVICE_NAME}

echo "[6/6] Verification..."
sleep 2
if systemctl is-active --quiet ${SERVICE_NAME}; then
  echo "SUCCESS: SovereignMesh-Pay QPF ${VERSION} is running."
  echo "Logs: journalctl -u ${SERVICE_NAME} -f"
  echo "Status: systemctl status ${SERVICE_NAME}"
else
  echo "WARNING: Service may need manual start. Check logs."
fi

echo ""
echo "Installation complete. Firewall is monitoring banking traffic streams."
echo "Official protocol: SovereignMesh_Pay_QPF_v695_Uredni_Protokol_QTP_QSIL.pdf"
echo "=========================================="
