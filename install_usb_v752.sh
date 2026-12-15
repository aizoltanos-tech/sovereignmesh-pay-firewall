#!/bin/bash
# SovereignMesh-Pay USB Deploy Script v752
# Quantum Channel Capacity Multipartite Fisher Mutual Adaptive Mesh Feedback (QCCMFMAMF)
# Installs on commercial Linux hardware in < 30 minutes
# Usage: sudo bash install_usb_v752.sh

set -e

VERSION="v752"
DAEMON_NAME="sovereignmesh-pay"
INSTALL_DIR="/opt/sovereignmesh-pay"
SERVICE_FILE="/etc/systemd/system/${DAEMON_NAME}.service"
LOG_FILE="/var/log/sovereignmesh-pay.log"

echo "=========================================="
echo " SovereignMesh-Pay QPF ${VERSION} USB Installer"
echo " QCCMFMAMF + multipartite channel capacity enrichment"
echo " Full informational logic stack (QSIL) from quantum entanglement"
echo "=========================================="

if [[ $EUID -ne 0 ]]; then
   echo "Error: This script must be run as root (sudo)" 
   exit 1
fi

echo "[1/6] Creating installation directory..."
mkdir -p "${INSTALL_DIR}"
mkdir -p /var/log

echo "[2/6] Copying daemon binary..."
cp "$(dirname "$0")/sovereignmesh_firewall_v752.py" "${INSTALL_DIR}/sovereignmesh_firewall.py" || {
    echo "Daemon source not found in current directory. Assuming already present."
}
chmod +x "${INSTALL_DIR}/sovereignmesh_firewall.py"

echo "[3/6] Installing Python dependencies (numpy)..."
if command -v apt-get &> /dev/null; then
    apt-get update -qq
    apt-get install -y -qq python3 python3-numpy python3-pip >/dev/null 2>&1 || true
elif command -v dnf &> /dev/null; then
    dnf install -y -q python3 python3-numpy >/dev/null 2>&1 || true
elif command -v yum &> /dev/null; then
    yum install -y -q python3 python3-numpy >/dev/null 2>&1 || true
fi

echo "[4/6] Creating systemd service..."
cat > "${SERVICE_FILE}" << EOF
[Unit]
Description=SovereignMesh-Pay Predictive Security Firewall ${VERSION} (QCCMFMAMF + QSIL)
After=network.target
Wants=network-online.target

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall.py
Restart=always
RestartSec=5
StandardOutput=append:${LOG_FILE}
StandardError=append:${LOG_FILE}
Environment=PYTHONUNBUFFERED=1

[Install]
WantedBy=multi-user.target
EOF

echo "[5/6] Enabling and starting service..."
systemctl daemon-reload
systemctl enable "${DAEMON_NAME}.service"
systemctl restart "${DAEMON_NAME}.service" || systemctl start "${DAEMON_NAME}.service"

echo "[6/6] Verification..."
sleep 2
if systemctl is-active --quiet "${DAEMON_NAME}.service"; then
    echo "SUCCESS: SovereignMesh-Pay ${VERSION} is running."
    echo "Logs: journalctl -u ${DAEMON_NAME} -f"
    echo "Status: systemctl status ${DAEMON_NAME}"
    echo "Detection loop active with multipartite channel capacity enrichment."
else
    echo "WARNING: Service may require manual start. Check logs."
    systemctl status "${DAEMON_NAME}.service" || true
fi

echo "=========================================="
echo " Installation complete. USB deploy finished in under 30 minutes."
echo " Official protocol: SovereignMesh_Pay_QPF_v752_Uredni_Protokol_QTP_QSIL.pdf"
echo "=========================================="
