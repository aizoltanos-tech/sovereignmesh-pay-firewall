#!/bin/bash
# SovereignMesh-Pay QPF v680 USB Installer
# Multipartite Quantum Conditional Mutual Information Discord Relative Entropy of Coherence Adaptive Mesh Feedback (MQCMIDRECAMF)
# + Hybrid Purification Loop
# Deployable on commercial Linux in < 30 minutes from USB.
# Usage: sudo bash install_usb_v680.sh

set -e

echo "=== SovereignMesh-Pay QPF v680 Installer ==="
echo "MQCMIDRECAMF + Rényi–Holevo–Petz–Fisher–... Multipartite Hybrid Purification"
echo "Target: Commercial Linux (Ubuntu/Debian/CentOS/RHEL compatible)"

INSTALL_DIR="/opt/sovereignmesh-qpf"
SERVICE_NAME="sovereignmesh-qpf-v680"
DAEMON_SRC="$(dirname "$0")/sovereignmesh_firewall_v680.py"
LOG_FILE="/var/log/sovereignmesh_qpf_v680.log"

if [[ $EUID -ne 0 ]]; then
   echo "This script must be run as root (sudo)" 
   exit 1
fi

echo "[1/6] Creating install directory..."
mkdir -p "$INSTALL_DIR"
cp "$DAEMON_SRC" "$INSTALL_DIR/sovereignmesh_firewall_v680.py"
chmod +x "$INSTALL_DIR/sovereignmesh_firewall_v680.py"

echo "[2/6] Installing Python dependencies (minimal)..."
apt-get update -qq || true
apt-get install -y python3 python3-pip >/dev/null 2>&1 || yum install -y python3 python3-pip >/dev/null 2>&1 || true

echo "[3/6] Setting up log directory..."
touch "$LOG_FILE"
chmod 644 "$LOG_FILE"

echo "[4/6] Creating systemd service..."
cat > /etc/systemd/system/${SERVICE_NAME}.service << EOF
[Unit]
Description=SovereignMesh-Pay QPF v680 Predictive Firewall (MQCMIDRECAMF)
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 ${INSTALL_DIR}/sovereignmesh_firewall_v680.py
Restart=on-failure
RestartSec=5
User=root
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
    echo "SUCCESS: QPF v680 daemon is running."
    echo "Logs: tail -f $LOG_FILE"
    echo "Status: systemctl status ${SERVICE_NAME}"
else
    echo "WARNING: Service may need manual check."
fi

echo ""
echo "=== Installation complete ==="
echo "SovereignMesh-Pay QPF v680 active."
echo "Official protocol: SovereignMesh_Pay_QPF_v680_Uredni_Protokol_QTP_QSIL.pdf"
echo "Low-latency entropy + deontic + multipartite conditional mutual information mesh feedback."
echo "Ready for banking/payment infrastructure."
